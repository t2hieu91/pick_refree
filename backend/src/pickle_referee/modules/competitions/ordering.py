"""Bounded exhaustive search; exhausted states alone prove impossibility."""
from hashlib import sha256


def verify_order(pairs, ordered_ids):
    by_id = {p.match_id: {p.team_a_id, p.team_b_id} for p in pairs}
    return (len(ordered_ids) == len(by_id) == len(set(ordered_ids))
            and set(ordered_ids) == set(by_id)
            and all(by_id[a].isdisjoint(by_id[b]) for a, b in zip(ordered_ids, ordered_ids[1:])))


def search_order(pairs, seed, budget):
    ordered = sorted(pairs, key=lambda p: (sha256(f'{seed}:{p.match_id}'.encode()).digest(), p.match_id))
    teams = [{p.team_a_id, p.team_b_id} for p in ordered]
    full = (1 << len(ordered)) - 1
    # Frame: remaining-mask, previous-index, untried-mask. No recursion depth limit.
    stack = [[full, -1, full]]
    path = []
    exhausted = set()
    steps = 0
    while stack:
        remaining, previous, untried = stack[-1]
        if not remaining:
            result = tuple(ordered[i].match_id for i in path)
            if not verify_order(pairs, result):
                raise RuntimeError('Invalid adjacency search result')
            return 'FOUND', result, steps, len(exhausted)
        if not untried:
            exhausted.add((remaining, previous))
            stack.pop()
            if path:
                path.pop()
            continue
        if steps >= budget:
            return 'SEARCH_LIMIT', (), steps, len(exhausted)
        steps += 1
        bit = untried & -untried
        index = bit.bit_length() - 1
        stack[-1][2] ^= bit
        if previous >= 0 and not teams[previous].isdisjoint(teams[index]):
            continue
        next_mask = remaining ^ bit
        if (next_mask, index) in exhausted:
            continue
        path.append(index)
        stack.append([next_mask, index, next_mask])
    return 'PROVEN_UNSAT', (), steps, len(exhausted)
