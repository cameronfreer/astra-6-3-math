import {compareCantor, compareTerms, entries, isTerm, pair, validCantor} from './combinatorial-order.mjs';

// A sum is an array of exponents. An epsilon constant wraps a validated C term.
const isAnchor = term => !Array.isArray(term) && term !== null &&
  typeof term === 'object' && Object.hasOwn(term, 'anchor');
const expansion = term => isAnchor(term) ? [term] : term;

function cmp(left, right) {
  if (isAnchor(left) && isAnchor(right)) return compareTerms(left.anchor, right.anchor);
  const a = expansion(left), b = expansion(right);
  for (let i = 0; i < Math.min(a.length, b.length); i++) {
    const order = cmp(a[i], b[i]);
    if (order) return order;
  }
  return Math.sign(a.length - b.length);
}

export function valid(term) {
  if (isAnchor(term)) return isTerm(term.anchor);
  if (!Array.isArray(term) || (term.length === 1 && isAnchor(term[0]))) return false;
  for (let i = 0; i < term.length; i++) {
    if (!valid(term[i]) || (i && cmp(term[i-1], term[i]) < 0)) return false;
  }
  return true;
}

function requireTerm(term) {
  if (!valid(term)) throw new RangeError('Invalid epsilon normal form');
}

export function compare(left, right) {
  requireTerm(left);
  requireTerm(right);
  return cmp(left, right);
}

function normalList(exponents) {
  return exponents.length === 1 && isAnchor(exponents[0]) ? exponents[0] : exponents;
}

export function omega(term) {
  requireTerm(term);
  return normalList([term]);
}

export function sum(left, right) {
  requireTerm(left);
  requireTerm(right);
  const a = expansion(left), b = expansion(right), result = [];
  let i = 0, j = 0;
  while (i < a.length && j < b.length) {
    if (cmp(a[i], b[j]) >= 0) result.push(a[i++]);
    else result.push(b[j++]);
  }
  return normalList(result.concat(a.slice(i), b.slice(j)));
}

// Ordinary ordinal addition, used in the propositional and number cuts.
export function add(left, right) {
  requireTerm(left);
  requireTerm(right);
  const suffix = expansion(right);
  if (!suffix.length) return left;
  const prefix = expansion(left);
  let retained = 0;
  while (retained < prefix.length && cmp(prefix[retained], suffix[0]) >= 0) {
    retained++;
  }
  return normalList(prefix.slice(0, retained).concat(suffix));
}

// The measure counts a pending call twice and a waiting return frame once.
export function machineRank(frames) {
  let rank = [];
  for (const {kind, control} of frames) {
    if (kind !== 'call' && kind !== 'await') throw new RangeError('Unknown frame');
    const unit = omega(control);
    rank = sum(rank, unit);
    if (kind === 'call') rank = sum(rank, unit);
  }
  return rank;
}

function collectAnchors(term, into) {
  if (isAnchor(term)) into.push(term.anchor);
  else for (const exponent of term) collectAnchors(exponent, into);
}

export function rootCap(r,k) {
  const term = {r,k,digits:[]};
  if (!isTerm(term)) throw new RangeError('Invalid root block');
  return {term, budgets:[]};
}

// "cap" is a rootCap or a previous allocation, carrying its depth budgets.
export function allocate(cap, nextBudget, observed) {
  const {term, budgets} = cap;
  const depth = term.digits.length;
  if (budgets.length !== depth || !validCantor(term.k,nextBudget) ||
      (depth && compareCantor(term.k,nextBudget,budgets[depth-1]) >= 0)) {
    throw new RangeError('Allocation requires a smaller valid depth budget');
  }
  const anchors = [];
  for (const value of observed) {
    requireTerm(value);
    if (cmp(value,{anchor:term}) >= 0) throw new RangeError('Observed value exceeds cap');
    collectAnchors(value,anchors);
  }
  let nextInput = 0n;
  for (const other of anchors) {
    if (other.r===term.r && other.k===term.k && other.digits.length>depth &&
        term.digits.every((d,i)=>d===other.digits[i]) && other.digits[depth]>=nextInput) {
      nextInput = other.digits[depth]+1n;
    }
  }
  const nextBudgets = [...budgets,nextBudget];
  const digit = pair(nextInput,nextBudgets[entries(BigInt(depth)).length]);
  return {term:{r:term.r,k:term.k,digits:[...term.digits,digit]},budgets:nextBudgets};
}
