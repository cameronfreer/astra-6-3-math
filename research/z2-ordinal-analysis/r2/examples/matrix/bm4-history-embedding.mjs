// A fixed ambient height implements the normalization convention by zero padding.
import assert from "node:assert/strict";
import { ancestry, nativeStep } from "./copy-search-check.mjs";

const zero = H => Array(H).fill(0);
const seed = (h,H) => [zero(H), Array.from({length:H}, (_,r) => +(r<h))];
const point = col => col.every(v => v===0);
const repeat = (a,n) => Array.from({length:n}, () => a).flat();
const expWord = (a,b) => [...a, ...b.map(c => [c[0]+1, ...c.slice(1)])];
function step(a,i) {
  assert(a.length>0);
  const H=a[0].length;
  return nativeStep(a, ancestry(a,H).chains, i).target.map(c => Array.from({length:H},(_,r)=>c[r]??0));
}
const play = (a,path) => path.reduce(step,a);
function leading(a,b) { assert.deepEqual(b.slice(0,a.length),a); }

// Produce an actual path from b to its i-th child followed by a zero column.
export function successorLift(b,i) {
  const H=b[0].length, child=step(b,i), goal=[...child,zero(H)];
  if (point(b.at(-1))) { assert.deepEqual(b,goal); return []; }
  const path=[i+1];
  let state=step(b,i+1);
  leading(child,state);
  const width=child.length+1;
  function trim() {
    assert(state.length>=width);
    while(state.length>width) { state=step(state,0); path.push(0); }
  }
  trim();
  while(!point(state.at(-1))) {
    const old=state.at(-1);
    state=step(state,1);
    path.push(1);
    trim();
    const next=state.at(-1);
    const r=old.findIndex((x,k)=>x!==next[k]);
    assert(r>=0 && next[r]<old[r]);
    leading(child,state);
  }
  assert.deepEqual(state,goal);
  return path;
}

// Translate a path in b under the constructor A followed by shifted b.
function underShift(b,path) {
  const out=[];
  for(const v of path) {
    out.push(point(b.at(-1)) ? 0 : v);
    b=step(b,v);
  }
  return out;
}

export function label(A,b,path) {
  const blocks=[];
  for(const v of path) {
    blocks.push(...repeat(expWord(A,b),2*v+2));
    b=step(b,v);
  }
  return [...blocks,...expWord(A,[...b,zero(A[0].length)])];
}

function extend(b,v) {
  return [2*v+2,...underShift(b,successorLift(b,v))];
}

// Input source > target in KB order. Generate the digits down to its matrix label.
export function comparePath(A,b,source,target) {
  let k=0;
  while(k<source.length && k<target.length && source[k]===target[k]) k++;
  let parent=play(b,source.slice(0,k));
  const path=[];
  if(k<source.length) {
    assert(k<target.length && target[k]<source[k]);
    const v=target[k];
    const upper=label(A,parent,source.slice(k));
    const keep=(2*v+3)*expWord(A,parent).length;
    assert(upper.length>keep);
    path.push(...Array(upper.length-keep).fill(0),...underShift(parent,successorLift(parent,v)));
    parent=step(parent,v);
    k++;
  }
  while(k<target.length) {
    const v=target[k++];
    path.push(...extend(parent,v));
    parent=step(parent,v);
  }
  assert(path.length>0);
  return path;
}

// Produce the host A shifted over itself from the seed one row higher.
function hostPath(H,height) {
  let state=seed(H+1,height);
  const path=[];
  const move=v=>{path.push(v); state=step(state,v);};
  move(2);
  const t=zero(height);
  t[0]=1;t[1]=1;
  while(state.at(-1).some((x,j)=>x!==t[j])) {
    const old=state.at(-1);
    move(1);
    if(old.includes(1)) move(0);
  }
  move(1);
  assert.deepEqual(state,expWord(seed(H,height),seed(H,height)));
  return path;
}

