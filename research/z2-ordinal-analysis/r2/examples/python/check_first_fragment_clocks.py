"""Finite replay checks for the fixed-level Arai-to-Bashicu schedule.

Terms are raw lists of principal terms (index, body). The fast fixed-digit
step computes one-hole contexts for uncountable domains. The second step
implements the defining recursion at arbitrary legal arguments directly.
"""

from functools import cache
from itertools import product

from bm4_native_hardy_check import seed, step


ZERO = ()
ONE = ((0, ZERO),)
EMPTY, SUCCESSOR, NATURAL = -3, -2, -1


def principal(index, body):
    return ((index, body),)


@cache
def domain(term):
    if not term:
        return EMPTY
    index, body = term[-1]
    if not body:
        return SUCCESSOR if index == 0 else index - 1
    inner = domain(body)
    if inner == SUCCESSOR or inner >= index:
        return NATURAL
    return inner


def numeral_value(term):
    assert all(node == ONE[0] for node in term)
    return len(term)


def apply_direct(term, argument):
    index, body = term[-1]
    prefix = term[:-1]
    if not body:
        return prefix + (argument if index else ZERO)
    inner = domain(body)
    if inner == SUCCESSOR:
        child = principal(index, apply_direct(body, ZERO))
        return prefix + child * (numeral_value(argument) + 1)
    if inner >= index:
        current = ONE
        for _ in range(numeral_value(argument)):
            current = principal(inner, apply_direct(body, current))
        argument = current
    return prefix + principal(index, apply_direct(body, argument))


@cache
def context(term):
    """Outermost to innermost frames for a term with domain T_u."""
    assert domain(term) >= 0
    index, body = term[-1]
    if not body:
        return ((term[:-1], None),)
    return ((term[:-1], index),) + context(body)


def plug(frames, value):
    for prefix, index in reversed(frames):
        value = prefix + (value if index is None else principal(index, value))
    return value


@cache
def one_step(term):
    if not term:
        return ZERO
    index, body = term[-1]
    if domain(term) == SUCCESSOR:
        return term[:-1]
    assert domain(term) == NATURAL
    inner = domain(body)
    if inner == SUCCESSOR:
        return term[:-1] + principal(index, body[:-1]) * 2
    if inner == NATURAL:
        return term[:-1] + principal(index, one_step(body))
    frames = context(body)
    return term[:-1] + principal(index, plug(frames, principal(inner, plug(frames, ONE))))


def start(q, n):
    k = q + 1
    body = principal(k, ZERO) * n
    for _ in range(n):
        body = principal(k, body)
    return principal(0, body)


@cache
def weight(term):
    return sum(index + 1 + weight(body) for index, body in term)


def check_hydras():
    transitions = native_moves = finished = 0
    for q, n in product(range(4), range(4)):
        term = start(q, n)
        word = step(seed(3), q + 2)
        physical = True
        for _ in range(32):
            if not term:
                finished += 1
                break
            following = one_step(term)
            argument = ZERO if domain(term) == SUCCESSOR else ONE
            assert following == apply_direct(term, argument)
            assert following < term
            digit = weight(following)
            if physical and len(word) * (digit + 1) < 500:
                child = step(word, digit)
                assert word and child and child < word
                word = child
                native_moves += 1
            else:
                physical = False
            transitions += 1
            term = following
            if weight(term) > 800:
                break
    return transitions, native_moves, finished


def sweep(width):
    word = step(seed(3), width - 1)
    seen = set()
    while word:
        assert len(word) <= width and word not in seen
        seen.add(word)
        child = step(word, width - 1)
        assert child < word
        word = child[:width]
    return seen


def bounded_reach(width, depth):
    frontier = {seed(3)}
    found = set()
    for _ in range(depth):
        upcoming = set()
        for word in frontier:
            for digit in range(width + 2):
                child = step(word, digit)
                if child and len(child) <= width + 3 and child not in found:
                    upcoming.add(child)
        found.update(upcoming)
        frontier = upcoming
    return {w for w in found if len(w) <= width}


if __name__ == "__main__":
    print("Arai transitions, physical moves, completed short hydras:", check_hydras())
    for w in range(1, 5):
        boundary = sweep(w)
        brute = bounded_reach(w, 7)
        assert brute <= boundary
        print("width, sweep words, independent reachable examples:", w, len(boundary), len(brute))
