import assert from 'node:assert/strict';

// Rule membership in Towsner 2403.17922v1, Definition 4.3.
const cut = (d,l,m,k) => l<k || (l===k && d<m);
const read = (d,l,m,k) => d<m || l<k;
let edges=0;
for (let N=1; N<=6; N++) for (let L=1; L<=5; L++) {
  for (let level=0; level<=L; level++) for (let a=0; a<=N; a++) {
    for (let t=0; t<=L; t++) {
      for (let m=0; m<=N; m++) {
        assert.equal(cut(a,t,m+1,level) && !cut(a,t,m,level),a===m && t===level);
        assert.equal(read(a,t,m+1,level) && !read(a,t,m,level),a===m && t>=level);
        edges++;
      }
      if (level===L) continue;
      assert.equal(cut(a,t,0,level+1),cut(a,t,N+1,level));
      assert(!read(a,t,0,level+1) || read(a,t,N+1,level));
      assert.equal(cut(a,t,0,level+1) && !cut(a,t,N,level),a===N && t===level);
      assert.equal(read(a,t,0,level+1) && !read(a,t,N,level),a===N && t===level);
      assert.equal(!read(a,t,0,level+1) && read(a,t,N,level),a<N && t>level);
    }
  }
}
assert(cut(0,0,1,0) && !cut(0,0,0,0));

// Atoms, binary connectives, and predicate binders. Negation and numerical
// parameters do not enter either measure. All witness binders below are fresh.
const atom=(v,level=null)=>({v,level});
const both=(left,right)=>({left,right});
const bind=(v,body)=>({v,body});
function free(f) {
  if (f.body) {
    const vars=free(f.body);
    vars.delete(f.v);
    return vars;
  }
  if (f.left) return new Set([...free(f.left),...free(f.right)]);
  return new Set([f.v]);
}
function measures(f,tracked=new Set()) {
  if (f.body) {
    const uses=[...free(f.body)].some(v=>tracked.has(v));
    const [d,l]=measures(f.body,uses ? new Set([...tracked,f.v]) : new Set());
    return uses ? [d+1,l] : [0,l+1];
  }
  if (f.left) {
    const [d,l]=measures(f.left,tracked), [e,k]=measures(f.right,tracked);
    return [Math.max(d,e),Math.max(l,k)];
  }
  return [0,f.level===null ? 0 : f.level+1];
}
function replace(f,witness) {
  if (f.body) return bind(f.v,replace(f.body,witness));
  if (f.left) return both(replace(f.left,witness),replace(f.right,witness));
  return f.v==='P' ? witness : f;
}
let substitutions=0;
for (let level=0; level<5; level++) {
  const inputs=[atom('P',level),atom('X'),atom('Y'),atom('other',1)];
  let contexts=inputs;
  for (const v of ['Y','X']) contexts=contexts.flatMap(f=>[
    bind(v,f),both(f,atom('P',level)),bind(v,both(f,atom(v))),f]);
  const witnesses=[atom('extra',7),atom('extra'),bind('W',atom('W')),
    bind('W',bind('U',both(atom('W'),atom('U'))))];
  for (const context of contexts) for (const witness of witnesses) {
    for (const tracked of [new Set(),new Set(['V']),new Set(['other'])]) {
      const [depth,levelBefore]=measures(context,tracked);
      const [newDepth,newLevel]=measures(replace(context,witness),tracked);
      assert.equal(newDepth,depth);
      assert(newLevel<=levelBefore+Math.max(0,measures(witness)[1]-level-1));
      substitutions++;
    }
  }
}
console.log('Verified '+edges+' horizontal rule comparisons, all associated level transitions, and '+substitutions+' predicate substitution instances.');
