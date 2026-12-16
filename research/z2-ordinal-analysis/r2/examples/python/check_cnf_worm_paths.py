"""Replay the one-row reachability algorithm in z2-arithmetic-comprehension-clocks.tex."""

import argparse


def slope_words(max_width):
    """Enumerate all words starting at zero and increasing by at most one."""
    level = [()]
    yield ()
    for _ in range(max_width):
        level = [
            word + (value,)
            for word in level
            for value in range(word[-1] + 2 if word else 1)
        ]
        yield from level


def is_normal(word):
    """Parse root subtrees and test the hereditary Cantor sibling condition."""
    previous = None
    start = 0
    while start < len(word):
        if word[start] != 0:
            return False
        end = start + 1
        while end < len(word) and word[end] > 0:
            end += 1
        children = tuple(depth - 1 for depth in word[start + 1 : end])
        if not is_normal(children):
            return False
        if previous is not None and previous < children:
            return False
        previous = children
        start = end
    return True


def path_digits(upper, target):
    """Produce the digits by the prefix algorithm, maintaining its planned word."""
    word = upper
    while word != target:
        if word < target:
            raise AssertionError(f"prefix algorithm undershot {target} at {word}")
        i = 0
        while i < len(target) and word[i] == target[i]:
            i += 1
        if i == len(target):
            yield from (0,) * (len(word) - i)
            return
        yield from (0,) * (len(word) - i - 1)
        prefix = word[:i]
        old = word[i]
        parent = i - 1 - prefix[::-1].index(old - 1)
        block = prefix[parent:]
        if old - 1 > target[i]:
            yield 1
            yield from (0,) * (len(block) - 1)
            word = prefix + (old - 1,)
        else:
            digit = len(target) + 1
            yield digit
            word = prefix + block * digit


def literal_step(word, digit):
    """Apply the one-row BM4 rule independently of the path planner."""
    if not word:
        return word
    prefix = word[:-1]
    head = word[-1]
    if digit == 0 or head == 0:
        return prefix
    parent = len(prefix) - 1
    while parent >= 0 and prefix[parent] >= head:
        parent -= 1
    if parent < 0:
        raise AssertionError(f"unexpected unbased upper word {word}")
    return prefix + prefix[parent:] * digit


def replay(upper, target):
    word = upper
    steps = 0
    for digit in path_digits(upper, target):
        child = literal_step(word, digit)
        if child >= word:
            raise AssertionError(f"digit {digit} failed to decrease {word}")
        word = child
        steps += 1
    if word != target or not steps:
        raise AssertionError(f"path from {upper} to {target} ended at {word}")
    return steps


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-width", type=int, default=8)
    width = parser.parse_args().max_width
    if width < 0:
        parser.error("--max-width must be nonnegative")
    words = list(slope_words(width))
    targets = [word for word in words if is_normal(word)]
    pairs = longest = 0
    for upper in words:
        for target in targets:
            if target < upper:
                longest = max(longest, replay(upper, target))
                pairs += 1
    print(f"maximum input width: {width}")
    print(f"upper words (including empty): {len(words)}")
    print(f"normal targets (including empty): {len(targets)}")
    print(f"strict pairs replayed: {pairs}")
    print(f"longest path in individual expansions: {longest}")


if __name__ == "__main__":
    main()
