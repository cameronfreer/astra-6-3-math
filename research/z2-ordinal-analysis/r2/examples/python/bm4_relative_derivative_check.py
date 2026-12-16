"""Try to falsify the two derivative rules, beyond the two-column test.
Reuse the native step and recognizer. Inputs here include much longer
runs of repetitions than the floor-only checks.
"""
from random import Random
from bm4_relative_cut_check import column, jump, expand, fast_generated
from bm4_native_hardy_check import shift

def der(h,j,H):
    assert 0<=j<=1 and 1<=h<H and (h>=2 or j==0)
    return jump(h,H)+((2,j)+(0,)*(H-2),)

def truncate(w,t):
    for i in range(1,len(w)):
        if w[i:i+len(t)]<t:
            return w[:i]
    return w

def main():
    rng=Random(96710)
    inputs=digits=successors=verified=0
    for H in range(2,7):
        for h in range(1,H):
            jh=jump(h,H)
            for j in range(1+int(h>=2)):
                t=der(h,j,H)
                start=((0,)*H, column(1,h+1,H))
                initial=[((0,)*H,column(1,r,H)) for r in range(1,H+1)]
                initial += [start+t*i for i in range(1,5)]
                for i in range(1,3):
                    fast_generated(start+t*i)
                    verified+=1
                seen=set()
                tasks=initial
                chosen=set()
                for _ in range(10):
                    more=set()
                    for w in tasks:
                        if not w or w in seen:
                            continue
                        seen.add(w)
                        inputs+=1
                        p=truncate(w,t)
                        assert p<=w and truncate(p,t)==p
                        assert w<(start if len(p)==1 else p+t), (w,p,t)
                        if len(p)>1 and p not in chosen:
                            chosen.add(p)
                            successors+=1
                            if len(p)<=7 and len(chosen)<=7:
                                fast_generated(p+t)
                                verified+=1
                            for d in [0,1,2,3]:
                                expected=(p+jh*(d+1) if j==0 else
                                          sum((shift(p+jh,2*i) for i in range(d+1)),()))
                                assert expand(p+t,d)==expected, (p,t,d)
                        if w==p and w!=start and len(w)>1 and w[-3:]!=t:
                            for d in (2,3,4):
                                x=expand(w,d)
                                assert truncate(x,t)==x,(h,j,w,d,x,truncate(x,t))
                                digits+=1
                        for d in (0,1,2,3):
                            y=expand(w,d)
                            if 0<len(y)<=25 and y not in seen:
                                more.add(y)
                    tasks=sorted(more)
                    rng.shuffle(tasks)
                    tasks=tasks[:105]
    print("derivative inputs",inputs)
    print("positive limit digits",digits)
    print("four child identities each at",successors,"successors")
    print("generation certificates replayed",verified)

if __name__=="__main__":
    main()
