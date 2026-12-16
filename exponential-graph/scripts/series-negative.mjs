// Destructive changes below are confined to in-memory copies of the example.
// series.cjs is only an independent check on image bounds, floors and overlap.
// verify.cjs checks the root tables too.
import {readFileSync,writeFileSync,mkdtempSync,unlinkSync,rmdirSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
import {join} from 'node:path'
import {tmpdir} from 'node:os'
import {spawnSync} from 'node:child_process'
import assert from 'node:assert/strict'
const root=fileURLToPath(new URL('../examples/',import.meta.url))
const examples=JSON.parse(readFileSync(join(root,'examples.json'),'utf8'))
const tests=[
  ['table length',d=>d.runs.pop()],
  ['index',d=>d.runs[8].n='9'],
  ['initial value',d=>d.runs[0].floor='0'],
  ['last floor',d=>d.runs[13].floor='1499263005586577'],
  ['parity',d=>d.runs[12].parity='1'],
  ['precision',d=>d.runs[7].p='15'],
  ['path length',d=>d.runs[4].steps.pop()],
  ['lower bound',d=>d.runs[1].steps[0][0]='98305',/uncertified endpoint/],
  ['upper bound',d=>d.runs[1].steps[0][1]='98303',/uncertified endpoint/],
  ['strictness',d=>d.runs[1].steps[0][0]='65536',/JSON bracket/]
]
const tmp=mkdtempSync(join(tmpdir(),'series-check-')),sample=join(tmp,'case.json')
function run(data) {
  writeFileSync(sample,JSON.stringify(data))
  const result=spawnSync(process.execPath,[join(root,'series.cjs'),sample],{encoding:'utf8'})
  if(result.error)throw result.error
  return result
}
try {
  assert.equal(run(examples).status,0)
  for(const [test,mutate,pattern] of tests){
    const copy=structuredClone(examples)
    mutate(copy)
    const {status,stderr}=run(copy)
    assert.equal(status,1,test)
    assert.match(stderr,/AssertionError/,test)
    if(pattern)assert.match(stderr,pattern,test)
  }
} finally { unlinkSync(sample); rmdirSync(tmp) }
console.log(JSON.stringify({seriesInvalidRejected:tests.length}))
