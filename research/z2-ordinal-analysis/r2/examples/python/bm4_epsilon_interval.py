"""Recognize the epsilon interval of a generated nonunit BM4 core.

Columns are padded to a common height within each word. The endpoint
certificate is a changed-expansion history from the seed one row taller.
"""
from itertools import count, product
from bm4_native_hardy_check import recognize, seed, step


def letters(height):
    return ((1, 1) + (0,) * (height - 2),
            (2,) + (0,) * (height - 1),
            (3,) + (0,) * (height - 1))


def generated_core(word):
    if len(word) < 2:
        return False
    h = len(word[0])
    if h < 2 or word[0] != (0,) * h:
        return False
    one = (1,) + (0,) * (h - 1)
    return (all(len(c) == h and all(type(x) is int and x >= 0 for x in c)
                and c[0] > 0 and c != one for c in word[1:])
            and recognize(word) is not None)


def in_language(core, word):
    """Membership in nonempty prefixes of core followed by (t u*)*."""
    if not word:
        return False
    t, u, _ = letters(len(core[0]))
    common = 0
    while common < min(len(core), len(word)) and core[common] == word[common]:
        common += 1
    if len(word) == common:
        return True
    # The suffix must begin at a t in the final t/u run, and the part
    # preceding that t must match a nonempty prefix of the given core.
    start = len(word)
    while start and word[start - 1] in (t, u):
        start -= 1
    return any(word[i] == t for i in range(max(1, start), min(common + 1, len(word))))


def endpoint(core):
    """Return (L, path) for the core at epsilon_(eta + omega^omega)."""
    if not generated_core(core):
        raise ValueError("expected a generated nonunit core in rectangular column notation")
    t, u, v = letters(len(core[0]))
    for width in count(2):
        for middle in product((t, u), repeat=width-2):
            suffix = (t,) + middle + (u, v)
            for cut in range(1, len(core)+1):
                anchor = core[:cut]
                candidate = anchor + suffix
                if candidate <= core:
                    continue
                history = recognize(candidate)
                if history is not None:
                    return candidate, history
