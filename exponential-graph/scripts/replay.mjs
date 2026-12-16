// Replay the consecutive LF patches of the historical mathematical editions.
// Default is read-only. An optional *new* output directory gets full sources.
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {join} from 'node:path'
import {fileURLToPath} from 'node:url'
import assert from 'node:assert/strict'
const notes=fileURLToPath(new URL('../research/',import.meta.url)), dir=join(notes,'history')
const dest=process.argv[2]
if(dest) mkdirSync(dest)
const sha=x=>createHash('sha256').update(x).digest('hex')
function delta(s,patch) {
  if(!patch) return s
  assert(patch.endsWith('\n'))
  const lines=patch.slice(0,-1).split('\n')
  assert.equal(lines[0],'--- a/exponential-graph.tex')
  assert.equal(lines[1],'+++ b/exponential-graph.tex')
  let i=2,p=0
  assert(s.endsWith('\n'))
  const base=s.slice(0,-1).split('\n'), result=[]
  while(i<lines.length) {
    const m=lines[i++].match(/^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@/)
    assert(m,'expected a hunk')
    const [a,an,b,bn]=[+m[1],+(m[2]??1),+m[3],+(m[4]??1)]
    const start=a-(an===0?0:1)
    assert(p<=start && start<=base.length,'invalid hunk offset')
    result.push(...base.slice(p,start))
    p=start
    const prior=result.length
    assert.equal(prior,b-(bn===0?0:1),'bad target offset')
    while(i<lines.length && !lines[i].startsWith('@@ ')) {
      const l=lines[i++],tag=l[0],body=l.slice(1)
      assert(tag===' ' || tag==='-' || tag==='+')
      if(tag!=='+')assert.equal(base[p++],body,'old text mismatch')
      if(tag!=='-')result.push(body)
    }
    assert.equal(p-start,an,'bad original count')
    assert.equal(result.length-prior,bn,'bad replacement count')
  }
  return result.concat(base.slice(p)).join('\n')+'\n'
}
const rows=(f)=>readFileSync(f,'utf8').trimEnd().split('\n').slice(1).map(x=>x.split('\t'))
const entries=rows(join(notes,'EDITIONS.tsv'))
let original=0
for (const [input,digest,rel,mode] of entries) {
  assert.match(input,/^[a-f0-9]{64}$/)
  assert.match(rel,/^[A-Za-z0-9._/-]+$/)
  assert(!rel.includes('..')&&!rel.startsWith('/'))
  assert.equal(sha(readFileSync(join(notes,rel))),digest,rel)
  if(mode==='Original'){assert.equal(input,digest);original++}
}
const versions=rows(join(dir,'VERSIONS.tsv'))
let source='',n=3
for(const [version,input,digest,f] of versions) {
  ++n
  assert.equal(n,+version)
  assert.match(input,/^[a-f0-9]{64}$/)
  const last=n===versions.length+3
  assert.equal(f,last?'../../manuscript/exponential-graph.tex':n===4?'v4.tex':'v'+n+'.patch')
  const text=readFileSync(join(dir,f),'utf8')
  source=last||n===4?text:delta(source,text)
  assert.equal(sha(source),digest,'v'+n)
  if(n>=24) {
    const parts=JSON.parse(readFileSync(join(notes,'../verification/segments/v'+n+'.json'),'utf8'))
    const lines=source.split('\n')
    assert.equal(parts.reduce((s,[,count])=>s+count,0),lines.length)
    let start=0
    for (const [id,count] of parts){
      assert.match(id,/^[a-z][a-z0-9]*$/)
      assert(Number.isInteger(count)&&count>0)
      const first=lines.slice(start,start+count).join('\n')
      if(id==='tower') assert(first.includes('\\label{tower}'))
      if(id==='c6') assert(first.includes('\\label{c6}'))
      if(id==='bib') assert(first.includes('\\begin{thebibliography}'))
      start+=count
    }
  }
  if(last)assert.equal(input,digest)
  if(dest)writeFileSync(join(dest,'v'+n+'.tex'),source,{flag:'wx'})
}
assert(n>=21)
const sample='--- a/exponential-graph.tex\n+++ b/exponential-graph.tex\n@@ -1 +1 @@\n-x\n+y\n'
assert.equal(delta('x\n',sample),'y\n')
assert.throws(()=>delta('z\n',sample),/old text mismatch/)
assert.throws(()=>delta('x\n',sample.replace('-1 ','-1,2 ')),/bad original count/)
assert.throws(()=>delta('x\n',sample.replace('+1 ','+3 ')),/bad target offset/)
console.log(JSON.stringify({original,edited:entries.length-original,first:4,patches:versions.length-2,release:n,invalidRejected:3}))
