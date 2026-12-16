"""Bounded checks for the native BM4 Cantor and Hardy paper.
All columns are padded during a run. No proof or arithmetic coding input.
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


def seed(h):
    return ((0,)*h, (1,)*h)

def factors(w):
    z = [i for i,c in enumerate(w) if not c[0]]
    assert not w or z[0] == 0
    return [w[i:j] for i,j in zip(z,z[1:]+[len(w)])]

def base(f):
    one = (1,) + (0,)*(len(f[0])-1)
    i = f.index(one) if one in f else len(f)
    return f[:i], shift(f[i:],-1)

def exponent(f):
    e,b = base(f)
    if len(e)==1 or (b and factors(b)[0] > e):
        return b
    return e+b

def power(w,h):
    if not w:
        return ((0,)*h,)
    first = factors(w)[0]
    e,_ = base(first)
    tail = w[len(e):] if len(e)>1 and first==e else w
    return e + shift(tail,1)

def norm(w):
    h = max((i+1 for col in w for i,x in enumerate(col) if x),default=0)
    m = max((max(col,default=0) for col in w),default=0)
    return len(w)+h+m+1

def fs(w,u):
    if not w or not w[-1][0]:
        return w[:-1]
    if u:
        return step(w,u-1)
    return w[:-len(factors(w)[-1])]

def recognize(w):
    h = len(w[0]) if w else 0
    v = tuple(c+(0,) for c in w)
    if not v:
        return ()
    a = seed(h+1)
    path = []
    width = len(v)
    for _ in range(2+width*(width+1)**(h+1)):
        if a[:width] == v:
            path.extend([0]*(len(a)-width))
            return tuple(path)
        if a < v:
            return None
        i = next(i for i,(p,q) in enumerate(zip(a,v)) if p!=q)
        assert a[i]>v[i]
        path.extend([0]*(len(a)-i-1))
        a = step(a[:i+1],width+1)
        path.append(width+1)
    raise AssertionError((a,v))

def replay(w):
    p = recognize(w)
    assert p is not None, w
    a = seed(len(w[0])+1 if w else 1)
    if not w:
        return
    for i in p:
        a = step(a,i)
    assert a == tuple(c+(0,) for c in w)

def clock(w,n,hardy):
    x=n
    for i in range(1200):
        if not w:
            return x if hardy else i
        if len(w)>130:
            return None
        if hardy:
            terminal = not w[-1][0]
            w=fs(w,x)
            x+=terminal
        else:
            w=step(w,x)
            x+=1
    return None

def main():
    from itertools import product
    rng = Random(40797)
    seen=set()
    for h in range(1,6):
        todo=[seed(h)]
        for _ in range(8):
            nxt=[]
            for w in todo:
                if w in seen:
                    continue
                seen.add(w)
                if w:
                    for n in range(4):
                        v=step(w,n)
                        if len(v)<=12:
                            nxt.append(v)
            rng.shuffle(nxt)
            todo=nxt[:260]
    print('distinct generated words',len(seen))
    count=0
    hist=0
    for w in sorted(seen):
        if not w:
            continue
        replay(w)
        h=len(w[0])
        fs0=factors(w)
        assert all(a>=b for a,b in zip(fs0,fs0[1:]))
        for f in fs0:
            e,b=base(f)
            if b and b>=e:
                assert b[:len(e)]==e
            exp=exponent(f)
            assert power(exp,h)==f,(f,exp)
            assert norm(exp)<=norm(w)
            assert norm(f)<=2*norm(exp)+2
            replay(exp)
            count+=1
        for n in range(4):
            assert w>fs(w,n)
            if w[-1][0]:
                assert fs(w,n)<fs(w,n+1)
            assert fs(w,n)==w[:-len(fs0[-1])] + fs(fs0[-1],n)
        test = w
        for _ in range(7):
            if not test:
                break
            test=step(test,rng.randrange(3))
            if len(test)>75:
                break
            assert test<=fs(w,norm(test))
            for n in range(1,4):
                if fs(w,n)<test:
                    assert fs(w,n)<=fs(test,1)
            hist+=1
    print('factor and exponent checks',count,'descendant checks',hist)
    # Independent bounded closure. A path to width w from a smaller
    # seed needs no digit > w+1, by the prefix bound and truncations.
    for h,width,maximum in [(1,5,3),(2,4,2)]:
        init=seed(h+1)
        nodes={init}
        todo=[init]
        while todo:
            a=todo.pop()
            if not a:
                continue
            for i in range(width+2):
                b=step(a,i)[:width]
                if b not in nodes:
                    nodes.add(b)
                    todo.append(b)
        candidates=0
        accepted=0
        for l in range(1,width+1):
            for tail in product(list(product(range(maximum+1),repeat=h)),repeat=l-1):
                w=((0,)*h,)+tail
                yes=recognize(w) is not None
                assert yes==(tuple(c+(0,) for c in w) in nodes),w
                accepted+=yes
                candidates+=1
        print('small closure',h,width,len(nodes),'candidates',candidates,'accepted',accepted)
    checks=0
    for w in sorted(seen,key=lambda a:(len(a),a)):
        if not w or len(w)>4:
            continue
        for n in range(3):
            a,b,c=clock(w,n,False),clock(w,n+2,True),clock(w,n+1,False)
            if None not in (a,b,c):
                assert a<=b-n-2<=c
                checks+=1
    print('terminating Hardy comparisons',checks)

if __name__=='__main__':
    main()
