import assert from "node:assert/strict";
import { verify } from "./copy-row-check.mjs";

// A forest is a list of trees; a tree is represented by its child forest.
// An ordinal is a forest with hereditarily nonincreasing siblings.
function compare(a, b) {
  for (let i = 0; i < Math.min(a.length, b.length); i++) {
    const c = compare(a[i], b[i]);
    if (c) return c;
  }
  return Math.sign(a.length - b.length);
}
function value(forest) {
  const sum = [];
  for (const children of forest) {
    const exponent = value(children);
    while (sum.length && compare(sum.at(-1), exponent) < 0) sum.pop();
    sum.push(exponent);
  }
  return sum;
}
function layout(forest) {
  let width = 0;
  const marks = [];
  function visit(trees, ancestors) {
    return trees.map(children => {
      const label = ++width;
      for (const a of ancestors) marks.push([0, a - 1, label - 1]);
      const subtrees = visit(children, [...ancestors, label]);
      return { label, end: width, children: subtrees, exponent: children };
    });
  }
  const roots = visit(forest, []);
  return { roots, diagram: { height: 1, width, marks } };
}
export function compile(source, target) {
  assert(compare(value(source), source) === 0 && compare(value(target), target) === 0, "expected CNF");
  assert(compare(target, source) < 0, "expected strict decrease");
  const { roots, diagram } = layout(source);
  const requests = [];
  let next = diagram.width + 1;
  // Keep all earlier frozen columns below the new images. The caller
  // supplies ancestor marks separately, as facts on these same columns.
  function descend(trees, wanted, frozen) {
    let i = 0;
    const common = [];
    while (i < Math.min(trees.length, wanted.length) && !compare(trees[i].exponent, wanted[i])) {
      const t = trees[i++];
      for (let label = t.label; label <= t.end; label++) common.push(label);
    }
    const p = trees[i];
    assert(p, "no source pivot");
    const kept = [...frozen, ...common];
    const copied = [];
    for (const term of wanted.slice(i)) {
      const inner = descend(p.children, term, [...kept, p.label]);
      const U = [p.label, ...inner.columns];
      requests.push({ r: 0, a: p.label, b: inner.bound, L: [...kept, ...copied], U });
      for (const _ of U) copied.push(next++);
    }
    return { bound: p.label, columns: [...common, ...copied] };
  }
  return { requests, ...descend(roots, target, []) };
}

// Enumerate all ordered forests of a given node count, including non-CNFs.
const layers = [[[]]];
function forestsOfWidth(width) {
  while (layers.length <= width) {
    const size = layers.length;
    const layer = [];
    for (let sub = 0; sub < size; sub++)
      for (const t of layers[sub])
        for (const rest of layers[size - 1 - sub]) layer.push([t, ...rest]);
    layers.push(layer);
  }
  return layers[width];
}
export function leastForestBound(diagram) {
  assert(diagram.height === 1);
  let least;
  for (const forest of forestsOfWidth(diagram.width)) {
    const ancestors = new Set(layout(forest).diagram.marks.map(m => m.join(",")));
    if (!diagram.marks.every(m => ancestors.has(m.join(",")))) continue;
    const bound = value(forest);
    if (least === undefined || compare(bound, least) < 0) least = bound;
  }
  assert(least !== undefined, "diagram has no covering forest");
  return least;
}
forestsOfWidth(6);
const ordinals = layers.flat().filter(f => compare(value(f), f) === 0).sort(compare);
let pairs = 0;
for (const [i, source] of ordinals.entries()) {
  assert.deepEqual(leastForestBound(layout(source).diagram), source);
  for (const target of ordinals.slice(0, i)) {
    const cert = compile(source, target);
    assert(verify(layout(source).diagram, layout(target).diagram, cert));
    pairs++;
  }
}
// The single edge skips a column. Its least cover has a root and two leaves.
assert.deepEqual(leastForestBound({height: 1, width: 3, marks: [[0, 0, 2]]}), [[[], []]]);
console.log(`Verified all ${pairs} strict comparisons of the ${ordinals.length} CNFs with at most 6 nodes.`);
