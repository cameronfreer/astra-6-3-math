import assert from "node:assert/strict";
import { ancestry, nativeStep } from "./copy-search-check.mjs";

function canonical(array) {
  let height = 0;
  for (const column of array) column.forEach((x, r) => { if (x) height = Math.max(height, r+1); });
  return array.map(column => column.slice(0, height));
}
function step(array, index) {
  const {chains} = ancestry(array, array[0].length);
  return nativeStep(array, chains, index);
}
function ramp(array, rows) {
  return canonical(array.map((column, i) => [...Array(rows).fill(i), ...column]));
}
function prefix(array, count) { return canonical(array.slice(0, count)); }
function shifted(array, h) {
  return canonical([Array(h).fill(0), ...array.map(col =>
    Array.from({length: h}, (_, r) => 1+(col[r] ?? 0)))]);
}
function truncate(array, width) {
  while (array.length > width) array = step(array, 0).target;
  return array;
}

let lifts = 0, terminals = 0, translations = 0, higherPivots = 0, preparations = 0;
function checkMove(a, h, v) {
  const child = step(a, v);
  for (const rows of [1, 2, 3]) {
    const rich = step(ramp(a, rows), child.row >= 0 ? v+1 : 1).target;
    const goal = ramp(child.target, rows);
    assert.deepEqual(prefix(rich, goal.length), goal);
    if (a.length > 1) {
      assert(rich.length > goal.length);
      for (let i = 0; i < rich.length; i++) {
        for (let r = 0; r < rows-1; r++) assert.equal(rich[i][r], i);
      }
    }
    lifts++;
    if (child.row < 0 && a.length > 1) terminals++;
  }
  if (a.length === 1) return;
  let current = shifted(a, h);
  const width = current.length;
  const goal = shifted(child.target, h);
  if (child.row < 0) {
    assert.deepEqual(step(current, 0).target, goal);
  } else {
    let pivot = step(current, 0).row;
    if (pivot > child.row) higherPivots++;
    const seen = new Set();
    while (pivot > child.row) {
      const key = JSON.stringify(current.at(-1));
      assert(!seen.has(key), "exposure repeated its active column");
      seen.add(key);
      current = truncate(step(current, 2).target, width);
      preparations++;
      pivot = step(current, 0).row;
    }
    assert.equal(pivot, child.row);
    assert.deepEqual(step(current, v).target, goal);
  }
  translations++;
}
for (const h of [1, 2, 3]) {
  const seed = [Array(h).fill(0), Array(h).fill(1)];
  const todo = [{a: seed, depth: 0}], seen = new Set();
  for (let i = 0; i < todo.length; i++) {
    const {a, depth} = todo[i];
    const key = JSON.stringify(a);
    if (!a.length || seen.has(key)) continue;
    seen.add(key);
    for (const index of [0, 1, 2, 3]) {
      checkMove(a, h, index);
      const child = step(a, index).target;
      if (depth < 5 && child.length <= 8) todo.push({a: child, depth: depth+1});
    }
  }
}
assert(higherPivots > 0 && preparations >= higherPivots && terminals > 0);

function F(rows, x) {
  if (!rows) return x+1;
  let value = x+1;
  for (let i = 0; i < x; i++) value = F(rows-1, value);
  return value;
}
function deleteWithDelay(start, rows, budget) {
  if (!rows) return {a: step(start, 0).target, budget: budget+1};
  assert(start.length >= 2);
  const width = start.length-1;
  let state = {a: step(start, budget).target, budget: budget+1};
  while (state.a.length > width) state = deleteWithDelay(state.a, rows-1, state.budget);
  assert.deepEqual(state.a, prefix(start, width));
  assert(state.budget >= F(rows, budget));
  return state;
}
let delays = 0;
for (const [r, x] of [[1,1],[1,3],[2,1],[2,2],[3,1]]) {
  for (const suffix of [[[0],[0],[0]], [[0],[0],[1]]]) {
    deleteWithDelay(ramp(suffix, r), r, x);
    delays++;
  }
}
console.log(`Verified ${lifts} lifted moves (${terminals} terminal cases with surplus), ${translations} translated moves, ${higherPivots} interfering pivots, ${preparations} preparations and ${delays} recursive deletions.`);
