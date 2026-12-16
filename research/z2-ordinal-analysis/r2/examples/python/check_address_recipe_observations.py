"""Finite checks of BM4AddressRecipes.footprintRead, trimmed_same and minimumFloor.

The Ty clauses below follow Z2BM4/Source/IntrinsicQuantified.lean. Both
sorts of the address world have natural-number carriers. We observe the
constructor tree, including the two operands of an equality, not its truth.
"""

from itertools import product
from random import Random


N, S = 'num', 'set'
FREE = (N, S, N, S, S)  # distinguished recipe argument first
BOT = ('bot',)


def variable(scope, index, sort):
    return scope, index, sort


def term_value(t, free, bound):
    match t:
        case ('zero',):
            return 0
        case ('free', i, sort) | ('bound', i, sort):
            declared, value = (free if t[0] == 'free' else bound)[i]
            assert declared == sort
            return value
        case ('succ', a):
            return term_value(a, free, bound) + 1
        case ('add', a, b):
            return term_value(a, free, bound) + term_value(b, free, bound)
        case ('mul', a, b):
            return term_value(a, free, bound) * term_value(b, free, bound)
    raise ValueError(t)


def proc(a, b):
    return 'proc', a, b


def neg(a):
    return proc(a, BOT)


def read(form, free, bound=()):
    op, *args = form
    if op == 'falsum':
        return BOT
    if op == 'truth':
        return proc(BOT, BOT)
    if op == 'mem':
        return ('mem', *(term_value(t, free, bound) for t in args))
    if op == 'eq':
        sort, x, y = args
        return 'eq', sort, term_value(x, free, bound), term_value(y, free, bound)
    if op in ('forall', 'exists'):
        sort, body = args

        def specialize(x):
            tag = read(body, free, ((sort, x),) + bound)
            return tag if op == 'forall' else neg(tag)

        tag = ('all', sort, specialize)
        return tag if op == 'forall' else neg(tag)
    a = read(args[0], free, bound)
    if op == 'neg':
        return neg(a)
    b = read(args[1], free, bound)
    if op == 'imp':
        return proc(a, b)
    if op == 'conj':
        return neg(proc(a, neg(b)))
    if op == 'disj':
        return proc(neg(a), neg(neg(b)))
    if op == 'iff':
        return neg(proc(proc(a, b), neg(proc(b, a))))
    raise ValueError(form)


def observe(tag, binder_value, path=()):
    match tag:
        case ('all', sort, body):
            return 'all', sort, observe(body(binder_value(sort, path)), binder_value, path + (2,))
        case ('proc', a, b):
            return proc(observe(a, binder_value, path + (0,)), observe(b, binder_value, path + (1,)))
        case ('kont', a):
            return 'kont', observe(a, binder_value, path + (0,))
        case _:
            return tag


def footprint(observation):
    match observation:
        case ('eq', 'set', x, y):
            return max(x, y)
        case ('mem', _, x):
            return x
        case ('proc', a, b):
            return max(footprint(a), footprint(b))
        case ('all', _, body) | ('kont', body):
            return footprint(body)
        case ('eq', 'num', _, _) | ('bot',):
            return 0
    raise ValueError(observation)


def support(form, free, bound=()):
    match form:
        case ('truth',) | ('falsum',) | ('eq', 'num', _, _):
            return 0
        case ('mem', _, x):
            return term_value(x, free, bound)
        case ('eq', 'set', x, y):
            return max(term_value(x, free, bound), term_value(y, free, bound))
        case ('neg', a):
            return support(a, free, bound)
        case ('forall', s, a) | ('exists', s, a):
            return support(a, free, ((s, 0),) + bound)
        case (op, a, b) if op in ('imp', 'conj', 'disj', 'iff'):
            return max(support(a, free, bound), support(b, free, bound))
    raise ValueError(form)


def arrow(r, s):
    return max(r, s + 1) + 1


