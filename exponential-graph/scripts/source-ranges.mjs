// Check explicit OpenAI source ranges in this paper, including the embedded PDF links.
// Node 24, Poppler pdfinfo for the optional PDF check. Arguments identify local files.
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {execFileSync} from 'node:child_process'
import {join} from 'node:path'
import assert from 'node:assert/strict'
const [tex, checkout, evidence, pdf] = process.argv.slice(2)
assert(evidence, 'Usage: node source-ranges.mjs manuscript.tex MATH_ROOT EVIDENCE_DIR [manuscript.pdf]')
const pin='d8a83e95f2784780115951f4e26343f0de305676'
const base='https://github.com/openai/math/blob/'+pin+'/'
const T='lean/OAI/NumberTheory/Transcendence/'
const PB=T+'PeriodBounds/'
const txt=readFileSync(tex,'utf8'), defs=new Map(), rows=[], links=new Set()
const modules=which=>new Set(readFileSync(join(evidence,'mit-'+which+'-modules.txt'),'utf8').trim().split(/\r?\n/))
const zp=modules('zp'), sch=modules('s')
const files=new Map()
const sha=b=>createHash('sha256').update(b).digest('hex')
function verify(line,relative) {
  const m=relative.replaceAll('\\#','#').match(/^((?:lean|preprints)\/[a-zA-Z0-9_./-]+)#L([0-9]+)(?:-L([0-9]+))?$/)
  assert(m,'invalid source path on line '+line+' '+relative)
  const f=m[1], lo=+m[2], hi=+(m[3]??m[2])
  assert(!f.includes('..'))
  if(!files.has(f)) {
    const b=readFileSync(join(checkout,f)), s=b.toString('utf8')
    assert(!s.includes('\r') && Buffer.from(s).equals(b), 'use LF '+f)
    const lines=s.replace(/\n$/,'').split('\n')
    let closure='TeX'
    if(f.endsWith('.lean')) {
      const mod=f.slice(5,-5).replaceAll('/','.')
      closure=(zp.has(mod)?'Z':'')+(sch.has(mod)?'S':'')
      assert(closure,'not in either reported module list '+mod)
    }
    files.set(f,{lines, closure, digest:sha(b)})
  }
  const {lines,closure,digest}=files.get(f)
  assert(lo>=1 && hi>=lo && hi<=lines.length, f+' lines '+lo+'..'+hi+' of '+lines.length+' on line '+line)
  assert(lines.slice(lo-1,hi).some(l=>l.trim().length>0),'blank range')
  const url=base+relative.replaceAll('\\#','#')
  rows.push([line,closure,digest,url].join('\t'))
  links.add(url)
}
for (const [i,l] of txt.split('\n').entries()) {
  const def=l.match(/\\(?:new|provide)command\{\\(source[A-Z]|(?:tensor|arrays|x)Lean)\}\[\d\]\{\\href\{([^}]+)\}/)
  if(def) {
    assert(def[2].startsWith(base))
    defs.set(def[1],def[2].slice(base.length))
    continue
  }
  const re=/\\(source[A-Z]|(?:tensor|arrays|x)Lean|href)\{([^}]+)\}(?:\{(L[0-9]+(?:-L[0-9]+)?)\})?/g
  const hits=[...l.matchAll(re)]
  assert.equal(hits.filter(m=>m[1]!=='href').length,(l.match(/\\(?:source[A-Z]|(?:tensor|arrays|x)Lean)\b/g)||[]).length,'line wrap on '+(i+1))
  for (const [,name,first,second] of hits) {
    if(name==='href') {
      if(first.startsWith(base) && first.includes('\\#L')) verify(i+1,first.slice(base.length))
      continue
    }
    assert(defs.has(name),name)
    const rel=defs.get(name).replace('#1',()=>first).replace('#2',()=>second)
    if(name==='tensorLean') assert(rel.startsWith(T))
    if(name==='xLean'||name==='arraysLean') assert(rel.startsWith(PB))
    verify(i+1,rel)
  }
}
assert(rows.length>300 && links.size>200)
if(pdf) {
  const s=execFileSync('pdfinfo',['-url',pdf],{encoding:'utf8',maxBuffer:16e6})
  const annots=new Set(s.split(/\r?\n/).map(x=>x.trim().split(/\s+/).at(-1)).filter(x=>x.includes('github.com/openai/math/blob/')&&x.includes('#L')))
  const missing=[...links].filter(x=>!annots.has(x)), extra=[...annots].filter(x=>!links.has(x))
  assert(!missing.length && !extra.length,JSON.stringify({missing:missing.slice(0,4),extra:extra.slice(0,4)}))
}
console.error(JSON.stringify({ranges:rows.length,unique:links.size,files:files.size,byKind:Object.fromEntries(['TeX','Z','S','ZS'].map(k=>[k,[...files.values()].filter(x=>x.closure===k).length])),pdfChecked:!!pdf}))
console.log(['line\tlist\tfile-sha256\turl',...rows].join('\n'))
