"""Finite comparator for the order in "A finite-matrix ordinal analysis."

Compare two JSON terms with `python finite_record_order.py TERM TERM`.
Each term is [block, [[input_digit, remaining_rounds, wait], ...]].
The importable compare function also accepts ordinary Python lists or tuples.
"""

from __future__ import annotations

import json
import sys
from math import isqrt


def pair(a, b):
    return (a + b) * (a + b + 1) // 2 + b


def unpair(code):
    diagonal = (isqrt(8 * code + 1) - 1) // 2
    b = code - diagonal * (diagonal + 1) // 2
    return diagonal - b, b


def pack(*items):
    """Right-associated fixed-arity tuple, with zero for the empty tuple."""
    if not items:
        return 0
    value = items[-1]
    for item in reversed(items[:-1]):
        value = pair(item, value)
    return value


def unpack(code, arity):
    items = []
    for _ in range(arity - 1):
        item, code = unpair(code)
        items.append(item)
    return (*items, code)


def append_word(code, digit):
    return 1 + pair(code, digit)


def word(code):
    digits = []
    while code:
        code, digit = unpair(code - 1)
        digits.append(digit)
    digits.reverse()
    return digits


def node(tag, payload):
    return 1 + pair(tag, payload)


# Term tags: numeral, number variable, successor, sum, product, pairing,
# word length, word entry (default zero).
def _term_values(root, environment, evaluate):
    pending = [(root, False)]
    values = {}
    while pending:
        code, ready = pending.pop()
        if code in values:
            continue
        if code == 0:
            return None
        tag, arg = unpair(code - 1)
        if tag > 7:
            return None
        if tag < 2:
            values[code] = (arg if tag == 0 else environment.get(arg, 0)) if evaluate else 0
            continue
        children = (arg,) if tag in (2, 6) else unpair(arg)
        if not ready:
            pending.append((code, True))
            pending.extend((child, False) for child in children)
            continue
        if not evaluate:
            values[code] = 0
            continue
        a = values[children[0]]
        if tag == 2:
            value = a + 1
        elif tag == 6:
            value = len(word(a))
        else:
            b = values[children[1]]
            if tag == 3:
                value = a + b
            elif tag == 4:
                value = a * b
            elif tag == 5:
                value = pair(a, b)
            else:
                digits = word(a)
                value = digits[b] if b < len(digits) else 0
        values[code] = value
    return values[root]


# Formula tags in consecutive pairs: equality, greater-or-equal, timed
# tree membership, row membership (positive then negative); conjunction,
# disjunction; existential and universal over numbers, then over rows.
def formula_valid(root):
    pending = [root]
    seen = set()
    while pending:
        code = pending.pop()
        if code in seen:
            continue
        if code == 0:
            return False
        seen.add(code)
        tag, arg = unpair(code - 1)
        a, b = unpair(arg)
        if tag <= 7:
            terms = (b,) if tag >= 6 else (a, b)
            if any(_term_values(t, {}, False) is None for t in terms):
                return False
        elif tag in (8, 9):
            pending.extend((a, b))
        elif tag <= 13:
            pending.append(b)
        else:
            return False
    return True


def bindings(code):
    result = {}
    for entry in word(code):
        name, value = unpair(entry)
        result[name] = value
    return result


def substitute_index(assignment, set_sort, name, value):
    numbers, rows = unpair(assignment)
    entry = pair(name, value)
    if set_sort:
        return pair(numbers, append_word(rows, entry))
    return pair(append_word(numbers, entry), rows)


def accepts_by(program, input_code, steps):
    """Two-way branching counter machine, input initially in register zero."""
    instructions = word(program)
    registers = {0: input_code}
    pc = 0
    for _ in range(steps):
        if pc >= len(instructions):
            return False
        op, arg = unpair(instructions[pc])
        if op == 1:
            return True
        if op == 2:
            registers[arg] = registers.get(arg, 0) + 1
            pc += 1
        elif op == 3:
            reg, if_zero = unpair(arg)
            if registers.get(reg, 0) == 0:
                pc = if_zero
            else:
                registers[reg] -= 1
                pc += 1
        elif op == 4:
            pc = arg
        else:
            return False
    return False