def source_rank(form):
    op, *parts = form
    if op in ('falsum', 'eq', 'mem'):
        return 0
    if op == 'truth':
        return arrow(0, 0)
    if op in ('exists', 'forall'):
        d = source_rank(parts[1])
        return d + 2 if op == 'forall' else arrow(arrow(d, 0) + 2, 0)
    r = source_rank(parts[0])
    if op == 'neg':
        return arrow(r, 0)
    s = source_rank(parts[1])
    return {'imp': arrow(r, s), 'conj': arrow(arrow(r, arrow(s, 0)), 0),
            'disj': arrow(arrow(r, 0), arrow(arrow(s, 0), 0)),
            'iff': arrow(arrow(arrow(r, s), arrow(arrow(s, r), 0)), 0)}[op]


def observed_rank(tag):
    match tag:
        case ('all', _, body):
            return observed_rank(body) + 2
        case ('kont', body):
            return observed_rank(body) + 1
        case ('proc', a, b):
            return arrow(observed_rank(a), observed_rank(b))
        case _:
            return 0


def corpus():
    rng = Random(20261206)

    def term(sort, context, depth):
        options = [variable('bound', i, s) for i, s in enumerate(context) if s == sort]
        options += [variable('free', i, s) for i, s in enumerate(FREE[:4]) if s == sort]
        if sort == N:
            options.append(('zero',))
            if depth:
                a, b = (term(N, context, depth - 1) for _ in range(2))
                options.extend([('succ', a), ('add', a, b), ('mul', a, b)])
        return rng.choice(options)

    def formula(context, depth):
        ops = ['truth', 'falsum', 'mem', 'eq']
        op = rng.choice(ops if not depth else ops + ['neg','imp','conj','disj','iff','forall','exists'])
        if op in ('truth', 'falsum'):
            return (op,)
        if op == 'mem':
            return op, term(N, context, 2), term(S, context, 0)
        if op == 'eq':
            s = rng.choice((N, S))
            return op, s, term(s, context, 2), term(s, context, 2)
        if op in ('forall', 'exists'):
            s = rng.choice((N, S))
            return op, s, formula((s,) + context, depth - 1)
        if op == 'neg':
            return op, formula(context, depth - 1)
        return op, formula(context, depth - 1), formula(context, depth - 1)

    examples = {formula((), 4) for _ in range(220)}
    x, y = variable('free', 0, N), variable('free', 1, S)
    examples.add(('mem', ('mul', ('succ', x), ('add', ('zero',), x)), y))
    examples.add(('forall', S, ('exists', N, ('mem', variable('bound', 0, N), variable('bound', 1, S)))))
    examples.add(('eq', S, y, variable('free', 4, S)))  # positive control for the high address
    return sorted(examples, key=repr)


def zero_binders(_sort, _path):
    return 0


def varied_binders(sort, path):
    return 23 * (sort == S) + 1 + sum((i + 1) * (v + 1) for i, v in enumerate(path))


def polynomial(t, arity):
    """Independent sparse monomial expansion of a numerical term."""
    match t:
        case ('zero',):
            return {}
        case ('free', i, 'num'):
            return {tuple(int(j == i) for j in range(arity)): 1}
        case ('succ', p):
            result = polynomial(p, arity)
            constant = (0,) * arity
            result[constant] = result.get(constant, 0) + 1
            return result
        case ('add', p, q):
            result = polynomial(p, arity)
            for term, coeff in polynomial(q, arity).items():
                result[term] = result.get(term, 0) + coeff
            return result
        case ('mul', p, q):
            result = {}
            left, right = polynomial(p, arity), polynomial(q, arity)
            for a, v in left.items():
                for b, w in right.items():
                    term = tuple(u + t for u, t in zip(a, b, strict=True))
                    result[term] = result.get(term, 0) + v * w
            return result
    raise ValueError(t)


def specialized_equal(p, q, arity):
    """BM4AddressConversion.samePolynomial, evaluating each substitution lazily."""
    if not arity:
        return p(()) == q(())

    def with_base(values):
        at_one = (1,) + values
        return (2 + p(at_one) + q(at_one),) + values

    return specialized_equal(lambda v: p(with_base(v)), lambda v: q(with_base(v)), arity - 1)


