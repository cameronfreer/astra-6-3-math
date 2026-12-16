# Rank and precision bounds for exponential values and the three-halves tower

Additional consequences of *Primitive Recursive Schanuel*, revision 27, TeX SHA-256 `DC08175FCB59B4639771B5C4213AD51AAB6E252AC5D999F16A6F56ED22832EDE`. The separation estimates below use the manuscript's arithmetic comparison. The evaluation and rounding arguments are elementary. No separation constant occurs in either evaluation algorithm.

## AR01. Stopping at the number of free entries

Let $D=1+2a+b$, write $\theta=2\pi i$, and use the graph and heights of lines 151–168. For $0\le r\le D$ put
$$
E(D,r)=(2\uparrow^8)^{[c_*(r+1)]}\max(D,c_*),\qquad c_*=2\uparrow\uparrow6.
$$
The square brackets mean functional iteration starting at the indicated maximum. This uses §4, lines 1156–1179, and C6, lines 26753–26768, at $u_0=1$ and $H_\infty=H$.

Suppose $p$ is bounded at $H$, isolated on the graph within distance $e^{-H}$ by equations of $\mathscr A_D(H)$, and every $r+1$ of its coordinates admit a nonzero integer polynomial relation of degree at most $H$ with coefficients of modulus at most $e^H$. Then simultaneously
$$
|P(p)|\ge \exp(-H^{E(D,r)})
\qquad(P\in\mathscr A_D(H),\ P(p)\ne0).
$$
Indeed the premise of $\mathcal D(D,r,1,E(D,r))$ is met by exact relations. The correcting point satisfies every isolating equation and therefore equals $p$. The same argument shows that at this precision the approximate premise would already imply the existence of exact relations of the indicated sizes.

For the mixed algebraic independence measure of §10, lines 2675–2721, let $a=s+t\ge1$ and $D=2a+1$. Exactly $a$ of the coordinates in that proof are fixed by algebraic inputs. In every set of $a+2$ coordinates at least one is fixed. Its primitive polynomial has degree at most $H$ and coefficients of modulus at most $2^H\exp(H^2)$ by the height formula and expansion in its roots. Thus at $H'=H^2+H$ one can take $r=a+1$. For the independent tuple $y$ of that corollary, this gives
$$
|P(y)|\ge \exp\big(-(H^2+H)^{E(D,a+1)}\big)
\ge \exp\big(-H^{3E(D,a+1)}\big)
\quad(0\ne P\in\mathscr A_{1+a}(H)).
$$
Here $3E(D,a+1)<E(D,D)$, since at least one further application of eight arrows dominates multiplication by three at these arguments. The independent coordinates already force $r\ge a+1$ for any such exact premise. The same observation applies to arbitrary isolated points with a specified set of fixed algebraic coordinates.

## AR02. Exact minimum integer height for the rank used in the tower

Write $L=\log(3/2)$, $t_0=1$, $t_{j+1}=(3/2)^{t_j}$, and let $n\ge2$. At the point of §10, lines 2905–2918, write $U=\theta$, $Z_j=L t_{j-1}$ and $W_j=t_j$. Set
$$
H_0=\max(4,\lceil\log t_n\rceil),\qquad
e_n=E(2n+1,n).
$$
Then $H_0$ is the least integer $H\ge2$ at which the point is bounded and the $r=n$ premise in AR01 holds in these coordinates. In particular it suffices for both isolation and the nearest-integer test. If $s$ is the binary length of $\lfloor t_n\rfloor$, then $H_0\le\max(4,\lceil s\log 2\rceil)$.

The maximum logarithmic coordinate is $Z_n=\log t_n$ by monotonicity. The equations $2W_1-3=0$ and $Z_j-Z_1W_{j-1}=0$ for $2\le j\le n$ isolate the point within radius one. Here is a list of the possible relations for the rank premise, each of degree at most four and height bounded by the logarithm of $27$.

