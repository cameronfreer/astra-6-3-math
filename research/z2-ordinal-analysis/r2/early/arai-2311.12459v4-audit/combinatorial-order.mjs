// Reference comparison for Z2-combinatorial-order.md. Natural numbers are BigInts.
// A digit pairs one numerical input with the code of one finite Cantor term.
export function pair(a, b) {
  const sum = a + b;
  return sum * (sum + 1n) / 2n + b;
}

function unpair(n) {
  let low = 0n;
  let high = 1n;
  const triangle = a => a * (a + 1n) / 2n;
  while (triangle(high) <= n) high *= 2n;
  while (high - low > 1n) {
    const mid = (low + high) / 2n;
    if (triangle(mid) <= n) low = mid;
    else high = mid;
  }
  const b = n - triangle(low);
  return [low - b, b];
}

// Last-entry coding. The code of the parent of every nonempty word is smaller.
const append = (word, entry) => 1n + pair(word, entry);
export const wordCode = entries => entries.reduce(append, 0n);

export function entries(code) {
  const result = [];
  while (code > 0n) {
    const [parent, last] = unpair(code - 1n);
    result.push(last);
    code = parent;
  }
  return result.reverse();
}

const sign = (a, b) => a < b ? -1 : a > b ? 1 : 0;
const natural = n => typeof n === 'bigint' && n >= 0n;

export function compareCantor(depth, a, b) {
  if (a === b) return 0;
  if (depth === 0n) throw new RangeError('Distinct codes at singleton depth');
  const left = entries(a);
  const right = entries(b);
  for (let i = 0; i < Math.min(left.length, right.length); ++i) {
    const cmp = compareCantor(depth - 1n, left[i], right[i]);
    if (cmp) return cmp;
  }
  return sign(left.length, right.length);
}

export function validCantor(depth, code) {
  if (!natural(depth) || !natural(code)) return false;
  if (code === 0n || depth === 0n) return code === 0n;
  const list = entries(code);
  for (let i = 0; i < list.length; ++i) {
    if (!validCantor(depth - 1n, list[i])) return false;
    if (i && compareCantor(depth - 1n, list[i - 1], list[i]) < 0) return false;
  }
  return true;
}

// For an extracted machine, norm and bound are codes at the supplied Cantor
// depth. exitLength is the decoded length in a stopped state's witness.
export function rankOraclePrefix(depth, machine, prefix) {
  if (!natural(depth) || depth === 0n || !validCantor(depth, machine.bound)) {
    throw new RangeError('Invalid countdown depth or initial clock');
  }
  let state = machine.start(), clock = machine.bound;
  let norm = machine.norm(state);
  const live = () => validCantor(depth, norm) && compareCantor(depth, norm, clock) < 0;
  for (let m = 1; m <= prefix.length && live(); ++m) {
    const index = machine.query(state);
    if (!natural(index)) throw new RangeError('Invalid oracle index');
    if (index < BigInt(m)) {
      clock = norm;
      state = machine.next(state, prefix[Number(index)]);
      norm = machine.norm(state);
    }
  }
  let label = 0n, need;
  if (live()) {
    const index = machine.query(state);
    if (!natural(index)) throw new RangeError('Invalid oracle index');
    need = index + 1n;
    label = append(label, append(norm, 0n)); // omega^(norm+1)
  } else {
    need = machine.exitLength(state);
    if (!natural(need)) throw new RangeError('Invalid exit length');
  }
  for (let m = BigInt(prefix.length); m < need; ++m) label = append(label, 0n);
  return label;
}

// The fixed coordinates of the witness record. A tag is followed by its arguments.
export const address = (tag, ...args) => pair(tag, wordCode(args));
const TABLE = 0n, INPUT_ROW = 1n, INCLUDED_ROW = 2n, WHOLE_TABLE = 3n;
const OUTPUT_ROW = 4n, GAME_BIT = 5n, GAME_WITNESS = 6n;
const SMALL = 0n, LARGE = 1n;

// Index tuples via successive inverse Cantor pairings, using the tail for the
// last argument. Each tuple occurs. Only the rule family fixes the arity.
function tuple(n, arity) {
  const result = [];
  for (let i = 1; i < arity; ++i) {
    const [arg, rest] = unpair(n);
    result.push(arg);
    n = rest;
  }
  result.push(n);
  return result;
}

