"""Search for the first generated core outside a forest interval.

The input promise is a generated nonunit BM4 core K. endpoint(K) searches
all depths; endpoint(K, d) searches with a fixed positive depth bound.
Termination and identification of the first excluded core use the forest
interval theorem (z2-matrix-forest-intervals.tex). The affine stream test
below is a decision procedure independently of that theorem. Digits in the
returned Limit replay from the indicated seed, with a trailing zero row on
the reported matrix as in bm4_native_hardy_check.recognize.
"""

from itertools import count

from bm4_epsilon_interval import generated_core
from bm4_native_hardy_check import recognize
from bm4_prefix_limits import Limit, columns_with_sum, expansion_stream


def _letter(column, depth):
    if not column or column[0] < 1 or (depth is not None and column[0] > depth):
        return False
    return column[1] == int(column[0] == 1) and not any(column[2:])


def _pad(word, height):
    return tuple(c + (0,) * (height - len(c)) for c in word)


def _canonical(word):
    """Remove the common trailing zero rows of a rectangular natural matrix."""
    if not word:
        return ()
    height = len(word[0])
    if any(len(c) != height or any(type(x) is not int or x < 0 for x in c)
           for c in word):
        raise ValueError("expected rectangular columns of natural numbers")
    support = max((j + 1 for c in word for j, x in enumerate(c) if x), default=0)
    return tuple(tuple(c[:support]) for c in word)


def in_language(core, word, depth=None):
    """Test a finite word. Both arguments use the same padded height ≥2."""
    for split in range(1, min(len(core), len(word)) + 1):
        if core[split - 1] != word[split - 1]:
            break
        previous = 0
        for c in word[split:]:
            if not _letter(c, depth) or c[0] > previous + 1:
                break
            previous = c[0]
        else:
            return True
    return False


def _all_letters(first, delta, depth):
    """Test every column first + n*delta, assuming natural coordinates."""
    if not _letter(first, depth) or any(delta[1:]):
        return False
    # Row one fixes the class: a root must keep first coordinate one.
    # A nonroot can grow forever precisely in the unbounded language.
    return delta[0] == 0 or (first[0] >= 2 and depth is None)


def stream_split(core, stream, depth=None):
    """Return a single cut certifying every nonempty prefix, or None.

    The stem and first partial period are checked literally. For each
    residue the inequality next(n) <= previous(n)+1 holds forever exactly
    when it holds at n=0 and the next slope is no larger. The last residue
    uses the first column of the next copy. Since there are finitely many
    cuts, a stream with parsable arbitrarily long prefixes has a fixed cut.
    """
    period = len(stream.block)
    stem = len(stream.initial)
    for split in range(1, len(core) + 1):
        if stream.column(split - 1) != core[split - 1]:
            break
        start = max(split, stem)
        previous = 0
        for pos in range(split, start + 1):
            c = stream.column(pos)
            if not _letter(c, depth) or c[0] > previous + 1:
                break
            previous = c[0]
        else:
            for pos in range(start, start + period):
                j = (pos - stem) % period
                c, following = stream.column(pos), stream.column(pos + 1)
                dc, df = stream.increment[j], stream.increment[(j + 1) % period]
                if (not _all_letters(c, dc, depth)
                        or following[0] > c[0] + 1 or df[0] > dc[0]):
                    break
            else:
                return split
    return None


def _forests(width, height, depth):
    """Enumerate the legal depth strings of exactly this length."""
    if width == 0:
        yield ()
        return
    alphabet = {d: (d, int(d == 1)) + (0,) * (height - 2)
                for d in range(1, (min(width, depth) if depth else width) + 1)}
    digits = [1] * width
    while True:
        yield tuple(alphabet[d] for d in digits)
        j = width - 1
        while j and digits[j] == min(len(alphabet), digits[j - 1] + 1):
            j -= 1
        if j == 0:
            return
        digits[j] += 1
        digits[j + 1:] = [1] * (width - j - 1)


def endpoint(core, depth=None):
    """Return a Limit(matrix, seed_height, digits) in minimal row height.

    Common trailing all-zero rows of the input do not affect any field.
    """
    if depth is not None and (type(depth) is not int or depth <= 0):
        raise ValueError("depth must be a positive integer or None")
    core = _canonical(core)
    if not generated_core(core):
        raise ValueError("expected a generated nonunit BM4 core")
    original_height = len(core[0])
    # The zero child is the word before its final column. It is in D, hence
    # has the form prefix(K) + forest. Dovetail its forest length, extra
    # height, and terminal column sum. No bound on any of them is assumed.
    for size in count(1):
        for extra in range(size):
            h = original_height + extra
            anchor = _pad(core, h)
            for width in range(size - extra):
                terminal_sum = size - extra - width
                for forest in _forests(width, h, depth):
                    for split in range(1, len(core) + 1):
                        prefix = anchor[:split] + forest
                        for last in columns_with_sum(h, terminal_sum):
                            if last[0] == 0 or (extra and last[-1] == 0):
                                continue
                            if last[0] == 1 and not any(last[1:]):
                                continue
                            candidate = prefix + (last,)
                            if candidate <= anchor or in_language(anchor, candidate, depth):
                                continue
                            stream = expansion_stream(candidate)
                            if stream is None or stream_split(anchor, stream, depth) is None:
                                continue
                            normalized = _canonical(candidate)
                            digits = recognize(normalized)
                            if digits is not None:
                                return Limit(normalized, len(normalized[0]) + 1, digits)
