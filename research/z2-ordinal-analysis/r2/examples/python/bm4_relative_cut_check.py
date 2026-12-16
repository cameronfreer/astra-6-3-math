"""Finite falsification tests for diagonal grafts and the two-column cuts.

Run with Python 3 in this directory. All arrays in a comparison are padded.
No formula or proof numbering is an input to any of the matrix operations.
"""
from collections import Counter
from random import Random
from functools import lru_cache
from bm4_native_hardy_check import seed, step, recognize
from check_graph_native_pivot_compiler import mask, graph_move

expand = lru_cache(maxsize=4096)(step)

def column(a, h, height):
    return (a,) * h + (0,) * (height-h)

def tail(h, n, height):
    return tuple(column(i, h, height) for i in range(1, n+1))

def jump(h, height):
    assert 0 < h < height
    return (column(1, h, height), (2,)*h + (1,) + (0,)*(height-h-1))

def floor(w, h):
    if not w:
        return ()
    j = jump(h, len(w[0]))
    for i in range(1, len(w)):
        if w[i:i+2] < j:
            return w[:i]
    return w

def succeeding(p, h):
    height = len(p[0])
    if len(p) == 1:
        return p+(column(1,h+1,height),)
    return p+jump(h,height)

def fast_generated(w):
    # Replay the literal recognizer output, with consecutive erasures grouped.
    ds = recognize(w)
    assert ds is not None, w
    a = seed(len(w[0])+1)
    pending = 0
    for d in ds:
        if d == 0:
            pending += 1
        else:
            assert pending < len(a)
            a = expand(a[:len(a)-pending], d)
            pending = 0
    assert pending <= len(a)
    assert a[:len(a)-pending] == tuple(c+(0,) for c in w)

def check_cut(w, h, c, successors):
    height = len(w[0])
    p = floor(w,h)
    q = succeeding(p,h)
    assert p <= w < q and floor(p,h)==p and floor(q,h)==q
    c["floors"] += 1
    for i in range(1,len(w)+1):
        if floor(w[:i],h) == w[:i]:
            assert w[:i] <= p
    if p not in successors[h] and len(successors[h]) < 64:
        successors[h].add(p)
        fast_generated(q)
        c["successors replayed"] += 1
        for d in range(5):
            n = d if len(p)==1 else d+1
            assert expand(q,d) == p+tail(h,n,height)
            c["successor digits"] += 1
    if p==w and len(w)>1:
        if len(w)==2 and w[1]==column(1,h+1,height):
            assert q != w
            c["initial exceptions"] += 1
        elif w[-2:] == jump(h,height):
            assert floor(w[:-2],h) == w[:-2]
            c["ordinary successors"] += 1
        else:
            for d in (1,2,3,5):
                x = expand(w,d)
                assert floor(x,h)==x, (w,h,d,x,floor(x,h))
                c["limit digits"] += 1

def check_mask(p,b,h,c):
    height=len(p[0])
    assert all(x[0]>0 for x in p[1:])
    assert len(b)==1 or b[1][0]<=1
    w = p+b[1:]
    a = p+tail(h,len(b)-1,height)
    mg = mask(w,height)
    ma = mask(a,height)
    assert all(g<=u for g,u in zip(mg,ma)), (p,b,h)
    c["graft dominations"] += 1
    if len(w)>15:
        return
    for r,rel in enumerate(mg):
        for i,j in rel:
            if j != len(w)-1:
                continue
            for d in (0,1,2):
                g1 = graph_move(mg,len(w),(i,r,d))
                g2 = graph_move(ma,len(w),(i,r,d))
                assert all(u<=v for u,v in zip(g1,g2))
                c["copied submasks"] += 1

def main():
    rng=Random(908554)
    c=Counter()
    for height in range(2,8):
        successors = {h:set() for h in range(1,height)}
        seen=set()
        tasks=[(seed(j)[0]+(0,)*(height-j), column(1,j,height))
               for j in range(1,height+1)]
        for h in range(1,height):
            p=(column(0,h,height),)
            for _ in range(4):
                p=succeeding(p,h)
                fast_generated(p)
                tasks.append(p)
                c["iterated successors"]+=1
        for _ in range(12):
            more=set()
            for w in tasks:
                if not w or w in seen:
                    continue
                seen.add(w)
                for h in range(1,height):
                    check_cut(w,h,c,successors)
                for d in (0,1,2,3,5):
                    x=expand(w,d)
                    if 0<len(x)<=19 and x not in seen:
                        more.add(x)
            tasks=sorted(more)
            rng.shuffle(tasks)
            tasks=tasks[:205]
        c["generated inputs"]+=len(seen)
        for _ in range(420):
            h=rng.randrange(1,height+1)
            z=(0,)*height
            p=(z,)+tuple((rng.randrange(1,5),)+tuple(rng.randrange(4) for _ in range(height-1))
                         for _ in range(rng.randrange(7)))
            b=[z]
            for i in range(rng.randrange(8)):
                x=rng.randrange(2 if not i else 6)
                b.append((x,)+tuple(rng.randrange(5) for _ in range(h-1))+(0,)*(height-h)
                         if x else z)
            check_mask(p,tuple(b),h,c)
    for k,v in sorted(c.items()):
        print(k,v)
    print('finite tests passed')

if __name__=='__main__':
    main()
