"""Operations on padded column words and finite BM4 histories."""
from bm4_native_hardy_check import step


def visited(start, digits):
    words = [start]
    for digit in digits:
        if digit < 0:
            raise ValueError("negative digit")
        nxt = step(words[-1], digit)
        if nxt == words[-1]:
            raise ValueError("stationary step")
        words.append(nxt)
    return words


def interpolate(start, target_digits, upper):
    """Delete from upper to a prefix, then copy a suffix of target_digits."""
    words = visited(start, target_digits)
    for i in range(len(words) - 1, -1, -1):
        prefix = words[i]
        if upper[:len(prefix)] == prefix:
            return (0,) * (len(upper) - len(prefix)) + tuple(target_digits[i:])
    raise ValueError("no visited word is a prefix of upper")


def shortest(start, target, fuel):
    digits = []
    current = start
    for _ in range(fuel):
        if current == target:
            break
        if current < target:
            return None
        for digit in range(max(1, len(target))):
            nxt = step(current, digit)
            if target <= nxt < current:
                digits.append(digit)
                current = nxt
                break
        else:
            return None
    return tuple(digits) if current == target else None


def width_residual(start, to_target):
    """One prescribed digit, and a witness from that child to the target."""
    if not to_target:
        raise ValueError("strict path required")
    words = visited(start, to_target)
    target = words[-1]
    digit = max(0, len(target) - 1)
    child = step(start, digit)
    if to_target[0] <= digit or child == words[1]:
        if child[:len(words[1])] != words[1]:
            raise ValueError("children do not have the required prefix")
        rest = (0,) * (len(child) - len(words[1])) + tuple(to_target[1:])
    else:
        rest = tuple(to_target[words.index(child, 1):])
    return digit, rest
