"""One finite identity certificate for the weakened crossing rule of Appendix F.

Use Python 3.10 or later. This is a small fragment of Q. Only zero, successor,
projections, composition, primitive recursion and the displayed proof rules
are used. No test identities, inequality axioms, tactics or numerical evaluator.
The implementation works on small in-memory tuples. It is an example, not a
resource bound on general proof checking. No code from a proof system for
second-order arithmetic is loaded.
"""
from __future__ import annotations


def require(condition, message):
    if not condition:
        raise ValueError(message)


# Variables are natural numbers. A term has the form (definition, *arguments).
# For recursions the counter is first, followed by the parameters. A step
# takes the previous counter, previous result and the same parameters.
Z, S = ("zero", 0), ("succ",)


def P(n, k):
    return ("proj", n, k)


def C(f, *gs):
    return ("comp", f, gs)  # nonempty tuples of inner functions


def R(b, f):
    return ("rec", b, f)


def arity(f):
    require(type(f) is tuple and len(f) > 0, "invalid definition")
    if f == S:
        return 1
    if f[0] == "zero":
        require(len(f) == 2 and type(f[1]) is int and f[1] >= 0, "zero arity")
        return f[1]
    require(len(f) == 3, "definition length")
    kind, g, h = f
    if kind == "proj":
        require(type(g) is int and type(h) is int and 0 <= h < g, "projection index")
        return g
    if kind == "comp":
        require(type(h) is tuple and len(h) > 0 and len(h) == arity(g), "composition length")
        n = arity(h[0])
        require(all(arity(t) == n for t in h), "composition arity")
        return n
    require(kind == "rec", "invalid definition tag")
    k = arity(g)
    require(arity(h) == k + 2, "step arity")
    return k + 1


def variables(t):
    if type(t) is int:
        require(t >= 0, "negative variable")
        return {t}
    require(type(t) is tuple and len(t) and arity(t[0]) == len(t) - 1, "term arity")
    return set().union(*(variables(v) for v in t[1:]))


def subst(t, replacements):
    if type(t) is int:
        return replacements.get(t, t)
    return (t[0], *(subst(s, replacements) for s in t[1:]))


def rhs(t):
    """Return one defining-equation instance. No simplification below the root."""
    require(type(t) is tuple, "cannot unfold a variable")
    f, *a = t
    if f[0] == "zero" and f[1] > 0:
        return (Z,)
    if f[0] == "proj":
        return a[f[2]]
    if f[0] == "comp":
        return (f[1], *((g, *a) for g in f[2]))
    require(f[0] == "rec", "no defining equation")
    counter, *pars = a
    if counter == (Z,):
        return (f[1], *pars)
    require(type(counter) is tuple and counter[0] == S, "unmatched counter")
    x = counter[1]
    return (f[2], x, (f, x, *pars), *pars)


def check(proof, goal):
    """Each line is (left, right, rule, *data). References start at zero."""
    previous = []

    def line(i):
        require(type(i) is int and 0 <= i < len(previous), "line number")
        return previous[i]

    for left, right, rule, *data in proof:
        variables(left)
        variables(right)
        if rule == "definition":
            require(not data and rhs(left) == right, "defining equation")
        elif rule == "refl":
            require(not data and left == right, "reflexivity")
        elif rule == "symm":
            i, = data
            require(line(i) == (right, left), "symmetry")
        elif rule == "trans":
            i, j = data
            a, b = line(i)
            c, d = line(j)
            require((left, right) == (a, d) and b == c, "transitivity")
        elif rule == "congr":
            require(type(left) is tuple and type(right) is tuple and left[0] == right[0],
                    "outer function")
            require([line(i) for i in data] == list(zip(left[1:], right[1:])), "arguments")
        elif rule == "subst":
            i, pairs = data
            sigma = {}
            for x, t in pairs:
                require(type(x) is int and x >= 0 and x not in sigma, "substitution domain")
                variables(t)
                sigma[x] = t
            require(tuple(subst(t, sigma) for t in line(i)) == (left, right), "substitution")
        elif rule == "unique":
            x, y, pars, f, base, first, second = data
            slots = (x, y, *pars)
            require(all(type(v) is int and v >= 0 for v in slots)
                    and len(slots) == len(set(slots)), "overlapping slots")
            require((variables(left) | variables(right)) <= {x, *pars}, "hidden parameter")
            require(variables(f) <= set(slots), "unlisted step variable")
            require(line(base) == tuple(subst(t, {x: (Z,)}) for t in (left, right)),
                    "initial values")
            for t, i in [(left, first), (right, second)]:
                require(line(i) == (subst(t, {x: (S, x)}), subst(f, {y: t})),
                        "not the same recursion")
        else:
            raise ValueError("rule name")
        previous.append((left, right))
    require(previous and previous[-1] == goal, "requested identity")


