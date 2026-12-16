"""Replay one-color shortcut compilation and the three-vertex colored examples."""

from itertools import combinations

from check_graph_native_pivot_compiler import graph_move


def paths_to_terminal(edges, width):
    """A witness for each source that can reach the last vertex."""
    last = width - 1
    paths = {last: (last,)}
    for x in reversed(range(last)):
        for y in range(x + 1, width):
            if (x, y) in edges and y in paths:
                paths[x] = (x,) + paths[y]
                break
    return paths


def closure(edges, width):
    return frozenset((x, y) for y in range(width)
                     for x in paths_to_terminal(edges, y + 1) if x != y)


def check_shortcuts():
    graphs = moves = corrections = 0
    for width in range(1, 6):
        last = width - 1
        pairs = list(combinations(range(width), 2))
        for mask in range(1 << len(pairs)):
            graphs += 1
            edges = frozenset(p for i, p in enumerate(pairs) if mask & (1 << i))
            closed = (closure(edges, width),)
            for a, path in paths_to_terminal(edges, width).items():
                if a == last:
                    continue
                actual = (edges,)
                for pivot in reversed(path[1:-1]):
                    actual = graph_move(actual, width, (pivot, 0, 1))
                    expanded = pivot + 2 * (last - pivot)
                    for n in range(expanded, width, -1):
                        actual = graph_move(actual, n, None)
                    corrections += 1
                for digit in (0, 1, 3):
                    moves += 1
                    child = graph_move(actual, width, (a, 0, digit))
                    target = graph_move(closed, width, (a, 0, digit))
                    new_width = a + (digit + 1) * (last - a)
                    assert closure(child[0], new_width) == target[0]
    print(f"One color: {graphs} graphs, {moves} copies, {corrections} retargetings")


def check_first_children():
    moves = 0
    for height in range(1, 9):
        for add_shortcut in (False, True):
            highest = {(0, 1), (1, 2)}
            if add_shortcut:
                highest.add((0, 2))
            graph = (frozenset({(0, 2)}),) * height + (frozenset(highest),)
            for count in range(1, 8):
                leaves = graph_move(graph, 3, (1, height, count - 1))
                assert leaves == ((frozenset(),) * height +
                                  (frozenset((0, j) for j in range(1, count + 1)),))
                moves += 1
                for pivot_color in range(height + int(add_shortcut)):
                    child = graph_move(graph, 3, (0, pivot_color, count - 1))
                    cores = frozenset(combinations(range(0, 2 * count, 2), 2))
                    assert child == ((cores,) * pivot_color +
                                     (frozenset(),) * (height - pivot_color) +
                                     (frozenset((2*i, 2*i + 1) for i in range(count)),))
                    moves += 1
    print(f"Three vertices: {moves} first-copy calculations")


if __name__ == "__main__":
    check_shortcuts()
    check_first_children()
