// Cantor normal forms with ordered epsilon constants. These tests cover the
// ordinal arithmetic of the block selector. They do not generate cap names.
import assert from "node:assert/strict";

const zero = [];
const atom = (rank) => ({ rank });
const isAtom = (value) => !Array.isArray(value);
const entries = (value) => isAtom(value) ? [[value, 1]] : value;
function normal(list) {
  if (list.length === 1 && list[0][1] === 1 && isAtom(list[0][0])) return list[0][0];
  return list;
}
function compare(a, b) {
  if (isAtom(a) && isAtom(b)) return Math.sign(a.rank - b.rank);
  const left = entries(a);
  const right = entries(b);
  for (let i = 0; i < Math.min(left.length, right.length); i++) {
    const exponents = compare(left[i][0], right[i][0]);
    if (exponents) return exponents;
    if (left[i][1] !== right[i][1]) return Math.sign(left[i][1] - right[i][1]);
  }
  return Math.sign(left.length - right.length);
}
function add(a, b) {
  const left = entries(a);
  const right = entries(b);
  if (!right.length) return a;
  let i = 0;
  while (i < left.length && compare(left[i][0], right[0][0]) > 0) i++;
  if (i < left.length && compare(left[i][0], right[0][0]) === 0) {
    return normal([...left.slice(0, i), [right[0][0], left[i][1] + right[0][1]], ...right.slice(1)]);
  }
  return normal([...left.slice(0, i), ...right]);
}
function leftDifference(a, b) {
  assert.ok(compare(a, b) <= 0);
  const left = entries(a);
  const right = entries(b);
  let i = 0;
  while (i < left.length && i < right.length && compare(left[i][0], right[i][0]) === 0) {
    if (left[i][1] !== right[i][1]) {
      return normal([[right[i][0], right[i][1] - left[i][1]], ...right.slice(i + 1)]);
    }
    i++;
  }
  return normal(right.slice(i));
}
// Left factor ω^p. All leading summands with exponent at least p
// contribute to the quotient. The rest constitute the remainder.
function multiply(p, value) {
  return normal(entries(value).map(([e, n]) => [add(p, e), n]));
}
function divide(value, p) {
  const list = entries(value);
  const result = [];
  let i = 0;
  while (i < list.length && compare(p, list[i][0]) <= 0) {
    result.push([leftDifference(p, list[i][0]), list[i][1]]);
    i++;
  }
  return [normal(result), normal(list.slice(i))];
}

const one = [[zero, 1]];
const two = add(one, one);
const omega = [[one, 1]];
const low = atom(1);
const U = Array.from({ length: 7 }, (_, i) => atom(10 + i));
const lambda = atom(100);
const lead = (r) => multiply(lambda, r); // Λ^r = ω^(Λ·r)
const exponents = [zero, one, two, omega, add(omega, one), low, add(low, one)];
const coefficients = [zero, one, omega, U[1], add(U[1], one)];
const endpoints = U.slice(3);
const samples = [one, omega, low, U[2], U[3], add(U[3], one), U[4], U[5]];
let comparisons = 0;
let checked = 0;
let liftTests = 0;

