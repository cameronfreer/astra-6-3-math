// Run with node examples/series.cjs examples/examples.json
// Finite checks for heights 0 through 13. No floating-point transcendental calls.
'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const ceil = (a, b) => (a + b - 1n) / b;

// AR04. The logarithm tree returns [D*S, 25^(r-l), product of odd factors].
function logTree(l, r) {
  if (r === l + 1n) return [25n, 25n, 2n*l + 1n];
  const c = (l + r) / 2n;
  const [s, p, u] = logTree(l, c), [t, q, v] = logTree(c, r);
  return [s*q*v + u*t, p*q, u*v];
}

// For the increment a/w return [D*T, D*B, D] with the common denominator D.
function expTree(a, w, l, r) {
  if (r === l + 1n) return [w*r, a, w*r];
  const c = (l + r) / 2n;
  const [s, u, e] = expTree(a, w, l, c), [t, v, f] = expTree(a, w, c, r);
  return [s*f + u*t, u*v, e*f];
}

function series(p) {
  const q = 1n << p, b = 2n*p, D = 1n << b;
  const [s, r, v] = logTree(0n, p);
  const L = 2n*D*s / (5n*r*v);
  assert(5n*D < 12n*r && (12n + b)*q < 2n*D, 'series error budget');
  return x => {
    const a = x/q, y = (x%q)*L/q;
    let num = 3n**a, den = 1n << a, prev = 0n;
    for (let d = 1n; d <= b; d *= 2n) {
      const w = 1n << d, h = (y - prev) >> (b - d);
      prev += h << (b - d);
      const m = ceil(2n*(b + 2n), d);
      const [t, tail, f] = expTree(h, w, 0n, m);
      assert(h*h <= w && 4n*D*tail <= f, 'block error budget');
      num *= t;
      den *= f;
    }
    assert.equal(prev, y);
    const lo = q*num/den, hi = ceil((q + 1n)*num, den);
    assert((hi - lo)*den <= 3n*num, 'endpoint width');
    return [lo, hi];
  };
}

// Independent bounds using directed rounding at scale R. Sum p log terms
// separately. Each loses <1 unit, and the whole omitted tail loses <1 more.
// For 0 <= z <= 1/2 sum exp(z) without splitting z into blocks. The tail
// starting at j=3p+2 is <= 2^(1-j) < 1/R. Round every term outwards.
function checkImage(x, out, p, up) {
  const q = 1n << p, R = 1n << (3n*p);
  assert(0n <= x && x <= p*q, 'input outside the trial range');
  let log = 0n, power = 1n;
  for (let j = 0n; j < p; ++j) {
    log += 2n*R / (5n*(2n*j + 1n)*power);
    power *= 25n;
  }
  assert(5n*R < 12n*power && 2n*(log+p+1n) <= R);
  const z = (x%q)*(up ? log+p+1n : log); // argument is z/(qR)
  let term = R, sum = R;
  for (let j = 1n; j <= 3n*p+1n; ++j) {
    const a = term*z, b = j*q*R;
    term = up ? ceil(a, b) : a/b;
    sum += term;
  }
  if (up && z) ++sum;
  const left = out*R*(2n**(x/q)), right = q*sum*(3n**(x/q));
  assert(up ? left >= right : left <= right, 'uncertified endpoint');
}

function trial(n) {
  if (!n) return [0n, 1n, 1n];
  retry: for (let p = 16n; p <= 128n; p *= 2n) {
    const q = 1n << p, step = series(p);
    let l = q, h = q;
    for (let i = 0n; i < n; ++i) {
      if (h > p*q) continue retry;
      const a = step(l)[0], b = step(h)[1];
      checkImage(l, a, p, false);
      checkImage(h, b, p, true);
      l = a; h = b;
    }
    if (l%q > 0n && h < (l/q + 1n)*q) return [p, l, h];
  }
  assert.fail('example exceeded the tested precision range');
}

function check({runs}) {
  assert.equal(runs.length, 14);
  console.log('n series_p floor parity lower_remainder upper_remainder');
  for (const [i, run] of runs.entries()) {
    const n = BigInt(i), [p, l, h] = trial(n), q = 1n << p, floor = l/q;
    assert.equal(run.n, String(n));
    assert.equal(run.floor, String(floor));
    assert.equal(run.parity, String(floor%2n));
    assert.equal(run.steps.length, i);
    // The square-root trials in the JSON may use a different precision.
    assert(n ? ['16','32','64','128'].includes(run.p) : run.p === '0');
    const k = BigInt(run.p), scale = 1n << k;
    let a = scale, b = scale;
    for (const pair of run.steps) {
      assert(Array.isArray(pair) && pair.length === 2);
      for (const s of pair) assert.match(s, /^[1-9][0-9]*$/);
      const [u, v] = pair.map(BigInt);
      checkImage(a, u, k, false);
      checkImage(b, v, k, true);
      assert(u <= v);
      a = u; b = v;
    }
    if (n) assert(floor*scale < a && b < (floor+1n)*scale, 'JSON bracket');
    assert(l*scale <= b*q && a*q <= h*scale, 'disjoint final brackets');
    const bracket = [p, floor, l%q, h%q];
    if (n === 12n) assert.deepEqual(bracket, [16n, 86n, 7203n, 42840n]);
    if (n === 13n) assert.deepEqual(bracket, [128n, 1499263005586576n,
      121773556399466490561052688381134601472n, 121773556399466490584643702000061428250n]);
    console.log([n, p, floor, floor%2n, l%q, h%q].join(' '));
  }
}

check(JSON.parse(fs.readFileSync(process.argv[2] || 'examples.json', 'utf8')));
