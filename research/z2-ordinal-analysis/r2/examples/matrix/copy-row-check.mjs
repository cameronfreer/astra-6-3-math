import assert from "node:assert/strict";

// Fact kind 0 is strict order. Kind k+1 is row k.
// Labels are generated in order: old bound, columns, images of each request.
const key = (kind, left, right) => [kind, left, right].join(",");
const range = size => Array.from({ length: size }, (_, i) => i);
function check(condition, message) {
  if (!condition) throw new Error(message);
}
function natural(value) {
  return Number.isSafeInteger(value) && value >= 0;
}
function diagram(height, width, marked = () => false) {
  const marks = [];
  for (const k of range(height))
    for (const i of range(width))
      for (let j = i + 1; j < width; j++)
        if (marked(k, i, j)) marks.push([k, i, j]);
  return { height, width, marks };
}
function wellFormed(d) {
  check(natural(d.height) && natural(d.width), "dimensions");
  for (const [k, i, j] of d.marks)
    check([k, i, j].every(natural) && k < d.height && i < j && j < d.width, "mark");
}
export function verify(source, target, certificate) {
  wellFormed(source);
  wellFormed(target);
  const h = source.height;
  check(target.height === h, "different heights");
  const facts = new Set();
  const requests = [];
  let size = 1 + source.width;
  const has = (k, x, y) => facts.has(key(k, x, y));
  const put = (k, x, y) => facts.add(key(k, x, y));
  for (let i = 1; i < size; i++) {
    put(0, i, 0);
    for (let j = i + 1; j < size; j++) put(0, i, j);
  }
  for (const [k, i, j] of source.marks) put(k + 1, i + 1, j + 1);
  function close() {
    // No rule in this loop allocates a label.
    let before;
    do {
      before = facts.size;
      for (const { r, a, b, L, U, images } of requests) {
        for (const [j, y] of U.entries()) {
          const image = images[j];
          put(0, image, a);
          for (const x of L) {
            put(0, x, image);
            for (let k = 1; k <= h; k++)
              if (has(k, x, y)) put(k, x, image);
          }
          for (let k = 1; k <= r; k++)
            if (has(k, y, b)) put(k, image, a);
          for (const [i, x] of U.entries())
            for (let k = 0; k <= h; k++)
              if (has(k, x, y)) put(k, images[i], image);
        }
      }
      for (let k = 0; k <= h; k++)
        for (let x = 0; x < size; x++)
          for (let y = 0; y < size; y++)
            if (has(k, x, y)) {
              if (k > 0) put(0, x, y);
              for (let z = 0; z < size; z++)
                if (has(k, y, z)) put(k, x, z);
            }
    } while (before !== facts.size);
  }
  for (const { r, a, b, L, U } of certificate.requests) {
    close();
    check([a, b, ...L, ...U].every(x => natural(x) && x < size), "unknown label");
    check(natural(r) && r < h && has(r + 1, a, b), "pivot");
    check(L.every(x => has(0, x, a)), "lower list");
    check(U.every(y => (y === a || has(0, a, y)) && has(0, y, b)), "upper list");
    const images = U.map(() => size++);
    requests.push({ r, a, b, L, U, images });
  }
  close();
  const { bound, columns } = certificate;
  check(has(0, bound, 0), "new bound");
  check(columns.length === target.width && columns.every(x => has(0, x, bound)), "columns");
  for (const [j, y] of columns.entries())
    for (const x of columns.slice(0, j)) check(has(0, x, y), "column order");
  for (const [k, i, j] of target.marks)
    check(has(k + 1, columns[i], columns[j]), "target mark");
  return true;
}
function cliqueStep(height, width, copies) {
  const U = range(width - 1).map(i => i + 1);
  const columns = [];
  const requests = [];
  for (let q = 0; q < copies; q++) {
    requests.push({ r: height - 1, a: 1, b: width, L: [...columns], U });
    for (const i of range(U.length)) columns.push(width + 1 + q * U.length + i);
  }
  return { requests, bound: 1, columns };
}
function lift(prefixWidth, certificate) {
  const prefix = range(prefixWidth).map(i => i + 1);
  const rename = x => x === 0 ? 0 : prefixWidth + x;
  return {
    requests: certificate.requests.map(({ r, a, b, L, U }) => ({
      r, a: rename(a), b: rename(b), L: [...prefix, ...L.map(rename)], U: U.map(rename)
    })),
    bound: rename(certificate.bound),
    columns: [...prefix, ...certificate.columns.map(rename)]
  };
}
function withPrefix(p, d) {
  const result = diagram(d.height, p + d.width, (_, i, j) => i < p && j < p);
  result.marks.push(...d.marks.map(([k, i, j]) => [k, p + i, p + j]));
  return result;
}
let checked = 0;
for (const h of [1, 2, 3])
  for (const width of [2, 3, 4])
    for (const copies of [0, 1, 2, 4]) {
      const cert = cliqueStep(h, width, copies);
      const source = diagram(h, width, () => true);
      const target = diagram(h, (width - 1) * copies, (k, i, j) =>
        width === 2 ? k < h - 1 : Math.floor(i / (width - 1)) === Math.floor(j / (width - 1)));
      for (const p of [0, 2]) {
        assert(verify(withPrefix(p, source), withPrefix(p, target), lift(p, cert)));
        checked++;
      }
    }
