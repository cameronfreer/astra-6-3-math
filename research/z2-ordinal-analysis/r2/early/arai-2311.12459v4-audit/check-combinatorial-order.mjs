import assert from 'node:assert/strict';
import {boundedOrdinals, clockOrdinal, clockStep, gameSize, hasPlayOfLength,
  maximumPlayLength} from './finite-descent-game.mjs';
import {address, checkRule, compareCantor, compareTerms, compareOrdinals, isOrdinal, isTerm,
  labelCounterexampleNode, naturalSum, pair, rankElementsThrough, rankOraclePrefix,
  validCantor, witnessNode, wordCode} from './combinatorial-order.mjs';

const tuple = (...args) => args.reduceRight((b, a) => pair(a, b));
const name = (operation, ...inputs) => address(4n, 0n, BigInt(operation), ...inputs);
const cell = (row, t, table = 0n) => address(0n, table, row, t);
const bit = (depthMoves, table = 0n) => address(5n, table, 0n, wordCode(depthMoves));
const choice = depthMoves => address(6n, 0n, 0n, wordCode(depthMoves));
const input = () => 3n;
function check(r, rule, index, cells, expected) {
  const assigned = new Map(cells);
  const read = key => {
    assert.ok(assigned.has(key), 'unanticipated coordinate ' + key);
    return assigned.get(key);
  };
  assert.equal(checkRule(r, rule, index, read, input), expected);
}

// Row operations. Test both answers so an implementation that accepts every
// record cannot pass. Row 4 is the claimed output.
const i = 1n, j = 2n, output = 4n;
for (let rule = 0; rule <= 4; ++rule) {
  const arg = pair(1n, 2n);
  const value = [0n, arg + 1n, arg, 1n, 2n][rule];
  for (const ok of [true, false]) {
    check(1n, rule, tuple(0n,i,j,arg,0n),
      [[name(rule),output], [cell(output,arg), ok ? value : value+1n]], ok);
  }
}
for (const ok of [true, false]) {
  check(1n, 5, tuple(0n,i,j,0n,0n), [[name(5,i,j),output],
    [cell(j,0n),7n],[cell(i,7n),3n],[cell(output,0n),ok ? 3n : 4n]], ok);
  check(1n, 6, tuple(0n,i,j,0n,0n), [[name(6,i,j),output],
    [cell(i,0n),7n],[cell(j,0n),3n],[cell(output,0n),pair(7n,3n)+(ok ? 0n : 1n)]], ok);
  const base = pair(2n,0n), step = pair(2n,1n);
  check(1n, 7, tuple(0n,i,j,base,0n), [[name(7,i,j),output],
    [cell(i,2n),8n],[cell(output,base),ok ? 8n : 9n]], ok);
  check(1n, 7, tuple(0n,i,j,step,0n), [[name(7,i,j),output],[cell(output,base),8n],
    [cell(j,pair(base,8n)),5n],[cell(output,step),ok ? 5n : 6n]], ok);
  check(1n, 8, tuple(0n,i,j,2n,1n), [[name(8,i),output],[cell(output,2n),0n],
    [cell(i,pair(2n,1n)), ok ? 7n : 0n]], ok);
  check(1n, 8, tuple(0n,i,j,2n,1n), [[name(8,i),output],[cell(output,2n),3n],
    [cell(i,pair(2n,2n)),0n],[cell(i,pair(2n,1n)), ok ? 7n : 0n]], ok);
  check(1n, 9, 2n, [[address(1n),output],[cell(output,2n),ok ? 3n : 4n]], ok);
  check(1n, 10, pair(i,j), [[address(2n,i),output],[cell(i,j),3n],
    [cell(output,j,1n),ok ? 3n : 4n]], ok);
  check(1n, 11, pair(i,j), [[address(3n),output],[cell(i,j),3n],
    [cell(output,pair(i,j),1n),ok ? 3n : 4n]], ok);
  check(1n, 13, 0n, [[bit([]),1n],[bit([],1n),ok ? 1n : 0n]], ok);
}

