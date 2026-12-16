import assert from "node:assert/strict";
import { verify } from "./copy-row-check.mjs";

const labels = (count, start = 1) => Array.from({length: count}, (_, i) => i + start);
const blank = (height, width) => ({height, width, marks: []});

function append(left, right) {
  assert.equal(left.height, right.height);
  return { height: left.height, width: left.width + right.width,
    marks: [...left.marks, ...right.marks.map(([k, i, j]) => [k, i + left.width, j + left.width])] };
}
function rooted(d) {
  const result = append(blank(d.height, 1), d);
  for (const k of labels(d.height, 0))
    for (const j of labels(d.width)) result.marks.push([k, 0, j]);
  return result;
}

// The current stack is P followed by a rooted copy of D. Each entry
// of children contains a separate certified move from the original D.
export function branchCertificate(prefix, d, children) {
  assert(d.height > 0);
  const source = append(prefix, rooted(d));
  const kept = labels(prefix.width);
  const pivot = prefix.width + 1;
  const requests = [];
  let next = source.width + 1;
  let target = prefix;
  const produced = [];
  for (const {diagram, certificate} of children) {
    const map = [0, ...labels(d.width, pivot + 1)];
    for (const q of certificate.requests) {
      requests.push({r: q.r, a: map[q.a], b: map[q.b],
        L: [...kept, pivot, ...q.L.map(x => map[x])], U: q.U.map(x => map[x])});
      for (const _ of q.U) map.push(next++);
    }
    const U = [pivot, ...certificate.columns.map(x => map[x])];
    requests.push({r: 0, a: pivot, b: map[certificate.bound], L: [...kept, ...produced], U});
    for (const _ of U) produced.push(next++);
    target = append(target, rooted(diagram));
  }
  return {source, target, certificate: {requests, bound: pivot, columns: [...kept, ...produced]}};
}

// For a native nonterminal expansion, b is the last column, a its
// maximal-row parent. The constructor uses one more request than the
// expansion index: the original upper block is excluded by the final bound.
export function expansionCertificate(width, row, parent, index) {
  const a = parent + 1, b = width;
  assert(index >= 0 && a < b);
  const U = labels(b - a, a);
  const columns = labels(parent);
  const requests = [];
  let next = width + 1;
  for (let i = 0; i <= index; i++) {
    requests.push({r: row, a, b, L: [...columns], U});
    for (const _ of U) columns.push(next++);
  }
  return {requests, bound: a, columns};
}

let tests = 0;
for (const h of [1, 2, 3]) {
  const d = blank(h, 3);
  for (const k of labels(h, 0)) d.marks.push([k, 1, 2]);
  const empty = {diagram: blank(h, 0), certificate: {requests: [], bound: 1, columns: []}};
  const one = {diagram: blank(h, 1), certificate: {requests: [], bound: 2, columns: [1]}};
  const copied = {diagram: blank(h, 3), certificate: expansionCertificate(3, h - 1, 1, 1)};
  for (const k of labels(h - 1, 0)) copied.diagram.marks.push([k, 1, 2]);
  for (const child of [empty, one, copied]) assert(verify(d, child.diagram, child.certificate));
  for (const p of [0, 2]) {
    const prefix = blank(h, p);
    if (p) prefix.marks.push([h-1, 0, 1]);
    for (const children of [[], [empty], [copied, one], [one, copied, empty, copied]]) {
      const s = branchCertificate(prefix, d, children);
      assert(verify(s.source, s.target, s.certificate));
      tests++;
    }
  }
}
console.log(`Verified ${tests} branching certificates at three heights.`);

// Compute native numeric children independently of the certificate builder.
// The rows of a parent's chain are nested, as in BM4 Reference.lean.
export function ancestry(array, h) {
  const chains = [];
  const marks = [];
  for (let k = 0; k < h; k++) {
    const row = [];
    for (let j = 0; j < array.length; j++) {
      let p = j - 1;
      while (p >= 0 && !(array[p][k] < array[j][k] &&
             (k === 0 || chains[k-1][j].includes(p)))) p--;
      row.push(p < 0 ? [] : [p, ...row[p]]);
      for (const i of row[j]) marks.push([k, i, j]);
    }
    chains.push(row);
  }
  return {chains, diagram: {height: h, width: array.length, marks}};
}
export function nativeStep(array, chains, index) {
  const b = array.length - 1;
  let r = array[b].length - 1;
  while (r >= 0 && !chains[r][b].length) r--;
  let result;
  let certificate;
  if (r < 0) {
    result = array.slice(0, b);
    certificate = {requests: [], bound: b + 1, columns: labels(b)};
  } else {
    const a = chains[r][b][0];
    result = array.slice(0, a);
    for (let q = 0; q <= index; q++)
      for (let j = a; j < b; j++)
        result.push(array[j].map((x, k) =>
          k < r && (j === a || chains[k][j].includes(a))
            ? x + q * Math.max(0, array[b][k] - array[a][k]) : x));
    certificate = expansionCertificate(array.length, r, a, index);
  }
  let height = 0;
  for (const column of result)
    column.forEach((x, k) => { if (x) height = Math.max(height, k + 1); });
  return {target: result.map(c => c.slice(0, height)), certificate, row: r};
}
let steps = 0, nontrivialBlocks = 0, terminal = 0;
for (const h of [1, 2, 3, 4]) {
  const initial = [Array(h).fill(0), Array(h).fill(1)];
  const todo = [{array: initial, depth: 0}];
  const seen = new Set();
  for (let i = 0; i < todo.length; i++) {
    const {array, depth} = todo[i];
    const key = JSON.stringify(array);
    if (seen.has(key) || !array.length) continue;
    seen.add(key);
    const source = ancestry(array, h);
    for (const index of [0, 1, 2, 3]) {
      const step = nativeStep(array, source.chains, index);
      const target = ancestry(step.target, h);
      assert(verify(source.diagram, target.diagram, step.certificate));
      steps++;
      if (step.row < 0) terminal++;
      if (step.certificate.requests[0]?.U.length > 1) nontrivialBlocks++;
      if (depth < 5 && step.target.length <= 7) todo.push({array: step.target, depth: depth+1});
    }
  }
}
assert(nontrivialBlocks && terminal);
console.log(`Verified ${steps} native expansions, including ${nontrivialBlocks} multi-column block copies and ${terminal} terminal deletions.`);