// A two-column pivot cannot transmit its own row across singleton copies.
assert.throws(() => verify(diagram(1, 2, () => true), diagram(1, 2, () => true),
  cliqueStep(1, 2, 2)), /target mark/);
// Neither a missing top pivot nor an unproved protected-prefix order can be assumed.
assert.throws(() => verify(diagram(2, 2, k => k === 0), diagram(2, 1),
  cliqueStep(2, 2, 1)), /pivot/);
const lost = lift(1, cliqueStep(1, 2, 1));
lost.requests[0].L = [];
assert.throws(() => verify(withPrefix(1, diagram(1, 2, () => true)),
  withPrefix(1, diagram(1, 1)), lost), /column order/);
console.log(`Verified ${checked} copy certificates and rejected all 3 invalid certificates.`);

// Compile the nested-root move from any supplied suffix certificate.
function rootThrough(d, row) {
  const rooted = diagram(d.height, d.width + 1, (k, i) => i === 0 && k <= row);
  rooted.marks.push(...d.marks.map(([k, i, j]) => [k, i + 1, j + 1]));
  return rooted;
}
function nestedRootStep(source, target, cert, row, count, lowerRow = row - 1) {
  assert(0 <= lowerRow && lowerRow < row);
  const replay = lift(1, cert);
  const requests = [...replay.requests];
  const columns = [];
  let fresh = source.width + 2 + requests.reduce((sum, req) => sum + req.U.length, 0);
  function copy(U) {
    requests.push({ r: row, a: 1, b: replay.bound, L: [...columns], U });
    for (const _ of U) columns.push(fresh++);
  }
  for (let i = 0; i < count; i++) copy([1]);
  copy(replay.columns);
  copy([1]);
  let result = rootThrough(target, row);
  result.width += 1;
  for (let i = 0; i < count; i++) result = rootThrough(result, lowerRow);
  return { source: rootThrough(source, row), target: result, cert: { requests, columns, bound: 1 } };
}
let nestedChecks = 0;
for (const height of [2, 3, 4]) {
  for (let row = 1; row < height; row++) {
    for (const copies of [0, 1, 2]) {
      const source = diagram(height, 3, () => true);
      const target = diagram(height, 2 * copies, (_, i, j) => Math.floor(i / 2) === Math.floor(j / 2));
      const cert = cliqueStep(height, 3, copies);
      assert(verify(source, target, cert));
      for (const count of [0, 1, 3]) {
        const step = nestedRootStep(source, target, cert, row, count);
        assert(verify(step.source, step.target, step.cert));
        nestedChecks++;
        if (count > 0) {
          const extra = { ...step.target, marks: [...step.target.marks, [row, 0, count]] };
          assert.throws(() => verify(step.source, extra, step.cert), /target mark/);
        }
      }
    }
  }
}
console.log("Verified " + nestedChecks + " nested-root certificates, including empty targets and zero iterations.");

const gapSource = diagram(4, 3, () => true);
const gapTarget = diagram(4, 2, () => true);
for (const i of [0, 1]) {
  const step = nestedRootStep(gapSource, gapTarget, cliqueStep(4, 3, 1), 3, 2, i);
  assert(verify(step.source, step.target, step.cert));
}
console.log("Verified both nonadjacent lower-row choices at pivot 3.");
