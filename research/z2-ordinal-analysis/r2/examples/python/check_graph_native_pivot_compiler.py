"""Compile a colored interval-graph move to literal, normalized BM4 moves.

Graph vertices have the same positions as the columns of the dominating
matrix. A graph is a tuple of strict-edge sets, one per color. None denotes
deletion; (a, r, digit) requests a copy at an arbitrary incoming edge.
Run this file directly for exhaustive small cases and seeded play tests.
"""

from itertools import product
from random import Random

from bm4_native_hardy_check import seed, step
from check_rectangular_graph_moves import row_tables


def normalize(word):
    height = max((k + 1 for col in word for k, v in enumerate(col) if v),
                 default=0)
    return tuple(col[:height] for col in word)


def padded(word, height):
    assert all(len(col) <= height for col in word)
    return tuple(col + (0,) * (height - len(col)) for col in word)


def replay(word, digits, height):
    for digit in digits:
        child = normalize(step(word, digit))
        assert padded(child, height) < padded(word, height)
        word = child
    return word


def opening(height, width):
    digits = (width - 1,) if width else (0, 0)
    word = replay(seed(height + 1), digits, height + 1)
    assert padded(word, height) == tuple((x,) * height for x in range(width))
    return digits, word


def mask(word, height):
    if not word:
        return (frozenset(),) * height
    rows, _ = row_tables(padded(word, height))
    return tuple(frozenset((x, y) for y, path in enumerate(paths) for x in path)
                 for paths in rows)


def graph_move(graph, width, action):
    last = width - 1
    if action is None:
        return tuple(frozenset((x, y) for x, y in rel if y < last)
                     for rel in graph)
    a, r, digit = action
    assert (a, last) in graph[r] and digit >= 0
    columns = ([(x, -1) for x in range(a)]
               + [(x, i) for i in range(digit + 1) for x in range(a, last)])
    result = []
    for k, rel in enumerate(graph):
        edges = set()
        for j, (y, block_y) in enumerate(columns):
            for i, (x, block_x) in enumerate(columns[:j]):
                if block_x == -1 or block_x == block_y:
                    mark = (x, y) in rel
                else:
                    mark = k < r and (x, last) in rel and (y == a or (a, y) in rel)
                if mark:
                    edges.add((i, j))
        result.append(frozenset(edges))
    return tuple(result)


def compile_move(word, graph, action):
    height, last = len(graph), len(word) - 1
    assert last >= 0 and word == normalize(word)
    assert all(g <= m for g, m in zip(graph, mask(word, height)))
    if action is None:
        return (0,), replay(word, (0,), height), 0
    a, r, digit = action
    assert 0 <= r < height and (a, last) in graph[r] and digit >= 0
    source = padded(word, height)
    maximum = max(v for col in source for v in col)
    bound = (maximum + 1) ** height
    digits = []
    for corrections in range(bound):
        before = padded(word, height)
        rows, parents = row_tables(before)
        t = max(k for k in range(height) if parents[k][last] is not None)
        p = parents[t][last]
        assert t >= r and a in rows[r][last]
        if (t, p) == (r, a):
            digits.append(digit)
            result = replay(word, (digit,), height)
            assert len(digits) <= 1 + last * (bound - 1)
            return tuple(digits), result, corrections
        correction = (1,) + (0,) * (last - p - 1)
        word = replay(word, correction, height)
        digits.extend(correction)
        after = padded(word, height)
        assert after[:-1] == source[:-1]
        assert after[-1] == before[-1][:t] + before[p][t:]
        assert after[-1] < before[-1]
        assert max(after[-1]) <= maximum
        if t == r:
            assert row_tables(after)[0][r][last] == rows[r][last][1:]
    raise AssertionError("The primitive recursive bound was exhausted")


def checked_move(word, graph, action, exact=False):
    digits, final, corrections = compile_move(word, graph, action)
    assert digits and replay(word, digits, len(graph)) == final
    target = graph_move(graph, len(word), action)
    actual = mask(final, len(graph))
    assert all(g <= m for g, m in zip(target, actual))
    if exact:
        assert actual == target
    return final, target, len(digits), corrections


def actions(graph, width, digit):
    for r, edges in enumerate(graph):
        for a in range(width - 1):
            if (a, width - 1) in edges:
                yield (a, r, digit)


def check_arrays(words, height):
    arrays = pivots = edges = longest = 0
    for raw in words:
        arrays += 1
        word = normalize(raw)
        graph = mask(word, height)
        checked_move(word, graph, None, exact=True)
        for action in actions(graph, len(word), 3):
            _, _, length, corrections = checked_move(word, graph, action, exact=True)
            pivots += 1
            edges += length
            longest = max(longest, corrections)
    return arrays, pivots, edges, longest


def check_initial_graphs():
    graphs = moves = edges = 0
    for width in range(5):
        _, word = opening(2, width)
        entries = [(k, x, y) for k in range(2) for y in range(width) for x in range(y)]
        for bits in range(1 << len(entries)):
            g = [set(), set()]
            for i, (k, x, y) in enumerate(entries):
                if bits & (1 << i):
                    g[k].add((x, y))
            graph = tuple(map(frozenset, g))
            graphs += 1
            if not width:
                continue
            for action in (None, *actions(graph, width, 2)):
                _, _, length, _ = checked_move(word, graph, action)
                moves += 1
                edges += length
    return graphs, moves, edges


def check_histories(rng):
    moves = native_edges = 0
    for height in range(5):
        for _ in range(40):
            width = rng.randrange(1, 8)
            _, word = opening(height, width)
            graph = tuple(frozenset((x, y) for y in range(width) for x in range(y)
                                    if rng.randrange(2)) for _ in range(height))
            for _ in range(12):
                if not word:
                    break
                digit = rng.randrange(3) if len(word) < 16 else 0
                choices = [None, *actions(graph, len(word), digit)]
                word, graph, length, _ = checked_move(word, graph, rng.choice(choices))
                moves += 1
                native_edges += length
    return moves, native_edges


def main():
    rng = Random(78)
    two = product(tuple(product(range(3), repeat=2)), repeat=4)
    three = [tuple(tuple(rng.randrange(5) for _ in range(3)) for _ in range(8))
             for _ in range(1600)]
    for name, words, height in (("exhaustive", two, 2), ("sampled", three, 3)):
        print("%s h=%d: %d arrays, %d arbitrary pivots, %d native moves,"
              " longest correction chain %d" % (name, height, *check_arrays(words, height)))
    print("diagonal starts h=2: %d graphs, %d graph moves, %d native moves"
          % check_initial_graphs())
    print("200 seeded histories h=0..4: %d graph moves, %d native moves"
          % check_histories(rng))


if __name__ == "__main__":
    main()
