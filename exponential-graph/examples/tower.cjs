// Round the endpoints of x -> (3/2)^x outwards, on the fixed grid 1/Q.
// All variables that affect the bracket or the stopping test are BigInts.
'use strict';
const fs = require('node:fs');

function sqrtDown(x) {
  let lo = 0n, hi = x + 1n;
  while (lo + 1n < hi) {
    const mid = (lo + hi) >> 1n;
    if (mid * mid <= x) lo = mid;
    else hi = mid;
  }
  return lo;
}

function* rootPairs(p) {
  const q = 1n << p;
  let l = (3n*q) >> 1n, h = l;
  for (let i = 1n; i <= p; ++i) {
    l = sqrtDown(q*l);
    h = sqrtDown(q*h - 1n) + 1n;
    yield [l, h];
  }
}

function endpoint(x, p, up) {
  const q = 1n << p;
  let y = q, mask = q;
  for (const [l,h] of rootPairs(p)) {
    mask >>= 1n;
    if (x & mask) y = up ? (y*h + q - 1n) >> p : (y*l) >> p;
  }
  const a = x >> p;
  const num = y * (3n ** a);
  return up ? (num + (1n << a) - 1n) >> a : num >> a;
}

// Returns the floor and parity. Optional 'emit' records a successful path.
// The theorem concerns the algorithm with unbounded work tapes. Like any
// executable this implementation is limited by its runtime and resources.
function floorTower(n, emit = null) {
  if (typeof n !== 'bigint' || n < 0n) throw RangeError('need a nonnegative BigInt');
  if (n === 0n) return {floor: 1n, parity: 1n, p: 0n};
  retry: for (let p = 16n; ; p *= 2n) {
    const q = 1n << p;
    let l = q, h = q;
    const steps = [];
    for (let j = 0n; j < n; ++j) {
      if (h > p*q) continue retry;
      l = endpoint(l, p, false);
      h = endpoint(h, p, true);
      if (emit) steps.push([l,h]);
    }
    const floor = l >> p;
    if (floor*q < l && h < (floor+1n)*q) {
      if (emit) emit(steps);
      return {floor, parity: floor & 1n, p};
    }
  }
}

function examples() {
  const roots = {}, runs = [];
  for (let n = 0n; n <= 13n; ++n) {
    let steps = [];
    const result = floorTower(n, path => { steps = path; });
    if (result.p > 0n && !roots[result.p]) roots[result.p] = [...rootPairs(result.p)];
    runs.push({n,...result,steps});
  }
  return {roots,runs};
}

function json(data) {
  return JSON.stringify(data, (_,v) => typeof v === 'bigint' ? v.toString() : v, 2) + '\n';
}

if (require.main === module) {
  const [arg, path] = process.argv.slice(2);
  if (arg === '--examples' && path) fs.writeFileSync(path, json(examples()));
  else if (/^(?:[0-9]|1[0-3])$/.test(arg)) process.stdout.write(json(floorTower(BigInt(arg))));
  else throw Error('Use node tower.cjs 0..13 or node tower.cjs --examples file.json. ' +
                   'The command line is capped because the floor at height 14 is enormous.');
}
module.exports = {floorTower};
