"""Finite tests for Relative Veblen normal forms in the Bashicu matrix system.

Columns are padded to fixed height. The tests use the empty segment below
(0) except for the zero term, or the old pair segment below s_3. Lexicographic
comparison of old pair words uses the pair-sequence order theorem.
"""
from functools import lru_cache
from random import Random

def step(w, q):
    if not w:
        return ()
    n, h = len(w) - 1, len(w[0])

    @lru_cache(None)
    def parent(i, r):
        j = i - 1 if r == 0 else parent(i, r - 1)
        while j >= 0 and w[j][r] >= w[i][r]:
            j = j - 1 if r == 0 else parent(j, r - 1)
        return j

    r = h - 1
    while r >= 0 and parent(n, r) < 0:
        r -= 1
    if r < 0 or not q:
        return w[:-1]
    p = parent(n, r)

    def add(i, j):
        k = i
        while k > p:
            k = parent(k, j)
        return w[n][j] - w[p][j] if k == p else 0

    delta = {i: tuple(add(i, j) if j < r else 0 for j in range(h))
             for i in range(p, n)}
    return w[:-1] + tuple(tuple(x + a*d for x, d in zip(w[i], delta[i]))
                         for a in range(1, q + 1) for i in range(p, n))

def shift(w, k):
    return tuple((x[0]+k,) + x[1:] for x in w)

def split(w, sep):
    cuts = [i for i, x in enumerate(w) if x == sep]
    assert not w or cuts[0] == 0
    return [w[i+1:j] for i, j in zip(cuts, cuts[1:] + [len(w)])]

def before(w, sep):
    return w.index(sep) if sep in w else len(w)

def test(P):
    h = len(P[0])
    z = (0,)*h
    def col(i, j):
        return (i,j) + (0,)*(h-2)
    t, u, v = (col(i,1) for i in range(1,4))
    top = P + (t,u,v)

    # Tuples compare lexicographically. Old constants have tag 0.
    # New terms have tag 1, base (), or (index list, iteration list).
    @lru_cache(None)
    def decode(w):
        if w[:len(P)] != P:
            assert not w or (h == 3 and all(x[2] == 0 for x in w))
            return (0,w)
        d = 1 + before(w[1:], z)
        A = w[:d]
        m = 1
        while w[m*d:(m+1)*d] == A:
            m += 1
        rest = decode(w[m*d:])
        a = A[len(P):]
        i = before(a, col(1,0))
        b = decode(shift(a[i:], -1))
        base = ()
        if i:
            groups = []
            for block in split(a[:i], t):
                j = before(block, col(2,0))
                indices = tuple(decode(shift(B,-3)) for B in split(block[:j],u))
                if not groups or groups[-1][0] != indices:
                    assert not groups or indices < groups[-1][0]
                    groups.append((indices,[]))
                groups[-1][1].append(decode(shift(block[j:],-2)))
            for ix,args in groups:
                for seq in (ix,args):
                    assert all(y <= x for x,y in zip(seq,seq[1:]))
                for c in args:
                    if not c[0]:
                        continue
                    pre = c[1][:len(base)]
                    assert pre < base or (pre == base and
                        (len(c[1]) == len(base) or c[1][len(base)][0] <= ix)), (w,base,c,ix)
                base += ((ix,tuple(args)),)
        assert not b[0] or b[1] <= base
        assert not rest[0] or rest[1:3] < (base,b)
        return (1,base,b,m,rest)

    @lru_cache(None)
    def encode(term):
        if not term[0]:
            return term[1]
        _, base, b, m, rest = term
        E = P
        for ix,args in base:
            R = (t,) + sum(((u,) + shift(encode(B),3) for B in ix), ())
            E += sum((R + shift(encode(C),2) for C in args), ())
        return (E + shift(encode(b),1))*m + encode(rest)

    rng = Random(904+h)
    visited, edges = set(), 0
    def check(w):
        assert encode(decode(w)) == w
        visited.add(w)

    def move(w,q):
        nonlocal edges
        child = step(w,q)
        if len(child) > 110:
            child = step(w,0)
        check(child)
        if w != top:
            assert decode(child) < decode(w)
            edges += 1
        return child

    check(P + (t,u,t))
    assert len(decode(P + (t,u,t))[1]) == 2
    for _ in range(350):
        w = top
        for j in range(65):
            if not w:
                break
            w = move(w,rng.randrange(4))
    # Deliberate index changes, lowering and repetition at the three shifts.
    for s in ([1,0,0], [2,0,0,0,1,2,0,0], [0,2,0,0,2], [0,0,3,0,0,1]):
        w = top
        for q in s:
            if w:
                w = move(w,q)
    print("height",h,"distinct round trips",len(visited),"strict edge checks",edges)

if __name__ == "__main__":
    test(((0,0),))
    test(((0,0,0),(1,1,1)))
