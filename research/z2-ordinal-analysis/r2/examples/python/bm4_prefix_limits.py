"""Decide whether every finite prefix of an affine column stream is generated.

The input has a finite initial word and then blocks B+iD for i=0,1,...
Columns have a common finite padded height. A positive answer includes
a generating digit history for the unique supremum. A negative answer
includes the first prefix that fails the native bounded recognition test.
"""
from dataclasses import dataclass
from itertools import combinations, count
from math import lcm

from bm4_native_hardy_check import recognize, seed, step


@dataclass(frozen=True)
class Stream:
    initial: tuple
    block: tuple
    increment: tuple

    def __post_init__(self):
        if not self.block or len(self.block) != len(self.increment):
            raise ValueError("Expected a nonempty block and an increment of equal width")
        height = len(self.block[0])
        for column in self.initial + self.block + self.increment:
            if len(column) != height or any(type(x) is not int or x < 0 for x in column):
                raise ValueError("Expected rectangular columns of natural numbers")

    def column(self, position):
        if position < len(self.initial):
            return self.initial[position]
        copy, offset = divmod(position - len(self.initial), len(self.block))
        return tuple(x + copy * d for x, d in zip(self.block[offset], self.increment[offset]))

    def padded(self):
        def pad(word):
            return tuple(column + (0,) for column in word)
        return Stream(pad(self.initial), pad(self.block), pad(self.increment))

    def agrees(self, other):
        if len(self.block[0]) != len(other.block[0]):
            return False
        period = lcm(len(self.block), len(other.block))
        stop = max(len(self.initial), len(other.initial)) + 2 * period
        return all(self.column(i) == other.column(i) for i in range(stop))


def expansion_stream(matrix):
    """Read the finite prefix, next block, and difference from raw children."""
    prefix = step(matrix, 0)
    first = step(matrix, 1)
    if first == prefix:
        return None
    second = step(matrix, 2)
    block = first[len(prefix):]
    following = second[len(first):]
    assert first[:len(prefix)] == prefix and second[:len(first)] == first
    assert len(following) == len(block)
    increment = tuple(tuple(b - a for a, b in zip(c, d))
                      for c, d in zip(block, following))
    return Stream(prefix, block, increment)


def columns_with_sum(height, total):
    end = total + height - 1
    for separators in combinations(range(end), height - 1):
        bounds = (-1,) + separators + (end,)
        yield tuple(b - a - 1 for a, b in zip(bounds, bounds[1:]))


@dataclass(frozen=True)
class Limit:
    matrix: tuple
    seed_height: int
    digits: tuple


@dataclass(frozen=True)
class Rejected:
    prefix: tuple


def decide(stream):
    """Search for a failing prefix and for a generated pivot, fairly."""
    height = len(stream.block[0])
    padded = stream.padded()
    prefix = ()
    for stage in count(1):
        prefix += (stream.column(stage - 1),)
        if recognize(prefix) is None:
            return Rejected(prefix)

        # The zero child of the supremum must itself be a literal prefix.
        # Its final column needs at most one row above the input height.
        for width in range(1, stage + 1):
            before_last = tuple(padded.column(i) for i in range(width))
            for last in columns_with_sum(height + 1, stage - width):
                candidate = before_last + (last,)
                children = expansion_stream(candidate)
                if children is None or not padded.agrees(children):
                    continue
                digits = recognize(candidate)
                if digits is not None:
                    return Limit(candidate, height + 2, digits)


def check():
    tested = 0
    zero = (0, 0)
    t = (1, 1)
    for parent in (seed(1), seed(2), seed(3), (zero, t, (2, 0)),
                   (zero, t, (2, 1))):
        stream = expansion_stream(parent)
        assert stream is not None and recognize(parent) is not None
        for q in range(7):
            child = step(parent, q)
            assert child == tuple(stream.column(i) for i in range(len(child)))
        result = decide(stream)
        assert isinstance(result, Limit)
        assert result.matrix == tuple(c + (0,) for c in parent)
        replay = seed(result.seed_height)
        for digit in result.digits:
            replay = step(replay, digit)
        assert replay == tuple(c + (0,) for c in result.matrix)
        tested += 1

    periodic = Stream((zero,), (t,), (zero,))
    assert decide(periodic).matrix == ((0, 0, 0), (1, 1, 0), (2, 0, 0))
    assert periodic.agrees(Stream((zero, t), (t, t), (zero, zero)))
    arithmetic = Stream((), ((0,),), ((1,),))
    assert arithmetic.agrees(Stream(((0,),), ((1,), (2,)), ((2,), (2,))))
    assert not arithmetic.agrees(Stream((), ((0,),), ((2,),)))
    # The next height can genuinely be needed, even for zero-height columns.
    assert decide(Stream((), ((),), ((),))).matrix == seed(1)
    for invalid, width in [(Stream((), ((1,),), ((0,),)), 1),
                           (Stream((zero,), ((3, 0),), (zero,)), 2)]:
        result = decide(invalid)
        assert isinstance(result, Rejected) and len(result.prefix) == width
    print(f"{tested} pivot recoveries with seed histories; "
          "period, slope, zero-height and first-failure checks passed")


if __name__ == "__main__":
    check()
