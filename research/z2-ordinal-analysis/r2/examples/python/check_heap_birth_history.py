"""Replay numeric reference actions and compare lazy birth records to eager copies.

Action codes follow the eight cases in BM4DeclarationSteps.Action. Records,
lists of indices, and the copy pivot and block width are caller-supplied.
This is the reference projection of a typed action stream. It does not
decide typing, matrix geometry, action availability or oracle legality.
"""
from dataclasses import dataclass, replace


CALL, UNPACK, ORDINARY, PACK, FRESH, BATCH, FIRST, NEXT = range(8)


def swap(name, pivot, width):
    offset = name - (pivot + 1)
    if 0 <= offset < width:
        return name + width
    if width <= offset < 2 * width:
        return name - width
    return name


@dataclass(frozen=True)
class Ref:
    address: int
    word: tuple = ()


class BirthHeap:
    def __init__(self):
        self.births = []
        self.env = ()

    def add(self, kind, column, captures):
        address = len(self.births)
        self.births.append((kind, column, captures))
        self.env = (Ref(address),) + self.env

    def children(self, ref):
        return tuple(Ref(old.address, old.word + ref.word)
                     for old in self.births[ref.address][2])

    def locate(self, slot, path=()):
        ref = self.env[slot]
        for index in path:
            ref = self.children(ref)[index]
        return ref

    def column(self, ref):
        pos = self.births[ref.address][1]
        for pivot, width in ref.word:
            if pos >= pivot:
                pos += width
        return pos

    def step(self, action):
        op, *args = action
        if op == CALL:
            target, operands = args
            self.env = tuple(self.env[i] for i in operands) + self.children(self.env[target])
        elif op == UNPACK:
            key, token, caller, pivot, width = args
            marker, payload = self.children(self.env[token])
            assert self.births[self.env[token].address][0] == PACK
            # StoredLookup.Contents.keyAt compares columns, not histories.
            assert self.column(marker) == self.column(self.env[key]) and width > 0
            self.env = self.env[caller], Ref(payload.address, payload.word + ((pivot, width),))
        elif op == BATCH:
            for col, slots in args[0]:
                self.add(ORDINARY, col, tuple(self.env[i] for i in slots))
        elif op in (FRESH, FIRST, NEXT):
            self.add(op, args[0], ())
        elif op in (ORDINARY, PACK):
            col, slots = args
            self.add(op, col, tuple(self.env[i] for i in slots))
        else:
            raise ValueError(action)


@dataclass(frozen=True)
class Node:
    address: int
    kind: int
    column: int
    names: tuple
    children: tuple
    history: tuple = ()


def eager_copy(node, pivot, width):
    return replace(node, column=node.column + (width if node.column >= pivot else 0),
                   names=tuple(swap(y, pivot, width) for y in node.names),
                   children=tuple(eager_copy(c, pivot, width) for c in node.children),
                   history=node.history + ((pivot, width),))


class DirectHeap:
    def __init__(self):
        self.env = []
        self.next_address = 0

    def step(self, action):
        op = action[0]
        if op == CALL:
            target = self.env[action[1]]
            self.env = [self.env[i] for i in action[2]] + list(target.children)
        elif op == UNPACK:
            _, key, token, caller, pivot, width = action
            marker, value = self.env[token].children
            assert marker.column == self.env[key].column
            self.env = [self.env[caller], eager_copy(value, pivot, width)]
        else:
            if op == BATCH:
                entries = action[1]
            elif op in (PACK, ORDINARY):
                entries = [(action[1], action[2])]
            else:
                assert op in (FRESH, FIRST, NEXT)
                entries = [(action[1], ())]
            for column, slots in entries:
                kids = tuple(self.env[i] for i in slots)
                kind = ORDINARY if op == BATCH else op
                self.env.insert(0, Node(self.next_address, kind, column, tuple(range(16)), kids))
                self.next_address += 1


def run(actions):
    lazy, direct = BirthHeap(), DirectHeap()
    observations = 0
    reversed_detected = False
    for action in actions:
        direct.step(action)
        lazy.step(action)
        assert len(lazy.env) == len(direct.env) and len(lazy.births) == direct.next_address
        for slot, root in enumerate(direct.env):
            pending = [((), root)]
            while pending:
                path, old = pending.pop()
                ref = lazy.locate(slot, path)
                assert (ref.address, ref.word) == (old.address, old.history)
                kind, col, captures = lazy.births[ref.address]
                assert kind == old.kind and len(captures) == len(old.children)
                names = list(range(16))
                inverse = list(old.names)
                for pivot, width in ref.word:
                    col += width if col >= pivot else 0
                    names = [swap(y, pivot, width) for y in names]
                for pivot, width in reversed(ref.word):
                    inverse = [swap(y, pivot, width) for y in inverse]
                assert (col, tuple(names)) == (old.column, old.names)
                assert inverse == list(range(16))
                reversed_detected |= names != inverse and any(
                    names[j] < 16 and names[names[j]] != j for j in range(16))
                observations += 1
                pending.extend((path + (i,), child) for i, child in enumerate(old.children))
    return observations, reversed_detected


def main():
    # Batches are sequential. The second allocation captures the first
    # twice, the next captures both predecessors. Empty batches stay put.
    runs = checks = asymmetries = 0
    for first_width in range(1, 5):
        for second_width in range(1, 5):
            for duplicate in (0, 1):
                actions = [(FRESH, 0), (FIRST, 1), (NEXT, 2), (BATCH, ()),
                           (BATCH, ((3, (1, 1)), (4, (0, 0)), (5, (1, 0, duplicate)))),
                           (ORDINARY, 6, (5, 0)),       # caller captures marker and spare continuation
                           (PACK, 7, (6, 1)),          # token contains marker and batch's final record
                           (UNPACK, 7, 0, 1, 0, first_width),
                           (CALL, 0, (1,)),             # copied payload, original marker, spare
                           (ORDINARY, 8, (0, 0, 1)),    # new parent captures an already copied value
                           (PACK, 9, (2, 0)),
                           (UNPACK, 3, 0, 4, 1, second_width),
                           (CALL, 1, (0, 0))]           # repeated actuals precede saved fields
                count, detected = run(actions)
                runs += 1
                checks += count
                asymmetries += detected
    assert asymmetries > 0
    print(f'{runs} streams, {runs * len(actions)} actions, {checks} path lookups; '
          f'{asymmetries} streams distinguish forward and inverse copy words')


if __name__ == '__main__':
    main()
