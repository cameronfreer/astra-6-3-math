// Ordinary Veblen terms in Cantor sums. A principal is a strongly critical
// letter or a canonical Veblen value. Finite coefficients are expanded.
import assert from "node:assert/strict";

const zero = [];
const critical = mark => [{ mark }];
const isCritical = p => p.mark !== undefined;
function cmp(a, b) {
  for (let i = 0; i < Math.min(a.length, b.length); i++) {
    const c = principalCmp(a[i], b[i]);
    if (c) return c;
  }
  return Math.sign(a.length - b.length);
}
function principalCmp(p, q) {
  if (p === q) return 0;
  if (isCritical(p) && isCritical(q)) return Math.sign(p.mark - q.mark);
  if (isCritical(p)) return cmp(q.index, [p]) < 0 && cmp(q.arg, [p]) < 0 ? 1 : -1;
  if (isCritical(q)) return -principalCmp(q, p);
  const indices = cmp(p.index, q.index);
  if (indices < 0) return cmp(p.arg, [q]);
  if (indices > 0) return cmp([p], q.arg);
  return cmp(p.arg, q.arg);
}
function phi(index, arg) {
  if (arg.length === 1) {
    const p = arg[0];
    if (isCritical(p) ? cmp(index, arg) < 0 : cmp(index, p.index) < 0) return arg;
  }
  if (!arg.length && index.length === 1 && isCritical(index[0])) return index;
  return [{ index, arg }];
}
const omegaPower = a => phi(zero, a);
const one = omegaPower(zero);
const two = [...one, ...one];
const omega = omegaPower(one);
const I = critical(10);
const smallLetter = critical(2);
const leadingExponent = p => isCritical(p) || p.index.length ? [p] : p.arg;
function add(a, b) {
  if (!b.length) return a;
  const position = a.findIndex(p => principalCmp(p, b[0]) < 0);
  return [...(position < 0 ? a : a.slice(0, position)), ...b];
}
function leftDifference(a, b) {
  assert.ok(cmp(a, b) <= 0);
  let i = 0;
  while (i < a.length && i < b.length && principalCmp(a[i], b[i]) === 0) i++;
  return b.slice(i);
}
const baseTimes = value => value.flatMap(p => omegaPower(add(I, leadingExponent(p))));
function divideByBase(value) {
  const quotient = [];
  let i = 0;
  for (; i < value.length; i++) {
    const exponent = leadingExponent(value[i]);
    if (cmp(exponent, I) < 0) break;
    quotient.push(...omegaPower(leftDifference(I, exponent)));
  }
  return [quotient, value.slice(i)];
}
const shift = (index, p) => phi(index, baseTimes(p));
function floorVeblen(index, x) {
  if (!x.length) return null;
  const h = x[0];
  if (isCritical(h)) {
    const c = cmp(index, [h]);
    if (c < 0) return [h];
    return c === 0 ? zero : null;
  }
  const c = cmp(h.index, index);
  if (c < 0) return floorVeblen(index, h.arg);
  return c === 0 ? h.arg : [h];
}
function inverseAt(d, x) {
  let value = x;
  for (const summand of d) {
    const j = leadingExponent(summand);
    const floor = floorVeblen(j, value);
    value = floor === null ? zero : divideByBase(floor)[0];
    if (j.length && cmp(value, two) < 0) value = zero;
  }
  return value;
}
function forwardAt(d, p) {
  let value = p;
  for (let i = d.length - 1; i >= 0; i--) value = shift(leadingExponent(d[i]), value);
  return value;
}
function lowerAdjoint(d, p) {
  if (!d.length || !p.length) return p;
  const limit = leadingExponent(d.at(-1)).length > 0;
  return forwardAt(d, limit && cmp(p, one) === 0 ? two : p);
}
function segments(x) {
  const result = [];
  let i = 0;
  while (i < x.length) {
    const q = divideByBase(leadingExponent(x[i]))[0];
    i++;
    while (i < x.length && cmp(divideByBase(leadingExponent(x[i]))[0], q) === 0) i++;
    result.push({ prefix: x.slice(0, i), tail: shift(zero, q), exponent: q });
  }
  return result;
}
function suffix(f, c) {
  return f.filter(([coordinate]) => cmp(coordinate, c) >= 0);
}
function rank(f, c) {
  const rest = suffix(f, c);
  if (!rest.length) return zero;
  const current = cmp(rest[0][0], c) === 0 ? rest.shift()[1] : zero;
  if (!rest.length) return add(current, one);
  const next = rest[0][0];
  return add(current, forwardAt(leftDifference(c, next), rank(rest, next)));
}
function segmentTest(f, c, x) {
  const rest = suffix(f, c);
  if (!rest.length) return true;
  const current = cmp(rest[0][0], c) === 0 ? rest.shift()[1] : zero;
  if (!rest.length) return cmp(current, x) < 0;
  const next = rest[0][0];
  const d = leftDifference(c, next);
  return segments(x).some(({ prefix, tail }) =>
    cmp(current, prefix) < 0 && segmentTest(rest, next, inverseAt(d, tail)));
}