function closure(rule, index, read) {
  const [tableRaw, a, b, t, j] = tuple(index, 5);
  const table = tableRaw % 2n;
  const row = (i, x) => read(address(TABLE, table, i, x));
  // An output row depends only on its operation and its operands.
  const arity = rule < 5 ? 0 : rule === 8 ? 1 : 2;
  const operands = [a, b].slice(0, arity);
  const out = read(address(OUTPUT_ROW, table, BigInt(rule), ...operands));
  if (rule === 0) return row(out, t) === 0n;
  if (rule === 1) return row(out, t) === t + 1n;
  if (rule === 2) return row(out, t) === t;
  if (rule === 3 || rule === 4) return row(out, t) === unpair(t)[rule - 3];
  if (rule === 5) return row(out, t) === row(a, row(b, t));
  if (rule === 6) return row(out, t) === pair(row(a, t), row(b, t));
  if (rule === 7) {
    const [x, step] = unpair(t);
    if (step === 0n) return row(out, t) === row(a, x);
    const prev = pair(x, step - 1n);
    return row(out, t) === row(b, pair(prev, row(out, prev)));
  }
  const answer = row(out, t);
  if (answer === 0n) return row(a, pair(t, j)) !== 0n;
  const hit = answer - 1n;
  return row(a, pair(t, hit)) === 0n && (j >= hit || row(a, pair(t, j)) !== 0n);
}

function game(r, index, read) {
  const [tableRaw, boardRow, position, challenger] = tuple(index, 4);
  const table = tableRaw % 2n;
  const moves = entries(position);
  const depth = BigInt(moves.length);
  if (depth > r) return true;
  const bitAt = p => read(address(GAME_BIT, table, boardRow, p));
  const bit = bitAt(position);
  if (bit > 1n) return false;
  const terminal = depth === r;
  const existential = terminal ? r % 2n === 0n : depth % 2n === 0n;
  const mustNameWitness = existential === (bit === 1n);
  const choice = mustNameWitness
    ? read(address(GAME_WITNESS, table, boardRow, position)) : challenger;
  if (!terminal) return bitAt(append(position, choice)) === bit;
  const prefixes = moves.map(row => {
    let prefix = 0n;
    for (let j = 0n; j < choice; ++j) {
      prefix = append(prefix, read(address(TABLE, table, row, j)));
    }
    return prefix;
  });
  const positive = read(address(TABLE, SMALL, boardRow, wordCode(prefixes))) > 0n;
  return (existential ? !positive : positive) === (bit === 1n);
}

// A single rule is convenient to check on sparse records as well. read and input
// return a natural, or signal that their requested coordinate is not available.
export function checkRule(r, rule, index, read, input) {
  if (rule >= 0 && rule < 9) return closure(rule, index, read);
  if (rule === 9) {
    const i = read(address(INPUT_ROW));
    return input(index) === read(address(TABLE, SMALL, i, index));
  }
  if (rule === 10) {
    const [i, t] = unpair(index);
    const image = read(address(INCLUDED_ROW, i));
    return read(address(TABLE, SMALL, i, t)) === read(address(TABLE, LARGE, image, t));
  }
  if (rule === 11) {
    const [i, t] = unpair(index);
    const image = read(address(WHOLE_TABLE));
    return read(address(TABLE, SMALL, i, t)) === read(address(TABLE, LARGE, image, index));
  }
  if (rule === 12) return game(r, index, read);
  if (rule === 13) {
    return read(address(GAME_BIT, SMALL, index, 0n)) === read(address(GAME_BIT, LARGE, index, 0n));
  }
  throw new RangeError('Unknown rule');
}

const missing = Symbol('coordinate outside prefix');
function reader(seq) {
  return addr => {
    if (addr >= BigInt(seq.length)) throw missing;
    return seq[Number(addr)];
  };
}

export function witnessNode(r, s, v) {
  if (!natural(r) || r === 0n || s.length !== v.length) return false;
  if (!s.every(natural) || !v.every(natural)) return false;
  const read = reader(v), input = reader(s);
  for (let j = 0; j < v.length; ++j) {
    try {
      if (!checkRule(r, j % 14, BigInt(Math.floor(j / 14)), read, input)) return false;
    } catch (error) {
      if (error !== missing) throw error;
    }
  }
  return true;
}

