// Reproduce the source and name cross-checks from independent input files.
// Run from any directory. The output directory, if provided, must be new.
import {readFileSync,writeFileSync,mkdirSync,mkdtempSync,unlinkSync,rmdirSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
import {join,resolve} from 'node:path'
import {tmpdir} from 'node:os'
import {spawnSync} from 'node:child_process'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
const [oai,mitdir,index,output]=process.argv.slice(2)
assert(index,'Usage: node check-sources.mjs MATH_ROOT MIT_DIR ZP-index.tsv [NEW_OUTPUT_DIR]')
const root=fileURLToPath(new URL('../',import.meta.url)), path=(...a)=>join(root,...a)
const hash=b=>createHash('sha256').update(b).digest('hex')
const log=[], folder=path('verification','lean'), docs=path('manuscript','exponential-graph')
if(output) mkdirSync(output)
function run(script,args,fail=''){
  const z=spawnSync(process.execPath,[path('scripts',script),...args],{encoding:'utf8',maxBuffer:20e6})
  if(z.error)throw z.error
  if(fail){
    assert(z.status!==0 && z.stderr.includes(fail),script+' failed its negative control')
    log.push(script+' rejected invalid input ('+fail+')')
    return
  }
  assert.equal(z.status,0,z.stderr.slice(0,1200))
  return {out:z.stdout.replaceAll('\r\n','\n'),other:z.stderr.trim()}
}
function save(f,s){
  if(output)writeFileSync(join(output,f),s,{flag:'wx'})
  else assert.equal(hash(s),hash(readFileSync(join(folder,f))),f+' differs')
}
log.push('Sources, imports, declarations and ranges')
const lean=join(oai,'lean'), verify=[lean,mitdir]
const mods=['OAI.AlgebraicGeometry.ZilberPink.Theorems','OAI.NumberTheory.Transcendence.Schanuel.Proof','OAI.NumberTheory.Transcendence.Schanuel','OAI.NumberTheory.Transcendence.Schanuel.Discrepancy']
log.push(run('verify-lean.mjs',[...verify,...mods]).out.trimEnd())
log.push(run('check-imports.mjs',verify).out.trimEnd())
const ids=join(folder,'DECLARATIONS.txt')
const records=readFileSync(ids,'utf8').trim().split(/\r?\n/)
const used=['arrays/used.txt','arrays/third/used.txt','tensor/used.txt','flags/used.txt','agentc/unconditional/used.txt','leanroute/placement-used.txt'].flatMap(f=>readFileSync(path('research',f),'utf8').split(/\r?\n/).map(x=>x.trim()).filter(x=>x && x[0]!=='#'))
assert.deepEqual([...new Set(used)].sort(),records)
const matches=run('match.mjs',[index,ids]).out.split('\n').filter(l=>/^\w+\t/.test(l))
assert.equal(matches.length,records.length)
save('MATCHES.tsv','kind\tdeclaration\texport-line\n'+matches.join('\n')+'\n')
log.push(used.length+' uses in the named lists, '+records.length+' distinct entries, '+matches.length+' exact matches')
log.push('Full export index SHA-256 '+hash(readFileSync(index)))
const ranges=run('source-ranges.mjs',[docs+'.tex',oai,mitdir,docs+'.pdf'])
log.push(ranges.other)
save('RANGES.tsv',ranges.out)
const tmp=mkdtempSync(join(tmpdir(),'graph-negative-'))
const badname=join(tmp,'absent.txt'), badtex=join(tmp,'range.tex')
writeFileSync(badname,'OAI.NumberTheory.Transcendence.Schanuel.NonexistentProofForControl\n',{flag:'wx'})
const src=readFileSync(docs+'.tex','utf8'), changed=src.replace(/(\\sourceZ\{)L\d+-L\d+/,(_,g)=>g+'L1-L99999999')
assert.notEqual(changed,src)
writeFileSync(badtex,changed,{flag:'wx'})
try {
  run('match.mjs',[index,badname],'1 !== 0')
  run('source-ranges.mjs',[badtex,oai,mitdir],'lines 1..99999999')
  run('verify-lean.mjs',[...verify,'OAI.NumberTheory.Transcendence.Schanuel.AbsentTestModule'],'module outside both MIT lists')
} finally {
  unlinkSync(badname);unlinkSync(badtex);rmdirSync(tmp)
}
const result=log.join('\n')+'\n'
save('CHECKS.txt',result)
process.stdout.write(result)