for (const x of [zero, lambda, add(lambda, U[2])]) {
  const targetLead = lead(add(x, U[2]));
  for (const initial of [zero, add(lambda, U[3]), add(multiply(lead(two), two), lambda)]) {
    const cuts = coefficients.flatMap((coefficient, ic) =>
      exponents.flatMap((u, iu) => endpoints.map((endpoint, im) => ({
        key: [ic, iu, im],
        value: add(initial, add(multiply(targetLead, coefficient), multiply(lead(add(x, u)), endpoint))),
      }))));
    for (let i = 1; i < cuts.length; i++) assert.equal(compare(cuts[i-1].value, cuts[i].value), -1);
    function verify(value) {
      let key = [0, 0, 0];
      if (compare(value, initial) >= 0) {
        const [coefficient, q] = divide(leftDifference(initial, value), targetLead);
        key[0] = coefficients.findIndex(c => compare(c, coefficient) === 0);
        if (entries(q).length) {
          const [z] = divide(entries(q)[0][0], lambda);
          if (compare(z, x) >= 0) {
            const u = leftDifference(x, z);
            key[1] = exponents.findIndex(e => compare(e, u) === 0);
            const [v] = divide(q, lead(z));
            key[2] = endpoints.findIndex(bound => compare(v, bound) < 0);
          }
          for (const u of exponents) {
            const bound = add(x, u);
            assert.equal(compare(q, multiply(lead(bound), one)) < 0, compare(z, bound) < 0);
            liftTests++;
          }
        }
      }
      const first = cuts.find(cut => { comparisons++; return compare(value, cut.value) < 0; });
      assert.deepEqual(key, first?.key);
      checked++;
    }
    verify(zero);
    for (const c of coefficients) {
      const base = add(initial, multiply(targetLead, c));
      verify(base);
      if (compare(x, zero) > 0) verify(add(base, U[1])); // below Λ^x
      for (const u of exponents) {
        const p = lead(add(x, u));
        for (const v of samples) {
          const q = multiply(p, v);
          verify(add(base, q));
          if (compare(p, zero) > 0) verify(add(base, add(q, one)));
        }
      }
    }
  }
}
// Insert new letters in both tag alphabets. Check the least cutoff itself
// on the larger alphabet: all the new intermediate tags are candidates.
function relabel(value) {
  if (isAtom(value)) {
    if (value.rank === 1) return atom(4);
    if (value.rank === 6) return atom(8);
    return value;
  }
  return normal(value.map(([e, n]) => [relabel(e), n]));
}
function tagCutoffs(initial, x, coefficientAlphabet, exponentAlphabet) {
  const bound = lead(add(x, U[2]));
  const cuts = [];
  for (const coefficient of coefficientAlphabet) {
    const base = add(initial, multiply(bound, coefficient));
    for (const u of exponentAlphabet) {
      for (const [h, endpoint] of endpoints.entries()) {
        cuts.push({ coefficient, u, h, value: add(base, multiply(lead(add(x, u)), endpoint)) });
      }
    }
  }
  return cuts;
}
const sourceTags = [zero, one, low, add(low, one), atom(6)];
const imageTags = sourceTags.map(relabel);
const largerExponentTags = [...imageTags, atom(2), atom(5)].sort(compare);
const largerCoefficientTags = [...imageTags, atom(3), atom(7), U[0]].sort(compare);
let embeddingTests = 0;
for (const x of [zero, lambda, add(lambda, low)]) {
  for (const initial of [zero, add(lambda, add(low, one))]) {
    const oldCuts = tagCutoffs(initial, x, sourceTags, sourceTags);
    const newCuts = tagCutoffs(relabel(initial), relabel(x), largerCoefficientTags, largerExponentTags);
    function verifyEmbedding(value) {
      const imageValue = relabel(value);
      const oldTag = oldCuts.find(c => compare(value, c.value) < 0);
      const newTag = newCuts.find(c => compare(imageValue, c.value) < 0);
      assert.ok(oldTag && newTag);
      assert.equal(compare(relabel(oldTag.coefficient), newTag.coefficient), 0);
      assert.equal(compare(relabel(oldTag.u), newTag.u), 0);
      assert.equal(oldTag.h, newTag.h);
      embeddingTests++;
    }
    verifyEmbedding(zero);
    for (const tau of sourceTags) {
      const base = add(initial, multiply(lead(add(x, U[2])), tau));
      verifyEmbedding(base);
      for (const u of sourceTags) {
        const p = lead(add(x, u));
        for (const v of [one, low, U[3], add(U[4], one)]) {
          verifyEmbedding(add(base, multiply(p, v)));
        }
      }
    }
  }
}
console.log(JSON.stringify({ stages: checked, cutoffComparisons: comparisons, exponentTests: liftTests, embeddingTests }));
