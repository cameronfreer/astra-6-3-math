"""Check an ordinary allocation with an all-set or all-number callback.

The signature is forall s, bot. Each call takes one continuation reference.
Slot 0 is the incoming continuation. Stored slots 1 and 2 are callee
references, and slots 3 and 4 are continuations, in the order captured.
References are heap indices. Relocating columns is independent of renaming
set values and preserves the stored logical address.

The two paths implement the equations in IntrinsicCopyNames.lean (code,
record, inParam, outParam), IntrinsicStoredValue.lean (Value.rename),
and IntrinsicStoredAllocation.lean (install). No Lean runtime is invoked.
"""

from dataclasses import dataclass, replace
from itertools import permutations, product


@dataclass(frozen=True)
class Body:
    sort: str
    test: int
    otherwise: int
    argument_slots: tuple

    def specialize(self, parameter):
        if parameter == self.test:
            return 1, parameter, self.argument_slots[0]
        return 2, self.otherwise, self.argument_slots[1]


@dataclass(frozen=True)
class Record:
    signature: str
    column: int
    address: int
    grade: int
    captures: tuple = ()
    body: Body | None = None


def permute(permutation, sort, value):
    if sort == 'set' and 0 < value <= len(permutation):
        return permutation[value - 1]
    return value


def inverse(permutation):
    return tuple(permutation.index(i) + 1 for i in range(1, len(permutation) + 1))


def rename_body(body, permutation):
    return replace(body, test=permute(permutation, body.sort, body.test),
                   otherwise=permute(permutation, body.sort, body.otherwise))


def relocate(column):
    return column + 10 if column >= 2 else column


def copy_heap(heap, permutation):
    return tuple(replace(record, column=relocate(record.column),
                         body=rename_body(record.body, permutation) if record.body else None)
                 for record in heap)


def install(heap, environment, slots, body, column, address, grade):
    captures = tuple(environment[i] for i in slots)
    expected = (body.sort, body.sort, 'kont', 'kont')
    assert tuple(heap[i].signature for i in captures) == expected
    record = Record(body.sort, column, address, grade, captures, body)
    return heap + (record,), (len(heap),) + environment


def enter(heap, record_index, param, incoming):
    record = heap[record_index]
    target, operand, arg = record.body.specialize(param)
    slots = (incoming,) + record.captures
    assert heap[slots[target]].signature == record.signature
    assert heap[slots[arg]].signature == 'kont'
    return record.grade, slots[target], operand, slots[arg]


def check():
    installs = calls = aliases = inverse_controls = order_controls = 0
    environment = (2, 0, 3, 1, 0, 2)
    for sort in ('num', 'set'):
        heap = tuple(Record(tag, i, i + 30, 2) for i, tag in enumerate((sort, sort, 'kont', 'kont')))
        for slots in product((1, 3, 4), (1, 3, 4), (0, 2, 5), (0, 2, 5)):
            captures = tuple(environment[i] for i in slots)
            for arg_slots in ((0, 3), (3, 4), (4, 0)):
                body = Body(sort, test=1, otherwise=2, argument_slots=arg_slots)
                original, old_env = install(heap, environment, slots, body, 5, 91, 4)
                for permutation in permutations((1, 2, 3)):
                    copied = copy_heap(original, permutation)
                    allocated, new_env = install(copy_heap(heap, permutation), environment, slots,
                                                 rename_body(body, permutation), relocate(5), 91, 4)
                    assert allocated == copied and old_env == new_env
                    assert copied[-1].captures == captures
                    aliases += len(set(captures)) < len(captures)
                    installs += 1
                    undo = inverse(permutation)
                    for param, incoming in product(range(5), (2, 3)):
                        # Literal record-copy rule: specialize the old body at
                        # inParam, then apply the code-copy rule to its call.
                        old_param = permute(undo, sort, param)
                        grade, target, out, arg = enter(original, old_env[0], old_param, incoming)
                        expected = grade, target, permute(permutation, sort, out), arg
                        actual = enter(copied, new_env[0], param, incoming)
                        assert actual == expected
                        assert copied[target].address == original[target].address
                        calls += 1
                        wrong = enter(original, old_env[0], permute(permutation, sort, param), incoming)
                        inverse_controls += (wrong[0], wrong[1], permute(permutation, sort, wrong[2]), wrong[3]) != actual
                        swapped = replace(copied[-1], captures=(captures[1], captures[0], *captures[2:]))
                        order_controls += enter(copied[:-1] + (swapped,), new_env[0], param, incoming) != actual
    assert inverse_controls and order_controls
    print(f'{installs} allocation/copy squares ({aliases} with aliases), {calls} copied applications')
    print(f'{inverse_controls} applications detect using forward in place of inverse; '
          f'{order_controls} detect exchanging the captured callees')


if __name__ == '__main__':
    check()