# The example uses width W(0) = 2, W(Sx) = W(x) + x. Define V similarly
# from zero. The argument proves W(x) = S(S(V(x))) by the uniqueness rule.
# Empty(W(x)) = 0 is the requested equation. Here + recurses on the left.
ZERO = (Z,)
ONE = (S, ZERO)
TWO = (S, ONE)
ADD = R(P(1, 0), C(S, P(3, 1)))
STEP = C(ADD, P(2, 1), P(2, 0))
W, V = R(C(S, C(S, Z)), STEP), R(Z, STEP)
EMPTY = R(C(S, Z), ("zero", 2))
X, Y = 0, 1
GOAL = ((EMPTY, (W, X)), ZERO)


def certificate():
    lines = []

    def add(*data):
        lines.append(data)
        return len(lines) - 1

    def unfold(t):
        return add(t, rhs(t), "definition")

    def refl(t):
        return add(t, t, "refl")

    def congr(f, *ids):
        return add((f, *(lines[i][0] for i in ids)),
                   (f, *(lines[i][1] for i in ids)), "congr", *ids)

    def symm(i):
        return add(lines[i][1], lines[i][0], "symm", i)

    def chain(i, *rest):
        for j in rest:
            i = add(lines[i][0], lines[j][1], "trans", i, j)
        return i

    def follow(i, count):
        for _ in range(count):
            i = chain(i, unfold(lines[i][1]))
        return i

    def twice(i):
        return congr(S, congr(S, i))

    def recurrence(f):
        u = (f, X)
        a = follow(unfold((f, (S, X))), 1)
        return chain(a, congr(ADD, unfold((P(2, 1), X, u)), unfold((P(2, 0), X, u))))

    def plus_succ(t):
        a = follow(unfold((ADD, (S, t), X)), 1)
        return chain(a, congr(S, unfold((P(3, 1), t, (ADD, t, X), X))))

    wx, vx = (W, X), (V, X)
    base = chain(follow(unfold((W, ZERO)), 1), congr(S, unfold((C(S, Z),))),
                 symm(twice(unfold((V, ZERO)))))
    step_w = recurrence(W)
    step_v = chain(twice(recurrence(V)), symm(congr(S, plus_succ(vx))),
                   symm(plus_succ((S, vx))))
    identity = add(wx, (S, (S, vx)), "unique", X, Y, (), (ADD, Y, X), base, step_w, step_v)
    follow(congr(EMPTY, identity), 2)
    return lines


def example():
    proof = certificate()
    check(proof, GOAL)
    print(f"Verified {len(proof)} equations. Empty(W(x)) = 0 with x free.")
    # Interchanging variables should work simultaneously.
    term = (ADD, X, Y)
    swap = (ADD, Y, X)
    values = [(term, term, "refl"), (swap, swap, "subst", 0, [(X, Y), (Y, X)])]
    check(values, (swap, swap))
    # These are faults in distinct parts of the checker.
    cut = next(i for i, p in enumerate(proof) if p[2] == "unique")
    u, v, rule, x, y, pars, f, b, l, r = proof[cut]

    def changed(*fields):
        return proof[:cut] + [(u, v, rule, *fields)] + proof[cut+1:]

    errors = [
        (proof, ((EMPTY, (W, ZERO)), ZERO), "requested identity"),
        ([((S,), (S,), "refl")], GOAL, "term arity"),
        ([((P(1, 1), X), ZERO, "definition")], GOAL, "projection index"),
        ([((R(Z, S), X), ZERO, "definition")], GOAL, "step arity"),
        ([((W, X), ZERO, "definition")], GOAL, "unmatched counter"),
        ([(X, X, "symm", 0)], GOAL, "line number"),
        ([(X, Y, "refl")], GOAL, "reflexivity"),
        (changed(x, x, pars, f, b, l, r), GOAL, "overlapping slots"),
        (changed(y, x, pars, f, b, l, r), GOAL, "hidden parameter"),
        (changed(x, y, pars, (ADD, 2, x), b, l, r), GOAL, "unlisted step variable"),
        (changed(x, y, pars, f, r, l, r), GOAL, "initial values"),
        (changed(x, y, pars, f, b, l, l), GOAL, "not the same recursion"),
        (values[:1] + [(term, term, "subst", 0, [(X, Y), (Y, X)])],
         (term, term), "substitution"),
    ]
    for data, goal, msg in errors:
        try:
            check(data, goal)
        except ValueError as e:
            require(str(e) == msg, "unexpected rejection " + str(e))
        else:
            raise ValueError("fault accepted " + msg)
    print(f"Simultaneous substitution passed. Rejected {len(errors)} damaged certificates or goals.")
    print("The equation concerns the weakened rule only.")


if __name__ == "__main__":
    example()
