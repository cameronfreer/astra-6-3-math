"""Finite checks for the native diagonal cuts and the pair-word stage formula."""

from itertools import product

from bm4_parent_forests import depths, expand, parents
from bm4_native_hardy_check import step


def root_stage(word):
    least_depth = None
    stage = 0
    for depth, level in word:
        if least_depth is None or depth <= least_depth:
            least_depth = depth
            stage = max(stage, level)
    return stage


def block_stage(word):
    if not word:
        return 0
    depth = min(d for d, _ in word)
    last_root = max(i for i, (d, _) in enumerate(word) if d == depth)
    return max(block_stage(word[:last_root]), word[last_root][1])


def check_pair_words():
    count = 0
    for length in range(6):
        for word in product(tuple(product(range(3), repeat=2)), repeat=length):
            assert root_stage(word) == block_stage(word)
            suffix_stage = max((root_stage(word[i:]) for i in range(length)), default=0)
            assert suffix_stage == max((b for _, b in word), default=0)
            count += 1
    return count


def check_native_moves():
    transitions = 0
    for height in range(1, 6):
        for j in range(1, 6):
            diagonal = tuple((i,) * height for i in range(j + 1))
            frontier = {diagonal}
            for _ in range(4):
                children = set()
                for word in frontier:
                    forest = parents(word)
                    assert depths(forest) == word
                    if not word:
                        continue
                    for digit in range(4):
                        child = depths(expand(forest, digit))
                        assert child == step(word, digit)
                        # Every last-row entry has an occurrence strictly before
                        # the final column of the parent.
                        assert {c[-1] for c in child} <= {c[-1] for c in word[:-1]}
                        assert max((c[-1] for c in child), default=0) < j
                        for k in range(j + 1):
                            boundary = tuple((i,) * height for i in range(k + 2))
                            assert (child < boundary) == all(c[-1] <= k for c in child)
                        if height == 2:
                            assert root_stage(child) == 0
                        if len(child) <= 40:
                            children.add(child)
                        transitions += 1
                frontier = children
    return transitions


if __name__ == "__main__":
    print(f"{check_pair_words()} arbitrary pair words; {check_native_moves()} native expansions")
