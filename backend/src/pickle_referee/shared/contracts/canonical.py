"""Contract-v1 candidate identity; transport anchors are deliberately excluded."""

import hashlib
import json

from pydantic import TypeAdapter

from .models import CandidateEvent

CANDIDATE_ADAPTER = TypeAdapter(CandidateEvent)


def canonical_candidate_json(candidate: CandidateEvent) -> bytes:
    validated = CANDIDATE_ADAPTER.validate_python(candidate)
    return json.dumps(
        validated.model_dump(mode="json", exclude_none=False),
        ensure_ascii=False, sort_keys=True, separators=(",", ":"), allow_nan=False,
    ).encode("utf-8")


def candidate_fingerprint(candidate: CandidateEvent) -> str:
    return hashlib.sha256(canonical_candidate_json(candidate)).hexdigest()
