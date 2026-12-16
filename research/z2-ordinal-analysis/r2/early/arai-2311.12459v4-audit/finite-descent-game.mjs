// The finite game on Cantor lists in Z2-combinatorial-order.md.
import {compareTerms, compareOrdinals, isOrdinal, isTerm, pair} from './combinatorial-order.mjs';

const natural = n => typeof n === 'bigint' && n >= 0n;
const max = (a, b) => a < b ? b : a;

export function gameSize(list) {
  if (!isOrdinal(list)) throw new RangeError('Invalid Cantor list');
  let size = 0n, distinct = 0n, coefficient = 0n, previous;
  for (const exponent of list) {
    if (previous === undefined || compareTerms(exponent, previous) !== 0) {
      ++distinct;
      size = max(size, max(exponent.r, exponent.k));
      size = max(size, BigInt(exponent.digits.length));
      for (const digit of exponent.digits) size = max(size, digit);
      previous = exponent;
      coefficient = 0n;
    }
    size = max(size, ++coefficient);
  }
  return max(size, distinct);
}

// Every exponent is visited once; invalid prefixes have no valid extensions.
function* boundedExponents(bound) {
  function* extend(term) {
    yield term;
    if (BigInt(term.digits.length) === bound) return;
    for (let digit = 0n; digit <= bound; ++digit) {
      const child = {...term, digits: term.digits.concat(digit)};
      if (isTerm(child)) yield* extend(child);
    }
  }
  for (let r = 1n; r <= bound; ++r) {
    for (let k = 1n; k <= bound; ++k) yield* extend({r, k, digits: []});
  }
}

export function* boundedOrdinals(bound) {
  if (!natural(bound)) throw new RangeError('Invalid size bound');
  function* extend(list, distinct, last) {
    yield list;
    if (distinct === bound) return;
    for (const exponent of boundedExponents(bound)) {
      if (last !== undefined && compareTerms(exponent, last) >= 0) continue;
      let next = list;
      for (let coefficient = 1n; coefficient <= bound; ++coefficient) {
        next = next.concat(exponent);
        yield* extend(next, distinct + 1n, exponent);
      }
    }
  }
  yield* extend([], 0n, undefined);
}

// Each individual call is a finite search regardless of the well-order proof.
export function hasPlayOfLength(initialBudget, length) {
  if (!natural(initialBudget) || !natural(length)) throw new RangeError('Expected natural numbers');
  function search(move, previous) {
    if (move === length) return true;
    for (const candidate of boundedOrdinals(initialBudget + move)) {
      if (previous !== undefined && compareOrdinals(candidate, previous) >= 0) continue;
      if (search(move + 1n, candidate)) return true;
    }
    return false;
  }
  return search(0n, undefined);
}

export function maximumPlayLength(initialBudget) {
  let length = 0n;
  while (hasPlayOfLength(initialBudget, length + 1n)) ++length;
  return length;
}

// Coefficients are in increasing exponent order. Return undefined at zero.
export function clockStep(coefficients, budget) {
  if (!natural(budget) || !coefficients.every(natural)) throw new RangeError('Invalid clock');
  const j = coefficients.findIndex(c => c > 0n);
  if (j < 0) return undefined;
  const next = coefficients.slice();
  --next[j];
  if (j > 0) next[j - 1] = budget + 1n;
  return next;
}

export function clockOrdinal(primary, coefficients) {
  if (!isTerm(primary) || !coefficients.every(natural)) throw new RangeError('Invalid clock');
  const list = [primary];
  for (let j = coefficients.length - 1; j >= 0; --j) {
    const q = {r: 1n, k: 1n, digits: [pair(BigInt(j), 0n)]};
    if (coefficients[j] && compareTerms(primary, q) <= 0) throw new RangeError('Primary below clock');
    for (let count = 0n; count < coefficients[j]; ++count) list.push(q);
  }
  return list;
}
