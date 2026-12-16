"""Check the spending and translation paths by replay of literal Bashicu digits."""
from itertools import product

from bm4_native_hardy_check import step
from check_first_fragment_clocks import ZERO, start, one_step, weight


def diagonal(j):
    return tuple((i, i) for i in range(j + 1))


def translated(word):
    return ((0, 0),) + tuple((a + 1, b + 1) for a, b in word)


def spending_path(word, digit, budget):
    initial_budget = budget
    physical = translated(word)
    target = translated(step(word, digit))
    moves = []

    def play(index):
        nonlocal physical, budget
        assert 0 <= index <= budget and physical
        following = step(physical, index)
        assert following < physical
        moves.append(index)
        physical, budget = following, budget + 1

    terminal = word[-1][0] == 0
    # Digit one identifies the copied block even when the requested digit is zero.
    corrected = not terminal and step(physical, 1) != translated(step(word, 1))
    if corrected:
        old_length = len(physical)
        play(2)
        while len(physical) > old_length:
            play(0)
        assert step(physical, 1) == translated(step(word, 1))

    play(budget)
    assert physical[:len(target)] == target
    while len(physical) > len(target):
        assert physical[-1][0] > 0
        length = len(physical)
        preceding = physical[:-1]
        play(1)
        assert len(physical) >= length
        while len(physical) >= length:
            play(0)
        assert physical == preceding
    assert physical == target and budget >= 2 * initial_budget
    return len(moves), terminal, corrected


def small_words():
    layer = {diagonal(j) for j in range(4)}
    words = set(layer)
    for _ in range(7):
        generated = {step(w, v) for w, v in product(layer, range(4))}
        layer = {w for w in generated if 0 < len(w) <= 8} - words
        words.update(layer)
    return words


def check_copy(prefix, extra):
    word = prefix + (extra,)
    while step(word, 1) != prefix * 2:
        child = step(word, 1)
        assert len(child) > len(prefix) and child[:len(prefix)] == prefix
        new_word = child[:len(prefix) + 1]
        assert new_word < word and new_word[-1][0] > 0
        word = new_word
    for copies in range(1, 6):
        assert step(word, copies - 1) == prefix * copies


if __name__ == "__main__":
    counts = {"ordinary": 0, "terminal": 0, "neutralized": 0}
    moves = 0
    words = small_words()
    for word, v in product(sorted(words), range(4)):
        length, terminal, corrected = spending_path(word, v, max(2, 2 * v))
        counts["terminal" if terminal else "neutralized" if corrected else "ordinary"] += 1
        moves += length
    assert min(counts.values()) > 0
    print(f"{len(words)} source matrices, {moves} physical expansions, cases {counts}")
    copy_checks = 0
    for word in words:
        prefix = translated(word)
        for extra in ((1, 0), (1, 1), (2, 1), (3, 3)):
            check_copy(prefix, extra)
            copy_checks += 1
    print(f"{copy_checks} protected prefixes tested at five copy counts")
    checks = 0
    for q, n in product(range(4), repeat=2):
        a = start(q, n)
        assert weight(a) == 1 + 2 * n * (q + 2)
        for _ in range(30):
            if a == ZERO or weight(a) > 1000:
                break
            b = one_step(a)
            assert weight(b) <= 2 * weight(a)
            a = b
            checks += 1
    print(f"{checks} live hydra weight comparisons")
