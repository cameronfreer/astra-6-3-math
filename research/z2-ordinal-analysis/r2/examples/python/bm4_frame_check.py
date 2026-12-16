"""Adversarial finite checks for the paper on projective comprehension.

The independent comparison is on the complete edge matrices, including
all crossing and side-branch edges. The generated test objects may fail
the ancestry conditions of ordinary matrices. No termination, family
existence or logical reflection argument is inferred from finite tests.
"""
from dataclasses import dataclass
from random import Random
import argparse
import json


@dataclass(frozen=True)
class Term:
    # Matrix indexed [target][source]. Entries are subsets of colours.
    edge: tuple
    inc: tuple   # row = place; column = target

    @property
    def arity(self):
        return len(self.inc)

    def graft(self, y):
        r, d = self.arity, y.arity
        assert d <= r + 1
        root = y.inc[-1] if d == r + 1 else (0,) * len(y.edge)
        skip = (0,) * (len(self.edge) - 1)
        z = tuple((1 | root[i],) + skip + v for i, v in enumerate(y.edge))
        more = (0,) * len(y.edge)
        return Term(self.edge + z, tuple(u + (y.inc[j] if j < d else more)
                                        for j, u in enumerate(self.inc)))

    def insert(self, p, mask):
        assert 0 <= p <= self.arity and mask & 2 and not mask & 1
        old = (self.inc[p] if p < self.arity else
               tuple(v[0] if v else -1 for v in self.edge))
        row = tuple(k & mask for k in old)
        return Term(self.edge, self.inc[:p] + (row,) + self.inc[p:])

    def path(self, ops, inc=0):
        t = self
        for p, j in ops:
            t = t.insert(p + inc, j)
        return t


def evaluate(terms):
    z = terms[-1]
    for u in reversed(terms[:-1]):
        z = u.graft(z)
    return z


def insert_list(terms, p, j):
    out = list(terms)
    for k, t in enumerate(terms):
        if k > 0 and t.arity <= p:
            break
        out[k] = t.insert(p, j)
    return out


def move(edges, q):
    """Canonical last move, via old indices and copy numbers alone."""
    b = len(edges) - 1
    assert b >= 0
    level = max((m.bit_length() for m in edges[b]), default=0)
    if not level:
        return (None, None), edges[:-1]
    s = level - 1
    a = max(i for i, x in enumerate(edges[b]) if x & (1 << s))
    xs = [(0, i) for i in range(a)]
    xs += [(l, i) for l in range(q+1) for i in range(a, b)]
    out = []
    for i, (k, y) in enumerate(xs):
        row = []
        for l, x in xs[:i]:
            if l == k or x < a:
                row.append(edges[y][x])
            else:
                row.append(edges[b][x] & ((1 << s) - 1)
                           & (-1 if y == a else edges[y][a]))
        out.append(tuple(row))
    return (a, s), tuple(out)


