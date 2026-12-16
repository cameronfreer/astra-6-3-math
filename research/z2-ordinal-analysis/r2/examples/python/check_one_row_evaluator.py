"""Check a primitive-recursion evaluator against raw padded BM4 expansion.

Rec(base, step) takes (parameters..., n). The step takes
(parameters..., j, previous_value). Pending frames execute last-in, first-out.
Run this file directly from any working directory.
"""
from collections import Counter
from dataclasses import dataclass
from functools import cache
from itertools import product

from bm4_native_hardy_check import seed, step


@dataclass(frozen=True)
class Zero:
    inputs: int


@dataclass(frozen=True)
class Succ:
    pass


@dataclass(frozen=True)
class Proj:
    inputs: int
    index: int


@dataclass(frozen=True)
class Comp:
    inputs: int
    outer: object
    inner: tuple


@dataclass(frozen=True)
class Rec:
    base: object
    successor: object


@cache
def signature(code):
    """Return the input arity and the minimum frame budget."""
    match code:
        case Zero(inputs):
            assert inputs >= 0
            return inputs, 0
        case Succ():
            return 1, 0
        case Proj(inputs, index):
            assert 0 <= index < inputs
            return inputs, 0
        case Comp(inputs, outer, inner):
            n, outer_depth = signature(outer)
            assert inputs >= 0 and n == len(inner)
            inner_types = [signature(f) for f in inner]
            assert all(m == inputs for m, _ in inner_types)
            return inputs, 1 + max([outer_depth + 1] + [d for _, d in inner_types])
        case Rec(base, successor):
            n, base_depth = signature(base)
            m, step_depth = signature(successor)
            assert m == n + 2
            return n + 1, 1 + max(base_depth, step_depth + 1)
    raise ValueError(code)


@dataclass(frozen=True)
class Call:
    code: object
    args: tuple


@dataclass(frozen=True)
class Apply:
    code: object


@dataclass(frozen=True)
class Iterate:
    code: object
    params: tuple
    index: int


def cost(frame):
    return signature(frame.code)[1] + int(isinstance(frame, (Apply, Iterate)))


def advance(frame, values):
    """Consume one frame. Children are listed in execution order."""
    match frame:
        case Apply(code):
            n, _ = signature(code)
            assert len(values) >= n
            args = ()
            if n:
                args = tuple(values[-n:])
                del values[-n:]
            return [Call(code, args)]
        case Iterate(code, params, index):
            return [Call(code, (*params, index, values.pop()))]
        case Call(code, args):
            assert signature(code)[0] == len(args)
            match code:
                case Zero():
                    values.append(0)
                case Succ():
                    values.append(args[0] + 1)
                case Proj(_, index):
                    values.append(args[index])
                case Comp(_, outer, inner):
                    return [Call(f, args) for f in inner] + [Apply(outer)]
                case Rec(base, successor):
                    params, n = args[:-1], args[-1]
                    return [Call(base, params)] + [Iterate(successor, params, j) for j in range(n)]
            return []
    raise ValueError(frame)


def word(pending):
    columns = []
    for depth, _ in pending:
        columns.append((0, 0))
        columns.extend([(1, 0)] * depth)
    return tuple(columns)


def changed(matrix, digit):
    after = step(matrix, digit)
    assert after < matrix, (matrix, digit, after)
    return after


def evaluate(code, args, slack, counts):
    assert all(type(x) is int and x >= 0 for x in args)
    arity, depth = signature(code)
    assert len(args) == arity and slack >= 0
    height = depth + slack
    pending = [(height, Call(code, args))]
    values = []
    matrix = seed(2)
    initial_digits = (2, height - 1) if height else (0,)
    for digit in initial_digits:
        matrix = changed(matrix, digit)
    assert matrix == word(pending)

    while pending:
        k, frame = pending.pop()
        assert cost(frame) <= k
        children = advance(frame, values)
        if children:
            assert k > 0 and all(cost(f) < k for f in children)
            pending.extend((k - 1, f) for f in reversed(children))
            digits = (len(children) - 1,)
        else:
            digits = (0,) * (k + 1)
        for digit in digits:
            matrix = changed(matrix, digit)
        assert matrix == word(pending), (k, frame, digits)
        counts["frames"] += 1
        counts["expansions"] += len(digits)

    assert matrix == () and len(values) == 1
    return values[0]


def main():
    identity = Proj(1, 0)
    add = Rec(identity, Comp(3, Succ(), (Proj(3, 2),)))
    multiply = Rec(Zero(1), Comp(3, add, (Proj(3, 2), Proj(3, 0))))
    duplicate = Comp(1, add, (identity, identity))
    index = Rec(Zero(1), Proj(3, 1))
    nullary = Comp(1, Zero(0), ())
    preserve_sibling = Comp(1, Proj(2, 0), (identity, nullary))
    cases = [(Zero(0), (), 0)]
    for n in range(6):
        cases.extend([(identity, (n,), n), (Succ(), (n,), n + 1),
                      (duplicate, (n,), n + n), (preserve_sibling, (n,), n)])
    for x, n in product(range(4), repeat=2):
        cases.extend([(add, (x, n), x + n), (multiply, (x, n), x * n),
                      (index, (x, n), max(n - 1, 0))])
    counts = Counter()
    for code, args, expected in cases:
        for slack in (0, 2):
            actual = evaluate(code, args, slack, counts)
            assert actual == expected, (code, args, actual, expected)
            counts["runs"] += 1
    print(f"{counts['runs']} complete runs, {counts['frames']} evaluator frames, "
          f"{counts['expansions']} changed BM4 expansions after initialization")


if __name__ == "__main__":
    main()
