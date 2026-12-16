"""Numeric witnesses for CertificateSyntax at Goucher revision fd800ecc.

An instruction's operands witness one constructor. The stored beta proof
table still determines the actual fact asserted at each line.
"""

from dataclasses import dataclass
from math import factorial, isqrt


def pair(x, y):
    """DiagramColumns.pair for symbolic addresses."""
    return (x + y) ** 2 + x


def beta(code, index):
    """DiagramFormula.EntryValue uses Lean Nat.pair, a different pairing."""
    k = isqrt(code)
    offset = code - k * k
    b, c = (offset, k) if offset < k else (k, offset - k)
    return b % (1 + (index + 1) * c)


def encode_entries(values):
    """Construct one beta code by the Chinese remainder theorem."""
    c = factorial(len(values)) * (max(values, default=0) + 1)
    b, product = 0, 1
    for i, value in enumerate(values):
        modulus = 1 + (i + 1) * c
        b += product * ((value - b) * pow(product, -1, modulus) % modulus)
        product *= modulus
    return c * c + b if b < c else b * b + b + c


def fact(level, lower, upper):
    return pair(0, pair(level, pair(lower, upper)))


def col(i):
    return 1 + pair(0, i)


def marked(bits, level, i, j):
    return beta(bits, pair(level, pair(i, j))) == 1


@dataclass(frozen=True)
class Request:
    row: int
    lo: int
    hi: int
    lowidth: int
    hiwidth: int
    loword: int
    hiword: int

    @property
    def key(self):
        tables = pair(pair(self.lowidth, self.loword), pair(self.hiwidth, self.hiword))
        return pair(self.row, pair(self.lo, pair(self.hi, tables)))

    @property
    def ready(self):
        return pair(1, self.key)

    def image(self, j):
        return 1 + pair(1, pair(self.key, j))

    def valid(self, seen):
        lower = [beta(self.loword, i) for i in range(self.lowidth)]
        upper = [beta(self.hiword, j) for j in range(self.hiwidth)]
        return (
            fact(self.row + 1, self.lo, self.hi) in seen
            and all(fact(0, x, self.lo) in seen for x in lower)
            and all((x == self.lo or fact(0, self.lo, x) in seen)
                    and fact(0, x, self.hi) in seen for x in upper)
            and all(max([self.lo, self.hi] + lower + upper) < self.image(j)
                    for j in range(self.hiwidth))
        )


def conclusion(height, width, bits, seen, instruction):
    """Return the unique output of a supplied rule instance, or None."""
    match instruction:
        case ("order", i, j) if i < j < width:
            return fact(0, col(i), col(j))
        case ("bounded", i) if i < width:
            return fact(0, col(i), 0)
        case ("ancestor", k, i, j) if k < height and i < width and j < width:
            if marked(bits, k, i, j):
                return fact(k + 1, col(i), col(j))
        case ("trans", s, x, y, z) if fact(s, x, y) in seen and fact(s, y, z) in seen:
            return fact(s, x, z)
        case ("forget", k, x, y) if fact(k + 1, x, y) in seen:
            return fact(0, x, y)
        case ("prepare", Request() as r) if r.valid(seen):
            return r.ready
        case ("prefixOrder", Request() as r, i, j) if r.ready in seen:
            if i < r.lowidth and j < r.hiwidth:
                return fact(0, beta(r.loword, i), r.image(j))
        case ("imageBound", Request() as r, j) if r.ready in seen and j < r.hiwidth:
            return fact(0, r.image(j), r.lo)
        case ("prefixRow", Request() as r, i, j, k) if r.ready in seen:
            if i < r.lowidth and j < r.hiwidth:
                x, y = beta(r.loword, i), beta(r.hiword, j)
                if fact(k + 1, x, y) in seen:
                    return fact(k + 1, x, r.image(j))
        case ("inside", Request() as r, i, j, s) if r.ready in seen:
            if i < r.hiwidth and j < r.hiwidth:
                x, y = beta(r.hiword, i), beta(r.hiword, j)
                if fact(s, x, y) in seen:
                    return fact(s, r.image(i), r.image(j))
        case ("boundary", Request() as r, j, k) if r.ready in seen:
            if j < r.hiwidth and k < r.row:
                x = beta(r.hiword, j)
                if fact(k + 1, x, r.hi) in seen:
                    return fact(k + 1, r.image(j), r.lo)
    return None


def natural(x):
    return type(x) is int and x >= 0


def valid_operand(x):
    return natural(x) or (isinstance(x, Request) and all(natural(i) for i in vars(x).values()))


