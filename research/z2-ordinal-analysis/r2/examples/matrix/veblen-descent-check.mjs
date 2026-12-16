import assert from "node:assert/strict";

// A normal form is a nonincreasing list of principal terms.
// An input constant has level h. Lower levels carry a normal-form argument.
function calculus(h, compareInput, flexibleRows = false) {
  const unit = { i: 0, a: [] };
  function principal(p, q) {
    if (p.i === q.i) return p.i === h ? compareInput(p.x, q.x) : compare(p.a, q.a);
    return p.i < q.i ? compare(p.a, [q]) : compare([p], q.a);
  }
  function compare(a, b) {
    for (let i = 0; i < Math.min(a.length, b.length); i++) {
      const c = principal(a[i], b[i]);
      if (c) return c;
    }
    return Math.sign(a.length - b.length);
  }
  function add(a, b) {
    if (!b.length) return a;
    let end = a.length;
    while (end && principal(a[end - 1], b[0]) < 0) end--;
    return a.slice(0, end).concat(b);
  }
  function phi(i, a) {
    return a.length === 1 && a[0].i > i ? a : [{ i, a }];
  }
  function psi(i, a) {
    if (!i) return phi(i, a);
    if (!a.length) return [];
    const finite = a[0].i === 0 && a[0].a.length === 0;
    return phi(i, finite ? a.slice(1) : a);
  }
  const zero = { kind: "zero" }, one = { kind: "one" };
  const sum = (s, t) => ({ kind: "sum", s, t });
  const root = (i, s) => ({ kind: "root", i, s });
  const symbol = x => ({ kind: "input", x });
  const iter = (i, t, q) => { while (q-- > 0) t = root(i, t); return t; };
  const values = new WeakMap();
  function value(t) {
    if (!values.has(t)) values.set(t, computeValue(t));
    return values.get(t);
  }
  function computeValue(t) {
    switch (t.kind) {
      case "zero": return [];
      case "one": return [unit];
      case "input": return [{ i: h, x: t.x }];
      case "sum": return add(value(t.s), value(t.t));
      case "root": return psi(t.i, value(t.s));
    }
    throw Error("unknown term");
  }
  function encode(a) {
    return a.reduce((t, p) => {
      const u = p.i === h ? symbol(p.x) : root(p.i, p.i ? sum(one, encode(p.a)) : encode(p.a));
      return sum(t, u);
    }, zero);
  }
  // Stop at a principal of level >= j. Depth counts only lower constructors.
  function inspect(a, j) {
    let depth = 0, greatestLower = 0;
    const tips = [];
    for (const p of a) {
      if (p.i >= j) tips.push(p);
      else {
        const sub = inspect(p.a, j);
        depth = Math.max(depth, sub.depth + 1);
        greatestLower = Math.max(greatestLower, p.i, sub.greatestLower);
        tips.push(...sub.tips);
      }
    }
    return { depth, tips, greatestLower };
  }
  function countIterations(i, initial, target, depth) {
    let upper = initial;
    for (let q = 0; q <= 3 * (depth + 1); q++) {
      if (compare(upper, target) >= 0) return q;
      upper = psi(i, upper);
    }
    throw Error("insufficient iteration bound");
  }
  function choose(s, target) {
    // The caller supplies target < value(s).
    switch (s.kind) {
      case "one": return { rule: "unit" };
      case "sum": {
        const u = value(s.s);
        if (compare(target, u) < 0) return { rule: "left", sub: choose(s.s, target) };
        let i = 0;
        while (i < u.length && i < target.length && !principal(u[i], target[i])) i++;
        return { rule: "right", sub: choose(s.t, target.slice(i)) };
      }
      case "root": {
        if (!s.i) {
          if (!target.length) return { rule: "erase" };
          const head = target[0];
          return { rule: "copies", q: target.length + 1,
            sub: choose(s.s, head.i === 0 ? head.a : [head]) };
        }
        const { depth, tips, greatestLower } = inspect(target, s.i);
        let floor = [];
        for (const p of tips) {
          const test = p.i === s.i ? add([unit], p.a) : [p];
          if (compare(floor, test) < 0) floor = test;
        }
        const sub = choose(s.s, floor);
        const initial = add(psi(s.i, value(replay(s.s, sub))), [unit]);
        const lowerRow = flexibleRows ? greatestLower : s.i - 1;
        return { rule: "lower", lowerRow, q: countIterations(lowerRow, initial, target, depth), sub };
      }
      case "input": {
        const { depth, tips } = inspect(target, h);
        let y = null;
        for (const p of tips) if (y === null || compareInput(y, p.x) < 0) y = p.x;
        const initial = y === null ? [unit] : [{i: h, x: y}, unit];
        return { rule: "parameter", y, q: countIterations(h - 1, initial, target, depth) };
      }
    }
    throw Error("invalid strict target");
  }
  // Replay reads no target normal form.
  function replay(s, move) {
    const { rule, sub, q } = move;
    if (q !== undefined) assert(Number.isSafeInteger(q) && q >= 0);
    switch (rule) {
      case "unit": assert.equal(s.kind, "one"); return zero;
      case "erase": assert(s.kind === "root" && s.i === 0); return zero;
      case "left": assert.equal(s.kind, "sum"); return replay(s.s, sub);
      case "right": assert.equal(s.kind, "sum"); return sum(s.s, replay(s.t, sub));
      case "copies": {
        assert(s.kind === "root" && s.i === 0);
        const item = root(0, replay(s.s, sub));
        let out = zero;
        for (let i = 0; i < q; i++) out = sum(out, item);
        return out;
      }
      case "lower": {
        assert(s.kind === "root" && s.i > 0);
        assert(Number.isInteger(move.lowerRow) && 0 <= move.lowerRow && move.lowerRow < s.i);
        if (!flexibleRows) assert.equal(move.lowerRow, s.i - 1);
        return iter(move.lowerRow, sum(root(s.i, replay(s.s, sub)), one), q);
      }
      case "parameter": {
        assert.equal(s.kind, "input");
        assert(move.y === null || compareInput(move.y, s.x) < 0);
        return iter(h - 1, move.y === null ? one : sum(symbol(move.y), one), q);
      }
    }
    throw Error("unknown rule");
  }
  return { zero, one, sum, root, symbol, compare, value, encode, choose, replay };
}

