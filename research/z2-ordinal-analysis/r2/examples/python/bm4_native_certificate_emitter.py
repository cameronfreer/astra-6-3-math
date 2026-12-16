"""Compile a native move to finite copy rules using local names for large addresses."""

from dataclasses import dataclass
from functools import cache
from itertools import product

from bm4_native_hardy_check import seed, step
import bm4_certificate_rules as numeric


def ancestry(matrix):
    @cache
    def parent(i, row):
        j = i - 1 if row == 0 else parent(i, row - 1)
        while j >= 0 and matrix[j][row] >= matrix[i][row]:
            j = j - 1 if row == 0 else parent(j, row - 1)
        return j

    marks = set()
    for j, column in enumerate(matrix):
        for row in range(len(column)):
            i = parent(j, row)
            while i >= 0:
                marks.add((row, i, j))
                i = parent(i, row)
    return marks, parent


@dataclass(frozen=True)
class Copy:
    row: int
    lo: int
    hi: int
    lower: tuple
    upper: tuple
    images: tuple


def compile_move(matrix, digit):
    if not matrix or digit < 0:
        raise ValueError("A changed expansion needs a nonempty matrix and a natural digit.")
    marks, parent = ancestry(matrix)
    last, height = len(matrix) - 1, len(matrix[0])
    names = tuple(range(1, last + 2))  # 0 denotes the sentinel.
    rows = [r for r in range(height) if parent(last, r) >= 0]
    requests = []
    if rows:
        row = max(rows)
        pivot = parent(last, row)
        lower, upper = names[:pivot], names[pivot:last]
        bound = names[pivot]
        next_name = len(names) + 1
        for _ in range(digit + 1):
            images = tuple(range(next_name, next_name + len(upper)))
            requests.append(Copy(row, bound, names[last], lower, upper, images))
            lower += images
            next_name += len(upper)
        output = lower
    else:
        output, bound = names[:last], names[last]

    facts, ready, lines = set(), set(), []

    def add(value, instruction):
        if value not in facts:
            facts.add(value)
            lines.append(instruction)

    for j, y in enumerate(names):
        add((0, y, 0), ("bounded", j))
        for i in range(j):
            add((0, names[i], y), ("order", i, j))
    for row, i, j in sorted(marks):
        add((row + 1, names[i], names[j]), ("ancestor", row, i, j))

    label_count = 1 + len(names) + sum(len(r.images) for r in requests)
    limit = (height + 1) * label_count ** 2 + len(requests)
    for _ in range(limit + 1):
        previous = len(lines)
        known = sorted(facts)
        successors = {}
        for level, a, b in known:
            successors.setdefault((level, a), []).append(b)
        for level, a, b in known:
            if level:
                add((0, a, b), ("forget", level - 1, a, b))
            for c in successors.get((level, b), ()):
                add((level, a, c), ("trans", level, a, b, c))
        for m, r in enumerate(requests):
            if m not in ready:
                valid = ((r.row + 1, r.lo, r.hi) in facts
                         and all((0, x, r.lo) in facts for x in r.lower)
                         and all((x == r.lo or (0, r.lo, x) in facts)
                                 and (0, x, r.hi) in facts for x in r.upper))
                if not valid:
                    continue
                ready.add(m)
                lines.append(("prepare", m))
            for j, (y, image) in enumerate(zip(r.upper, r.images)):
                add((0, image, r.lo), ("imageBound", m, j))
                for i, x in enumerate(r.lower):
                    add((0, x, image), ("prefixOrder", m, i, j))
                    for k in range(height):
                        if (k + 1, x, y) in facts:
                            add((k + 1, x, image), ("prefixRow", m, i, j, k))
                for i, x in enumerate(r.upper):
                    for s in range(height + 1):
                        if (s, x, y) in facts:
                            add((s, r.images[i], image), ("inside", m, i, j, s))
                for k in range(r.row):
                    if (k + 1, y, r.hi) in facts:
                        add((k + 1, image, r.lo), ("boundary", m, j, k))
        if len(lines) == previous:
            break
    else:
        raise AssertionError("Finite saturation exceeded the fact count.")

    target = step(matrix, digit)
    assert target != matrix and len(target) == len(output)
    target_marks, _ = ancestry(target)
    assert (0, bound, 0) in facts
    assert all((0, x, bound) in facts for x in output)
    assert all((0, output[i], output[j]) in facts for j in range(len(output)) for i in range(j))
    assert all((k + 1, output[i], output[j]) in facts for k, i, j in target_marks)
    return requests, output, bound, lines


def mask(matrix):
    marks, _ = ancestry(matrix)
    width = len(matrix)
    height = len(matrix[0]) if matrix else 0
    positions = {numeric.pair(k, numeric.pair(i, j)) for k, i, j in marks}
    last = numeric.pair(height - 1, numeric.pair(width - 1, width - 1)) if height and width else -1
    code = 0
    if positions:
        code = numeric.encode_entries([int(i in positions) for i in range(last + 1)])
    assert all(numeric.marked(code, k, i, j) == ((k, i, j) in marks)
               for k in range(height) for i in range(width) for j in range(width))
    return code


def check_numeric(matrix, digit, *, compiler=compile_move):
    """Realize the local names and replay every line in the numerical syntax."""
    copies, output, bound, lines = compiler(matrix, digit)
    names = {i + 1: numeric.col(i) for i in range(len(matrix))}
    names[0] = 0
    requests = []
    for r in copies:
        rq = numeric.Request(r.row, names[r.lo], names[r.hi], len(r.lower), len(r.upper),
                             numeric.encode_entries([names[x] for x in r.lower]),
                             numeric.encode_entries([names[x] for x in r.upper]))
        requests.append(rq)
        for j, x in enumerate(r.images):
            names[x] = rq.image(j)
    source_bits = mask(matrix)
    seen, proof, instructions = set(), [], []
    for tag, *args in lines:
        if tag in {"prepare", "prefixOrder", "prefixRow", "imageBound", "inside", "boundary"}:
            args[0] = requests[args[0]]
        elif tag in {"forget", "trans"}:
            args[1:] = [names[x] for x in args[1:]]
        instruction = (tag, *args)
        fact = numeric.conclusion(len(matrix[0]), len(matrix), source_bits, seen, instruction)
        assert fact is not None
        instructions.append(instruction)
        proof.append(fact)
        seen.add(fact)
    target_bits = mask(step(matrix, digit))
    assert numeric.verify(len(matrix[0]), len(matrix), source_bits, len(output), target_bits,
                          numeric.encode_entries(proof), instructions,
                          numeric.encode_entries([names[x] for x in output]), names[bound])


def main():
    checked = set()
    tags = set()
    for height in range(1, 4):
        for history in product(range(3), repeat=4):
            matrix = seed(height)
            for digit in history:
                if not matrix or len(matrix) > 10:
                    break
                if (matrix, digit) not in checked:
                    _, _, _, lines = compile_move(matrix, digit)
                    tags.update(line[0] for line in lines)
                    checked.add((matrix, digit))
                matrix = step(matrix, digit)
    check_numeric(seed(1), 0)
    check_numeric(((0,), (0,), (0,)), 2)
    print(f"Checked {len(checked)} distinct native moves, {len(tags)} rule tags, and two full numerical encodings.")


if __name__ == "__main__":
    main()
