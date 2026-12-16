"""Bounded regression checks for the two-letter theorem's executable tests."""
from itertools import product
from bm4_epsilon_interval import endpoint, generated_core, in_language, letters
from bm4_native_hardy_check import seed, step


def slow_membership(core, word):
    t, u, _ = letters(len(core[0]))
    for cut in range(1, min(len(core), len(word)) + 1):
        suffix = word[cut:]
        if word[:cut] == core[:cut] and (not suffix or
                (suffix[0] == t and all(c in (t, u) for c in suffix))):
            return True
    return False


def replay(a, path):
    for q in path:
        b = step(a, q)
        assert b != a
        a = b
    return a


def check():
    t, u, v = letters(3)
    anchors = (seed(3), seed(3)+(t,), seed(3)+(t,u), seed(3)+(u,),
               seed(3)+(t,u,v))
    parser_cases = 0
    comparisons = 0
    replayed = 0
    concrete = None
    for k in anchors:
        limit, history = endpoint(k)
        padded = tuple(c+(0,) for c in limit)
        assert replay(seed(4), history) == padded
        replayed += 1
        if k == seed(3):
            concrete = limit
            assert limit == k+(t,u,v)
        for width in range(6):
            for tail in product((t,u,v), repeat=width):
                a = seed(3)+tail
                assert in_language(k,a) == slow_membership(k,a)
                parser_cases += 1
                if a >= k and generated_core(a):
                    assert (a < limit) == in_language(k, a)
                    comparisons += 1
        assert not in_language(k, limit)
        for q in range(8):
            assert in_language(k, step(limit,q))
    for h in (2,3,4):
        t, u, _ = letters(h)
        for extra in ((), (t,), (u,t,u)):
            p = seed(h)+extra
            for j, q in product(range(5), range(6)):
                assert step(p+(t,)+(u,)*(j+1),q) == p+((t,)+(u,)*j)*(q+1)
    print(f"{parser_cases} language comparisons; {comparisons} generated-core comparisons; "
          f"{replayed} endpoint paths; 270 block identities")
    print("S3 endpoint", concrete)


if __name__ == "__main__":
    check()
