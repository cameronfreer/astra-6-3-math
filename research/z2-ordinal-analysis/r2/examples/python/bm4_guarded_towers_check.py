"""Guarded moves and copy identities. Run next to bm4_native_hardy_check.py."""
from bm4_native_hardy_check import step, shift, seed
from random import Random

def change(P,t,anchor=False):
    good=[]
    for j,(x,y,z) in enumerate(P):
        if not j:
            good.append(anchor or y>t)
        else:
            parent=next(i for i in range(j-1,-1,-1) if P[i][0]<x)
            good.append(y>t and good[parent])
    return tuple((x,y+int(b),z) for (x,y,z),b in zip(P,good))

def delta(P,i):
    for _ in range(i):
        P=change(P,P[0][1],True)
    return P

def move(u,P,path,anchor=False):
    u=list(u)
    for h in path:
        t=sum(u[:h+1])
        P=change(P,t,anchor and h==len(u)-1)
        u[h]+=1
    return tuple(u),P

def main():
    r=Random(5139)
    def block(a,c=0):
        return ((0,a,c),)+tuple((r.randrange(1,6),r.randrange(9),r.randrange(3))
                              for _ in range(r.randrange(7)))
    count=0
    for _ in range(2500):
        u=(r.randrange(3),)+tuple(r.randrange(1,4) for _ in range(r.randrange(3)))
        a=sum(u)
        path=[r.randrange(len(u)) for _ in range(r.randrange(6))]
        P=block(0)
        X=block(a)
        R=block(a+1,1)
        t=r.randrange(7)
        s=t+r.randrange(5)
        assert change(change(R,s),t)==change(change(R,t),s+1)
        v,X1=move(u,X,path,True)
        _,R1=move(u,R,path)
        assert move(u,X+shift(R,1),path,True)[1]==X1+shift(R1,1)
        assert move(u,delta(P,a),path,True)[1]==delta(P,sum(v))
        i=r.randrange(1,4)
        j=r.randrange(5)
        Z=block(a+i+1,1)
        seq=path+[len(u)]*j
        mixed=seq[:]
        r.shuffle(mixed)
        assert move(u+(i,),Z,seq)==move(u+(i,),Z,mixed)
        if a:
            t=r.randrange(a)
            assert change(delta(X,j),t)==delta(change(X,t),j)
        Q=delta(P,a)+((1,a+1,1),)
        prefix=tuple((k,k,0) for k in range(a))
        for q in (0,1,2,4):
            A=Q+((2,a+1,1),)
            expected=tuple(c for k in range(q+1) for c in shift(delta(Q,k),2*k))
            assert step(prefix+shift(A,a),q)==prefix+shift(expected,a)
            assert move(u,expected,path,True)[1]==tuple(
                c for k in range(q+1) for c in shift(delta(P+((1,1,1),),sum(v)+k),2*k))
            count+=1
    print('address, threshold, and restriction cases',2500)
    print('double-offset expansions and transports',count)
    C=seed(3)+((2,1,1),)
    E=C+((2,1,0),)
    p=step(seed(4),2)
    for q,w in [(1,3),(1,3),(2,4),(1,4),(1,4),(1,4),(1,4)]:
        p=step(p,q)[:w]
    assert p==tuple(c+(0,) for c in E)
    parent=step(E,1)[:4]
    for q in range(16):
        assert step(parent,q)==C[:1]+C[1:]*(q+1)
        assert step(E,q)==tuple(c for k in range(q+1) for c in shift(C,2*k))
    print('generated endpoint, repeated blocks and final digits 0 through 15')

if __name__=='__main__':
    main()
