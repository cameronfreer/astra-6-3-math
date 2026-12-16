"""Check the finite-width retraction for the colored interval-copy game.

Each run starts at the complete graph on the width bound W.  A move whose
result exceeds W retains its first W vertices.  Once a copy fills this
prefix, adding further copies does not change it.  The exhaustive descent
check includes those stabilized prefixes as well as actual edges ending at
width at most W.  It makes no assertion about untested widths or colors.
"""

from collections import defaultdict, deque
from functools import lru_cache

from check_color_rank_identities import complete, graph, graphs, move


def prefix(source, width):
    size, layers = source
    if size <= width:
        return source
    return graph(width, [[(x, y) for x, y in layer if y < width] for layer in layers])


def bounded_actions(source, bound):
    width, layers = source
    if not width:
        return
    yield None
    last = width - 1
    for color, layer in enumerate(layers):
        for pivot, end in sorted(layer):
            if end == last:
                block = last - pivot
                # The first child of width > bound is already stabilized.
                first_overflow = (bound - pivot) // block + 1
                for copies in range(1, first_overflow + 1):
                    yield pivot, color, copies


def incoming_word(source):
    width, layers = source
    return tuple(tuple(sum((x, y) in layer for x in range(y)) for layer in layers)
                 for y in range(width))


def mask(source):
    width, layers = source
    bits = 0
    for y in range(width):
        for x in range(y):
            for layer in layers:
                bits = bits * 2 + ((x, y) in layer)
    return bits


def recognize(colors, bound):
    start = complete(bound, colors)
    reached = {start}
    queue = deque([start])
    while queue:
        source = queue.popleft()
        for action in bounded_actions(source, bound):
            target = prefix(move(source, action), bound)
            if target not in reached:
                reached.add(target)
                queue.append(target)
    return reached


def check(colors, bound):
    reached = recognize(colors, bound)
    candidates = defaultdict(list)
    for state in reached:
        candidates[state[0]].append((incoming_word(state), mask(state)))
    for choices in candidates.values():
        choices.sort()
        # The column count word also distinguishes all reachable masks.
        assert len({word for word, _ in choices}) == len(choices)

    @lru_cache(maxsize=None)
    def cover(width, required):
        return next((word, marks) for word, marks in candidates[width]
                    if required & marks == required)

    for state in reached:
        own = mask(state)
        assert cover(state[0], own) == (incoming_word(state), own)

    actual_edges = overflow = tested = 0
    for width in range(bound + 1):
        # Extra starting columns do not change recognition at smaller widths.
        assert {prefix(state, width) for state in reached} == recognize(colors, width)
        for source in graphs(width, colors):
            tested += 1
            source_word, _ = cover(width, mask(source))
            for action in bounded_actions(source, bound):
                child = move(source, action)
                target = prefix(child, bound)
                if child[0] > bound:
                    overflow += 1
                    pivot, color, count = action
                    assert target == prefix(move(source, (pivot, color, count + 1)), bound)
                else:
                    actual_edges += 1
                target_word, _ = cover(target[0], mask(target))
                assert target_word < source_word, (source, action, source_word, target_word)
    print(f'h={colors} W={bound}: {len(reached)} reachable masks, {tested} source masks, '
          f'{actual_edges} actual edges, {overflow} stabilized copy prefixes')


if __name__ == '__main__':
    for colors, bound in [(0, 5), (1, 5), (2, 4), (3, 3)]:
        check(colors, bound)