// Quantified rows, including cases where the challenger differs from the named
// witness. Test r=1 and r=2 at their terminal positions, with a nonempty prefix.
for (const r of [1n,2n]) {
  for (let d = 0; d <= Number(r); ++d) {
    const moves = Array(d).fill(1n);
    const terminal = BigInt(d) === r;
    const existential = terminal ? r % 2n === 0n : d % 2 === 0;
    for (const value of [0n,1n]) {
      const names = existential === (value === 1n);
      const challenged = names ? 7n : 1n;
      const cells = [[bit(moves),value]];
      if (names) cells.push([choice(moves),1n]);
      const expectedCell = terminal ? cell(0n,wordCode(moves.map(() => wordCode([4n])))) : bit([...moves,1n]);
      if (terminal) cells.push([cell(1n,0n),4n]);
      const wanted = terminal && existential ? 1n-value : value;
      for (const ok of [true,false]) {
        check(r,12,tuple(0n,0n,wordCode(moves),challenged),
          [...cells,[expectedCell,ok ? wanted : 1n-wanted]],ok);
      }
    }
  }
}
check(1n,12,tuple(0n,0n,0n,0n), [[bit([]),2n]],false);

const zero=0n, one=wordCode([zero]), two=wordCode([zero,zero]);
assert.ok(validCantor(1n,two));
assert.ok(validCantor(2n,wordCode([one,zero])));
assert.equal(validCantor(2n,wordCode([zero,one])),false);
assert.equal(validCantor(0n,one),false);
assert.equal(witnessNode(1n,[],[]),true);
assert.equal(witnessNode(1n,[0n],[]),false);
const term = (labels,r=1n,k=1n) => ({r,k,digits:labels.map(a=>pair(0n,a))});
const valid=term([two,one,zero]);
assert.ok(isTerm(valid));
assert.equal(isTerm(term([one,one])),false);
assert.equal(isTerm(term([one,zero,zero])),false); // slot 2 has parent 1
assert.equal(compareTerms(valid,term([two,one])),-1);
assert.equal(compareTerms(term([zero]),term([one])),-1);
assert.equal(compareTerms(term([],1n,2n),term([],2n,1n)),-1);
assert.equal(compareTerms(term([],2n,1n),term([],1n,3n)),-1);
assert.throws(()=>compareTerms(term([one,one]),term([])),RangeError);

// Exercise the whole finite-prefix decision. Rule 0 forces row zero to be the
// zero function on the all-zero record; rule 1 eventually conflicts with that.
const blank=Array(256).fill(0n);
assert.equal(witnessNode(1n,blank,blank),false);
const limit=64;
let count=0;
for(let a=0;a<limit;++a) {
  for(let b=0;b<limit;++b) {
    const ab={r:1n,k:2n,digits:[BigInt(a),BigInt(b)]};
    if (!isTerm(ab)) continue;
    const parent={...ab,digits:ab.digits.slice(0,-1)};
    assert.ok(isTerm(parent));
    assert.equal(compareTerms(ab,parent),-1);
    ++count;
  }
}
assert.ok(count>0);
const big=term([],2n,1n), small=term([],1n,1n);
assert.ok(isOrdinal([]));
assert.ok(!isOrdinal([small,big]));
assert.ok(!isTerm(null));
assert.ok(!isOrdinal(Array(1)));
assert.deepEqual(naturalSum([big,small],[big]),[big,big,small]);
assert.equal(compareOrdinals([small,small,small],[big]),-1);
assert.equal(compareOrdinals([big,small],[big,small,small]),-1);

