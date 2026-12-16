import assert from "node:assert/strict";

// An ordinal is a descending list of exponents in base I. Repeated
// exponents encode finite coefficients. The empty list represents zero.
const zero = [];
const power = exponent => [exponent];
const one = power(zero);

function compare(left, right) {
  for (let i = 0; i < Math.min(left.length, right.length); i++) {
    const order = compare(left[i], right[i]);
    if (order !== 0) return order;
  }
  return Math.sign(left.length - right.length);
}

function add(left, right) {
  if (!right.length) return left;
  return [...left.filter(exponent => compare(exponent, right[0]) >= 0), ...right];
}

function iteratePower(gap, value) {
  for (let j = 0; j < gap; j++) value = power(value);
  return value;
}

function segments(value) {
  // 3.2 truncates a list of distinct monomials, retaining the whole
  // coefficient at the last exponent. It cannot split a repeated block.
  return value.flatMap((exponent, i) =>
    i + 1 === value.length || compare(exponent, value[i + 1]) !== 0
      ? [value.slice(0, i + 1)] : []);
}

function nextPosition(label, c) {
  return label.findIndex((value, i) => i > c && value.length > 0);
}

function printedTailTest(label, c, degree) {
  const next = nextPosition(label, c);
  if (next < 0) return !label[c].length || compare(label[c], degree) < 0;
  return segments(degree).some(segment => {
    if (compare(label[c], segment) >= 0) return false;
    // The first inverse of the principal tail is its exponent. Further
    // inverses use just the leading monomial of that exponent.
    let bound = segment.at(-1);
    for (let j = c + 1; j < next; j++) bound = bound[0] ?? zero;
    return printedTailTest(label, next, bound);
  });
}

function rank(label, c) {
  const next = nextPosition(label, c);
  if (next < 0) return label[c].length ? add(label[c], one) : zero;
  return add(label[c], iteratePower(next - c, rank(label, next)));
}

function reduce(label) {
  const out = [...label];
  for (let c = out.length - 1; c >= 0; c--) {
    const next = nextPosition(out, c);
    if (next < 0) continue;
    const cutoff = iteratePower(next - c, rank(out, next));
    out[c] = out[c].filter(exponent => compare(power(exponent), cutoff) >= 0);
  }
  return out;
}

function printedLess(f, g, b = 0) {
  const c = f.findIndex((value, i) => i >= b && compare(value, g[i]) !== 0);
  if (c < 0) return false;
  const firstSmaller = compare(f[c], g[c]) < 0;
  const [smaller, larger] = firstSmaller ? [f, g] : [g, f];
  const first = segments(larger[c]).find(segment => compare(smaller[c], segment) < 0);
  const tail = power(first.at(-1));
  const challenges = smaller.flatMap((value, i) =>
    i > c && value.length && compare(tail, iteratePower(i - c, value)) <= 0 ? [i] : []);
  return firstSmaller ? challenges.every(i => printedLess(f, g, i))
                      : challenges.some(i => printedLess(f, g, i));
}

const two = add(one, one);
const I = power(one);
const IplusOne = add(I, one);
const A = [power(IplusOne), zero, zero];
const B = [zero, IplusOne, zero];
const C = [zero, zero, one];
assert(printedLess(A, B) && printedLess(B, C) && printedLess(C, A));
assert(compare(rank(A, 0), rank(B, 0)) < 0);
assert(compare(rank(B, 0), rank(C, 0)) < 0);
assert.deepEqual(reduce([A[0], zero, one]), C);

const alphabet = [zero, one, two, I, IplusOne, power(two), A[0]];
const labels = alphabet.flatMap(x => alphabet.flatMap(y => alphabet.map(z => [x, y, z])));
const degreeMap = new Map();
for (const f of labels) {
  for (let c = 0; c < 3; c++) {
    for (const degree of [f[c], rank(f, c), add(rank(f, c), one)]) {
      degreeMap.set(JSON.stringify(degree), degree);
    }
  }
}

let tailChecks = 0;
const rankClasses = new Map();
for (const f of labels) {
  const normal = reduce(f);
  assert.deepEqual(reduce(normal), normal);
  for (let c = 0; c < 3; c++) {
    const r = rank(f, c);
    assert.deepEqual(r, rank(normal, c));
    for (const degree of degreeMap.values()) {
      assert.equal(printedTailTest(f, c, degree), compare(r, degree) <= 0);
      tailChecks++;
    }
  }
  const key = JSON.stringify(rank(f, 0));
  if (rankClasses.has(key)) assert.deepEqual(normal, rankClasses.get(key));
  else rankClasses.set(key, normal);
}

