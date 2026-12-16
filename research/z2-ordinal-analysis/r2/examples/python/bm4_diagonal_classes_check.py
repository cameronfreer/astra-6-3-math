"""Direct tests of expansions in the diagonal-class argument, padded to three rows."""
from random import Random
from bm4_native_hardy_check import step,shift,seed
z=(0,0,0)
t=(1,1,1)
a=seed(3)+((2,0,0),)
b=seed(3)+((2,1,0),)

def guard(P):
    # Follow all row-zero parents. A tie at zero before the root blocks it.
    flags=[True]
    for i,(x,y,_) in enumerate(P[1:],1):
        j=next(j for j in range(i-1,-1,-1) if P[j][0]<x)
        flags.append(flags[j] and y>0)
    return flags

def lift(P,k):
    return tuple((x,y+(k if f else 0),v) for (x,y,v),f in zip(P,guard(P)))

def copies(P,k,q):
    return tuple(c for i in range(q+1) for c in shift(lift(P,k+i),i))

def context(k):
    # Additional heads and intervening tails force a nonempty outer test.
    return tuple(v for i in range(k) for v in [(i,i,0),(i+1,0,0)])

def main():
    p=step(seed(4),2)
    for third in [(2,2,2),(2,2,1),(2,2,0),(2,1,1),(2,1,0),(2,0,0)]:
        assert p[:3]==tuple(c+(0,) for c in seed(3)+(third,))
        p=step(p[:3],1)
    r=Random(63417)
    tests=blocked=stability=heads=0
    for _ in range(700):
        P=(z,)
        for j in range(r.randrange(1,11)):
            P+=((r.randrange(1,6),r.randrange(5),r.randrange(4)),)
        k=r.randrange(5)
        C=context(k)
        L=(z,)+P[1:r.randrange(1,len(P)+1)]
        R=((0,1,1),)+P[1:r.randrange(1,len(P)+1)]
        for q in range(5):
            assert step(C+shift(lift(P+(t,),k),k),q)==C+shift(copies(P,k,q),k)
            tests+=1
            blocked+=not all(guard(P))
            X=P+shift(R,1)+shift(L,2)
            assert lift(X,k)==lift(P+shift(R,1),k)+shift(L,2)
            assert step(C+shift(lift(X+((2,0,0),),k),k),q)==C+shift(
                lift(P+(shift(R,1)+shift(L,2))*(q+1),k),k)
            stability+=1
            d=r.randrange(1,6)
            Q=tuple(v for i in range(d) for v in
                    [(i,k if i==0 else k+r.randrange(1,6),0),(i+1,0,0)])
            assert step(C+shift(Q+((d,k+1,0),),k),q)==C+tuple(
                v for j in range(q+1) for v in shift(Q,k+j*d))
            heads+=1
    print('guarded copies',tests,'including blocked descendants',blocked)
    print('terminal-zero repetitions',stability,'head tests',heads)
    for q in range(16):
        assert step(a,q)==(z,)+(t,)*(q+1)
        assert step(b,q)==tuple(x for i in range(q+1) for x in shift(seed(3),2*i))
    print('A and B digits checked through 15')

if __name__=='__main__':
    main()