const E = phi(one, add(I, one));
const H = shift(one, two);
const missingAfterH = phi(one, add(baseTimes(two), one));
const highIndex = shift(I, two);
const omega2 = omegaPower(two);
const distances = [zero, one, two, omega, add(omega, one), add(omega, omega),
  omega2, add(omega2, omega), smallLetter];
const inputs = [zero, one, two, omega, smallLetter, I, add(I, one), baseTimes(two),
  E, add(E, E), phi(one, add(I, two)), H, missingAfterH, highIndex];
const degrees = [...inputs, add(H, E), add(highIndex, H)];
for (const j of [zero, one, two, smallLetter]) {
  for (const p of inputs.slice(0, 9)) {
    const value = shift(j, p);
    degrees.push(value, add(value, one));
  }
}
let floors = 0;
let adjunctions = 0;
let compositions = 0;
let labelTests = 0;
for (const x of degrees) {
  const [q, r] = divideByBase(x);
  assert.deepEqual(add(baseTimes(q), r), x);
  assert.ok(cmp(r, I) < 0);
  for (const j of [zero, one, two, smallLetter, I, add(I, one)]) {
    const a = floorVeblen(j, x);
    if (a === null) assert.ok(cmp(x, phi(j, zero)) < 0);
    else {
      assert.ok(cmp(phi(j, a), x) <= 0);
      assert.ok(cmp(x, phi(j, add(a, one))) < 0);
    }
    floors++;
  }
  for (const d of distances) {
    const inverse = inverseAt(d, x);
    for (const p of inputs) {
      assert.equal(cmp(p, inverse) <= 0, cmp(lowerAdjoint(d, p), x) <= 0);
      adjunctions++;
    }
    for (const e of distances) {
      assert.deepEqual(inverseAt(e, inverse), inverseAt(add(d, e), x));
      compositions++;
    }
  }
}
assert.deepEqual(inverseAt(omega, I), zero);
assert.deepEqual(inverseAt(omega, E), zero);
assert.deepEqual(inverseAt(omega, missingAfterH), two);
assert.deepEqual(inverseAt(omega, highIndex), highIndex);
const labels = [[], [[omega, one]], [[zero, E]], [[one, missingAfterH]]];
for (const d of [one, omega, omega2]) {
  for (const v of [one, add(I, one), E, H, highIndex]) {
    labels.push([[zero, v], [d, one]], [[zero, one], [d, v]]);
  }
}
for (const f of labels) {
  for (const c of [zero, one, omega]) {
    const threshold = rank(f, c);
    for (const x of [...degrees, threshold, add(threshold, one)]) {
      assert.equal(segmentTest(f, c, x), cmp(threshold, x) <= 0);
      labelTests++;
    }
  }
}
function hereditary(x) {
  if (cmp(x, I) <= 0) return true;
  return segments(x).every(({ tail, exponent }) => {
    if (cmp(exponent, tail) < 0) return hereditary(exponent);
    const h = tail[0];
    if (isCritical(h) || !h.index.length || cmp(h.index, I) >= 0) return false;
    const [p, remainder] = divideByBase(h.arg);
    return !remainder.length && cmp(p, tail) < 0 && hereditary(p);
  });
}
const supremum = phi(I, one);
function embedHereditary(x) {
  if (cmp(x, I) <= 0) return x;
  return x.flatMap(h => {
    if (cmp([h], I) <= 0) return [h];
    assert.ok(!isCritical(h) && cmp(h.index, I) < 0 && cmp(h.arg, I) > 0);
    return shift(h.index, embedHereditary(h.arg));
  });
}
assert.ok(!hereditary(E) && hereditary(H) && !hereditary(missingAfterH));
assert.ok(!hereditary(supremum) && !hereditary(highIndex));
const interval = degrees.filter(x => cmp(x, supremum) < 0);
const images = interval.map(embedHereditary);
let embeddingPairs = 0;
for (let i = 0; i < images.length; i++) {
  assert.ok(hereditary(images[i]) && cmp(images[i], supremum) < 0);
  for (let j = 0; j < images.length; j++) {
    assert.equal(cmp(interval[i], interval[j]), cmp(images[i], images[j]));
    embeddingPairs++;
  }
}
let coordinateTests = 0;
const limitCoordinates = [omega, add(omega, omega), omega2];
for (const k of limitCoordinates) {
  const coordinates = [zero, one, two, omega, add(omega, two)].filter(c => cmp(c, k) < 0);
  const extendedLabels = [...labels, [[add(k, one), two]], [[one, E], [k, H]]];
  for (const c of coordinates) {
    const distance = leftDifference(c, k);
    for (const z of [zero, one, two, E, H]) {
      const beta = cmp(z, one) <= 0 ? zero : forwardAt(distance, z);
      const boundary = forwardAt(distance, add(cmp(z, one) < 0 ? one : z, one));
      for (const f of extendedLabels) {
        const tail = suffix(f, k);
        assert.equal(segmentTest(tail, c, beta), segmentTest(f, k, z));
        const lower = rank(f, c);
        if (tail.length) assert.ok(cmp(lower, forwardAt(distance, rank(f, k))) >= 0);
        if (cmp(lower, boundary) < 0) {
          assert.ok(segmentTest(f, k, cmp(z, one) < 0 ? one : z));
          for (const [e, entry] of suffix(f, c).filter(([e]) => cmp(e, k) < 0)) {
            const upperAtEntry = forwardAt(leftDifference(e, k), add(cmp(z, one) < 0 ? one : z, one));
            assert.ok(cmp(entry, lower) < 0 && cmp(rank(f, e), upperAtEntry) < 0);
          }
        }
        coordinateTests++;
      }
    }
  }
}
function ceilByI(e) {
  const [q, r] = divideByBase(e);
  return r.length ? add(q, one) : q;
}
const atLeastTwo = x => cmp(x, two) < 0 ? two : x;
function successorCut(cut) {
  if (!cut.length) return zero;
  const e = leadingExponent(cut.at(-1));
  return e.length ? atLeastTwo(ceilByI(e)) : zero;
}
function limitCut(j, cut) {
  if (!cut.length) return zero;
  const a = floorVeblen(j, cut);
  if (a === null) return two;
  const first = cmp(phi(j, a), cut) < 0 ? add(a, one) : a;
  return atLeastTwo(ceilByI(first));
}
function changes(cut) {
  const events = [[zero, cut]];
  let position = zero;
  while (cut.length) {
    let next = successorCut(cut);
    let distance = one;
    if (cmp(next, cut) === 0) {
      const head = cut[0];
      if (isCritical(head) || cmp(head.index, I) >= 0) break;
      distance = omegaPower(head.index);
      next = atLeastTwo(ceilByI(head.arg));
    }
    assert.ok(cmp(next, cut) < 0);
    position = add(position, distance);
    events.push([position, next]);
    cut = next;
  }
  return events;
}
const increment = s => cmp(s, one) <= 0 ? one : shift(zero, s);
const nested = phi(two, E);
const cutsToCheck = [...degrees, nested, add(nested, omega), add(H, omegaPower(omega))];
let cutTests = 0;
for (const cut of cutsToCheck) {
  const next = successorCut(cut);
  const prefix = cut.slice(0, -1);
  for (const s of [...inputs, next, add(next, one)]) {
    const step = increment(s);
    const accepts = cmp(s, next) < 0;
    // For failure the prefix before the last principal is a witness.
    // On an empty cut the unoccupied-prefix conjunct fails immediately.
    assert.equal(accepts, cut.length > 0 && cmp(add(prefix, step), cut) < 0);
    if (accepts) {
      for (const x of inputs.filter(x => cmp(x, cut) < 0)) assert.ok(cmp(add(x, step), cut) < 0);
    }
    cutTests++;
  }
  for (const j of [one, two, smallLetter]) {
    const atLimit = limitCut(j, cut);
    for (const s of [...inputs, atLimit, add(atLimit, one)]) {
      const target = cmp(s, one) <= 0 ? zero : shift(j, s);
      assert.equal(cmp(s, atLimit) < 0, cmp(target, cut) < 0);
      cutTests++;
    }
  }
}
assert.deepEqual(changes(E), [[zero, E], [omega, two], [add(omega, one), zero]]);
assert.deepEqual(changes(H), [[zero, H], [omega, two], [add(omega, one), zero]]);
assert.deepEqual(changes(nested), [[zero, nested], [omega2, E], [add(omega2, omega), two],
  [add(add(omega2, omega), one), zero]]);
