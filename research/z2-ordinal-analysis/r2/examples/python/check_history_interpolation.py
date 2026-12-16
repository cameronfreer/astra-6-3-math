"""Cross-check certificates, shortest distances, and width-only residuals."""
from collections import deque
from random import Random

from bm4_native_hardy_check import seed, step
from bm4_history_interpolation import interpolate, shortest, visited, width_residual


def breadth_first(start, depth):
    routes = {start: ()}
    queue = deque([start])
    while queue:
        word = queue.popleft()
        route = routes[word]
        if len(route) == depth:
            continue
        for digit in range(8):
            nxt = step(word, digit)
            if nxt in routes or len(nxt) > 12:
                continue
            routes[nxt] = route + (digit,)
            queue.append(nxt)
    return routes


def check_query_labels():
    """Prepare one common history for the successive Herbrand queries."""
    count = 0
    for height in range(1, 6):
        # Replay at the original padded height throughout.
        root = seed(height + 1)
        zero = (0,) * (height + 1)
        unit = (1,) * height + (0,)
        fixed = (zero, unit)
        separator = (1,) + (0,) * height
        prefix = [2]
        current = visited(root, prefix)[-1]
        while current[-1] != separator:
            copied = step(current, 1)
            zeros = len(copied) - 3
            assert copied[:3] < current
            prefix.extend([1] + [0] * zeros)
            current = copied[:3]
        for queries in range(4):
            start = prefix + [2 * queries]
            host = visited(root, start)[-1]
            assert host == fixed * (2 * queries + 1)
            for remaining in range(1, queries + 1):
                prepared = start + [0] * (4 * (queries - remaining))
                for query_height in range(1, height + 1):
                    prepare_query = prepared + [1] * (height - query_height)
                    query = (zero, (1,) * query_height + (0,) * (height + 1 - query_height))
                    label = visited(root, prepare_query)[-1]
                    assert label == fixed * (2 * remaining) + query
                    for target, path in breadth_first(query, 2).items():
                        assert visited(label, path)[-1] == fixed * (2 * remaining) + target
                        assert fixed * (2 * remaining - 1) < fixed * (2 * remaining) + target
                        count += 1
            for time_left in range(7):
                countdown = start + [0] * (4 * queries) + [1] * (height - 1)
                countdown += [time_left - 1] if time_left else [0, 0]
                assert visited(root, countdown)[-1] == (zero,) * time_left
    return count


def main():
    digits = (2, 1, 1, 0, 1, 1, 0, 1, 0, 1, 1, 0)
    zero, unit = (0, 0, 0, 0), (1, 1, 1, 0)
    base = (zero, unit)
    shifted = ((1, 0, 0, 0), (2, 1, 1, 0))
    assert visited(seed(4), digits + (1,))[-1] == base + shifted
    limit = visited(seed(4), digits + (2, 0))[-1]
    assert limit == base + shifted + ((2, 0, 0, 0),)
    for q in range(20):
        assert step(limit, q) == base + shifted * (q + 1)
    rng = Random(1205)
    cases = shortest_cases = 0
    roots = [seed(h) for h in range(1, 5)]
    roots += [((0, 3), (4, 0), (2, 5)), ((2,), (7,), (1,), (4,)), ((), (), ())]
    for root in roots:
        routes = breadth_first(root, 4)
        for word, route in routes.items():
            if len(word) <= 6:
                result = shortest(root, word, len(route))
                assert result is not None and len(result) == len(route)
                assert visited(root, result)[-1] == word
                shortest_cases += 1
        words = list(routes)
        for _ in range(350):
            small, large = sorted(rng.choices(words, k=2))
            p = routes[small]
            bridge = interpolate(root, p, large)
            assert len(bridge) <= len(large) + len(p)
            assert visited(large, bridge)[-1] == small
            norm = shortest(large, small, len(bridge))
            assert norm is not None and len(norm) <= len(bridge)
            assert visited(large, norm)[-1] == small
            if small < large:
                digit, rest = width_residual(large, bridge)
                assert visited(step(large, digit), rest)[-1] == small
            cases += 1
    print(f"{cases} certified comparisons, {shortest_cases} independent BFS distances")
    print(f"{check_query_labels()} finite-query phase labels checked")


if __name__ == "__main__":
    main()
