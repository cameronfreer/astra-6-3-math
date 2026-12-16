"""Regression checks for unbounded forest endpoints and their certificates."""
from itertools import product

from bm4_forest_interval import endpoint, in_language, stream_split
from bm4_native_hardy_check import seed, step
from bm4_prefix_limits import Stream, expansion_stream


def check():
    core = seed(3)
    zero, t, u, v, w = (0,0,0), (1,1,0), (2,0,0), (3,0,0), (4,0,0)
    parents = (core+(t,u), core+(t,u,v), core+(t,u,v,w), core+(t,u,(3,1,0)))
    for d, parent in zip((1,2,3,None), parents):
        result = endpoint(core, d)
        assert result.matrix == parent and not in_language(core, parent, d)
        a = seed(result.seed_height)
        for digit in result.digits:
            child = step(a, digit)
            assert child != a
            a = child
        assert a == tuple(c+(0,) for c in parent)
        assert stream_split(core, expansion_stream(parent), d) == 2

    # Exhaust distinct stem/period cuts, including a cut inside a block.
    # With these 0/1 slopes and coordinates at most 3, 12 copies suffice
    # for this bounded independent prefix comparison.
    examples = 0
    for anchor in (core, core+(t,), core+(t,u)):
        for stem in (core[:1], core, core+(t,), core+(t,u)):
            for period in product((t,u,v,core[1]), repeat=2):
                for delta in product((zero,(1,0,0),(0,1,0)), repeat=2):
                    s = Stream(stem, period, delta)
                    word = tuple(s.column(i) for i in range(len(stem) + 24))
                    expected = all(in_language(anchor,word[:i]) for i in range(1,len(word)+1))
                    assert (stream_split(anchor,s) is not None) == expected, (anchor,s)
                    examples += 1

    # The rising depth is accepted without a cap and eventually exceeds
    # any finite cap, even when the first failure is a trillion steps away.
    chain = Stream(core+(t,), (u,), ((1,0,0),))
    assert stream_split(core,chain) == 2
    assert stream_split(core,chain,10**12) is None

    # Matching a disallowed letter against the anchor only postpones its
    # recurrence. A cut inside a block can succeed if all repeats are legal.
    bad = Stream((zero,), (core[1],t), (zero,zero))
    assert stream_split(core,bad) is None
    shifted = Stream((zero,), (u,t), (zero,zero))
    assert stream_split((zero,u),shifted) == 2
    assert endpoint(seed(2)).matrix == seed(2)+((2,0),(3,1))
    assert endpoint(core+(t,)).matrix == parents[-1]
    padded = tuple(c+(0,0) for c in core)
    for depth in (3, None):
        ordinary = endpoint(core,depth)
        assert endpoint(padded,depth) == ordinary
        assert max(len(c) for c in ordinary.matrix) == 3 and ordinary.seed_height == 4
    print(f"Four complete generation replays; {examples} finite-prefix comparisons; "
          "unbounded growth, wraparound and canonical padding checks passed.")


if __name__ == "__main__":
    check()
