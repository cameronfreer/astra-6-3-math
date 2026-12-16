"""Check generation paths and raw copying in Sections 3 and 5."""
from bm4_native_hardy_check import step, shift


def check(h, n):
    def col(x, y):
        return (x, y) + (0,) * (h - 2)

    p = tuple((i,) * h for i in range(n + 1))
    a = p + tuple(col(i, 1) for i in (1, 2, 3))
    c = a + (col(2, 1),)
    g = c + (col(3, 1),)

    # Each truncation is a sequence of legal digit-zero expansions.
    def truncate(word, width):
        assert len(word) >= width
        while len(word) > width:
            word = step(word, 0)
        return word

    word = a + (col(4, 1),)
    for end in [(4, 0), (3, 1), (3, 0), (2, 1)]:
        word = truncate(step(word, 1), len(word))
        assert word == a + (col(*end),)
    assert step(a + (col(3, 0),), 1) == g
    t = truncate(step(g, 1), len(g))
    assert t == c + (col(3, 0),)
    b = truncate(step(c, 1), len(a) + 2)
    for _ in range(h - 2):
        b = step(b, 1)
    assert b == a + (col(2, 0), col(3, 1))
    for q in range(8):
        assert step(t, q) == a + (col(2, 1),) * (q + 1)
        for k in range(5):
            e = a + (col(2, 1),) * k
            for z, block, delta in ((e + (col(2, 1),), e, 2),
                                     (e + (col(2, 1), col(3, 1)),
                                      e + (col(2, 1),), 3)):
                assert step(z, q) == tuple(v for i in range(q + 1)
                                           for v in shift(block, delta * i))
            for y in (p, p + (col(0, 0),), p + (col(0, 0), col(1, 0))):
                suffix = (col(2, 1),) + shift(y, 3)
                wide = e + suffix
                if y[-1][0]:
                    assert step(wide, q) == e + (col(2, 1),) + shift(step(y, q), 3)
                else:
                    assert step(wide, q) == e + suffix[:-1] * (q + 1)


if __name__ == "__main__":
    for height in range(2, 8):
        for length in range(2, 10):
            check(height, length)
    print("Checked generation, shift and copying for 48 diagonals, digits 0 through 7.")
