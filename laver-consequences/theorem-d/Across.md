# Four comparisons for 31 bracketings

Let $x$ be periodic under $y\mapsto y*x$ in a left-distributive
algebra. Start with $x*x$, then attach a fresh $x$ on the left (`L`)
or right (`R`) at each step. Read words in chronological order. The
empty word denotes $x*x$.

With **exactly** four steps, [one comparison](Spines.md) decides whether
all 16 values are distinct. With **at most** four steps there are 31
values. **All 31 are distinct if and only if each row below gives two
different values.**

| Shorter word | Longer word |
|---|---|
| `LLL` | `RRLL` |
| `LRL` | `LLRR` |
| `RLL` | `LRRL` |
| `RRL` | `RLRR` |

The 16-word test first succeeds at size $2^{q(5)}$ when defined.
The 31-word test **requires at least $2^{q(10)}$ elements**.
Any finite example forces $q(10)$ to exist. The latter estimate is a
lower bound. The exact minimum for 31 words remains open here.

## Which words can tie?

Suppose the $2^h$ words of length $h$ are distinct, where $h\ge2$.
If two words of lengths at most $h$ coincide, their lengths must be
**$h$ and $h-1$**. Remove any common final `L` letters. Up to exchanging the
words, only two possibilities remain.

* `RR` and `L`.
* $p\,\mathrm{LRR}$ and $p\,\mathrm{RL}$ for a common initial word $p$.

Both shapes occur. In the eight-element table `RR` and `L` both give
4. In the 32-element table `LRR` and `RL` both give 14.

Hence one can test every length at once using $2^{h-2}$ comparisons.
Take each word of length $h-1$ ending in `L` and construct its only
possible longer partner. If the shorter word consists of `L` letters, replace
its first `L` by `RR`. Otherwise replace its last `RL` by `LRR`.
This explains all four rows above.

The rule works **without checking the top level first**. Write
$u_0=x$, $u_{i+1}=x*u_i$. If the top level fails to separate, then
$u_h$ vanishes on the cycle in residue notation. The shorter all-left
word equals $u_h$, and its longer partner also vanishes by
[deadPair](Period32/Level.lean). This one comparison therefore forces
top-level separation. Equivalently, it suffices that the two top levels
have disjoint sets of values. See [through_iff_pairs and
through_iff_adjacent](Period32/Across.lean).

## Why two rights, exactly?

Work on the cycle $A_d$. Write $F(j)=1*j$, using $0$ for the last
residue. The [score theorem](Period32/Score.lean) says a tie can only
involve a word of length $h$ and a shorter word. A shorter word ending
in `R` is excluded by [notAfter](Period32/Boundary.lean), since it is
the successor of a word of length at most $h-2$. If both words end
in `L`, cancel that step in the table whose size is the period of row
1 and continue there.

Now the longer word ends in `R` and the shorter in `L`. Give a word
score 1 initially and replace the score $s$ by $Bs$ on `L` and by
$s+1$ on `R`, with $B=h+2$. Of two tied words the longer has smaller
score. The next possible score ending in `L` is the next multiple of
$B$. It is realized by removing the terminal run of `R` letters and inserting
an `R` before the preceding `L`, or by `L` alone if no such letter
exists. This candidate fits the length budget. Its position must lie
between the tied positions and it must be the shorter word, by
injectivity at the top level and below it. The run must contain at
least two `R` letters for the length to decrease.

Three would be impossible. Write $w$ for the value before the last
three successors. If $w+3=F(j)$, the [spacing lemma](Period32/Spines.lean)
gives $w*2\le F(j)$. But
$$
w+3\le (w+1)*2 < w*2.
$$
The first inequality uses the surviving second column. For the strict
one use $w*2=(w+1)*(w+1)$ and project the right argument to the period
table of row $w+1$. Its projected value is at least 3, since the word
for $w$ already starts at $x*x$ and there is still room for its
successor. Thus column 2 occurs strictly earlier in the row.
See [strictStep, threeRight and tieShape](Period32/Ties.lean).

## What simultaneous separation costs

Put $d_0=1$ and $d_{i+1}=q(d_i)$ whenever defined, with $q(k)$ the
first table exponent whose first-row period reaches $2^k$. For every
$h\ge2$ the following bounds hold.

* Any finite example through length $h$ forces $d_h$ to exist and
  has size at least $2^{d_h+1}$. The first case is sharp. The seven
  words through length two need 16 elements.
* For $h\ge3$ the size is at least $2^{q^{\circ(h-3)}(10)}$, again
  forcing the indicated iterate to exist.
* If $d_{h+1}$ exists, the table of size $2^{d_{h+1}}$ suffices.

For the lower bounds, a successful table projects to a successful
test one level shorter in the table whose size is the first-row
period. Indeed, equality after projection would give equality upstairs
after appending `L` to both words. For the first bound, start with
the collision in $A_3$ and use the fact that a period at most doubles
in one step. Induction gives survival of $u_h$ one table exponent
earlier. For the second bound start with the collision of `LRR` and
`RL` in $A_9$ and all its quotients. Thus three choices require
exponent at least 10. Each additional choice forces one more crossing.
The upper bound applies the strict score order one level inside its
range. See [the size proofs](Period32/AllSizes.lean), in particular
`firstGap`, `allLower`, `thirtyOne`, `allCrossings` and `allUpper`.