// All 219 labelled strict partial orders on four elements, including
// transitive non-linear orders and orders opposing the enumeration.
const size=4, vals=[0,1,2,3], pairs=[];
for (const i of vals) for (const j of vals) if (i!==j) pairs.push([i,j]);
let posets=0;
for (let mask=0;mask<(1<<pairs.length);++mask) {
  const rows=vals.map(()=>Array(size).fill(false));
  for(let bit=0;bit<pairs.length;++bit) {
    const [i,j]=pairs[bit];
    if (mask&(1<<bit)) rows[i][j]=true;
  }
  if (vals.some(i=>vals.some(j=>rows[i][j]&&vals.some(k=>rows[j][k]&&!rows[i][k])))) continue;
  const precedes=(i,j)=>rows[i][j];
  function labelDescent(path) {
    const digits=path.map((entry,index)=>pair(BigInt(entry),wordCode(Array(size-index).fill(0n))));
    return {r:1n,k:1n,digits};
  }
  const ranks=rankElementsThrough(size-1,precedes,labelDescent);
  for (const [i,j] of pairs) if (precedes(i,j)) assert.equal(compareOrdinals(ranks[i],ranks[j]),-1);
  ++posets;
}
assert.equal(posets,219);
// D(omega). The synchronised product is ranked by omega at the root and
// the last input value elsewhere, independently of the witness coordinate.
const omega=wordCode([one]);
const rankOmega=prefix=>prefix.length ? wordCode(Array(Number(prefix.at(-1))).fill(0n)) : omega;
let edges=0;
function inspectOmega(s,upper) {
  const here=labelCounterexampleNode(1n,2n,s,rankOmega);
  assert.ok(isTerm(here));
  for(let i=0;i<upper;++i) {
    const extended=s.concat(BigInt(i));
    const child=labelCounterexampleNode(1n,2n,extended,rankOmega);
    assert.deepEqual(child.digits.slice(0,-1),here.digits);
    assert.equal(compareTerms(child,here),-1);
    ++edges;
    inspectOmega(extended,i);
  }
}
inspectOmega([],9);
assert.equal(edges,511);

// First request a future digit, then an older digit, and return an exit length
// strictly beyond either query. Norm zero must still dominate all stopped labels.
const oracleProgram = {
  bound: two,
  start: () => ({phase:0, sum:0n}),
  norm: state => state.phase === 0 ? one : zero,
  query: state => state.phase === 0 ? 3n : 0n,
  next: (state,digit) => ({phase:state.phase+1,sum:state.sum+digit}),
  exitLength: state => 7n+state.sum
};
let oracleEdges=0;
function inspectOracle(prefix) {
  const current=rankOraclePrefix(1n,oracleProgram,prefix);
  assert.ok(validCantor(2n,current));
  for (const digit of [0n,1n]) {
    const child=prefix.concat(digit);
    if (child.length >= 4 && BigInt(child.length) >= 7n+child[0]+child[3]) continue;
    const next=rankOraclePrefix(1n,oracleProgram,child);
    assert.equal(compareCantor(2n,next,current),-1);
    ++oracleEdges;
    inspectOracle(child);
  }
}
inspectOracle([]);
const immediate = {
  ...oracleProgram, bound:zero, exitLength:()=>3n,
  query:()=>assert.fail('A stopped machine cannot query the oracle')
};
assert.deepEqual([0,1,2,3].map(m=>rankOraclePrefix(1n,immediate,Array(m).fill(0n))),
  [wordCode([zero,zero,zero]),two,one,zero]);
assert.ok(oracleEdges>100);
assert.equal(maximumPlayLength(0n),1n);
assert.ok(hasPlayOfLength(1n,2n));
const tiny=[...boundedOrdinals(1n)];
assert.equal(tiny.length,4);
assert.ok(tiny.every(o=>gameSize(o)<=1n));
for (let i=0;i<tiny.length;++i) for(let j=0;j<i;++j) assert.notEqual(compareOrdinals(tiny[i],tiny[j]),0);
// B_2(4) = B_1^5(5); B_1(t)=2t+2. Test every move with the actual
// size and order, then lower the primary and refill the secondary clock.
const primary=term([],2n,1n), smallerPrimary=term([one],2n,1n);
let budget=4n, vector=[0n,0n,1n], position=clockOrdinal(primary,vector);
assert.ok(gameSize(position)<=budget);
for (;;) {
  const next=clockStep(vector,budget);
  if (next===undefined) break;
  ++budget;
  const nextPosition=clockOrdinal(primary,next);
  assert.ok(gameSize(nextPosition)<=budget);
  assert.equal(compareOrdinals(nextPosition,position),-1);
  vector=next;
  position=nextPosition;
}
assert.equal(budget,222n);
const reset=clockOrdinal(smallerPrimary,[0n,0n,1n]);
assert.equal(compareOrdinals(reset,position),-1);
assert.ok(gameSize(reset)<=budget+1n);
console.log('All fourteen rule families checked. Accepted and compared '+count+' two-digit terms. Verified '+posets+' labelled strict partial orders, '+edges+' descent-tree edges, '+oracleEdges+' oracle-prefix decreases, and all 218 clock moves plus the reset at linear size bound.');