let comparisons = 0, histories = 0;
for (const h of [1, 2, 3, 4]) {
  // Labels 20, 7, 14 are in this order, independently of numeric size.
  const order = [20, 7, 14];
  const C = calculus(h, (x, y) => Math.sign(order.indexOf(x) - order.indexOf(y)));
  const { zero, one, root, sum, symbol, value, compare, choose, replay, encode } = C;
  const base = [zero, one, sum(one, one), ...order.map(symbol)];
  const terms = [...base];
  for (let j = 0; j < h; j++) {
    for (const t of base) {
      terms.push(root(j, t), root(j, sum(t, one)), sum(one, root(j, t)));
      for (let k = 0; k < h; k++) terms.push(root(k, root(j, t)));
    }
  }
  for (const a of base) for (const b of base) terms.push(sum(a, b), sum(sum(a, one), b));
  const targets = [...new Map(terms.map(value).map(a => [JSON.stringify(a), a])).values()].sort(compare);
  for (const a of targets) assert.deepEqual(value(encode(a)), a);
  for (const s of terms) {
    const upper = value(s);
    for (const a of targets) {
      if (compare(a, upper) >= 0) continue;
      const output = value(replay(s, choose(s, a)));
      assert(compare(a, output) <= 0 && compare(output, upper) < 0);
      comparisons++;
    }
  }
  // Re-use the actual output term at the next comparison.
  for (let i = 2; i < targets.length; i += 4) {
    let s = encode(targets[i]);
    for (let j = i - 1; j >= 0; j -= Math.max(1, Math.floor(i / 4))) {
      s = replay(s, choose(s, targets[j]));
      assert(compare(targets[j], value(s)) <= 0);
    }
    histories++;
  }
  assert.throws(() => replay(symbol(7), {rule: "parameter", y: 14, q: 1}));
}
console.log("Verified " + comparisons + " targeted moves and " + histories + " finite descending histories.");

// Finite supports with gaps between the inspected row and its pivot.
const V = calculus(7, () => { throw Error("closed game"); }, true);
let variableChecks = 0, skipped = 0;
for (const j of [1, 3, 6]) {
  const s = V.root(j, V.sum(V.one, V.one));
  const lowerValues = [V.zero, V.one, V.root(j, V.one)];
  for (let i = 0; i < j; i++) {
    lowerValues.push(V.root(i, V.one), V.root(i, V.sum(V.root(j, V.one), V.one)));
  }
  for (const t of lowerValues) {
    const a = V.value(t);
    assert(V.compare(a, V.value(s)) < 0);
    const step = V.choose(s, a);
    const out = V.value(V.replay(s, step));
    assert(V.compare(a, out) <= 0 && V.compare(out, V.value(s)) < 0);
    if (step.lowerRow + 1 < j && step.q > 0) skipped++;
    variableChecks++;
  }
}
assert(skipped > 0);
console.log("Verified " + variableChecks + " comparisons with a variable row choice, including " + skipped + " positive iterations across a row gap.");

