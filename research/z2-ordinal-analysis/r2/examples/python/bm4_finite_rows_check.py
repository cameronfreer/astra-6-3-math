"""Finite tests of the nested-label insertion rule and equation (10)."""
from random import Random
from bm4_guarded_towers_check import change, delta
from bm4_native_hardy_check import shift, step

def insert(word, start, width):
    for threshold in range(start, start + width):
        word = change(word, threshold)
    return word

def run():
    rng = Random(518402)
    def block(a, e):
        tail = tuple((rng.randrange(1, 6), rng.randrange(18), rng.randrange(7))
                     for _ in range(rng.randrange(4)))
        return ((0,a,e),) + tail

    copies = ties = low_thirds = 0
    for _ in range(900):
        a, e, s = rng.randrange(1, 8), rng.randrange(1, 6), rng.randrange(1, 7)
        blocks = [block(a, e-1)]
        for j in range(s):
            if j:
                blocks.append(block(a+j, rng.randrange(e,e+4)))
            for _ in range(rng.randrange(3)):
                lvl = rng.randrange(a+j+1,a+j+5)
                z = rng.randrange(7)
                blocks.append(block(lvl,z))
                low_thirds += z < e
        Q = tuple(col for k,B in enumerate(blocks) for col in shift(B,k))
        ties += any(col[1] == a for col in Q[1:])
        d = len(blocks)
        test = Q + ((d,a+s,e),)
        pref = ((0,0,0),)
        changes = [rng.randrange(a+j) for j in range(rng.randrange(4))]
        def ground(R):
            for t in changes:
                R = change(R,t)
            return pref + shift(R,1)
        Y = Q
        for digit in range(5):
            assert step(ground(test),digit) == ground(Y)
            Y = Q + shift(delta(Y,s),d)
            copies += 1
    for _ in range(3000):
        old = rng.randrange(8)
        P = block(rng.randrange(16),rng.randrange(6))
        width = rng.randrange(1,6)
        mixed = insert(P,old,width)
        lower = P
        for _ in range(rng.randrange(12)):
            j = rng.randrange(1,5)
            if rng.randrange(2):
                # A move in the attachment, before its final positive tail.
                at = old + rng.randrange(width)
                mixed = insert(mixed,at,j)
                width += j
            else:
                at = rng.randrange(old+1)
                mixed = insert(mixed,at,j)
                lower = insert(lower,at,j)
                old += j
        assert mixed == insert(lower,old,width)
    for n in range(1,26):
        diag = tuple((j,j,j) for j in range(n+1))
        for q in range(14):
            expected = diag[:-2] + tuple((j,j,n-1) for j in range(n-1,n+q))
            assert step(diag,q) == expected
    from itertools import combinations_with_replacement
    predecessors = 0
    for height in range(2,7):
        for n in range(7):
            prefix = tuple((j,)*height for j in range(n+1))
            columns = sorted((tuple(reversed(col)) for col in
                              combinations_with_replacement(range(n+2),height)),
                             reverse=True)
            for before, after in zip(columns,columns[1:]):
                expanded = step(prefix + (before,),1)
                assert expanded[:n+2] == prefix + (after,)
                predecessors += 1
    print(predecessors, "diagonal-prefix predecessors at heights 2 through 6;")
    print(copies, "copy tests;", ties, "inputs with internal second-entry ties;")
    print(low_thirds, "intervening heads with smaller third entries;")
    print("3000 bundled insertion tests; 350 diagonal expansions")

if __name__ == "__main__":
    run()
