import assert from 'node:assert/strict';
import {add, allocate, compare, machineRank, omega, rootCap, sum, valid} from './epsilon-term.mjs';
import {isTerm, pair, wordCode} from './combinatorial-order.mjs';

// These are consecutive roots in the *selected* finite support. None of the
// tests assumes the roots are consecutive in the full order C.
const a = {anchor:{r:1n,k:1n,digits:[]}}, b = {anchor:{r:1n,k:2n,digits:[]}};
const zero = [], one = omega(zero);
assert.deepEqual(omega(a), a);
assert.equal(valid([a]), false);
assert.equal(valid([zero,a]), false);
assert.equal(valid({anchor:{r:0n,k:1n,digits:[]}}), false);
let tower = sum(a,one);
const examples = [zero,one,sum(one,one),omega(one),a,b,sum(b,a)];
for (let i=0; i<14; i++) {
  assert(compare(a,tower)<0 && compare(tower,b)<0);
  assert(compare(tower,omega(tower))<0);
  examples.push(tower);
  tower=omega(tower);
}
for (const x of examples) {
  assert(valid(x) && compare(x,x)===0);
  for (const y of examples) {
    assert(compare(sum(x,y),sum(y,x))===0);
    for (const z of examples) {
      if (compare(x,y)<0) assert(compare(sum(x,z),sum(y,z))<0);
      if (compare(x,y)<0 && compare(y,z)<0) assert(compare(x,z)<0);
    }
  }
}

const call=control=>({kind:'call',control}), waiting=control=>({kind:'await',control});
let edges=0;
for (const parent of examples) for (const child of examples) {
  if (compare(child,parent)>=0) continue;
  const context=[call(b),waiting(a)];
  const before=machineRank([...context,call(parent)]);
  const during=machineRank([...context,waiting(parent),call(child)]);
  assert(compare(during,before)<0);
  const resume=machineRank([...context,call(child),call(child),call(child)]);
  assert(compare(resume,machineRank([...context,waiting(parent)]))<0);
  edges+=2;
}
// Frontier counterexample: allowing the continuation to reuse its parent's
// control reverses the resumption inequality.
assert(compare(machineRank([call(a)]),machineRank([waiting(a)]))>0);
const smallRoot=rootCap(1n,1n);
const leaf0={anchor:{r:1n,k:1n,digits:[pair(0n,0n)]}};
const leaf1={anchor:{r:1n,k:1n,digits:[pair(1n,0n)]}};
assert(valid(leaf0) && valid(leaf1) && compare(leaf0,leaf1)<0);
for (const leaf of [leaf0,leaf1]) for (let digit=0n;digit<15n;digit++) {
  assert.equal(isTerm({...leaf.anchor,digits:[...leaf.anchor.digits,digit]}),false);
}
let parent=smallRoot, allocations=0;
for (let n=5;n>=0;n--) {
  const budget=wordCode(Array(n).fill(0n));
  let child=allocate(parent,budget,[]);
  for (let j=0;j<4;j++) {
    const old={anchor:child.term};
    const observed=sum(old,omega(sum(old,one)));
    const larger=allocate(parent,budget,[observed]);
    assert(compare(observed,{anchor:larger.term})<0);
    assert(compare({anchor:larger.term},{anchor:parent.term})<0);
    assert(valid({anchor:larger.term}));
    child=larger;
    allocations++;
  }
  parent=child;
}
assert.throws(()=>allocate(parent,0n,[]),/budget/);
assert.throws(()=>allocate(smallRoot,0n,[{anchor:smallRoot.term}]),/cap/);
assert.equal(compare(add(one,a),a),0);
assert.equal(compare(add(a,one),sum(a,one)),0);
const child = j => ({anchor:{...smallRoot.term,digits:[pair(BigInt(j),0n)]}});
function cofinalIndex(x) {
  const upper = allocate(smallRoot,0n,[x]).term.digits[0];
  for (let j=0n; j<=upper; j++) {
    if (compare(x,child(j))<0) return Number(j);
  }
  throw new Error('Allocation failed to provide a search bound');
}
const atTail = (n,x) => Math.max(0,cofinalIndex(x)-n);
for (let j=0; j<18; j++) {
  const x=child(j);
  assert.equal(cofinalIndex(x),j+1);
  for (let n=0; n<=j; n++) assert(atTail(n+1,x)<atTail(n,x));
}
// Move both input anchors, preserving a lower constant and a mixed scalar
// comparison. The result includes the terms from a noncommutative sum.
function substitute(x) {
  if (Array.isArray(x)) return x.map(substitute);
  for (const [before,after] of [[child(2),child(7)],[child(4),child(11)]]) {
    if (compare(x,before)===0) return after;
  }
  return x;
}
const samples=[zero,one,child(0),child(2),child(4),sum(child(2),one),sum(child(4),child(2))];
for (const x of samples) for (const y of samples) {
  assert.equal(compare(x,y),compare(substitute(x),substitute(y)));
  for (const op of [add,sum]) assert.deepEqual(substitute(op(x,y)),op(substitute(x),substitute(y)));
  assert.deepEqual(substitute(omega(x)),omega(substitute(x)));
}
console.log('Checked '+examples.length+' normal forms, '+examples.length**3+
  ' triples, '+edges+' contextual call/return inequalities, '+allocations+
  ' dependent cap allocations, 18 cofinal indices, 49 renaming pairs, and failed equal-control/equal-cap cases.');