// Freund row terms for the sample dilator D_A(X) = sum over A of (1 + X + X^2).
// Coordinate lists are full-support traces at the arity of the child list.
function bhNode(a, coords, children) {
  assert.deepEqual([...new Set(coords)].sort(), children.map((_, i) => i));
  return { a, coords, children, key: JSON.stringify([a, coords, children.map(c => c.key)]) };
}
const cmpMemo = new WeakMap();
function bhCompare(s, t) {
  if (s.key === t.key) return 0;
  if (!cmpMemo.has(s)) cmpMemo.set(s, new WeakMap());
  const cache = cmpMemo.get(s);
  if (cache.has(t)) return cache.get(t);
  // Compare transported labels in D(|supp(s) union supp(t)|).
  const union = [...new Map([...s.children, ...t.children].map(u => [u.key, u])).values()].sort(bhCompare);
  function places(u) { return u.coords.map(i => union.findIndex(v => v.key === u.children[i].key)); }
  let label = Math.sign(s.a - t.a) || Math.sign(s.coords.length - t.coords.length);
  if (!label) {
    const a = places(s), b = places(t);
    for (let i = 0; i < a.length && !label; i++) label = Math.sign(a[i] - b[i]);
  }
  const below = (label < 0 && s.children.every(u => bhCompare(u, t) < 0))
    || t.children.some(u => bhCompare(s, u) <= 0);
  const result = below ? -1 : 1;
  cache.set(t, result);
  return result;
}
function relabel(s, f) { return bhNode(f(s.a), s.coords, s.children.map(u => relabel(u, f))); }
const atoms = [0, 1, 2].map(a => bhNode(a, [], []));
const rows = [...atoms];
for (const a of [0, 1, 2]) {
  for (const u of atoms) for (const coords of [[0], [0, 0]]) rows.push(bhNode(a, coords, [u]));
  for (let i = 0; i < atoms.length; i++) for (let j = i + 1; j < atoms.length; j++) {
    for (const coords of [[0, 1], [1, 0]]) rows.push(bhNode(a, coords, [atoms[i], atoms[j]]));
  }
}
for (const u of rows.slice()) rows.push(bhNode(1, [0], [u]));
const unique = [...new Map(rows.map(u => [u.key, u])).values()].sort(bhCompare);
const renamed = unique.map(s => relabel(s, x => 2 * x + 1));
for (let i = 0; i < unique.length; i++) for (let j = 0; j < unique.length; j++) {
  assert.equal(bhCompare(unique[i], unique[j]), Math.sign(i - j));
  assert.equal(bhCompare(renamed[i], renamed[j]), Math.sign(i - j));
}
// Realize the descending row names by one outer copy per comparison.
const U = calculus(unique.length + 1, () => { throw Error("closed game"); }, true);
let current = U.root(unique.length, U.one), inner = {rule: "unit"};
for (let j = unique.length - 1; j >= 1; j--) {
  assert(bhCompare(unique[j - 1], unique[j]) < 0);
  current = U.replay(current, {rule: "lower", lowerRow: j, sub: inner, q: 1});
  assert.equal(current.i, j);
  inner = {rule: "right", sub: {rule: "unit"}};
}
console.log("Checked both orders on " + unique.length + " Bachmann-Howard terms under trace relabeling and replayed the entire descent.");

// The seeds belong to the first summand. All polynomial trace labels
// belong to the second summand, including its own constants.
function seededTerm(color, args, xEmbedding, traceEmbedding) {
  const entries = args.map(xEmbedding);
  const support = [...new Set(entries)].sort((a, b) => a - b);
  const markers = support.map(x => bhNode(x, [], []));
  return bhNode(1000 + traceEmbedding(color), entries.map(x => support.indexOf(x)), markers);
}
const finiteX = [1, 4, 9];
const configurations = [[], ...finiteX.map(x => [x])];
for (const x of finiteX) for (const y of finiteX) configurations.push([x, y]);
const samples = [];
for (const color of [0, 1, 2]) for (const args of configurations) samples.push({color, args});
function compareConfiguration(s, t) {
  if (s.color !== t.color) return Math.sign(s.color - t.color);
  if (s.args.length !== t.args.length) return Math.sign(s.args.length - t.args.length);
  for (let i = 0; i < s.args.length; i++) {
    if (s.args[i] !== t.args[i]) return Math.sign(s.args[i] - t.args[i]);
  }
  return 0;
}
const id = x => x, onMarkers = x => 2*x + 1, onTraces = c => 3*c + 2;
const nodes = samples.map(({color, args}) => seededTerm(color, args, id, id));
for (const [i, s] of samples.entries()) {
  const direct = seededTerm(s.color, s.args, onMarkers, onTraces);
  const transported = relabel(nodes[i], a => a < 1000 ? onMarkers(a) : 1000 + onTraces(a - 1000));
  assert.equal(direct.key, transported.key);
  for (const marker of finiteX) assert(bhCompare(bhNode(marker, [], []), nodes[i]) < 0);
  for (const [j, t] of samples.entries()) {
    assert.equal(bhCompare(nodes[i], nodes[j]), compareConfiguration(s, t));
  }
}
console.log("Checked " + samples.length**2 + " seeded comparisons and both naturality coordinates.");