let comparisons=0, lifts=0, largest=0;
for(const h of [0,1,2,3]) {
  const H=h+2, height=H+1, A=seed(H,height), b=seed(h,height);
  const host=hostPath(H,height);
  const lower=Array(H-h).fill(1);
  const last=play(A,lower.slice(0,-1));
  const route=[...host,...underShift(A,[...lower.slice(0,-1),...successorLift(last,1)])];
  assert.deepEqual(play(seed(H+1,height),route),label(A,b,[]));
  const paths=[[]];
  for(let q=0;q<paths.length;q++) {
    const s=paths[q], a=play(b,s);
    if(s.length>=3 || a.length===0) continue;
    for(const v of [0,1,2]) {
      const child=step(a,v);
      const path=successorLift(a,v);
      assert.deepEqual(play(a,path),[...child,zero(height)]);
      largest=Math.max(largest,path.length);
      paths.push([...s,v]); lifts++;
    }
  }
  // Descendants precede their prefixes. Numerical siblings compare by digit.
  paths.sort((s,t)=>{
    for(let i=0;i<Math.min(s.length,t.length);i++) if(s[i]!==t[i]) return s[i]-t[i];
    return t.length-s.length;
  });
  for(let k=1;k<paths.length;k++) {
    // Adjacent words test the boundaries of every branch; skip across further branches as well.
    for(const j of new Set([k-1,Math.floor(k/2),0])) {
      const path=comparePath(A,b,paths[k],paths[j]);
      assert.deepEqual(play(label(A,b,paths[k]),path),label(A,b,paths[j]));
      comparisons++;
    }
  }
}
console.log(`Replayed ${comparisons} strict comparisons, ${lifts} successor lifts, and four seed roots; longest lift ${largest} steps.`);

function hasPrefix(a,b) {
  return a.length<=b.length && a.every((c,i)=>c.every((x,r)=>x===b[i][r]));
}
export function parse(A,word) {
  let rest=word;
  const exponents=[];
  while(hasPrefix(A,rest)) {
    let stop=A.length;
    while(stop<rest.length && rest[stop][0]!==0) stop++;
    const child=rest.slice(A.length,stop).map(c=>[c[0]-1,...c.slice(1)]);
    exponents.push(parse(A,child));
    rest=rest.slice(stop);
  }
  return {exponents, tail:rest};
}
export function build(A,term) {
  return [...term.exponents.flatMap(t=>expWord(A,build(A,t))),...term.tail];
}
// One-layer normal form with supplied descent certificates between distinct exponents.
function emitGroups(A,initial,groups,tailPath) {
  const C=play(A,tailPath);
  assert(tailPath.length>0);
  let B=initial;
  const word=[], digits=[];
  let workingWidth=expWord(A,B).length;
  for(const [i,{route,count}] of groups.entries()) {
    assert(route.length>0 && count>0);
    const middle=play(B,route.slice(0,-1));
    const path=[...route.slice(0,-1),...successorLift(middle,route.at(-1))];
    digits.push(...underShift(B,path));
    B=play(B,route);
    const factor=expWord(A,B);
    word.push(...repeat(factor,count));
    const last=i===groups.length-1 && C.length===0;
    digits.push(last ? count-1 : count);
    workingWidth=last ? 0 : factor.length;
  }
  if(workingWidth>0) digits.push(...Array(workingWidth-A.length).fill(0),...tailPath);
  word.push(...C);
  assert.deepEqual(play(expWord(A,initial),digits),word);
  return word;
}

let forms=0;
for(const h of [2,3,4]) {
  const A=seed(h,h);
  for(const initial of [A,expWord(A,A)]) {
    for(const first of [0,1,2]) for(const second of [0,1,2]) {
      const child=step(initial,first);
      if(!child.length) continue;
      for(const tailPath of [[0],[0,0]]) {
        const C=play(A,tailPath);
        const groups=[{route:[first],count:2},{route:[second],count:1}];
        const word=emitGroups(A,initial,groups,tailPath);
        const form=parse(A,word);
        assert.deepEqual(form.tail,C);
        assert.equal(form.exponents.length,3);
        assert.deepEqual(build(A,form.exponents[0]),child);
        assert.deepEqual(build(A,form.exponents[2]),step(child,second));
        assert.deepEqual(build(A,form),word);
        forms++;
      }
    }
  }
}
console.log(`Generated and parsed ${forms} native Cantor normal forms with checked comparison routes.`);
