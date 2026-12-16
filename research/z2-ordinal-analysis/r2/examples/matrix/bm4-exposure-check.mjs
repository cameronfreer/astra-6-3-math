import assert from "node:assert/strict";
import { ancestry, nativeStep } from "./copy-search-check.mjs";

function entry(array, col, row) { return array[col][row] ?? 0; }
function maxRow(column, chains) {
  for (let r = chains.length - 1; r >= 0; r--) if (chains[r][column].length) return r;
  return -1;
}
function head(array, i, h) { return Array.from({length: h}, (_, k) => entry(array, i, k)); }
function less(a, b) {
  const k = a.findIndex((v, i) => v !== b[i]);
  return k >= 0 && a[k] < b[k];
}

let routes = 0, preparations = 0, maxPeels = 0, suffixRestarts = 0;
function expose(start, active, h, r, binder) {
  const before = start.slice(0, active).map((_, i) => head(start, i, h));
  const alphabet = Array.from({length: h}, (_, k) =>
    new Set(start.slice(0, active+1).map(col => col[k] ?? 0)));
  const bound = alphabet.reduce((n, a) => n * a.size, 1);
  let current = start;
  for (let peels = 0; peels < bound; peels++) {
    const prefix = current.slice(0, active+1);
    const {chains} = ancestry(prefix, h);
    assert(chains[r][active].includes(binder));
    const k = maxRow(active, chains), parent = chains[k][active][0];
    if (k === r && parent === binder) {
      maxPeels = Math.max(maxPeels, peels);
      routes++;
      return;
    }
    if (current.length > prefix.length) suffixRestarts++;
    const next = nativeStep(prefix, chains, 2).target;
    const oldHead = head(current, active, h), newHead = head(next, active, h);
    assert(less(newHead, oldHead));
    for (let j = 0; j < h; j++) {
      assert(alphabet[j].has(newHead[j]));
      assert.equal(newHead[j], j < k ? oldHead[j] : entry(current, parent, j));
    }
    for (let i = 0; i < active; i++) assert.deepEqual(head(next, i, h), before[i]);
    preparations++;
    current = next;
  }
  assert.fail("finite exposure bound exhausted before the target");
}
for (const h of [1, 2, 3, 4]) {
  const todo = [{a: [Array(h).fill(0), Array(h).fill(1)], d: 0}];
  const seen = new Set();
  for (let i = 0; i < todo.length; i++) {
    const {a, d} = todo[i];
    const key = JSON.stringify(a);
    if (seen.has(key) || !a.length) continue;
    seen.add(key);
    const {chains} = ancestry(a, h);
    for (let col = 1; col < a.length; col++)
      for (let row = 0; row < h; row++)
        for (const b of chains[row][col]) expose(a, col, h, row, b);
    if (d < 6)
      for (const idx of [0, 1, 2, 3]) {
        const t = nativeStep(a, chains, idx).target;
        if (t.length <= 10) todo.push({a: t, d: d+1});
      }
  }
}
assert(preparations > 0 && suffixRestarts > 0 && maxPeels > 1);
console.log(`Verified ${routes} exposure routes, ${preparations} preparations, maximum ${maxPeels} preparations.`);
