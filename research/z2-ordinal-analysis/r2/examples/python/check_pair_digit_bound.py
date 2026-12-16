"""Exercise the symbol-count digit rule on small generated pair sequences.

Pass the path to the python directory in koteitan/pss-proof at d1be91f.
The finite sample is independent of the proof of the general inequality.
"""
import argparse
import sys
from collections import deque
from functools import lru_cache
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pss_python", type=Path)
    args = parser.parse_args()
    sys.path.insert(0, str(args.pss_python.resolve()))
    from red_model import oper
    from trans_model import Trans

    def parse(term):
        # Native tuple comparison is the recursive Buchholz lexicographic order.
        return tuple((subscript, parse(body)) for _, subscript, body in term[1])

    @lru_cache(maxsize=None)
    def image(word):
        return parse(Trans(list(word)))

    @lru_cache(maxsize=None)
    def child(word, digit):
        return tuple(oper(list(word), digit + 1))

    def count(term):
        return sum(1 + count(body) for _, body in term)

    todo = deque(tuple((i, i) for i in range(k + 1)) for k in range(1, 4))
    seen = set(todo)
    while todo:
        word = todo.popleft()
        for digit in range(3):
            result = child(word, digit)
            if len(result) <= 4 and result not in seen:
                seen.add(result)
                todo.append(result)

    targets = {image(word) for word in seen if count(image(word)) <= 4}
    cases = 0
    skipped = 0
    for word in sorted(seen):
        for lower in targets:
            if lower < image(word):
                result = child(word, 2 * count(lower) + 1)
                # The reference translator expands every intermediate expression.
                if len(result) > 8:
                    skipped += 1
                    continue
                assert result != word
                assert lower <= image(result) < image(word), (word, lower, result)
                cases += 1

    omega = ((0, 0), (1, 0))
    one = (0, ())
    for m in range(9):
        target = (one,) * (m + 1)
        assert image(child(omega, m)) < target
        assert image(child(omega, m + 1)) == target
    assert cases > 0
    print(f"{len(seen)} words, {len(targets)} targets, {cases} strict comparisons; "
          f"{skipped} longer children omitted.")
    print("Sharp conversion offset checked for fundamental indices 0 through 8.")


if __name__ == "__main__":
    main()
