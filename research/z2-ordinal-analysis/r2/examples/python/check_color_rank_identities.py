"""Exhaust the finite move identities used to calculate ranks in the color game."""

from itertools import product


# Graphs are (width, tuple of edge sets), one set per color.
def graph(width, layers):
    return width, tuple(frozenset(layer) for layer in layers)


def complete(width, colors):
    pairs = {(x, y) for y in range(width) for x in range(y)}
    return graph(width, [pairs] * colors)


def graphs(width, colors):
    pairs = [(x, y) for y in range(width) for x in range(y)]
    for masks in product(range(1 << len(pairs)), repeat=colors):
        yield graph(width, [[p for bit, p in enumerate(pairs) if mask >> bit & 1]
                            for mask in masks])


def actions(source):
    width, layers = source
    if width:
        yield None
    for r, layer in enumerate(layers):
        for a, y in sorted(layer):
            if y == width - 1:
                for copies in range(1, 4):
                    yield a, r, copies


def move(source, action):
    width, layers = source
    b = width - 1
    if action is None:
        assert width
        return graph(b, [[(x, y) for x, y in row if y < b] for row in layers])
    a, r, copies = action
    assert (a, b) in layers[r] and copies >= 1
    vertices = [(x, -1) for x in range(a)]
    vertices.extend((x, i) for i in range(copies) for x in range(a, b))
    output = [set() for _ in layers]
    for j, (y, block_y) in enumerate(vertices):
        for i, (x, block_x) in enumerate(vertices[:j]):
            for k, row in enumerate(layers):
                if block_x == -1 or block_x == block_y:
                    marked = (x, y) in row
                else:
                    marked = k < r and (x, b) in row and (y == a or (a, y) in row)
                if marked:
                    output[k].add((i, j))
    return graph(len(vertices), output)


def join(left, right, zero_cross=False):
    n, left_layers = left
    m, right_layers = right
    assert len(left_layers) == len(right_layers)
    layers = []
    for k, (a, b) in enumerate(zip(left_layers, right_layers)):
        layer = a | {(n + x, n + y) for x, y in b}
        if zero_cross and k == 0:
            layer |= {(x, n + y) for x in range(n) for y in range(m)}
        layers.append(layer)
    return graph(n + m, layers)


def copies(graph_to_copy, count, zero_cross):
    result = graph(0, [[] for _ in graph_to_copy[1]])
    for _ in range(count):
        result = join(result, graph_to_copy, zero_cross)
    return result


def root(source):
    return join(complete(1, len(source[1])), source, zero_cross=True)


def shift(source):
    n, layers = source
    rows = [set(complete(n + 1, 1)[1][0])]
    rows.extend({(x + 1, y + 1) for x, y in row} for row in layers)
    rows[1].update((0, y + 1) for y in range(n))
    return graph(n + 1, rows)


def lift(action, color_shift):
    if action is None:
        return None
    a, r, count = action
    return a + 1, r + color_shift, count


def main():
    sources = moves = 0
    for h, max_width in ((1, 4), (2, 3), (3, 3)):
        for n in range(max_width + 1):
            for source in graphs(n, h):
                sources += 1
                for action in actions(source):
                    target = move(source, action)
                    assert move(root(source), lift(action, 0)) == root(target)
                    assert move(shift(source), lift(action, 1)) == shift(target)
                    moves += 1
                if n:
                    pruned = move(source, None)
                    for count in range(1, 4):
                        assert move(root(source), (0, 0, count)) == copies(root(pruned), count, False)
                        assert move(shift(source), (0, 1, count)) == copies(shift(pruned), count, True)
        for n in range(1, 9):
            width, layers = move(complete(2, h + 1), (0, h, n))
            assert (width, layers[:h]) == complete(n, h) and not layers[h]
    print(f"Checked the lifted moves for {sources} graphs and {moves} source actions.")
    print("Root-cut identities and complete two-vertex seed expansions passed.")


if __name__ == "__main__":
    main()
