// Finite checks of indexing conventions in X2, X3, E1 and A5.
// All arithmetic here is on integers of absolute value below 2^32.
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {readFileSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
import {spawnSync} from 'node:child_process'
const here=f=>fileURLToPath(new URL('../'+f,import.meta.url))
function carry(H,b,u,omitFraction=false){
  const a=(b+u)%(32*H)
  const I=n=>Math.floor(n/4)%H
  const F=n=>n%(4*H)
  const e1=omitFraction?0:Math.floor(((b%4)+(u%4))/4)
  const e2=Math.floor((I(b)+I(u)+e1)/H)
  assert((e1===0||e1===1)&&(e2===0||e2===1))
  assert.equal(I(a)-I(b),I(u)+e1-H*e2,'integer carry')
  assert.equal(F(a)-F(b),F(u)-4*H*e2,'fractional carry')
  assert.equal(F(u)-4*I(u),u%4,'remainder')
}
function residues(K,extra=0){
  const counts=Array(K).fill(0)
  for(let m=-K/2;m<=K/2;m++) counts[(m+K)%K]+=(Math.abs(m)===K/2?1:2)
  counts[K/2]+=extra
  assert(counts.every(x=>x===2),'endpoint count')
}
function vertex(P,i,j,radius){
  const w=i+j,d=Math.abs(w-1)
  const inside=(x,y)=>Math.abs(x)<=P&&Math.abs(y)<=P
  assert(inside(i,j))
  if(w===1) {
    assert(inside(i-1,j)||inside(i,j-1))
    assert(inside(i+1,j)||inside(i,j+1))
  }
  if(w<0)assert(inside(i+1,j)&&inside(i,j+1)&&inside(i+1,j+1))
  if(w>2)assert(inside(i-1,j)&&inside(i,j-1)&&inside(i-1,j-1))
  const a=w<=1?i:i-d, b=w<=1?i+d:i
  assert(-radius<=a&&b<=radius+1,'ancestor missing on path')
}
let ordered=0,classes=0,vertices=0
for(let H=1;H<=8;H*=2)
  for(let b=0;b<32*H;b++)
    for(let u=0;u<32*H;u++){carry(H,b,u);ordered++}
for(let K=2;K<=2048;K*=2){residues(K);classes+=K}
for(let P=1;P<=128;P++)
  for(let i=-P;i<=P;i++)
    for(let j=-P;j<=P;j++){vertex(P,i,j,10*(P+2));vertices++}
assert.deepEqual([ordered,classes,vertices],[87040,4094,2862208])
assert.throws(()=>carry(2,3,1,true),/integer carry/)
assert.throws(()=>residues(8,1),/endpoint count/)
assert.throws(()=>vertex(1,-1,-1,0),/ancestor missing on path/)
// Reproduce the separately written bisection example in PRF-20.
// Check the source fingerprint before running the fixed code.
const review=readFileSync(here('verification/reviews/front.md'),'utf8')
const fence=String.fromCharCode(96).repeat(3)
const code=review.split(fence+'javascript\n').at(-1).split(fence)[0]
const digest=x=>createHash('sha256').update(x).digest('hex')
assert.equal(digest(code),'18b48baeda631520bc46d5967c592d52a101fa9ee253181f2bd41b13c487b964')
const table=review.split(fence+'text\n').at(-1).split(fence)[0]
const output=spawnSync(process.execPath,['-'],{input:code,encoding:'utf8'})
assert.equal(output.status,0,output.stderr)
assert.equal(output.stdout.replaceAll('\r\n','\n'),table)
const {runs}=JSON.parse(readFileSync(here('examples/examples.json'),'utf8'))
const rows=table.trimEnd().split('\n')
assert.equal(rows.length,runs.length)
for(const [j,s] of rows.entries()){
  const [n,h,p,left,right]=s.split(' ').map(BigInt)
  const rec=runs[j]
  assert.equal(n,BigInt(j))
  assert.equal(h,BigInt(rec.floor))
  if(n===0n)continue
  assert.equal(p,BigInt(rec.p))
  const [lo,hi]=rec.steps.at(-1).map(BigInt)
  assert.equal(lo-(h<<p),left)
  assert.equal(((h+1n)<<p)-hi,right)
}
console.log(JSON.stringify({ordered,classes,vertices,invalidRejected:3,independentRows:rows.length}))
