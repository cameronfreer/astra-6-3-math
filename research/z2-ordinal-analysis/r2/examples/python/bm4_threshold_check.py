"""Finite tests of the two threshold families. Run beside bm4_native_hardy_check.py."""
from bm4_native_hardy_check import seed, step, recognize
from random import Random
from functools import lru_cache
from itertools import groupby

step=lru_cache(50)(step)

def replay(w):
    path=recognize(w)
    assert path is not None
    a=seed(len(w[0])+1)
    for q,group in groupby(path):
        if q==0:
            n=sum(1 for _ in group)
            assert n<=len(a)
            a=a[:len(a)-n]
        else:
            for _ in group:
                a=step(a,q)
    assert a==tuple(c+(0,) for c in w)

def col(i, j, h):
    return (i,j)+(0,)*(h-2)

def L(m,d,h):
    return tuple(col(i,1+(i-1)%m,h) for i in range(1,d+1))

def J(m,h):
    return L(m,m,h)+(col(m+1,2,h),)

def floor(w,v):
    for i in range(1,len(w)):
        if w[i:i+len(v)] < v:
            return w[:i]
    return w

def main():
    rng=Random(4320)
    words=set()
    for h in range(2,6):
        tasks=[seed(h)]
        for depth in range(9):
            new=[]
            for w in tasks:
                if w in words or not w:
                    continue
                words.add(w)
                for q in range(5):
                    t=step(w,q)
                    if len(t)<=17:
                        new.append(t)
            rng.shuffle(new)
            tasks=new[:175]
        for p in [seed(h)[:1]]+([seed(h)] if h>=3 else []):
            for m in (1,2):
                for d in range(1,13):
                    w=p+L(m,d,h)
                    assert recognize(w) is not None
                    words.add(w)
                for a in range(1,4):
                    w=p+J(m,h)*a
                    assert recognize(w) is not None
                    words.add(w)
                if m==2:
                    for a in (1,2,3):
                        w=p+(J(2,h)+(col(2,1,h),))*a
                        assert recognize(w) is not None
                        words.add(w)
    print('generated test inputs',len(words))
    floors=children=appends=limits=0
    for w in sorted(words,key=lambda w:(len(w),w)):
        h=len(w[0])
        for x,y in zip(w,w[1:]):
            assert y[0]<=x[0]+1
            if y[0]==x[0]+1:
                assert y[1]<=x[1]+1
        for m in (1,2):
            j=J(m,h)
            assert floor(w,j)==floor(w,L(m,len(w)+1,h)),w
            for v in [j]+([j+(col(2,1,h),)] if m==2 else [])+[L(m,d,h) for d in (1,2,3,4,5,8)]:
                p=floor(w,v)
                assert floor(p,v)==p and p<=w<p+v,(w,v,p)
                floors+=1
                if w!=p:
                    continue
                if v==j:
                    for q in (0,1,2,5):
                        assert step(p+v,q)==p+L(m,m*(q+1),h)
                        limits+=1
                if (len(w)<=3 and len(v)<=4) or rng.randrange(350)==0:
                    replay(w+v)
                    appends+=1
                if len(w)==1:
                    continue
                if w[-len(v):]==v:
                    assert floor(w[:-len(v)],v)==w[:-len(v)]
                    continue
                for q in (len(v)+1,len(v)+3):
                    b=step(w,q)
                    assert floor(b,v)==b,(w,v,b)
                    children+=1
    print('floor checks',floors,'cofinal-child checks',children)
    print('appended paths replayed',appends,'limit identities',limits)

if __name__=='__main__':
    main()