let descentChecks = 0;
for (const f of labels) for (const g of labels) {
  for (let c = 0; c < 2; c++) for (let d = c + 1; d < 3; d++) {
    if (!g[d].length || !printedTailTest(f, d, g[d])) continue;
    if (f.some((value, j) => j < c && compare(value, g[j]) > 0)) continue;
    if (f.some((value, j) => j > c && j < d && (value.length || g[j].length))) continue;
    // In this finite-coefficient sample, x < y + v·omega iff already
    // x < y + v·n for n at most one more than the number of terms of x.
    const v = iteratePower(d - c, g[d]);
    let limit = g[c];
    for (let j = 0; j <= f[c].length; j++) limit = add(limit, v);
    if (compare(f[c], limit) >= 0) continue;
    assert(compare(rank(f, 0), rank(g, 0)) < 0);
    descentChecks++;
  }
}
// The last I in a special guard is one base-I monomial of exponent 1.
function lastPosition(guard) {
  return guard.findLastIndex(value => value.length > 0);
}

function primeAt(guard, d) {
  if (d !== lastPosition(guard)) return guard[d];
  assert.deepEqual(guard[d].at(-1), one);
  return guard[d].slice(0, -1);
}

function evaluateGuard(guard, b, a) {
  const next = nextPosition(guard, b);
  if (next < 0) return add(primeAt(guard, b), add(two, a));
  return add(guard[b], iteratePower(next - b, evaluateGuard(guard, next, a)));
}

function truncateGuard(guard, b, a) {
  if (b >= lastPosition(guard)) return guard;
  const terminal = add(evaluateGuard(guard, b, a), I);
  return guard.map((value, j) => j < b ? value : j === b ? terminal : zero);
}

function spliceGuard(g, e, a, f) {
  if (nextPosition(f, e) < 0) return truncateGuard(g, e, a);
  return g.map((value, j) => j < e ? value : j === e ? evaluateGuard(g, e, a) : f[j]);
}

const guards = [];
const terminals = [I, add(I, I), add(power(two), I), add(power(A[0]), I)];
for (const terminal of terminals) {
  guards.push([terminal, zero, zero]);
  for (const x of [zero, one, I, power(two)]) {
    guards.push([x, terminal, zero]);
    for (const y of [zero, one, I, power(two)]) guards.push([x, y, terminal]);
  }
}
const parameters = [zero, one, two, I];
const guardChecks = {prefixDescent: 0, truncationDescent: 0, backward: 0, truncate: 0, splice: 0};
for (const g of guards) {
  for (let b = 0; b < lastPosition(g); b++) for (const a of parameters) {
    const h = truncateGuard(g, b, a);
    assert.deepEqual(primeAt(h, b), evaluateGuard(g, b, a));
    for (let c = 0; c <= b; c++) {
      assert(compare(rank(h, c), rank(g, c)) < 0);
      guardChecks.truncationDescent++;
    }
  }
  for (const f of guards) for (let d = 0; d <= lastPosition(g); d++) {
    if (!g[d].length || compare(rank(f, d), primeAt(g, d)) > 0) continue;
    if (f.some((value, j) => j < d && compare(value, g[j]) > 0)) continue;
    assert(compare(rank(f, 0), rank(g, 0)) < 0);
    guardChecks.prefixDescent++;
    for (const a of parameters) {
      for (let c = d; c < lastPosition(f); c++) {
        assert(compare(rank(truncateGuard(f, c, a), d), primeAt(g, d)) <= 0);
        guardChecks.truncate++;
      }
      for (let b = 0; b < d; b++) {
        const bound = evaluateGuard(g, b, a);
        assert(compare(rank(f, b), bound) <= 0);
        guardChecks.backward++;
        for (let e = b; e < d; e++) for (const smaller of parameters) {
          if (compare(smaller, a) >= 0) continue;
          const h = spliceGuard(g, e, smaller, f);
          assert(f.every((value, j) => compare(value, h[j]) <= 0));
          assert(compare(rank(h, b), bound) < 0);
          guardChecks.splice++;
        }
      }
    }
  }
}
assert(Object.values(guardChecks).every(count => count > 0));
console.log(JSON.stringify({labels: labels.length, ranks: rankClasses.size,
  degrees: degreeMap.size, tailChecks, descentChecks, guards: guards.length,
  guardChecks, originalThreeCycle: true}));
