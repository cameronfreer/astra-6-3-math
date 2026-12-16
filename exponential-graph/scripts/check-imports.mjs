// Cross-check the OAI import graph against the lists released by A.V. Sutherland.
// This reads module headers. This is a source navigation check, not a Lean parser.
import {readFileSync} from 'node:fs'
import {join} from 'node:path'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
const [root,where,...query]=process.argv.slice(2)
assert(root&&where,'Usage: node check-imports.mjs LEAN_DIR MIT_DIR_OR_--fetch [OAI.Module ...]')
const s='OAI.NumberTheory.Transcendence.Schanuel',z='OAI.AlgebraicGeometry.ZilberPink.EffectiveTheorems'
const sets=[
    ['zp','zilber-pink','4a9d594333a18cdfa3643fe11d1aaff8fcd6c4561a2d8f69f15a6287d722d780',[z]],
    ['s','schanuel','1b2490c88109e0bf40f0b903493f4859f4783bfa7f769084292470d180387eba',[s,s+'.Discrepancy',...['Exponential.EulerPi','Exponential.FourExponentials','Exponential.Powers','MixedTate.NumericalPeriods'].map(m=>'OAI.NumberTheory.Transcendence.'+m)]]
]
function deps(name) {
    assert(/^OAI(?:\.[\p{L}\p{N}_']+)+$/u.test(name))
    const text=readFileSync(join(root,name.replaceAll('.','/')+'.lean'),'utf8')
    const res=new Set()
    for(const [,m] of text.matchAll(/^[ \t]*(?:(?:public|private|meta|all)\s+)*import\s+(?:(?:all|meta)\s+)*(OAI(?:\.[\p{L}\p{N}_']+)+)(?=\s|$)/gmu)) res.add(m)
    return res
}
const chains=new Set()
for(const [key,dir,target,roots] of sets) {
    const bytes=where==='--fetch'?Buffer.from(await (await fetch('https://math.mit.edu/~drew/'+dir+'/logs/modules.txt')).arrayBuffer()):readFileSync(join(where,'mit-'+key+'-modules.txt'))
    assert.equal(createHash('sha256').update(bytes).digest('hex'),target)
    const want=new Set(bytes.toString().trim().split(/\s+/))
    const pred=new Map(roots.map(x=>[x,null]))
    let n=0
    for(const m of pred.keys()) {
        for(const next of deps(m)) {
            ++n
            if(!pred.has(next)) pred.set(next,m)
        }
    }
    console.log(key,'modules',pred.size,'project import edges',n)
    const missing=[...want].filter(x=>!pred.has(x))
    const extra=[...pred.keys()].filter(x=>!want.has(x))
    assert.deepEqual({missing,extra},{missing:[],extra:[]})
    for(const m of query) if(pred.has(m)) {
        let a=[]
        for(let v=m;v;v=pred.get(v)) a.push(v)
        console.log(a.reverse().join(' -> '))
        chains.add(m)
    }
}
for(const m of query) assert(chains.has(m),'Not reachable: '+m)