* If $W_1$ or $W_2$ occurs, use $2W_1-3$ or $8W_2^2-27$.
* Among $Z_1,Z_2,Z_3$ when present, any two give $2Z_2-3Z_1$, $8Z_3^2-27Z_1^2$ or $2Z_3^2-3Z_2^2$.
* For $3\le j<n$ the pair $W_j,Z_{j+1}$ gives $L=Z_{j+1}/W_j$. With $Z_1$ use equality, and with $Z_2$ or $Z_3$ substitute this quotient for $Z_1$ in the preceding list. With a second pair equate the two quotients. Clear denominators in each case.

Absent these configurations there are at most $n$ entries. In fact there are $n-2$ groups indexed by $3\le j\le n$, the last containing $W_n$ only. One can include $U$ and either one early argument or one extra member of one group. This also handles $n=2$ with no groups.

For necessity consider the $n+1$ entries $(U,Z_1,W_2,\dots,W_n)$. The entries other than $W_2$ are algebraically independent, by §10, lines 2788–2808 and 2915–2918. Every nonzero integer relation thus has a nonzero coefficient polynomial in $W_2$ vanishing at $t_2=3\sqrt6/4$. Such a polynomial is an integer multiple of the primitive irreducible polynomial $8X^2-27$ in $\mathbb Z[X]$. Its lowest nonzero coefficient has modulus at least $27$, exceeding $e^3$. Together with the bound on $Z_n$ this proves minimality. The argument concerns the stated graph coordinates, rank and common height.

Let $m$ be a nearest integer to $t_n$. The polynomial
$$
W_n-2W_1+3-m
$$
has value $t_n-m$ and coefficients of modulus at most $e^{H_0}$, since $m\ge2$ and $|3-m|\le t_n$. This uses the fixed first endpoint to avoid any increase in height from rounding the last endpoint upward. Hence
$$
\operatorname{dist}(t_n,\mathbb Z)\ge\exp(-H_0^{e_n}).
$$
The same inequality is immediate at $n=1$ with $H_0=4$. More generally every nonzero polynomial $P\in\mathscr A_n(K)$ satisfies
$$
|P(\theta,L,t_3,\ldots,t_n)|
\ge \exp\big(-\max(K,H_0)^{e_n}\big)
\qquad(n\ge2)
$$
by AR01 and algebraic independence. Both inequalities use one common choice of precision for all tests of the given size.

## AR03. A smaller bit bound for the existing square-root algorithm

For $n\ge1$ let $P=H_0^{e_n}$. The algorithm of §10, lines 2955–2982, satisfies the explicit time bound
$$
2^{60} n P^4\ \le\ H_0^{5e_n}.
$$

Indeed $T=\lceil t_{n-1}\rceil\le3H_0$, using $L>2/5$ from the series in AR04 below. As $e_n\ge n+5$, one has $\log_2 n+n(T+1)\le 5nH_0\le P$. Thus the width proof in lines 2984–3011 works at $p\ge8P$, with last precision at most $R=16P$. For clarity, while the input endpoints are at most $T+1$, the bracket width at stage $j$ is at most $32pj\,2^{(T+1)j-p}$. This is less than $e^{-P}$ for $1\le j\le n$ since $\log_2(32p)\le p/4$ and $P\le p/8$. Inductively every input upper endpoint is at most $T+1\le p$ and there is no abort.

Use the per-root cost including overhead in lines 3018–3041. With $16(n+p)$ working bits, a trial uses at most $2^{37} n p(n+p)^3$ operations, counting both endpoints. The sum of all dyadic trial precisions is less than $2R$. Thus the total is at most $2^{38}nR(n+R)^3\le 2^{60}nP^4$ since $n\le P$. Finally $e_n\ge\max(60,n)$ gives $2^{60}n\le4^{e_n}\le P$.

## AR04. Integer evaluation in nearly linear time in the sufficient precision

There is a single integer algorithm for the same floor and parity with bit time
$$
nP\,2^{O(\sqrt{\log P})},\qquad P=H_0^{e_n},\qquad n\ge1.
$$
In particular this is $O_\epsilon(nH_0^{(1+\epsilon)e_n})$ for each fixed $\epsilon>0$. The constant in the first bound is absolute. The proof gives a different implementation of an endpoint step. At $n=0$ return one immediately.

