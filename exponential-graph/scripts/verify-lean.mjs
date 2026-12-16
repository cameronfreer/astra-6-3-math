// Source provenance checks only. This program does not run Lean or validate a mathematical application.
// Node.js 24. Usage documented in lean-provenance.md.
import {readFileSync} from 'node:fs'
import {join} from 'node:path'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'

const [root, location, ...requested] = process.argv.slice(2)
assert(root && location, 'Usage: node verify-lean.mjs LEAN_DIR MIT_DIR_OR_--fetch [OAI.Module ...]')
const sha = bytes => createHash('sha256').update(bytes).digest('hex')
const ax = ['Classical.choice','Quot.sound','propext']
assert.equal(readFileSync(join(root,'lean-toolchain'),'utf8').trim(),'leanprover/lean4:v4.34.1')
assert.equal(JSON.parse(readFileSync(join(root,'lake-manifest.json'),'utf8')).packages
  .find(p => p.name==='mathlib').rev,'d13f23b723b8a846827a245b89c10fc7d3f11612')
const hashes = {
  'zp': {
    path: 'zilber-pink', modules: 13808, lines: 2607454, theorems: 2,
    source: '97306da7ffc25493e7a08952e96101cac11d5b8a5460d00d97852f0955c475e2',
    'modules.txt': '4a9d594333a18cdfa3643fe11d1aaff8fcd6c4561a2d8f69f15a6287d722d780',
    'axioms.log': '6aac38d3f26e5b967c4d8037d73b5cb732b6de2058f10ea58e6db5eb55db28ce',
    'scan.txt': 'ca006a05d7485c8f6c640b686110a11cab55dfff818ffa9abb8626743044c3b7',
    'challenge-files.sha256': '7b0b1c86a76c1c9ad53be4b4238b2a78c805f83ad751d8cc09d6954249f155b3'
  },
  's': {
    path: 'schanuel', modules: 5993, lines: 1410020, theorems: 14,
    source: '8ff46b5aac54bb3085beb1d4a9ae276f476eb8572c9362b67a84cccf48afbbea',
    'modules.txt': '1b2490c88109e0bf40f0b903493f4859f4783bfa7f769084292470d180387eba',
    'axioms.log': '1d609286628fc255f5a85c94a9e0b7725d8c6e02a2769a8b42b5c84b0ed2ede7',
    'scan.txt': '9f51bc2a4986b6655016e3f4d158ac2ecbafd6ad82f5c918a04ceaa47b4b05e5',
    'challenge-files.sha256': 'fe1721eefe039a481f3b92f2414af6f8ca243e59ebcafcaec52cc8cbc6bbe12b'
  }
}

async function evidence(key,name) {
  let bytes
  if (location==='--fetch') {
    const url = 'https://math.mit.edu/~drew/' + hashes[key].path + '/logs/' + name
    const r = await fetch(url)
    assert(r.ok, url+' HTTP '+r.status)
    bytes = Buffer.from(await r.arrayBuffer())
  } else {
    bytes = readFileSync(join(location,'mit-'+key+'-'+name))
  }
  assert.equal(sha(bytes),hashes[key][name], key+' MIT '+name)
  return bytes.toString('utf8')
}

const membership = new Map()
for (const [key,record] of Object.entries(hashes)) {
  const [modules,axioms,scan,challenges] = await Promise.all(
    ['modules.txt','axioms.log','scan.txt','challenge-files.sha256'].map(name=>evidence(key,name)))
  const ms = modules.trim().split(/\s+/)
  const names = new Set(ms)
  assert.equal(ms.length,record.modules)
  assert.equal(names.size,ms.length)
  const expected = [], attached = []
  for (const line of challenges.trim().split('\n')) {
    const [,digest,file] = line.match(/^([a-f0-9]{64})  (ComparatorChallenges\/[A-Za-z0-9]+\.(?:json|lean))$/)
    const bytes = readFileSync(join(root,file))
    assert.equal(sha(bytes),digest,file)
    if (file.endsWith('.json')) {
      const cfg = JSON.parse(bytes)
      assert.deepEqual(cfg.permitted_axioms.sort(),ax,file+' permitted axioms')
      assert(names.has(cfg.solution_module),file+' solution module')
      expected.push(...cfg.theorem_names)
    }
  }
  for(const [,name,list] of axioms.matchAll(/'([^']+)' depends on axioms: \[([^\]]+)\]/g)) {
    assert.deepEqual(list.split(',').map(x=>x.trim()).sort(),ax,name+' actual axioms')
    attached.push(name)
  }
  assert.equal(attached.length,record.theorems)
  assert.deepEqual(attached.sort(),expected.sort())
  assert(scan.startsWith('files '+record.modules+' lines '+record.lines+' '))
  let lines=0
  const counts={axiom:0,admit:0,opaque:0}
  const sum=createHash('sha256')
  for(const m of ms) {
    assert(/^OAI(?:\.[\p{L}\p{N}_']+)+$/u.test(m),'module name '+m)
    const bytes=readFileSync(join(root,m.replaceAll('.','/')+'.lean'))
    const digest=sha(bytes)
    sum.update(digest+'  '+m+'\n')
    const text=bytes.toString('utf8')
    lines+=text.split('\n').length-1
    assert(!/\b(?:sorry|sorryAx|native_decide|unsafe|implemented_by|ofReduceBool|ofReduceNat)\b|debug\.skipKernelTC/.test(text),m)
    for(const hit of text.matchAll(/^\s*(?:(?:private|protected) )?(axiom)\s|\b(admit|opaque)\b[^\n]*/gm)) counts[hit[1]||hit[2]]++
    if(!membership.has(m)) membership.set(m,[])
    membership.get(m).push(key)
  }
  const result=sum.digest('hex')
  assert.equal(lines,record.lines)
  assert.deepEqual(counts,key==='zp'?{axiom:1,admit:65,opaque:23}:{axiom:0,admit:29,opaque:16})
  console.log(key, 'modules', ms.length, 'line feeds',lines, 'checked theorem names',attached.length, 'raw hits',counts, 'SHA256',result)
  assert.equal(result,record.source,key+' source fingerprint')
}
assert.equal(membership.size,13818)
console.log('module union',membership.size)
for(const m of requested) {
  assert(membership.has(m),'module outside both MIT lists: '+m)
  console.log(m,membership.get(m).join('+'))
}