export function isTerm(value) {
  if (!value || typeof value !== 'object') return false;
  const {r, k, digits} = value;
  if (!natural(r) || r === 0n || !natural(k) || k === 0n) return false;
  if (!Array.isArray(digits)) return false;
  for (const digit of digits) if (!natural(digit)) return false;
  const pairs = digits.map(unpair);
  const s = pairs.map(([value]) => value);
  const labels = pairs.map(([, label]) => label);
  if (!labels.every(label => validCantor(k, label))) return false;
  for (let j = 1; j < digits.length; ++j) {
    const slot = BigInt(j);
    const v = entries(slot);
    if (!witnessNode(r, s.slice(0, v.length), v)) continue;
    const [parent] = unpair(slot - 1n);
    if (compareCantor(k, labels[j], labels[Number(parent)]) >= 0) return false;
  }
  return true;
}

export function compareTerms(left, right) {
  if (!isTerm(left) || !isTerm(right)) throw new RangeError('Invalid term');
  const block = sign(left.r + left.k, right.r + right.k) || sign(left.r, right.r);
  if (block) return block;
  const a = left.digits, b = right.digits;
  for (let i = 0; i < Math.min(a.length, b.length); ++i) {
    if (a[i] !== b[i]) return sign(a[i], b[i]);
  }
  return sign(b.length, a.length);
}

// Given a certified rank J -> G_k, put its labels on the active slots of s.
// The first argument to rank is the prefix at which the slot became active.
export function labelCounterexampleNode(r, k, s, rank) {
  const digits = s.map((input, j) => {
    const v = entries(BigInt(j));
    const prefix = s.slice(0, v.length);
    const label = witnessNode(r, prefix, v) ? rank(prefix, v) : 0n;
    return pair(input, label);
  });
  return {r, k, digits};
}

// The outer Cantor algebra O. Entries of an ordinal are C-terms in decreasing
// order (equality is allowed). Natural sum is sorted multiset union.
export function isOrdinal(value) {
  if (!Array.isArray(value)) return false;
  for (let i = 0; i < value.length; ++i) {
    if (!isTerm(value[i]) || (i > 0 && compareTerms(value[i - 1], value[i]) < 0)) return false;
  }
  return true;
}

export function compareOrdinals(left, right) {
  if (!isOrdinal(left) || !isOrdinal(right)) throw new RangeError('Invalid Cantor list');
  for (let i = 0; i < Math.min(left.length, right.length); ++i) {
    const cmp = compareTerms(left[i], right[i]);
    if (cmp) return cmp;
  }
  return sign(left.length, right.length);
}

export function naturalSum(left, right) {
  if (!isOrdinal(left) || !isOrdinal(right)) throw new RangeError('Invalid Cantor list');
  const result = [];
  let i = 0, j = 0;
  while (i < left.length && j < right.length) {
    if (compareTerms(left[i], right[j]) >= 0) result.push(left[i++]);
    else result.push(right[j++]);
  }
  return result.concat(left.slice(i), right.slice(j));
}

// Return G(0),...,G(bound) from an edge-decreasing labelling of descent
// histories. The finite enumeration can be large. This follows the proof,
// including the numerical cutoff at the last entry (not at each entry).
export function rankElementsThrough(bound, precedes, labelDescent) {
  if (!Number.isSafeInteger(bound) || bound < 0) throw new RangeError('Invalid bound');
  const paths = [], labels = [], ranks = [];
  for (let n = 0; n <= bound; ++n) {
    let best;
    for (let i = 0; i < n; ++i) {
      if (precedes(n, i) && (best === undefined || compareTerms(labels[i], labels[best]) < 0)) best = i;
    }
    const path = best === undefined ? [n] : paths[best].concat(n);
    paths.push(path);
    labels.push(labelDescent(path));
    let maximum = [labels[n]];
    // Visit chains backwards from n. Every earlier member must be below n
    // numerically; relation order may be completely different.
    function visit(last, used, sum) {
      if (compareOrdinals(sum, maximum) > 0) maximum = sum;
      for (let i = 0; i < n; ++i) {
        if (used.has(i) || !precedes(i, last)) continue;
        used.add(i);
        visit(i, used, naturalSum(sum, [labels[i]]));
        used.delete(i);
      }
    }
    visit(n, new Set([n]), maximum);
    ranks.push(maximum);
  }
  return ranks;
}