Keep the doubling trials $p=16,32,\dots$, the abort rule and the strict bracket test of §10. Put $Q=2^p$, $b=2p$ and $\delta=2^{-b}$. For a dyadic endpoint $x=a+\xi$ with integer $0\le a\le p$ and $0\le\xi<1$, first compute the rational numbers
$$
L_b=\delta\left\lfloor\delta^{-1}
   \frac25\sum_{j=0}^{p-1}\frac{25^{-j}}{2j+1}\right\rfloor,\qquad
y=\delta\lfloor\delta^{-1}\xi L_b\rfloor.
$$
Integrating the geometric series for $2/(1-u^2)$ to $u=1/5$ gives the infinite series for $L$. Its omitted tail is at most $(5/12)25^{-p}<\delta$. In particular $2/5<L<1/2$ and $0\le\xi L-y<3\delta$.

Use the successive binary precisions $d=1,2,4,\dots$, ending at $b$ and replacing the final precision by $b$ if needed. For each let $h_d$ be the increase from the preceding truncation of $y$ to $\lfloor2^d y\rfloor/2^d$, with initial truncation zero. Then $\sum h_d=y$ and $0\le h_d\le2^{-d/2}$. Define
$$
m_d=\left\lceil\frac{2(b+2)}{d}\right\rceil,\qquad
g=\frac{3^a}{2^a}\prod_d\left(\sum_{j=0}^{m_d-1}\frac{h_d^j}{j!}\right).
$$
The relative error from below in an individual Taylor sum is at most $h_d^{m_d}/m_d!\le\delta/4$, by factoring the tail and using $(m+j)!\ge m!j!$. With at most $b$ blocks, the total relative loss from $f(x)=(3/2)^x$ to $g$ is at most $(3+b/4)\delta<1/(2Q)$. Thus
$$
\frac{\lfloor Qg\rfloor}{Q}\le g\le f(x)\le
(1+1/Q)g\le\frac{\lceil(Q+1)g\rceil}{Q}.
$$
For the two input endpoints use the first and last expressions respectively. The width for a single endpoint is at most $3f(x)/Q$. With $A=2^{T+1}$ the propagated width satisfies $\Delta_{j+1}\le A(\Delta_j+6/Q)$ up to the same input bound as in AR03. This is covered by the previous termination proof. All computations use integer arithmetic. Neither $H_0$ nor $e_n$ is needed by the algorithm.

### Bit costs of the rational operations

Here are details of the multiplication and division bounds so the bit estimate needs no fast arithmetic assumption. Write $M(N)=N2^{O(\sqrt{\log(2N)})}$, allowing different absolute constants in different bounds.

For multiplication of $N$-bit integers use $q=2^{\lfloor\sqrt{\log_2 N}\rfloor}$ when $N\ge16$ and school multiplication for smaller inputs. Fix this $q$ during the multiplication. On operands of at most $m$ bits use school multiplication if $m\le q^5$. Otherwise split each operand into $q$ chunks of $\lceil m/q\rceil$ bits and treat these as polynomial coefficients. Evaluate the two polynomials at $0,\dots,2q-2$, multiply the values recursively and recover the product coefficients by interpolation. A value has at most
$$
\lceil m/q\rceil+q\lceil\log_2(2q)\rceil+\lceil\log_2 q\rceil+1
\le 2m/q
$$
bits. In the interpolation use common denominator $(2q-2)!$, since the individual denominators have moduli $j!(2q-2-j)!$. The integer interpolation coefficients after clearing this denominator have $O(q\log q)$ bits by expansion. Thus all nonrecursive work uses $q^{O(1)}m$ bit operations. In detail, evaluating by Horner's rule, forming the interpolation coefficients, multiplying by short constants, adding, exact division by the short common denominator and recombining shifted chunks use polynomially many scans in $q$, each with at most polynomial cost in $q$ per input bit. Long division here only needs a short remainder. The same bound covers moving inputs and results on a fixed number of tapes by storing the current arrays together and placing a child's work area after the current frame.

