"""Finite checks for the one-row graph reduction and the mixed-row copy formula.

Run with Python 3 from any working directory. In one row the graph may be
any subgraph of the strict ancestor relation of a plane preorder forest.
Ranks are ordinary ordered ordinal sums in Cantor normal form.
"""

import argparse
from functools import cache
from itertools import product
from random import Random

from bm4_native_hardy_check import step as native_step


def forests(width, prefix=()):
    if len(prefix) == width:
        yield prefix
        return
    for depth in range(prefix[-1] + 2 if prefix else 1):
        yield from forests(width, prefix + (depth,))


@cache
def ancestors(depths):
    stack = []
    edges = set()
    for vertex, depth in enumerate(depths):
        assert 0 <= depth <= len(stack)
        stack[depth:] = []
        edges.update((ancestor, vertex) for ancestor in stack)
        stack.append(vertex)
    return frozenset(edges)


def add_power(cnf, exponent):
    # Appending omega^exponent absorbs precisely the smaller terminal powers.
    while cnf and cnf[-1] < exponent:
        cnf.pop()
    cnf.append(exponent)


@cache
def rank(depths):
    # Each term is the tuple of its nonincreasing exponents, including repeats.
    # Tuple lexicographic comparison is strict ordinal comparison in this code.
    children = [[]]
    for depth in depths:
        while len(children) > depth + 1:
            exponent = tuple(children.pop())
            add_power(children[-1], exponent)
        assert len(children) == depth + 1
        children.append([])
    while len(children) > 1:
        exponent = tuple(children.pop())
        add_power(children[-1], exponent)
    return tuple(children[0])


def subgraphs(edges):
    graphs = [frozenset()]
    for edge in sorted(edges):
        graphs.extend(g | {edge} for g in graphs[:])
    return graphs


def target_columns(pivot, last, digit):
    return ([(x, -1) for x in range(pivot)]
            + [(x, i) for i in range(digit + 1) for x in range(pivot, last)])


def pulled_edges(graph, columns):
    # Compute the target as a graph on new positions, independently of depths.
    return {(i, j) for j, (y, block_y) in enumerate(columns)
            for i, (x, block_x) in enumerate(columns[:j])
            if (block_x == -1 or block_x == block_y) and (x, y) in graph}


def check_forests(max_width, max_digit):
    forest_count = graphs_count = deletions = moves = edge_pivots = 0
    # omega^0+omega^1 = omega, whereas omega^1+omega^0 = omega+1.
    assert rank((0, 0, 1)) == (((),),)
    assert rank((0, 1, 0)) == (((),), ())
    for width in range(1, max_width + 1):
        last = width - 1
        for depths in forests(width):
            forest_count += 1
            relation = ancestors(depths)
            old_rank = rank(depths)
            delete_relation = ancestors(depths[:-1])
            assert rank(depths[:-1]) < old_rank
            # Include every strict forest ancestor, whether or not it is a
            # graph predecessor. A graph-authorized pivot is counted separately.
            tests = []
            for pivot in range(last):
                if (pivot, last) not in relation:
                    continue
                for digit in range(max_digit + 1):
                    columns = target_columns(pivot, last, digit)
                    next_depths = depths[:pivot] + depths[pivot:last] * (digit + 1)
                    assert len(next_depths) == len(columns)
                    assert rank(next_depths) < old_rank, (depths, pivot, digit)
                    tests.append((pivot, digit, columns, ancestors(next_depths)))
            for graph in subgraphs(relation):
                graphs_count += 1
                assert {(x, y) for x, y in graph if y != last} <= delete_relation
                deletions += 1
                for pivot, digit, columns, new_relation in tests:
                    assert pulled_edges(graph, columns) <= new_relation, (
                        depths, graph, pivot, digit)
                    moves += 1
                    edge_pivots += (pivot, last) in graph
    return forest_count, graphs_count, deletions, moves, edge_pivots


def row_tables(word):
    # The potential parents at row r+1 are exactly the row-r ancestors.
    rows = []
    parents = []
    for row in range(len(word[0])):
        paths, direct = [], []
        for y, column in enumerate(word):
            eligible = range(y - 1, -1, -1) if row == 0 else rows[-1][y]
            p = next((x for x in eligible if word[x][row] < column[row]), None)
            direct.append(p)
            paths.append(() if p is None else (p,) + paths[p])
        rows.append(paths)
        parents.append(direct)
    return rows, parents


def check_native(words, digit):
    arrays = pivot_count = comparisons = 0
    for word in words:
        arrays += 1
        last = len(word) - 1
        source, parents = row_tables(word)
        pivot_row = next((r for r in reversed(range(len(parents)))
                          if parents[r][last] is not None), None)
        if pivot_row is None:
            continue
        pivot_count += 1
        pivot = parents[pivot_row][last]
        columns = target_columns(pivot, last, digit)
        target, _ = row_tables(native_step(word, digit))
        assert len(columns) == len(target[0])
        for k, paths in enumerate(target):
            for j, (y, block_y) in enumerate(columns):
                for i, (x, block_x) in enumerate(columns[:j]):
                    if block_x == -1 or block_x == block_y:
                        expected = x in source[k][y]
                    else:
                        expected = (k < pivot_row and x in source[k][last]
                                    and (y == pivot or pivot in source[k][y]))
                    assert (i in paths[j]) == expected, (word, digit, k, i, j)
                    comparisons += 1
    return arrays, pivot_count, comparisons


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--width", type=int, default=5)
    parser.add_argument("--max-digit", type=int, default=3)
    args = parser.parse_args()
    if args.width < 1 or args.max_digit < 0:
        parser.error("width must be positive and max-digit nonnegative")
    counts = check_forests(args.width, args.max_digit)
    print("ordered CNF: %d forests, %d graph/forest pairs, %d deletions,"
          " %d pivot moves (%d using graph edges)" % counts)
    rng = Random(78)
    two = product(tuple(product(range(3), repeat=2)), repeat=4)
    three = [tuple(tuple(rng.randrange(5) for _ in range(3)) for _ in range(8))
             for _ in range(1600)]
    for name, words in (("exhaustive two rows", two), ("sampled three rows", three)):
        counts = check_native(words, args.max_digit)
        print("%s: %d arrays, %d nonterminal, %d pair/row tests" % (name, *counts))


if __name__ == "__main__":
    main()
