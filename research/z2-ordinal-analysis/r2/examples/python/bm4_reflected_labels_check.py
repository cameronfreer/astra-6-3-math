"""Finite matrix checks only. The stage-reflection argument is not simulated."""
from bm4_guarded_towers_check import change, delta
from bm4_native_hardy_check import seed, shift, step
from random import Random

def move(u,w,path,anchor=False):
    u=dict(u)
    for x,m in path:
        assert x not in u
        s=sum(k for j,k in u.items() if j<x)
        if anchor and s==sum(u.values()):
            w=delta(w,m)
        else:
            for t in range(s,s+m):
                w=change(w,t)
        u[x]=m
    return w

def blocks(xs):
    return tuple(c for k,x in enumerate(xs) for c in shift(x,k))

def main():
    r=Random(94366)
    def relative(a,z):
        return ((0,a,z),)+tuple((r.randrange(1,7),r.randrange(14),r.randrange(4))
                               for _ in range(r.randrange(4)))
    count=tied=paths=0
    for _ in range(1200):
        u={j:r.randrange(1,4) for j in range(4) if r.randrange(2)}
        a=sum(u.values())
        R=relative(a+1,1)
        A=relative(a,0)
        path=[(j,r.randrange(1,4)) for j in range(7) if j not in u and r.randrange(2)]
        mixed=list(path)
        r.shuffle(mixed)
        assert move(u,R,mixed)==move(u,R,path)
        assert move(u,A+shift(R,1),mixed,True)==move(u,A,mixed,True)+shift(move(u,R,mixed),1)
        paths+=1
        m=r.randrange(1,7)
        xs=[]
        for i in range(m):
            xs.append(relative(a+i,int(i>0)))
            for _ in range(r.randrange(3)):
                xs.append(relative(a+i+r.randrange(1,5),r.randrange(3)))
        Q=blocks(xs)
        d=len(xs)
        tied+=any(c[1]==a for c in Q[1:])
        suffix=Q+((d,a+m,1),)
        prefix=tuple((j,j,0) for j in range(a))
        Y=Q
        for q in range(4):
            assert Y==tuple(c for j in range(q+1) for c in shift(delta(Q,j*m),d*j))
            t=r.randrange(a) if a else None
            f=(lambda w:change(w,t)) if a else (lambda w:w)
            p=prefix+(((a,a,0),) if a else ())
            assert step(p+shift(f(suffix),len(p)),q)==p+shift(f(Y),len(p)),(a,m,q,xs)
            count+=1
            Y=Q+shift(delta(Y,m),d)
    print('weighted paths',paths,'interleaved copy tests',count,'inputs with ties',tied)
    for q in range(25):
        for z in (0,2):
            w=seed(3)+((2,2,z),)
            assert step(w,q)==((0,0,0),)+tuple((j,j if z else 1,1) for j in range(1,q+2))
        assert step(seed(3)+((2,2,1),),q)==tuple((j,j,j%2) for j in range(2*q+2))
    print('L, M and D expansions verified through digit 24')
if __name__=='__main__':
    main()