The sum of operand length bounds increases by at most a factor four per recursion level. The depth is at most $1+\log_{q/2}N$ and the leaf work is at most a constant times $q^5m$ per leaf. Consequently multiplication costs $M(N)$.

For Euclidean division of nonnegative $N$-bit $u$ by positive $N$-bit $v$, write $d=v/2^j\in[1/2,1)$ using the bit length $j$ of $v$. Put $a_0=N+8$, $\zeta=2^{-a_0}$, start with $z_0=1$ and iterate
$$
z_{i+1}=\zeta\left\lfloor\zeta^{-1}z_i(2-dz_i)\right\rfloor.
$$
The errors $e_i=1-dz_i$ satisfy $0\le e_{i+1}\le e_i^2+\zeta$ and $e_0\le1/2$. For $i\ge1$, induction gives $e_i\le2^{-2^i}+4\zeta$, using $2^{-2^i}\le1/4$. At $i=\lceil\log_2 a_0\rceil$ the error is at most $5\zeta$. Therefore $\lfloor u z_i/2^j\rfloor$ is the correct quotient or one smaller, since the loss before rounding is at most $2^N5\zeta<1$. One multiplication and comparison finishes the division. These $O(\log(2N))$ operations on $O(N)$-bit integers are still within $M(N)$.

### Binary splitting

For the logarithm, on $[l,r)$ store
$$
S_{l,r}=\sum_{j=l}^{r-1}\frac{25^{l-j}}{2j+1},\qquad
D_{l,r}=25^{r-l}\prod_{j=l}^{r-1}(2j+1)
$$
as numerator $D_{l,r}S_{l,r}$ and denominator $D_{l,r}$, keeping the two denominator factors as well. For a split at $c$ use $S_{l,r}=S_{l,c}+25^{l-c}S_{c,r}$. Each node has bit length $O((r-l)\log(2p))$.

For one $h_d=A_d/2^d$, put $u_i=A_d/(2^d i)$ for $i\ge1$. Store
$$
B_{l,r}=\prod_{i=l+1}^r u_i,\qquad
T_{l,r}=\sum_{j=l}^{r-1}\prod_{i=l+1}^j u_i
$$
with common denominator $2^{d(r-l)}\prod_{i=l+1}^r i$. The empty product is one. Combine adjacent blocks by
$$
B_{l,r}=B_{l,c}B_{c,r},\qquad
T_{l,r}=T_{l,c}+B_{l,c}T_{c,r}.
$$
The required Taylor sum is $T_{0,m_d}$. A node has $O((r-l)(d+\log(2b)))$ bits. Since $m_d=O(b/d)$, each balanced tree has $O(b\log(2b))$ total bits per level and $O(\log(2b))$ levels. There are $O(\log(2b))$ such trees. The final product, including the integer power by repeated squaring, has $O(b\log^2(2b))$ bits. Levelwise scans or depth-first traversal with contiguous child data obey the same bounds up to logarithmic factors. Since the bound $M(N)$ absorbs fixed powers of $\log(2N)$, an endpoint costs $M(p)$.

Summing the doubling trials through $16P$ costs at most $nP\,2^{O(\sqrt{\log P})}$, including trial initialization, the binary input, counters and output. In particular a charge $O(n\log(2n)\log(2P))$ for step counters is absorbed since $n\le P$.

### Finite arithmetic checks

Direct evaluation of these rational recursions with the stated trial rule gives all fourteen floors in §10, lines 3091–3098. For example the last brackets at heights 12 and 13 are
$$
86+\frac{[7203,42840]}{65536},\qquad
1499263005586576+
\frac{[121773556399466490561052688381134601472,\,
121773556399466490584643702000061428250]}{2^{128}}.
$$
These finite checks use exact integer products and divisions and are independent of the general separation estimate.
