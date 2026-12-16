"""Test the manuscript's copy formulas directly against the native step function."""
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "output"))
from bm4_guarded_towers_check import change, delta
from bm4_native_hardy_check import shift, step


def ancestors(word, i, row):
    candidates = list(range(i - 1, -1, -1)) if row == 0 else ancestors(word, i, row - 1)
    chain = []
    height = word[i][row]
    for j in candidates:
        if word[j][row] < height:
            chain.append(j)
            height = word[j][row]
    return chain


def check():
    a = 1
    head_choices = tuple(product(range(5), range(2)))
    # A tie, a drop, a fresh branch, and third entries on both sides of the heads.
    tails = ((), ((1,1,1), (3,0,2)), ((2,4,0), (1,2,1)))
    prefix = ((0,0,0), (3,5,4), (1,0,1))
    count = [0, 0, 0]
    for k in range(4):
        for heads in product(head_choices, repeat=k):
            for tail_case in range(3):
                blocks = [((0,h,b),) + tails[(d + tail_case) % 3]
                          for d,(h,b) in enumerate(((a,0),) + heads)]
                width = len(blocks)
                Q = sum((shift(block, d) for d,block in enumerate(blocks)), ())
                for s in (1,2,3):
                    for third,r in ((0,1), (1,2)):
                        raw = Q + ((width, a+s, third),)
                        chain = ancestors(raw, len(raw)-1, r)
                        if not chain or chain[0] != 0:
                            continue
                        assert all(level > a for level,_ in heads)
                        def outside(R):
                            return prefix + shift(change(R, 0), 1)
                        Y = Q
                        for q in range(4):
                            assert step(outside(raw), q) == outside(Y), (heads, s, third, q)
                            Y = Q + shift(delta(Y,s) if r == 2 else Y, width)
                            count[r] += 1
    print(f"{count[1]} row-one children; {count[2]} row-two children")


if __name__ == "__main__":
    check()
