# Two comparisons for 31 bracketings

Let $x$ be periodic under $y\mapsto y*x$ in a left-distributive
algebra. Start with $x*x$, then attach a fresh $x$ on the left (`L`)
or right (`R`) at each step. Read words in chronological order. The
empty word denotes $x*x$.

**All 15 words through three steps are distinct exactly when `LRR`
and `RL` differ.** The smallest possible example has $2^{17}=131072$
elements.

**For all 31 words through four steps, compare just two pairs.**
Both pairs must differ.

| Shorter word | Longer word |
|---|---|
| `RLL` | `LRRL` |
| `LRL` | `LLRR` |

These tests work even in infinite algebras. See
[`oneForFifteen` and `twoForThirtyOne`](Period32/ThirtyOne.lean).

With [exactly four steps](Spines.md), the 16 words first separate
at size $2^{q(5)}$ when defined. Requiring all 31 forces **at least
$2^{q(17)}$ elements**. Here $q(k)$ is the first exponent $d$ for
which the first-row period of $A_d$ is at least $2^k$. Any finite
example forces the indicated crossing to exist.

## Why 17?

In $A_{17}$, the first row begins $1*1=2$, $1*2=12$, $1*3=65550$.
So `LRR` gives 14 and `RL` gives 65550. The difference is exactly
$2^{16}$. These words coincide in every smaller table. The other
candidate pair, `RRL` and `LL`, already separates in $A_9$. Projection
therefore settles both directions.

The [entry proof](Period32/Seventeen.lean) avoids building $2^{34}$
cells. It follows row 14 through column 16. The first 15 outputs
encode the column number in binary with each bit repeated four times.
Column 16 gives 65536. To justify this pattern, the
[digit argument](Period32/Digits.lean) bounds the periods of the rows
used when adding 1, 16, 256 or 4096. It uses the pinned dyadic bounds
and a finite version of the shifted digit argument from Laver Dynamics.
Left distributivity then transfers the calculation back to row one.

## Which size works for 31?

Write $u_0=x$, $u_{i+1}=x*u_i$ and $w=u_3$. In the table $A_d$ take
$x=1$. The [two period tests](Period32/ThirtyOne.lean) are

$$
\operatorname{per}_d(1)\ge 131072,
\qquad
\operatorname{per}_d(w*1)\ge 32.
$$

The first comparison appends `L` to `RL` and `LRR`. Equality after
appending `L` means equality in the table whose size is the period of
row one. For the second comparison, `LLRR` gives $(w*1)*1$ and `LRL`
gives $w*2=(w*1)*(w+1)$. These agree precisely when the period of row
$w*1$ divides $w$, or equivalently when $(w*1)*w=0$. Once the first
test passes, $w\equiv16\pmod{32}$, giving the second period test.

Let $r$ be the first exponent at which the nine-leaf term $(w*x)*w$
is nonzero. A finite example forces both $q(17)$ and $r$ to exist.
When they exist, **the possible ambient sizes are exactly**

$$
m\ge 2^{\max\{q(17),r\}}.
$$

Indeed both tests persist under lifting. A larger set can retract onto
a working example, with products computed after retraction. Conversely,
every example contains its periodic point's cycle, which is itself a
working binary table. See `size_iff`, `thirtyOneSize` and `thirtyOneCuts`.
Whether $r\le q(17)$ remains open here.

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
At four steps this gives the two pairs above and two more.
The pair `LLL` and `RRLL` separates once row one passes the first
period test, since the three-step test then succeeds in its period
table. The pair `RRL` and `RLRR` already separates in $A_9$.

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
* For $h\ge3$ the size is at least $2^{q^{\circ(h-3)}(17)}$, again
  forcing the indicated iterate to exist.
* If $d_{h+1}$ exists, the table of size $2^{d_{h+1}}$ suffices.

For the lower bounds, a successful table projects to a successful
test one level shorter in the table whose size is the first-row
period. Indeed, equality after projection would give equality upstairs
after appending `L` to both words. For the first bound, start with
the collision in $A_3$ and use the fact that a period at most doubles
in one step. Induction gives survival of $u_h$ one table exponent
earlier. For the second bound start with the collision of `LRR` and
`RL` in $A_{16}$ and all its quotients. Thus three choices require
exponent at least 17. Each additional choice forces one more crossing.
The upper bound applies the strict score order one level inside its
range. See [the size proofs](Period32/AllSizes.lean), in particular
`firstGap`, `secondGap`, `allLower`, `thirtyOne`, `allCrossings` and `allUpper`.
