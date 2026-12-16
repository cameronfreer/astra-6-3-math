// Check the published uncompressed digest and index names in a Lean 4 export.
// No proof checking is performed here. See lean-provenance.md for independent replay evidence.
import {createReadStream,writeFileSync} from 'node:fs'
import {basename} from 'node:path'
import {createHash} from 'node:crypto'
import {StringDecoder} from 'node:string_decoder'
import {createZstdDecompress} from 'node:zlib'
import assert from 'node:assert/strict'

const [input,output] = process.argv.slice(2)
assert(input,'Usage: node verify-export.mjs NAME.solution.ndjson.zst [INDEX.tsv]')
const sch = 'OAI.NumberTheory.Transcendence.'
const zp  = 'OAI.AlgebraicGeometry.ZilberPink.Effective.'
const exports = {
  EffectiveZilberPink: ['18efc65b3565c1260761fedb5255c4e976b33db2b7a799b87a6402af27d1eb81',
    zp+'computable_degree_bound',zp+'computable_optimal_listing'],
  Schanuel: ['b79c97f7d5e9717965b87f8d491e9661642ddad8f9949be8b7815ecffeb54556',
    sch+'schanuel'],
  SchanuelDiscrepancies: ['20719a7cfe5f267dfc5856f0c91e33168684784f7f94d06031997bb006ee3b54',
    sch+'Schanuel.finrank_span_discrepancy',sch+'Schanuel.exists_derivation_discrepancy_eq']
}
const key=basename(input,'.solution.ndjson.zst')
assert(Object.hasOwn(exports,key),'Use an official export filename')
const [expected,...targets]=exports[key]
let n=0, bytes=0, tail=''
const names=[''], head=new Set(), axioms=[], counts=new Map(), index=[]
function save(kind,d) {
  assert(Number.isInteger(d.name)&&d.name>0&&d.name<names.length)
  const name=names[d.name]
  counts.set(kind,(counts.get(kind)||0)+1)
  if(kind==='axiom') axioms.push(name)
  if(['thm','def','opaque'].includes(kind)) assert(Number.isInteger(d.value)&&d.value>=0,name)
  if(kind==='thm'&&targets.includes(name)) head.add(name)
  if(name.startsWith('OAI.')||name.startsWith('_private.OAI.')) {
    assert(!/[\n\t\r]/.test(name))
    index.push(kind+'\t'+name+'\t'+n+'\n')
  }
}
function parse(line) {
  const x=JSON.parse(line)
  ++n
  if(n===1) {
    assert.equal(x.meta.format.version,'3.1.0')
    assert.equal(x.meta.lean.version,'4.34.1')
    console.log(x.meta)
  } else if (x.ie!==undefined || x.il!==undefined) {
    // Expressions and levels are covered by the raw hash.
  } else if (x.in!==undefined) {
    const part=x.str??x.num
    assert.equal(x.in,names.length)
    assert(Number.isInteger(part.pre)&&part.pre>=0&&part.pre<x.in)
    const component=part.str??part.i
    assert(component!==undefined)
    names.push((part.pre===0?'':names[part.pre]+'.')+component)
  } else if (x.inductive) {
    for(const kind of ['types','ctors','recs']) for(const item of x.inductive[kind]) save(kind,item)
  } else {
    const kind=Object.keys(x)[0]
    assert(['axiom','thm','def','opaque','quot'].includes(kind),kind)
    save(kind,x[kind])
  }
}
const h=createHash('sha256'),decoder=new StringDecoder('utf8')
const stream=createReadStream(input,{highWaterMark:1<<20}).pipe(createZstdDecompress({chunkSize:1<<20}))
for await(const b of stream) {
  h.update(b)
  bytes+=b.length
  const lines=(tail+decoder.write(b)).split('\n')
  tail=lines.pop()
  for(const line of lines) parse(line)
}
tail+=decoder.end()
if(tail.length) parse(tail)
const digest=h.digest('hex')
console.log({key,bytes,lines:n,digest,axioms,counts:Object.fromEntries(counts),
  indexed:index.length,targets:[...head]})
assert.equal(digest,expected,'uncompressed export SHA256')
assert.deepEqual([...head].sort(),targets.sort())
assert.deepEqual(axioms.sort(),['Classical.choice','Quot.sound','propext'])
if(output) writeFileSync(output,index.join(''),{flag:'wx'})
