"""Bounded checks of graded-call coding and literal paths in the BM4 expansion."""

from itertools import product
from random import Random

from bm4_graded_calls import call_step, clock_events, decode, descent, encode, lift, replay
from bm4_native_hardy_check import recognize, seed, step


def check(height, rng):
    zero, unit = (0,) * (height + 1), (1,) * (height + 1)
    host = (zero, unit, (2,) + (0,) * height)
    d2 = (zero, unit, (2,) * (height + 1))
    assert replay(d2, descent(d2, host)) == host
    for n in range(5):
        assert step(host, n) == (zero,) + (unit,) * (n + 1)
        for m in range(5):
            diag = tuple((i,) * height for i in range(n + 1))
            assert step((zero,) + (unit,) * (m + 1), n) == lift(diag, m)

    words = {tuple((i,) * height for i in range(n + 1)) for n in range(4)}
    for _ in range(4):
        words |= {step(w, q) for w in words if w for q in range(3) if len(w) <= 8}
    simulated = 0
    for w in sorted(words):
        if not w:
            continue
        for m, q in product(range(4), range(3)):
            image = lift(w, m)
            exposed = replay(image, [0] * m)
            assert step(exposed, q) == lift(step(w, q), m)
            simulated += 1

    sample = sorted(w for w in words if len(w) <= 3)
    states = [tuple(sorted(((rng.randrange(3), rng.choice(sample))
                            for _ in range(rng.randrange(4))), reverse=True)) for _ in range(45)]
    states += [((1, ()),), ((0, ()),), ()]
    for x in range(3):
        pending = ((0, seed(height)),) * 2
        checked = 0
        for time, word, count in clock_events(height, x):
            assert time == checked and pending[-1] == (0, word)
            for _ in range(min(count, 12 - checked)):
                pending = call_step(pending, height, x + checked)
                checked += 1
            if checked == 12:
                break
    ordered = {}
    paths = 0
    for state in states:
        code = encode(state, height)
        assert decode(code, height) == state
        assert code < host
        ordered[state] = code
        if not state:
            continue
        for n in range(3):
            target = encode(call_step(state, height, n), height)
            assert target < code
            # Check a selection of entire expansion paths. General comparisons above
            # cover the longer inputs without materializing their intermediate arrays.
            if len(target) <= 12 and len(code) <= 20:
                assert replay(code, descent(code, target)) == target
                paths += 1
    assert sorted(ordered, key=ordered.get) == sorted(ordered)
    # A reachable point below the host with a non-generated low-grade component.
    omitted = (zero, unit, (1,) + (0,) * height)
    assert recognize(omitted) is not None
    try:
        decode(omitted, height)
    except ValueError:
        pass
    else:
        raise AssertionError("Accepted a non-code")
    return simulated, paths


if __name__ == "__main__":
    rng = Random(518402)
    results = [check(h, rng) for h in range(1, 5)]
    print(f"{sum(s for s, _ in results)} expansion simulations, "
          f"{sum(p for _, p in results)} full rewrite paths, heights 1 through 4")