def check_polynomials():
    x, y = (variable('free', i, N) for i in range(2))
    basic = [('zero',), ('succ', ('zero',)), x, y, ('succ', x)]
    terms = basic + [(op, a, b) for op in ('add', 'mul') for a, b in product(basic, repeat=2)]
    terms.extend([('mul', x, ('add', x, y)), ('add', ('mul', x, x), ('mul', x, y))])

    def scalar(t):
        return lambda values: term_value(t, tuple((N, v) for v in values), ())

    checks = positive = 0
    for i, a in enumerate(terms):
        for b in terms[i:]:
            expected = polynomial(a, 2) == polynomial(b, 2)
            assert specialized_equal(scalar(a), scalar(b), 2) == expected
            checks += 1
            positive += expected
    return checks, positive


def payload_bound(tag):
    match tag:
        case ('bot',):
            return 0
        case ('mem', x, y) | ('eq', _, x, y):
            return max(x, y)
        case ('proc', a, b):
            return max(payload_bound(a), payload_bound(b))
        case ('all', _, body) | ('kont', body):
            return payload_bound(body)
    raise ValueError(tag)


def recover_family(family):
    """Two observations recover constructor trees with sparse polynomial payloads.

    Variable zero is the numerical family argument. Along any path the next
    variable is the next binder. `family` exposes only Ty constructors and
    callable binders; this function has no access to its formula or terms.
    """
    at_two = observe(family(2), lambda _s, _p: 2)
    bound = payload_bound(at_two)
    coefficient_base = max(2, bound + 1)
    # A nonzero monomial of total degree d contributes at least 2**d.
    exponent_base = max(2, bound.bit_length())
    largest_arity = 0
    largest_bits = 0

    def decode(code, sorts, expected_sort):
        nonlocal largest_arity, largest_bits
        largest_arity = max(largest_arity, len(sorts))
        largest_bits = max(largest_bits, code.bit_length())
        result = {}
        degree = 0
        while code:
            code, coeff = divmod(code, coefficient_base)
            if coeff:
                monomial = []
                index = degree
                for _ in sorts:
                    index, power = divmod(index, exponent_base)
                    monomial.append(power)
                assert index == 0
                if expected_sort == S and any(monomial):
                    # Set terms can only name one in-scope set argument.
                    assert coeff == sum(monomial) == 1 and sorts[monomial.index(1)] == S
                if expected_sort == N:
                    assert all(power == 0 or sort == N for power, sort in zip(monomial, sorts, strict=True))
                result[tuple(monomial)] = coeff
            degree += 1
        if expected_sort == S:
            assert len(result) <= 1
        return result

    def walk(small, big, sorts):
        assert small[0] == big[0]
        match big:
            case ('bot',):
                return BOT
            case ('mem', x, y):
                return 'mem', decode(x, sorts, N), decode(y, sorts, S)
            case ('eq', s, x, y):
                assert s == small[1]
                return 'eq', s, decode(x, sorts, s), decode(y, sorts, s)
            case ('proc', a, b):
                return proc(walk(small[1], a, sorts), walk(small[2], b, sorts))
            case ('kont', a):
                return 'kont', walk(small[1], a, sorts)
            case ('all', s, body):
                assert s == small[1]
                new_value = coefficient_base ** (exponent_base ** len(sorts))
                return 'all', s, walk(small[2], body(new_value), sorts + (s,))
        raise ValueError(big)

    result = walk(at_two, family(coefficient_base), (N,))
    return result, largest_arity, largest_bits