def in_timed_tree(program, timed_word):
    input_code = 0
    for digit in word(timed_word):
        value, time = unpair(digit)
        input_code = append_word(input_code, value)
        if not accepts_by(program, input_code, time):
            return False
    return True


class MissingDigit(Exception):
    """An elementary condition is deferred until its requested digit exists."""


def finite_reader(digits):
    def read(address):
        if address >= len(digits):
            raise MissingDigit
        return digits[address]
    return read


def cell(tag, *args):
    return pair(tag, pack(*args))


def instance_holds(block, index, read_input, read_record):
    """Evaluate one elementary instance. MissingDigit propagates to the caller."""
    family, arg = unpair(index)

    def truth(f, d):
        return read_record(cell(1, f, d))

    def row(i, n):
        return read_record(cell(0, i, n))

    if family == 0:
        i, n = unpair(arg)
        return row(i, n) in (0, 1)
    if family == 4:
        j, b = unpair(arg)
        graph = read_record(cell(4))
        return row(graph, pair(j, b)) == int(read_input(j) == b)
    if family not in (1, 2, 3):
        return True
    arity = {1: 2, 2: 3, 3: 4}[family]
    f, d, *args = unpack(arg, arity)
    if f >= block or not formula_valid(f):
        return True
    if family == 1:
        return truth(f, d) in (0, 1)
    if family == 3:
        name, n = args
        i = read_record(cell(3, f, d, name))
        return row(i, n) == truth(f, substitute_index(d, False, name, n))

    gate, payload = unpair(f - 1)
    a, b = unpair(payload)
    bit = truth(f, d)
    if bit not in (0, 1):
        return False
    if gate < 8:
        number_code, row_code = unpair(d)
        numbers = bindings(number_code)
        v = _term_values(b, numbers, True)
        if gate >= 6:
            positive = row(bindings(row_code).get(a, 0), v) == 1
        else:
            u = _term_values(a, numbers, True)
            if gate < 2:
                positive = u == v
            elif gate < 4:
                positive = u >= v
            else:
                positive = in_timed_tree(u, v)
        return bit == (int(positive) ^ (gate % 2))
    if gate in (8, 9):
        l, r = truth(a, d), truth(b, d)
        return bit == (min(l, r) if gate == 8 else max(l, r))
    existential = gate in (10, 12)
    named = (bit == 1) == existential
    selected = read_record(cell(2, f, d)) if named else args[0]
    return truth(b, substitute_index(d, gate >= 12, a, selected)) == bit


def record_prefix(block, inputs, trial):
    if len(inputs) != len(trial):
        return False
    read_input = finite_reader(inputs)
    read_record = finite_reader(trial)
    for index in range(len(trial)):
        try:
            if not instance_holds(block, index, read_input, read_record):
                return False
        except MissingDigit:
            continue
    return True


def _nat(x):
    return type(x) is int and x >= 0


def admissible(term):
    if not isinstance(term, (list, tuple)) or len(term) != 2:
        return False
    block, digits = term
    if not _nat(block) or block == 0 or not isinstance(digits, (list, tuple)):
        return False
    inputs = []
    for j, digit in enumerate(digits):
        if not isinstance(digit, (list, tuple)) or len(digit) != 3 or not all(map(_nat, digit)):
            return False
        input_digit, rounds, wait = digit
        trial = word(j)
        if j and record_prefix(block, inputs[:len(trial)], trial):
            parent, _ = unpair(j - 1)
            if (rounds, wait) >= tuple(digits[parent][1:]):
                return False
        inputs.append(input_digit)
    return True


def compare(left, right):
    """Return -1, 0 or 1 on well-formed finite-record terms."""
    if not admissible(left) or not admissible(right):
        raise ValueError("comparison requires two admissible finite-record terms")
    lb, lw = left
    rb, rw = right
    if lb != rb:
        return -1 if lb < rb else 1
    for (x, a, b), (y, c, d) in zip(lw, rw):
        u, v = pair(x, pair(a, b)), pair(y, pair(c, d))
        if u != v:
            return -1 if u < v else 1
    return (len(lw) < len(rw)) - (len(lw) > len(rw))


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit('Usage: finite_record_order.py "[1, []]" "[2, []]"')
    print(compare(json.loads(sys.argv[1]), json.loads(sys.argv[2])))
