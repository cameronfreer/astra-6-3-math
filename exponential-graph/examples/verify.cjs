// Independent replay of examples. No calls to the search routine or square root.
// Products of selected root bounds are evaluated exactly, with no rounding.
'use strict';
const fs = require('node:fs');
const assert = require('node:assert/strict');

const control = [1n,1n,1n,2n,2n,2n,2n,3n,3n,4n,5n,10n,86n,1499263005586576n];
function integer(s) {
  assert(typeof s === 'string' && /^(0|[1-9][0-9]*)$/.test(s));
  return BigInt(s);
}
function pair(row) {
  assert(Array.isArray(row) && row.length === 2);
  const [a,b] = row.map(integer);
  assert(a > 0n && a <= b);
  return [a,b];
}

function check(data, report) {
  const roots = new Map();
  for (const [key,rows] of Object.entries(data.roots)) {
    const p = integer(key);
    assert(p >= 16n && (p & (p-1n)) === 0n && p === BigInt(rows.length));
    const q = 2n ** p;
    let l = (3n*q)/2n, h = l;
    const list = [];
    for (const row of rows) {
      const [a,b] = pair(row);
      assert(a*a <= q*l && q*h <= b*b, 'invalid root enclosure');
      list.push([a,b]);
      l = a; h = b;
    }
    roots.set(p,list);
  }
  assert(data.runs.length === control.length);
  for (const [i,run] of data.runs.entries()) {
    const {n,floor,parity,p} = Object.fromEntries(['n','floor','parity','p'].map(
      k => [k, integer(run[k])]));
    assert(n === BigInt(i) && run.steps.length === i);
    assert(n === 0n ? p === 0n : roots.has(p));
    const q = 2n ** p;
    let l = q, h = q;
    for (const step of run.steps) {
      const [a,b] = pair(step);
      assert(h <= p*q);
      for (const side of [0,1]) {
        const x = side ? h : l;
        const bits = (x % q).toString(2).padStart(Number(p),'0');
        let num = q * 3n ** (x/q), den = 2n ** (x/q);
        for (let j = 0; j < bits.length; ++j) {
          if (bits[j] === '1') {
            num *= roots.get(p)[j][side];
            den *= q;
          }
        }
        assert(side ? b*den >= num : a*den <= num, 'invalid image enclosure');
      }
      l = a; h = b;
    }
    if (n) assert(floor*q < l && h < (floor+1n)*q, 'failed strict bracket');
    else assert(floor === 1n);
    assert(floor % 2n === parity, 'wrong parity');
    assert(floor === control[i], 'disagreement with tabulated floor');
    if (report) console.log([n,p,floor,parity,h-l].join(' '));
  }
}
function negativeTests(cert) {
  const tests = [
    [c => { c.roots['16'][0][0] = c.roots['16'][0][1]; }, /invalid root enclosure/],
    [c => { c.runs[1].steps[0] = ['98305','98305']; }, /invalid image enclosure/],
    [c => { c.runs[1].steps[0][0] = '65536'; }, /failed strict bracket/],
    [c => { c.runs[13].floor = '1499263005586577'; }, /failed strict bracket/],
    [c => { c.runs[12].parity = '1'; }, /wrong parity/],
  ];
  for (const [mutate,reason] of tests) {
    const copy = structuredClone(cert);
    mutate(copy);
    assert.throws(() => check(copy,false), reason);
  }
  console.log('Rejected ' + tests.length + ' invalid certificates.');
}
const cert = JSON.parse(fs.readFileSync(process.argv[2] || 'examples.json','utf8'));
console.log('n precision floor parity width_in_grid_units');
check(cert,true);
negativeTests(cert);
