// Offline checks. No network access or external packages are needed.
import {readFileSync, mkdtempSync, unlinkSync, rmdirSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
import {join,posix} from 'node:path'
import {tmpdir} from 'node:os'
import {createHash} from 'node:crypto'
import {spawnSync} from 'node:child_process'
import assert from 'node:assert/strict'
const root=fileURLToPath(new URL('../',import.meta.url))
const file=f=>join(root,f), read=f=>readFileSync(file(f))
const hash=b=>createHash('sha256').update(b).digest('hex')
const listed=new Map()
for (const l of read('SHA256SUMS').toString('utf8').trimEnd().split('\n')){
  const m=/^([a-f0-9]{64})  ([A-Za-z0-9._/-]+)$/.exec(l)
  assert(m,l)
  const [,digest,path]=m
  assert(!path.startsWith('/')&&!path.includes('..')&&!listed.has(path))
  assert.equal(hash(read(path)),digest,path)
  listed.set(path,digest)
}
for (const path of ['README.md','PROJECT.md','RESEARCH.md','manuscript/exponential-graph.tex','manuscript/exponential-graph.pdf','verification/CLAIMS.md','verification/RELEASE.md','verification/SOURCES.md','verification/COMPUTATIONS.md','verification/FINDINGS.md','scripts/check.mjs']) assert(listed.has(path),path)
function target(path,rel){
  const clean=decodeURIComponent(rel.split('#')[0].split('?')[0])
  if(!clean)return true
  const dest=posix.normalize(posix.join(posix.dirname(path),clean)).replace(/\/$/,'')
  if(listed.has(dest)||dest==='SHA256SUMS')return true
  return [...listed.keys()].some(name=>name.startsWith(dest+'/'))
}
let links=0
for(const path of listed.keys()){
  if(!path.endsWith('.md'))continue
  const doc=read(path).toString('utf8').replace(/^\x60{3}[^\n]*\n[\s\S]*?^\x60{3}\s*$/gm,'')
  for(const [,rel] of doc.matchAll(/\[[^\]\n]*\]\(([^()\s]+)\)/g)){
    if(/^https?:\/\//.test(rel))continue
    assert(target(path,rel),path+' links to '+rel)
    links++
  }
}
const matrix=f=>read('verification/lean/'+f+'.tsv').toString('utf8').trimEnd().split('\n').slice(1).map(l=>l.split('\t'))
const names=read('verification/lean/DECLARATIONS.txt').toString('utf8').trimEnd().split('\n')
const matches=matrix('MATCHES')
assert.deepEqual(names,matches.map(row=>row[1]))
assert.equal(new Set(names).size,names.length)
assert(matches.every(([kind,name,line])=>['def','thm','ctors','opaque'].includes(kind)&&/^\d+$/.test(line)))
const source=read('manuscript/exponential-graph.tex').toString('utf8').split('\n')
const ranges=matrix('RANGES')
for(const [number,kind,digest,url] of ranges) {
  assert(/^(Z|S|ZS|TeX)$/.test(kind)&&/^[a-f0-9]{64}$/.test(digest))
  assert(source[+number-1]?.includes(url.split('#').at(-1)),url)
}
const pdf=read('manuscript/exponential-graph.pdf')
assert(pdf.subarray(0,5).equals(Buffer.from('%PDF-'))&&pdf.subarray(-50).includes('%%EOF'))
console.log(JSON.stringify({manifest:listed.size,relativeLinks:links,declarations:names.length,sourceRanges:ranges.length}))
function run(...args) {
  const r=spawnSync(process.execPath,[file(args[0]),...args.slice(1)],{encoding:'utf8',maxBuffer:4e6})
  if(r.error)throw r.error
  assert.equal(r.status,0,r.stderr.slice(0,2000))
  process.stdout.write(r.stdout)
}
run('scripts/replay.mjs')
run('scripts/indices.mjs')
run('scripts/series-negative.mjs')
const dir=mkdtempSync(join(tmpdir(),'eg-tower-'))
const sample=join(dir,'new.json')
try{
  run('examples/tower.cjs','--examples',sample)
  assert.equal(hash(readFileSync(sample)),listed.get('examples/examples.json'))
  run('examples/verify.cjs',sample)
  run('examples/series.cjs',sample)
} finally {
  try {unlinkSync(sample)} finally {rmdirSync(dir)}
}
console.log('Offline checks passed.')