assert.deepEqual(changes(supremum), [[zero, supremum]]);

// A conjunction of positive label requirements keeps the larger common entry.
function joinLabels(f, g) {
  const joined = f.map(entry => entry.slice());
  for (const [d, value] of g) {
    const old = joined.find(([c]) => cmp(c, d) === 0);
    if (!old) joined.push([d, value]);
    else if (cmp(old[1], value) < 0) old[1] = value;
  }
  return joined.sort(([c], [d]) => cmp(c, d));
}
function dominatedBy(f, g) {
  return f.every(([c, v]) => cmp(v, rank(g, c)) < 0);
}
let jointLabelTests = 0;
for (const f of labels) {
  for (const g of labels) {
    const joined = joinLabels(f, g);
    assert.ok(dominatedBy(f, joined) && dominatedBy(g, joined));
    for (const parent of labels) {
      assert.equal(dominatedBy(joined, parent), dominatedBy(f, parent) && dominatedBy(g, parent));
      jointLabelTests++;
    }
  }
}
const square = forwardAt(one, two);
const firstDemand = [[zero, square]];
const secondDemand = [[one, one]];
const parentRank = rank([[zero, add(square, one)]], zero);
assert.ok(cmp(rank(firstDemand, zero), parentRank) < 0);
assert.ok(cmp(rank(secondDemand, zero), parentRank) < 0);
assert.deepEqual(rank(joinLabels(firstDemand, secondDemand), zero), add(square, square));
assert.ok(cmp(parentRank, add(square, square)) < 0);
const tripleBase = add(add(I, I), I);
assert.ok(segmentTest([[zero, I]], zero, add(I, I)));
for (const x of [zero, one, smallLetter, I, tripleBase, add(tripleBase, one)]) {
  assert.ok(cmp(x, square) < 0);
  for (const d of [one, two, omega, omega2]) assert.equal(segmentTest([[d, one]], zero, x), false);
}
assert.ok(segmentTest([[one, one]], zero, square));
console.log(JSON.stringify({ floors, adjunctions, compositions, labelTests, embeddingPairs, coordinateTests, cutTests, jointLabelTests }));
