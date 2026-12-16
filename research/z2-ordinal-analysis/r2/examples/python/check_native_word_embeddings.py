"""Finite replay of the KB and list embeddings using padded BM4 moves."""

from collections import Counter
from itertools import combinations_with_replacement, product

from bm4_native_hardy_check import seed, shift, step
from check_one_height_reset import History


def block(core, word):
    return core + shift(word, 1)


def copy_step(core, word, digit, copies):
    current = History(block(core, word))
    child = step(word, digit)
    endpoint = block(core, child)
    if word[-1][0] == 0:
        current.move(copies - 1)
    else:
        current.move(digit + 1)
        current.truncate(len(endpoint) + 1)
        maximum = max(max(column) for column in current.word)
        for _ in range((maximum + 1) ** len(core[0])):
            if step(current.word, 1) == endpoint * 2:
                current.move(copies - 1)
                break
            previous = current.word[-1]
            current.move(1)
            current.truncate(len(endpoint) + 1)
            assert current.word[:-1] == endpoint
            assert current.word[-1] < previous and current.word[-1][0] > 0
        else:
            raise AssertionError("No initial-column pivot reached")
    assert current.word == endpoint * copies
    return current.digits


def replay(current, path):
    for digit in path:
        current.move(digit)


def histories(initial, depth, digits):
    tree = {(): initial}
    for size in range(depth):
        for history, word in list(tree.items()):
            if len(history) == size and word:
                for digit in digits:
                    tree[history + (digit,)] = step(word, digit)
    return tree


def kb_less(left, right):
    for a, b in zip(left, right):
        if a != b:
            return a < b
    return len(left) > len(right)


def check_kb(height, counts):
    core = seed(height)
    tree = histories(core, 4, range(3))
    images = {}
    for path in tree:
        physical = History(block(core, core))
        virtual = core
        prefix = ()
        for digit in path:
            replay(physical, copy_step(core, virtual, digit, digit + 2))
            virtual = step(virtual, digit)
            prefix += block(core, virtual) * (digit + 1)
            assert physical.word == prefix + block(core, virtual)
        images[path] = physical.word
        counts["KB histories"] += 1
    for a, b in product(tree, repeat=2):
        assert (images[a] < images[b]) == kb_less(a, b)
        counts["KB comparisons"] += 1


def connect(start, target_path, common):
    visited = [common]
    for digit in target_path:
        visited.append(step(visited[-1], digit))
    for i in reversed(range(len(visited))):
        prefix = visited[i]
        if start[:len(prefix)] == prefix:
            route = [0] * (len(start) - len(prefix)) + list(target_path[i:])
            assert route
            return route
    raise AssertionError("No connecting prefix")


def check_lists(height, counts):
    core = seed(height)
    sample = histories(core, 2, range(2))
    paths = {word: path for path, word in sample.items() if word < core}
    alphabet = sorted(paths, reverse=True)
    images = {}
    for size in range(4):
        for indices in combinations_with_replacement(range(len(alphabet)), size):
            words = tuple(alphabet[i] for i in indices)
            physical = History(block(core, core))
            previous = core
            i = 0
            if not words:
                physical.truncate(0)
            while i < len(words):
                j = i + 1
                while j < len(words) and words[j] == words[i]:
                    j += 1
                route = connect(previous, paths[words[i]], core)
                for position, digit in enumerate(route):
                    copies = j - i + int(j < len(words)) if position + 1 == len(route) else 1
                    replay(physical, copy_step(core, previous, digit, copies))
                    previous = step(previous, digit)
                assert previous == words[i]
                i = j
            assert physical.word == sum((block(core, w) for w in words), ())
            images[words] = physical.word
            counts["exponent lists"] += 1
    for left, right in product(images, repeat=2):
        assert (images[left] < images[right]) == (left < right)
        counts["list comparisons"] += 1


if __name__ == "__main__":
    counts = Counter()
    for height in (2, 3):
        check_kb(height, counts)
        check_lists(height, counts)
    for key, value in sorted(counts.items()):
        print(f"{key}: {value}")
