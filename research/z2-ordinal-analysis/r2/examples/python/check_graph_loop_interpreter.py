"""Finite checks for the LOOP interpreter and its private graph clocks.

The game module counts copies, so its action with m copies has digit m-1.
Run with Python 3 from any directory. No external packages are required.
"""

from itertools import product

from check_color_rank_identities import actions, complete, graph, graphs, move


def star_forest(degrees):
    width = 0
    edges = set()
    for degree in degrees:
        edges.update((width, width + j) for j in range(1, degree + 1))
        width += 1 + degree
    return graph(width, [edges])


def check_stars():
    identity_count = 0
    for d in range(1, 9):
        initial = move(complete(3, 1), (1, 0, d))
        assert initial == star_forest([d])
        identity_count += 1
        for m in range(1, 7):
            assert move(initial, (0, 0, m)) == star_forest([d - 1] * m)
            identity_count += 1
    return identity_count


def depth(code):
    match code:
        case ('seq', a, b):
            return 1 + max(depth(a), depth(b))
        case ('repeat', _, a):
            return 1 + depth(a)
        case _:
            return 0


def atom(code, registers):
    match code:
        case ('zero', r):
            registers[r] = 0
        case ('inc', r):
            registers[r] += 1
        case ('copy', dst, src):
            registers[dst] = registers[src]
        case _:
            raise ValueError(code)


def reference(code, registers):
    match code:
        case ('seq', a, b):
            reference(a, registers)
            reference(b, registers)
        case ('repeat', r, body):
            for _ in range(registers[r]):
                reference(body, registers)
        case _:
            atom(code, registers)


def execute(code, registers):
    d = max(1, depth(code))
    state = move(complete(3, 1), (1, 0, d))
    stack = [(code, d)]
    moves = 1
    while stack:
        assert state == star_forest([degree for _, degree in stack])
        task, degree = stack.pop()
        match task:
            case ('seq', a, b):
                pending = [b, a]  # a runs first, at the right edge of the forest
            case ('repeat', r, body):
                pending = [body] * registers[r]  # read the bound once
            case _:
                atom(task, registers)
                pending = []
        if pending:
            pivot = state[0] - degree - 1
            state = move(state, (pivot, 0, len(pending)))
            moves += 1
            assert all(depth(child) < degree for child in pending)
            stack.extend((child, degree - 1) for child in pending)
        else:
            for _ in range(degree + 1):
                state = move(state, None)
                moves += 1
    assert state == star_forest([])
    return moves


def check_programs():
    a, b, c = ('inc', 0), ('inc', 1), ('copy', 2, 0)
    add = ('repeat', 0, b)
    codes = [a, ('zero', 2), c, ('seq', c, a), add,
             ('repeat', 0, ('seq', ('zero', 0), b)),  # body overwrites its bound
             ('seq', ('repeat', 1, a), c), ('repeat', 1, ('repeat', 0, ('inc', 2))),
             ('seq', add, ('seq', c, ('repeat', 2, b))),
             ('repeat', 1, ('seq', c, ('repeat', 2, a)))]
    runs = moves = 0
    for code in codes:
        for inputs in product(range(3), repeat=3):
            expected, actual = list(inputs), list(inputs)
            reference(code, expected)
            moves += execute(code, actual)
            assert actual == expected, (code, inputs, expected, actual)
            runs += 1
    return runs, moves


def decorate(source):
    width, layers = source
    rows = [{(4 * x, 4 * y) for x, y in layer} for layer in layers]
    for i in range(width):
        clock = 4 * i + 1
        rows[0].update((clock + x, clock + y) for x, y in complete(3, 1)[1][0])
    return graph(4 * width, rows)


def contains(physical, logical):
    return physical[0] == logical[0] and all(a >= b for a, b in zip(physical[1], logical[1], strict=True))


def use_last_clock(state, logical_width):
    # Execute two copy actions of the interpreter before recovering the anchor.
    anchor = 4 * (logical_width - 1)
    state = move(state, (anchor + 2, 0, 3))
    state = move(state, (anchor + 1, 0, 2))
    while state[0] > anchor + 1:
        state = move(state, None)
    return state


def check_decorations():
    sources = cases = 0
    for n in range(1, 4):
        for source in graphs(n, 2):
            sources += 1
            exact = use_last_clock(decorate(source), n)
            majorant = use_last_clock(complete(4 * n, 2), n)
            for action in actions(source):  # deletion and all legal pivots with 1, 2, 3 copies
                expected = decorate(move(source, action))
                physical_action = None if action is None else (4 * action[0], *action[1:])
                assert move(exact, physical_action) == expected
                assert contains(move(majorant, physical_action), expected)
                cases += 1
    return sources, cases


if __name__ == '__main__':
    print(f'{check_stars()} star identities')
    run_count, move_count = check_programs()
    print(f'{run_count} LOOP executions, {move_count} actual graph moves')
    source_count, checks = check_decorations()
    print(f'{source_count} nonempty two-color source masks; {checks} actions each '
          'on exact decorations and complete majorants')
