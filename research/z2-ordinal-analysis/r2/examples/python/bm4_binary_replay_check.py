"""Finite checks for the two-colour Buchholz replay theorem."""
import argparse
from bisect import bisect_left
from collections import defaultdict
from functools import cache
from pathlib import Path
import sys

from bm4_native_hardy_check import step


def raw_words(width, prefix=()):
    if len(prefix) == width:
        yield prefix
        return
    depth_bound = prefix[-1][0] + 1 if prefix else 0
    for depth in range(depth_bound + 1):
        for label in range(2 if depth else 1):
            yield from raw_words(width, prefix + ((depth, label),))


def forest(word):
    trees = []
    index = 0
    while index < len(word):
        depth, label = word[index]
        end = index + 1
        while end < len(word) and word[end][0] > depth:
            end += 1
        trees.append((label, forest(word[index + 1:end])))
        index = end
    return tuple(trees)


@cache
def support(label, trees):
    bodies = []
    for colour, children in trees:
        if colour >= label:
            bodies.append(children)
            bodies.extend(support(label, children))
    return tuple(bodies)


@cache
def standard(trees):
    return (all(a >= b for a, b in zip(trees, trees[1:]))
            and all(standard(body) and all(x < body for x in support(i, body))
                    for i, body in trees))


def upstream_syntax(trees):
    return ('T', [('D', i, upstream_syntax(t)) for i, t in trees])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--width', type=int, default=7)
    parser.add_argument('--pair-width', type=int, default=0)
    parser.add_argument('--pair-dir', type=Path)
    options = parser.parse_args()
    if options.pair_width:
        if not options.pair_dir:
            parser.error('--pair-width requires --pair-dir pointing to upstream python/')
        sys.path.insert(0, str(options.pair_dir.resolve()))
        import red_model
        import trans_model

    by_count = defaultdict(list)
    raw = []
    pair_checks = 0
    for n in range(1, options.width + 1):
        for w in raw_words(n):
            raw.append(w)
            term = forest(w)
            if term[0] == (0, ()):
                term = term[1:]
            if options.pair_width >= n:
                assert red_model.Red(list(w)) == list(w), w
                assert trans_model.Trans(list(w)) == upstream_syntax(term), w
                pair_checks += 1
            if not standard(forest(w)):
                continue
            q = n - 1 if all(col == (0, 0) for col in w) else n
            by_count[q].append(w)

    for group in by_count.values():
        group.sort()
    diagonal = ((0, 0), (1, 1), (2, 2))
    checked = 0
    strict_pairs = 0
    for w in [diagonal] + raw:
        for q, group in by_count.items():
            n = bisect_left(group, w)
            if n:
                child = step(w, q)
                assert group[n - 1] <= child < w, (w, q, group[n - 1], child)
                strict_pairs += n
                checked += 1
    print(f'{len(raw)} raw words, {sum(map(len, by_count.values()))} target words')
    print(f'{checked} maximal-target tests covering {strict_pairs} comparisons')
    print(f'{pair_checks} upstream Red and Trans evaluations')


if __name__ == '__main__':
    main()
