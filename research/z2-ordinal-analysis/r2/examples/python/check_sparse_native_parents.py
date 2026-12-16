"""Check direct parent edges after one native Bashicu expansion.

For each raw matrix A, let Par(A) contain only the immediate parent
edges in each row. Execute the genuine native pivot on this sparse graph
and verify Par(A[q]) ⊆ moved graph ⊆ Anc(A[q]). On a terminal column,
the graph move is deletion. Compare in the original row palette even
when the literal native expansion trims its bottom zero rows.

Inputs comprise all 6,561 two-row width-4 arrays over {0,1,2}, together
with 2,000 reproducibly sampled three-row width-8 arrays over {0,...,4}.
The arrays may be nongenerated. Test digits 0, 1 and 3 for each.
"""

from itertools import product
from random import Random

from bm4_native_hardy_check import step
from check_graph_native_pivot_compiler import graph_move, mask, normalize, padded
from check_rectangular_graph_moves import row_tables


def direct_graph(word, height):
    if not word:
        return (frozenset(),) * height
    _, parents = row_tables(padded(word, height))
    return tuple(frozenset((p, j) for j, p in enumerate(row) if p is not None)
                 for row in parents)


def check(words, height):
    arrays = deletions = copies = extra = 0
    for raw in words:
        arrays += 1
        word = normalize(raw)
        source = direct_graph(word, height)
        last = len(word) - 1
        pivot = next(((p, k) for k in reversed(range(height))
                      for p, j in source[k] if j == last), None)
        for digit in (0, 1, 3):
            action = None if pivot is None else (*pivot, digit)
            moved = graph_move(source, len(word), action)
            child = normalize(step(word, digit))
            direct = direct_graph(child, height)
            full = mask(child, height)
            for k in range(height):
                if not direct[k] <= moved[k] <= full[k]:
                    raise AssertionError((raw, action, k, direct[k] - moved[k],
                                          moved[k] - full[k]))
            if pivot is None:
                deletions += 1
            else:
                copies += 1
            extra += moved != direct
    return arrays, deletions, copies, extra


def main():
    two = product(tuple(product(range(3), repeat=2)), repeat=4)
    rng = Random(220)
    three = (tuple(tuple(rng.randrange(5) for _ in range(3)) for _ in range(8))
             for _ in range(2000))
    total = 0
    for name, height, words in (("exhaustive", 2, two), ("sampled", 3, three)):
        arrays, terminal, pivot, extra = check(words, height)
        total += terminal + pivot
        print(f"{name}, {height} rows: {arrays} arrays, {terminal} terminal "
              f"moves, {pivot} pivot moves, {extra} targets with extra ancestry edges")
    print(f"{total} direct-parent and upper-containment checks passed")


if __name__ == "__main__":
    main()