def verify(height, width, bits, new_width, new_bits, proof, instructions, labels, bound):
    if not all(natural(x) for x in (height, width, bits, new_width, new_bits,
                                     proof, labels, bound)):
        return False
    seen = set()
    for i, ins in enumerate(instructions):
        if not isinstance(ins, tuple) or not ins or not all(valid_operand(x) for x in ins[1:]):
            return False
        # A request is an operand only at position 1 of the six block rules.
        block = ins[0] in ("prepare", "prefixOrder", "imageBound", "prefixRow", "inside", "boundary")
        if block and (len(ins) == 1 or not isinstance(ins[1], Request)):
            return False
        if not all(natural(x) for x in ins[2 if block else 1:]):
            return False
        line = conclusion(height, width, bits, seen, ins)
        if line is None or line != beta(proof, i):
            return False
        seen.add(line)
    xs = [beta(labels, i) for i in range(new_width)]
    return (fact(0, bound, 0) in seen
            and all(fact(0, x, bound) in seen for x in xs)
            and all(fact(0, xs[i], xs[j]) in seen
                    for j in range(new_width) for i in range(j))
            and all(fact(k + 1, xs[i], xs[j]) in seen
                    for k in range(height) for i in range(new_width) for j in range(new_width)
                    if marked(new_bits, k, i, j)))


def check_examples():
    for values in ([], [1], [0, 4, 9], [9, 4, 0, 1]):
        code = encode_entries(values)
        assert [beta(code, i) for i in range(len(values))] == values
    # 01 at digit 1 becomes 00. The prepared copy gives a new symbolic label.
    source = encode_entries([0, 1] + [0] * 24)
    assert marked(source, 0, 0, 1)
    lo, hi = col(0), col(1)
    r = Request(0, lo, hi, 0, 1, 0, encode_entries([lo]))
    x = r.image(0)
    ins = [("ancestor", 0, 0, 1), ("forget", 0, lo, hi), ("bounded", 1),
           ("prepare", r), ("imageBound", r, 0), ("trans", 0, x, lo, hi)]
    lines = [fact(1, lo, hi), fact(0, lo, hi), fact(0, hi, 0),
             r.ready, fact(0, x, lo), fact(0, x, hi)]
    proof = encode_entries(lines)
    labels = encode_entries([x, lo])
    assert verify(1, 2, source, 2, 0, proof, ins, labels, hi)
    assert not verify(1, 2, 0, 2, 0, proof, ins, labels, hi)
    assert not verify(1, 2, source, 2, source, proof, ins, labels, hi)
    assert not verify(1, 2, source, 2, 0, proof, ins[::-1], labels, hi)
    assert not verify(1, 2, source, 2, 0, proof, ins, labels, lo)
    # Terminal deletions in words of zero columns retain the old prefix.
    for width in range(1, 8):
        last = width - 1
        ops = [("bounded", last)] + [("order", i, j) for j in range(width) for i in range(j)]
        items = [fact(0, col(last), 0)] + [fact(0, col(i), col(j))
                                             for j in range(width) for i in range(j)]
        assert verify(1, width, 0, last, 0, encode_entries(items), ops,
                      encode_entries([col(i) for i in range(last)]), col(last))
    # Local instances of each copy rule, including the strict boundary test.
    request = Request(1, 3, 7, 1, 2, encode_entries([1]), encode_entries([3, 5]))
    premises = {fact(2, 3, 7), fact(0, 1, 3), fact(0, 3, 7), fact(0, 3, 5),
                fact(0, 5, 7), fact(1, 1, 5), fact(1, 5, 7)}
    assert conclusion(2, 0, 0, premises, ("prepare", request)) == request.ready
    copies = [
        (("prefixOrder", request, 0, 1), fact(0, 1, request.image(1))),
        (("imageBound", request, 0), fact(0, request.image(0), 3)),
        (("prefixRow", request, 0, 1, 0), fact(1, 1, request.image(1))),
        (("inside", request, 0, 1, 0), fact(0, request.image(0), request.image(1))),
        (("boundary", request, 1, 0), fact(1, request.image(1), 3)),
    ]
    ready = premises | {request.ready}
    for instruction, expected in copies:
        assert conclusion(2, 0, 0, ready, instruction) == expected
        assert conclusion(2, 0, 0, premises, instruction) is None
    assert conclusion(2, 0, 0, ready, ("boundary", request, 1, 1)) is None
    print("Checked all 11 rule tags, one copy expansion, seven deletions and negative cases.")


if __name__ == "__main__":
    check_examples()
