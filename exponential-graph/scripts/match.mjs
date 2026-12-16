// Match exact names in a Lean solution export index.  The output gives
// the kind, full identifier and line number in the uncompressed NDJSON.
import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
const [index,...files]=process.argv.slice(2)
assert(index && files.length,'Usage: node match.mjs INDEX.tsv names.txt ...')
const indexRows=readFileSync(index,'utf8').trim().split(/\r?\n/), byName=new Map()
for(const line of indexRows) {
  const [kind,name,n]=line.split('\t')
  assert(name && /^\d+$/.test(n))
  if(!byName.has(name)) byName.set(name,[])
  byName.get(name).push(line)
}
let missed=0, matches=0
for(const file of files) {
  const names=readFileSync(file,'utf8').split(/\r?\n/).map(x=>x.trim()).filter(x=>x&&!x.startsWith('#'))
  console.log('#',file,names.length)
  for(const x of names) {
    const rows=byName.get(x)||[]
    if(rows.length===1) {console.log(rows[0]); matches++}
    else {console.log('unmatched',rows.length,x);missed++}
  }
}
console.log({matches,missed})
assert.equal(missed,0)
assert(matches>0)