class Trial:
    def __init__(self, seed):
        self.rng = Random(seed)
        self.report = dict(seed=seed, graft_propagations=0, swaps=0,
                           context_compositions=0, low_copies=0, high_copies=0,
                           nonadjacent_copies=0, interior_pivots=0, max_width=0,
                           test_siblings=0, test_suffixes=0, all_heights=[])
        self.heights = set()

    def mask(self):
        return self.rng.randrange(1 << self.h) & ~1 | 2

    def term(self, arity, size=None, rooted=True):
        size = self.rng.randrange(1, 5) if size is None else size
        def colors():
            return self.rng.randrange(1 << self.h)
        e = tuple(tuple(colors() | int(rooted and x == 0) for x in range(y))
                  for y in range(size))
        s = tuple(tuple((colors() & ~1) | (2 if y == 0 else 0)
                        for y in range(size)) for _ in range(arity))
        return Term(e, s)

    def ops(self, a, lo=0):
        return [(self.rng.randrange(lo, a+i+1), self.mask())
                for i in range(self.rng.randrange(6))]

    def prefix(self, a, last=None):
        d = a
        out = [self.term(d)]
        for _ in range(self.rng.randrange(5)):
            d = self.rng.randrange(a+1, d+2)
            out.append(self.term(d))
        if last is not None:
            while d+1 < last:
                d += 1
                out.append(self.term(d))
        return out

    def transport(self):
        r = self.rng.randrange(8)
        arities = [r]
        for _ in range(self.rng.randrange(2, 7)):
            arities.append(self.rng.randrange(arities[-1] + 2))
        ts = [self.term(a) for a in arities]
        t = evaluate(ts)
        for p in range(r+1):
            mask = self.mask()
            assert t.insert(p, mask) == evaluate(insert_list(ts, p, mask))
            self.report["graft_propagations"] += 1
            for i in range(p):
                j = self.mask()
                assert t.insert(p, mask).insert(i, j) == t.insert(i, j).insert(p+1, mask)
                self.report["swaps"] += 1

    def composition(self):
        a = self.rng.randrange(5)
        # Inner list has all arities strictly above the base.
        q = a + self.rng.randrange(1, 5)
        b = a + self.rng.randrange(1, 4)
        delta = self.ops(b, a+1)
        inner = self.prefix(q, b + len(delta))
        extra = self.ops(q, a+1)
        outer = self.prefix(a, q + len(extra))
        base = self.ops(a)
        # Separate the part of the outer extra operations reaching the hole.
        transformed = inner[:]
        slot = delta[:]
        for p, j in extra:
            last_ar = b + len(slot)
            if all(t.arity > p for t in transformed[1:]) and last_ar > p:
                slot.append((p, j))
            transformed = insert_list(transformed, p, j)
        for extra_base in ([], base):
            l = len(extra_base)
            z = self.term(b+l)   # fresh input, may lie outside transport image
            prefix = [x.path(extra_base) for x in inner]
            x = evaluate(prefix + [z.path(delta, l)])
            computed = evaluate([u.path(extra_base) for u in outer] + [x.path(extra, l)])
            predicted = evaluate([u.path(extra_base) for u in outer + transformed]
                                 + [z.path(slot, l)])
            assert computed == predicted
            self.report["context_compositions"] += 1

    def copy(self):
        r = self.rng.randrange(1, 7)
        s = self.rng.randrange(1, self.h)
        a = r-1 if s == 1 else self.rng.randrange(r)
        prefix = sum((self.prefix(i) for i in range(a)), [])
        final = sum((self.prefix(i) for i in range(a, r)), [])
        links = [(self.mask() & ((1 << (s+1 if i <= a else s))-1))
                 for i in range(r)]
        links[a] |= 1 << s
        b = Term(((),), tuple((l,) for l in links))
        src = evaluate(prefix + final + [b]).edge
        copies = self.rng.randrange(1, 5)
        pivot, expected = move(src, copies)
        assert pivot == (sum(len(t.edge) for t in prefix), s)
        if s == 1:
            got = evaluate(prefix + final * (copies + 1))
            self.report["low_copies"] += 1
        else:
            for _ in range(copies):
                prefix += final
                p = final[0].arity
                for i in range(a, r):
                    j = links[i] & ((1 << s) - 1)
                    final = [t.insert(p, j) for t in final]
                    p += 1
            got = evaluate(prefix + final)
            self.report["high_copies"] += 1
            if copies > 1:
                self.report["nonadjacent_copies"] += 1
            if 0 < a < r-1:
                self.report["interior_pivots"] += 1
        self.report["max_width"] = max(self.report["max_width"], len(expected))
        assert got.edge == expected and got.arity == 0

    def stability(self):
        a = self.rng.randrange(5)
        d = a + self.rng.randrange(5)
        y, z = self.term(d), self.term(a+1)
        l = self.term(0, rooted=False)
        dead = Term(l.edge[:-1] + ((0,) * (len(l.edge)-1),), ())
        # A random ground test on y, interleaving prepends and insertions.
        steps = []
        ar = d
        for _ in range(self.rng.randrange(1, 6)):
            if self.rng.randrange(2):
                steps.append((self.rng.randrange(ar+1), self.mask()))
                ar += 1
            else:
                ar = max(ar-1, 0) + self.rng.randrange(3)
                steps.append(self.term(ar))
        while ar:
            ar -= 1
            steps.append(self.term(ar))

        def test(x):
            for step in steps:
                if isinstance(step, Term):
                    x = step.graft(x)
                else:
                    x = x.insert(*step)
            assert x.arity == 0
            return x.edge

        q = self.rng.randrange(1, 5)
        (a0, s0), actual = move(test(y.graft(z.graft(dead))), q)
        assert s0 == 0 and a0 is not None
        copy = z.graft(Term(dead.edge[:-1], ()))
        yy = y
        for _ in range(q+1):
            yy = yy.graft(copy)
        assert test(yy) == actual
        self.report["test_siblings"] += 1
        if any(l.edge[-1]):
            _, out = move(l.edge, q)
            _, actual = move(test(y.graft(z.graft(l))), q)
            assert test(y.graft(z.graft(Term(out, ())))) == actual
            self.report["test_suffixes"] += 1

    def run(self, count):
        for _ in range(count):
            self.h = self.rng.randrange(2, 10)
            self.heights.add(self.h)
            self.transport()
            self.composition()
            self.copy()
            self.stability()
        self.report["all_heights"] = sorted(self.heights)
        self.report["rounds"] = count
        print(json.dumps(self.report, indent=2))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("The assertions are the tests. Use Python without -O.")
    parser = argparse.ArgumentParser()
    parser.add_argument("--seed", type=int, default=121204)
    parser.add_argument("--rounds", type=int, default=12000)
    args = parser.parse_args()
    Trial(args.seed).run(args.rounds)
