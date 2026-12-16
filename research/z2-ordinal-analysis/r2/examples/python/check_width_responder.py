"""Check the optimal width-only BM4 responder with explicit changed edges."""
from functools import lru_cache
from bm4_native_hardy_check import seed, step


@lru_cache(maxsize=8192)
def child(word, digit):
    return step(word, digit)


def sample(height, depth=5, max_width=14):
    seen = {seed(height)}
    layer = set(seen)
    for _ in range(depth):
        new = {
            nxt
            for word in layer
            for digit in range(4)
            if len(nxt := child(word, digit)) <= max_width
        } - seen
        seen.update(new)
        layer = new
    return sorted(seen)


def main():
    comparisons = 0
    for h in range(1, 6):
        words = sample(h)
        for i, clock in enumerate(words):
            for challenge in words[:i]:
                digit = max(0, len(challenge) - 1)
                response = child(clock, digit)
                assert challenge <= response < clock, (challenge, clock, digit)
                comparisons += 1
    for w in range(33):
        challenge = ((0,),) * w
        least = max(0, w - 1)
        assert challenge <= child(seed(1), least)
        for k in range(least):
            assert child(seed(1), k) < challenge
    print(f"{comparisons} strict comparisons at heights 1 through 5; "
          "optimality at widths 0 through 32")


if __name__ == "__main__":
    main()
