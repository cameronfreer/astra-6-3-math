// Compare the numbered guide with a fresh auxiliary file from pdfLaTeX.
import {readFileSync,writeFileSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
const root=fileURLToPath(new URL('../',import.meta.url))
const titles={
  "obstruction": "Excluding small sections",
  "heightgap": "Height of a nontorsion number",
  "index": "Cyclotomic and translation indices",
  "rows": "Dyadic determinants of orbit rows",
  "rank": "Full differential rank from U",
  "isorel": "Simultaneous separation at an isolated point",
  "mixedmeasure": "Period, exponentials and logarithms of algebraic numbers",
  "mixedtower": "Words of positive real algebraic bases",
  "towercor": "Floor and parity for three halves",
  "fasttower": "Series evaluation and bit cost",
  "pieces": "Smooth pieces of a sign set",
  "orders": "Orders at an end of a curve",
  "count": "Bounded regular root count",
  "boxcompl": "Existential certificate for an empty box",
  "trop": "A short row of bounded logarithmic value",
  "planes": "Approximating the logarithmic image by a union of planes",
  "largeprop": "Argument bounds for regular samples",
  "boundedgap": "A lower bound at a regular real root",
  "numerict": "A numerical bound for the logarithmic test",
  "pfmc": "Existential reduction for named restricted chains",
  "transfer": "Consequences of a bounded separation hypothesis",
  "uniq": "Unique witnesses",
  "cells": "Analytic cells and connected components",
  "points": "Definable points and finite sets",
  "cad": "Polynomial sign elimination and sampling",
  "polygeo": "Sizes of the regular samples",
  "polygap": "Fixed-dimension separation at regular roots",
  "fixedexist": "Bounded sign problems in fixed dimension",
  "locate": "Root localization by records",
  "polysign": "Signs at a root record",
  "boundedfo": "Quantifiers and counting on bounded boxes",
  "rootvariation": "Varying labeled regular roots",
  "vertstep": "Vertical decomposition",
  "expheight": "Bounding unrestricted exponential arguments",
  "wordsize": "Tower bounds using intermediate magnitudes",
  "searchbound": "Least admissible exponent at given size",
  "linchart": "Rational row space on an algebraic chart",
  "newrow": "Finding another relation or a smaller chart",
  "defideal": "Generating vanishing ideals of definable sets",
  "constructideal": "Modules of equations on constructible sets",
  "chartideal": "Algebraic identities on a regular chart",
  "germideal": "Reduced germ ideals at all centers",
  "triangular": "Adding exponential pairs in order",
  "logheightmult": "Multiplicative relations in a function field",
  "degeq": "Equations controlled by affine degree",
  "constspace": "One space of constants for all logarithm tuples",
  "complexusc": "Uniform translates and affine directions",
  "incidence": "Torsion cosets and a bound from one fiber",
  "flogic": "Arrow counts for transformations and decision",
  "y1:main": "Contraction to registers with a finite bottom",
  "numericalstep": "An explicit starting constant",
  "numericaloffset": "Two time bounds for the integer algorithm"
}
const file='manuscript/exponential-graph.tex'
const bytes=readFileSync(root+file)
const source=bytes.toString('utf8').split('\n')
const aux=readFileSync(process.argv[2],'utf8').replaceAll('\r','')
const matches=[...aux.matchAll(/^\\newlabel\{([A-Za-z0-9:_-]+)\}\{\{([\w.]+)\}\{(\d+)\}\{(.*)\}\{(theorem|section)\.[^}]*\}/gm)]
const seen=new Set()
const lines=['# Proof locations','',
  'The [claim ledger](CLAIMS.md) explains dependencies. For a full text search use the [TeX source](../'+file+') with these labels. The [PDF](../manuscript/exponential-graph.pdf) uses the indicated page numbers. Short descriptions are supplied for untitled results. Section pages locate statements and the arguments in that section. Some proofs are deferred as indicated in the text.','',
  'The source SHA-256 is '+createHash('sha256').update(bytes).digest('hex')+'.','',
  '| Number | Subject | Page | TeX line | Label |','|---|---|---:|---:|---|']
for(const [,label,number,page,title,kind] of matches){
  assert(!seen.has(label))
  seen.add(label)
  const tok='\\label{'+label+'}'
  const i=source.findIndex(s=>s.includes(tok))
  assert(i>=0&&source.findLastIndex(s=>s.includes(tok))===i,label)
  const name=title||titles[label]
  assert(name&&!/[|\\]/.test(name),label)
  const link='[p. '+page+'](../manuscript/exponential-graph.pdf#page='+page+')'
  const mark=kind==='section'?'**':''
  lines.push('| '+mark+number+mark+' | '+mark+name+mark+' | '+link+' | ['+(i+1)+'](../'+file+'#L'+(i+1)+') | '+String.fromCharCode(96)+label+String.fromCharCode(96)+' |')
}
assert.equal(matches.length,185)
assert.deepEqual(Object.keys(titles).filter(k=>!seen.has(k)),[])
const result=lines.join('\n')+'\n'
if(process.argv[3])writeFileSync(process.argv[3],result,{flag:'wx'})
else assert.equal(readFileSync(root+'verification/PROOF-MAP.md','utf8'),result)
console.log(JSON.stringify({matched:seen.size,sections:matches.filter(m=>m[5]==='section').length}))
