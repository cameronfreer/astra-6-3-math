// Differential checks of the auxiliary boards in the consistency proof.
// The toy number domain is {0,1}. Rows repeat their two entries periodically.
// Finite families do not model arithmetic comprehension.
import assert from 'node:assert/strict';
import {labelCounterexampleNode, compareOrdinals, isOrdinal, wordCode} from './combinatorial-order.mjs';

const numbers = [0, 1];
const rows = bits => bits.map(mask => [mask & 1, (mask >> 1) & 1]);
const at = (row, n) => row[n % 2];
const dualOp = {eq:'ne', ne:'eq', in:'out', out:'in', or:'and', and:'or',
  existsNum:'allNum', allNum:'existsNum', existsSet:'allSet', allSet:'existsSet'};
function dual([op, ...args]) {
  return [dualOp[op], ...args.map(a => Array.isArray(a) ? dual(a) : a)];
}
function height([, ...args]) {
  const children = args.filter(Array.isArray);
  return children.length ? 1 + Math.max(...children.map(height)) : 0;
}
function meaning(form, model, env) {
  const [op, a, b] = form;
  switch (op) {
    case 'eq': return env[a] === b;
    case 'ne': return env[a] !== b;
    case 'in': return at(env[a], env[b]) > 0;
    case 'out': return at(env[a], env[b]) === 0;
    case 'or': return meaning(a, model, env) || meaning(b, model, env);
    case 'and': return meaning(a, model, env) && meaning(b, model, env);
    case 'existsNum': return numbers.some(x => meaning(b, model, {...env,[a]:x}));
    case 'allNum': return numbers.every(x => meaning(b, model, {...env,[a]:x}));
    case 'existsSet': return model.some(x => meaning(b, model, {...env,[a]:x}));
    case 'allSet': return model.every(x => meaning(b, model, {...env,[a]:x}));
    default: throw new Error(op);
  }
}

const pending = Symbol('pending');
function digit(prefix, j) {
  if (j >= prefix.length) throw pending;
  return prefix[j];
}
// These terminal board programs operate on finite prefixes. boardZero asks
// whether the test has already detected a true leaf at this prefix length.
function boardZero(form, moves, j, mode) {
  try {
    if (mode === 'comprehension') {
      j = digit(moves[1], 0);
      if (digit(moves[0], j) === 0) form = dual(form);
    }
    let env = {j};
    for (let pos = 2; pos < moves.length; pos += 2) {
      const [op, a, b] = form;
      if (op === 'or' || op === 'and') {
        form = digit(moves[pos + Number(op === 'and')], 0) === 0 ? a : b;
      } else if (['existsNum','allNum','existsSet','allSet'].includes(op)) {
        const row = moves[pos + Number(op.startsWith('all'))];
        env = {...env, [a]: op.endsWith('Num') ? digit(row, 0) : row};
        form = b;
      } else break;
    }
    const [op,a,b] = form;
    if (op === 'eq') return env[a] === b;
    if (op === 'ne') return env[a] !== b;
    if (op === 'in' || op === 'out') return (digit(env[a], env[b]) > 0) === (op === 'in');
    throw new Error('Insufficient board depth');
  } catch (error) {
    if (error === pending) return false;
    throw error;
  }
}

function bit(form, model, j, mode, fixedMoves = []) {
  const rounds = 2 + 2 * height(form);
  function descend(moves) {
    if (moves.length === rounds) {
      // Two digits suffice on this domain. A true terminal may initially
      // be pending when the first challenger selects j=1.
      return [0,1,2].some(len => boardZero(form, moves.map(r => r.slice(0,len)), j, mode));
    }
    const child = row => descend([...moves,row]);
    return moves.length % 2 === 0 ? model.some(child) : model.every(child);
  }
  return descend(fixedMoves);
}

const constant = rows([0,3]), full = rows([0,3,1,2]), extended = rows([3,2,0,1,3]);
const matrices = [
  ['eq','j',1], ['ne','j',0],
  ['or',['eq','j',0],['eq','j',1]],
  ['existsSet','X',['in','X','j']],
  ['allSet','X',['out','X','j']],
  ['allNum','i',['existsSet','X',['in','X','i']]],
  ['existsSet','X',['and',['in','X','j'],['allNum','i',['in','X','i']]]]
];
let comparisons = 0;
for (const model of [constant,full,extended]) {
  for (const matrix of matrices) {
    for (const j of numbers) {
      const truth = meaning(matrix,model,{j});
      assert.equal(bit(matrix,model,j,'matrix'),truth);
      assert.equal(bit(dual(matrix),model,j,'matrix'),!truth);
      for (const y of model) {
        for (const challenge of model.filter(row => row[0] === j)) {
          const residual = bit(matrix,model,j,'comprehension',[y,challenge]);
          assert.equal(residual, at(y,j) ? truth : !truth);
          ++comparisons;
        }
      }
    }
    const represents = model.some(y => numbers.every(j => !!at(y,j) === meaning(matrix,model,{j})));
    assert.equal(bit(matrix,model,0,'comprehension'),represents);
  }
}
// The lower and upper agree for each j on this numerical matrix and its dual.
// Agreement on the separate comprehension board nevertheless fails.
const singleton = matrices[0];
assert.equal(bit(singleton,constant,0,'comprehension'),false);
assert.equal(bit(singleton,full,0,'comprehension'),true);
assert.equal(boardZero(singleton, [[0],[1]],0,'comprehension'),false);
assert.equal(boardZero(singleton, [[0,1],[1,1]],0,'comprehension'),true);

// Exercise the last step with a bounded, explicitly ranked fibre. This test
// uses no purported contradiction, and checks only the real finite-term maps.
const depth = 7;
const g = (s,v) => wordCode(Array(depth-v.length).fill(0n));
const sample = (t,r=2n) => [labelCounterexampleNode(r,1n,Array(t).fill(0n),g)];
const stage = u => u.length === 1 ? u[0].digits.length : 0;
for (let t=0; t<depth; ++t) {
  const u=sample(t), v=sample(t+1);
  assert.ok(isOrdinal(u) && isOrdinal(v));
  assert.equal(stage(u),t);
  assert.equal(compareOrdinals(u,sample(stage(u))),0);
  assert.equal(compareOrdinals(v,u),-1);
  assert.equal(stage(v),t+1);
  assert.equal(compareOrdinals(v,sample(stage(v))),0);
  assert.notEqual(compareOrdinals(sample(t,4n),sample(t)),0);
}
console.log('Verified '+comparisons+' residual board bits, both polarities, the root-agreement counterexample, and seven decoded-stage descent edges in the existing O.');
