"""Short synchronous mutations: journal scope first, then sorted entity locks.

Callers still own RBAC, expected revisions, policy, replay and exact resource set.
No network work or user interaction may run inside these contexts.
"""

import json
from collections.abc import Iterable, Iterator
from contextlib import contextmanager
from dataclasses import dataclass
from typing import Literal
from uuid import UUID, uuid4

from sqlalchemy import text
from sqlalchemy.orm import Session, sessionmaker


class RecoveryRequired(RuntimeError):
    pass


class PersistenceConflict(RuntimeError):
    pass


@dataclass(frozen=True)
class LockRef:
    kind: Literal["match", "resource"]
    id: UUID


class Mutation:
    def __init__(self, session: Session, scopes: tuple[UUID, ...], locks: tuple[LockRef, ...]):
        self.session = session
        self.scopes = scopes
        self.locks = frozenset(locks)
        self.changes: dict[UUID, list[dict[str, str | int]]] = {scope: [] for scope in scopes}
        self.committed_cursors: dict[UUID, int] = {}

    def record_change(self, scope: UUID, entity_type: str, entity_id: UUID,
                      revision: int, operation: str) -> None:
        if scope not in self.changes or revision < 0 or not entity_type or not operation:
            raise ValueError("Change must bind a locked scope and explicit entity/revision")
        self.changes[scope].append({"entity_type": entity_type, "entity_id": str(entity_id),
                                    "revision": revision, "operation": operation})

    def require_lock(self, kind: Literal["match", "resource"], id: UUID) -> None:
        if LockRef(kind, id) not in self.locks:
            raise ValueError("Entity/resource lock must be declared before mutation")

    def _flush_journal(self) -> None:
        for scope in self.scopes:
            changes = self.changes[scope]
            if not changes:
                continue
            cursor = self.session.execute(text("""UPDATE tournament_journal_heads
                SET cursor=cursor+1 WHERE tournament_id=:scope RETURNING cursor"""),
                {"scope": scope}).scalar_one()
            self.session.execute(text("""INSERT INTO tournament_journal(tournament_id,cursor,changes)
                VALUES (:scope,:cursor,CAST(:changes AS jsonb))"""),
                {"scope": scope, "cursor": cursor, "changes": json.dumps(changes)})
            self.session.execute(text("""INSERT INTO notification_outbox(tournament_id,cursor)
                VALUES (:scope,:cursor)"""), {"scope": scope, "cursor": cursor})
            self.committed_cursors[scope] = cursor


@contextmanager
def mutation(sessions: sessionmaker[Session], scope_ids: Iterable[UUID],
             entity_locks: Iterable[LockRef] = ()) -> Iterator[Mutation]:
    scopes = tuple(sorted(set(scope_ids), key=lambda value: value.int))
    locks = tuple(sorted(set(entity_locks), key=lambda value: (value.id.int, value.kind)))
    if not scopes:
        raise ValueError("An explicit mutation scope is required")
    with sessions() as session:
        unit = Mutation(session, scopes, locks)
        try:
            with session.begin():
                for scope in scopes:
                    # Deferred FK permits an explicitly created new tournament in this transaction.
                    session.execute(text("""INSERT INTO tournament_journal_heads(tournament_id)
                        VALUES (:scope) ON CONFLICT (tournament_id) DO NOTHING"""), {"scope": scope})
                    session.execute(text("""SELECT cursor FROM tournament_journal_heads
                        WHERE tournament_id=:scope FOR UPDATE"""), {"scope": scope}).scalar_one()
                for lock in locks:
                    if lock.kind == "match":
                        scope = session.execute(text("""SELECT tournament_id FROM matches
                            WHERE id=:id FOR UPDATE"""), {"id": lock.id}).scalar_one()
                        if scope not in scopes:
                            raise ValueError("Match is outside the locked scopes")
                        if session.execute(text('SELECT recovery_is_held(:m)'), {'m': lock.id}).scalar_one():
                            raise RecoveryRequired('RECOVERY_RECONCILIATION_REQUIRED')
                    elif lock.kind == "resource":
                        session.execute(text("SELECT id FROM resource_keys WHERE id=:id FOR UPDATE"),
                                        {"id": lock.id}).scalar_one()
                    else:
                        raise ValueError("Unsupported lock identity")
                yield unit
                unit._flush_journal()
            # Cursors can be published only after this context exits successfully.
        except BaseException:
            unit.committed_cursors.clear()
            raise


def reserve_resources(unit: Mutation, tournament_id: UUID, match_id: UUID,
                      writer_epoch: int, resource_keys: Iterable[UUID]) -> tuple[UUID, ...]:
    keys = tuple(resource_keys)
    if not keys or len(set(keys)) != len(keys):
        raise ValueError("Explicit distinct resource keys required")
    unit.require_lock("match", match_id)
    for key in keys:
        unit.require_lock("resource", key)
    match = unit.session.execute(text("SELECT tournament_id,writer_epoch,lifecycle,match_revision FROM matches WHERE id=:id"),
                                 {"id": match_id}).mappings().one()
    if (match["tournament_id"] != tournament_id or writer_epoch <= 0
            or match["writer_epoch"] != writer_epoch or match["lifecycle"] == "FINISHED"):
        raise PersistenceConflict("Match/epoch is not eligible for execution reservation")
    # Check every holder before insertion; a conflict never leaves a partial grant.
    for key in keys:
        if unit.session.execute(text("""SELECT id FROM execution_reservations
            WHERE resource_key_id=:id AND released_at IS NULL"""), {"id": key}).first():
            raise PersistenceConflict("Execution resource is already reserved")
    inserted = []
    for key in keys:
        resource = unit.session.execute(text("SELECT kind,resource_id FROM resource_keys WHERE id=:id"),
                                        {"id": key}).mappings().one()
        kind = resource["kind"]
        id = uuid4()
        unit.session.execute(text("""INSERT INTO execution_reservations
            (id,tournament_id,match_id,writer_epoch,resource_key_id,kind,resource_id,court_id,player_id,referee_id)
            VALUES (:id,:scope,:match,:epoch,:key,:kind,:resource,:court,:player,:referee)"""),
            {"id": id, "scope": tournament_id, "match": match_id, "epoch": writer_epoch,
             "key": key, "kind": kind, "resource": resource["resource_id"],
             "court": resource["resource_id"] if kind == "COURT" else None,
             "player": resource["resource_id"] if kind == "PLAYER" else None,
             "referee": resource["resource_id"] if kind == "REFEREE" else None})
        inserted.append(id)
        # Each immutable allocation row has two states: acquired(v1), released(v2).
        # Never label a resource projection with writer_epoch/match_revision.
        unit.record_change(tournament_id, "ExecutionReservation", id, 1, "ACQUIRE")
    return tuple(inserted)


def release_resources(unit: Mutation, tournament_id: UUID, match_id: UUID,
                      resource_keys: Iterable[UUID]) -> int:
    keys = tuple(resource_keys)
    unit.require_lock("match", match_id)
    if tournament_id not in unit.scopes:
        raise ValueError("Scope is not locked")
    released = 0
    for key in keys:
        unit.require_lock("resource", key)
        ids = unit.session.execute(text("""UPDATE execution_reservations
            SET released_at=clock_timestamp() WHERE tournament_id=:scope AND match_id=:match
              AND resource_key_id=:key AND released_at IS NULL RETURNING id"""),
            {"scope": tournament_id, "match": match_id, "key": key}).scalars().all()
        released += len(ids)
        for id in ids:
            unit.record_change(tournament_id, "ExecutionReservation", id, 2, "RELEASE")
    return released