def restored_view(tag, values, binder_value, path=()):
    def value(p):
        total = 0
        for powers, coeff in p.items():
            for argument, power in zip(values, powers, strict=True):
                coeff *= argument ** power
            total += coeff
        return total

    match tag:
        case ('bot',):
            return BOT
        case ('eq', s, x, y):
            return 'eq', s, value(x), value(y)
        case ('mem', x, y):
            return 'mem', value(x), value(y)
        case ('proc', a, b):
            return proc(restored_view(a, values, binder_value, path + (0,)),
                        restored_view(b, values, binder_value, path + (1,)))
        case ('kont', a):
            return 'kont', restored_view(a, values, binder_value, path + (0,))
        case ('all', s, a):
            val = binder_value(s, path)
            return 'all', s, restored_view(a, values + (val,), binder_value, path + (2,))
    raise ValueError(tag)


def check_recovery():
    x, addr = variable('free', 0, N), variable('free', 1, S)
    bx, bs = variable('bound', 0, N), variable('bound', 0, S)
    forms = [
        ('falsum',), ('truth',), ('eq', N, ('zero',), ('mul', ('zero',), x)),
        ('mem', ('mul', x, ('succ', x)), addr),
        ('forall', S, ('eq', S, addr, bs)), ('forall', S, ('eq', S, addr, addr)),
        ('exists', N, ('eq', N, ('add', bx, x), ('mul', bx, x))),
        ('iff', ('mem', x, addr), ('exists', S, ('mem', x, bs))),
        ('forall', S, ('exists', N, ('mem', ('mul', ('succ', bx), x), variable('bound', 1, S)))),
        ('exists', N, ('forall', N, ('eq', N, ('add', variable('bound', 1, N), bx), ('mul', x, bx)))),
    ]
    recovered = checks = largest_arity = largest_bits = 0
    for address in (0, 3):
        trees = []
        for form in forms:
            def family(argument):
                return read(form, ((N, argument), (S, address)))

            tree, arity, bits = recover_family(family)
            trees.append(tree)
            largest_arity, largest_bits = max(arity, largest_arity), max(bits, largest_bits)
            recovered += 1
            for argument in (0, 1, 4, 9):
                for assignment in (zero_binders, varied_binders, lambda s, p: (len(p) + (s == N)) % 3):
                    assert restored_view(tree, (argument,), assignment) == observe(family(argument), assignment)
                    checks += 1
        assert trees[4] != trees[5]  # set-binder payload vs fixed address, including zero
    return recovered, checks, largest_arity, largest_bits


def main():
    forms = corpus()
    floors = conversions = genuine_clips = 0
    ranks = set()
    for form in forms:
        rank = source_rank(form)
        ranks.add(rank)
        for numbers, sets in product(((0, 3), (7, 9)), ((0, 0, 511), (2, 5, 701), (13, 4, 997))):
            env = tuple(zip(FREE, (numbers[0], sets[0], numbers[1], sets[1], sets[2]), strict=True))
            floor = support(form, env)
            tag = read(form, env)
            old = observe(tag, zero_binders)
            assert floor == footprint(old) and rank == observed_rank(old)
            assert footprint(('kont', old)) == floor
            assert floor == support(form, ((N, 0),) + env[1:])
            varied = observe(tag, varied_binders)
            floors += 1
            for limit in {0, max(0, floor-1), floor, floor+1, max(sets)}:
                trimmed = tuple((s, 0 if s == S and x > limit else x) for s, x in env)
                assert all(x <= limit for s, x in trimmed if s == S)
                new = read(form, trimmed)
                assert (old == observe(new, zero_binders)) == (floor <= limit)
                if floor <= limit:
                    assert varied == observe(new, varied_binders)
                    genuine_clips += trimmed != env
                conversions += 1
    print(f'{len(forms)} formulas; {len(ranks)} observed ranks from {min(ranks)} to {max(ranks)}')
    print(f'{floors} footprint and rank comparisons; {conversions} clipping checks, '
          f'including {genuine_clips} family-preserving changes to assignments')
    pairs, positives = check_polynomials()
    print(f'{pairs} polynomial pairs matched sparse coefficients against the source specialization; '
          f'{positives} equal pairs')
    recovered, checks, arity, bits = check_recovery()
    print(f'{recovered} adaptive family recoveries; {checks} independent replays, '
          f'at most {arity} variables and {bits} bits in a sampled payload')


if __name__ == '__main__':
    main()
