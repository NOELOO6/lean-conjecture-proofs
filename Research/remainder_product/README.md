# The last term of OEIS A180493 is 53

For a prime $p$, put $R(p)=\prod_{k=2}^{p-1}(p\bmod k)$. With primes numbered from $p_1=2$, the indices for which $R(p_n)$ divides $p_n!$ are exactly

$$
1,\ldots,19,\quad 21,\ldots,27,\quad29,30,35,38,39,40,53.
$$

This proves the completeness conjecture of Robert G. Wilson v for Carl R. White’s sequence A180493. Wilson reported a computation through index 10,000. The earlier LeftToSolve reduction by goldjoshua81-dev split the claim at index 1,000. The proof below treats the infinite tail using primes in a fixed residue class. [OEIS A180493](https://oeis.org/A180493) · [Earlier reduction](https://github.com/lefttosolve2/open-math-agents/pull/137699)

## Eight remainders with a common prime divisor

Suppose $q>8$ is prime, $7q<p<8q$, and $q\equiv p\pmod {60}$. For $1\le j\le6$, the integer $k_j=(p-q)/j$ exceeds $q$, so $p\bmod k_j=q$. These six divisors are distinct. At $k=p-2q$ and $k=p-3q$ the remainders are $2q$ and $3q$. Both indices lie strictly between $k_2$ and $k_1$. Thus eight distinct factors of $R(p)$ are divisible by $q$. On the other hand $q^2>8q>p$, so Legendre’s formula gives $v_q(p!)=\lfloor p/q\rfloor=7$. Consequently $R(p)\nmid p!$. The Lean file proves this implication for every natural $p$ satisfying the displayed hypotheses. [Lean proof](Obstruction.lean)

## All primes at least 64 billion

Let $p\ge64\,000\,000\,000$ be prime, set $x=p/7$, $y=p/8$, and let $a$ be the residue of $p$ modulo 60. It is coprime to 60. Write $\theta(t;60,a)$ for the sum of $\log q$ over primes $q\le t$ in that class. Bennett, Martin, O’Bryant and Rechnitzer give $|\theta(t;60,a)-t/16|<t/(160\log t)$ for $t\ge8\cdot10^9$, since $\varphi(60)=16$. Both endpoints meet the threshold, and $\log y>2$. Therefore

$$
\theta(x;60,a)-\theta(y;60,a)>
\frac{x-y}{16}-\frac{x+y}{320}
=\frac{p}{3584}>0.
$$

There is a prime $q$ with $y<q\le x$ and $q\equiv p\pmod{60}$. The upper endpoint $p/7$ is nonintegral. This gives $7q<p<8q$ and the obstruction applies. [Bennett et al., Theorem 1.2 and the uniform bound in the abstract](https://arxiv.org/abs/1802.00085)

## Finite verification

Run `python3 verify.py` from this directory. The script uses trial division through the integer square root for primality and exact integer arithmetic for factorial divisibility. It takes these steps.

1. For the 53 primes below 251, compute $p!\bmod R(p)$ directly. The indices with zero remainder give exactly the list above.
2. In each of the 16 reduced residue classes modulo 60, start at its least member $p\ge251$. Find a prime $q\equiv p\pmod{60}$ with $7q<p<8q$, if possible. The same $q$ certifies every member of that residue class from $p$ up to $8q-1$. Resume at the first unexamined member.
3. When no such witness is available, check the current integer directly if it is prime, then advance by 60. Stop each class at the analytic threshold. Composite integers outside these classes require no check, since every prime at least 251 is coprime to 60.

The computation used 2,129 covering intervals. It left 1,070 individual candidates, including 492 primes with largest 23,873. Direct division excluded all 492. These checks and the analytic bound cover every prime. [Reproducible verification](verify.py)

Lean independently verifies the same classification for **every prime below 64 billion**. For a prime $q\ge35$ congruent to $p$ modulo 60 with $6q<p<35q$, set $t=\lfloor p/q\rfloor$. For each pair $(j,m)$ satisfying $j\mid60$, $m\equiv1\pmod j$, and $(j+1)m\le t$, the index $(p-mq)/j$ contributes the remainder $mq$. The remainder determines $m$, and then the index determines $j$. For each $6\le t\le34$ there are more than $t$ such pairs, while $v_q(p!)=t$. Lean checks the small primes directly and uses 178 overlapping intervals with certified prime endpoints for the rest. The theorem `finite_root` gives the equivalence with the exact one-based index list. [Lean certificate](Finite.lean) · [Hosted verification and axiom report](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46528293685)

An elementary proof of the same infinite tail uses a finite certificate for primes in intervals modulo 60. [Proof and explicit constants](elementary.md) · [Certificate checker](verify_elementary.py)

The upstream checker accepted the complete registered equivalence, including the elementary infinite-range argument, with `propext`, `Classical.choice`, and `Quot.sound`. The finite-step submission by ehsanmok followed the earlier reduction. [Canonical Lean proof](oeis-a180493.lean) · [Verifier receipt](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46545497594) · [Earlier finite step](https://github.com/lefttosolve2/open-math-agents/pull/144756)

The full signed A180493 proof is filed in the registry. [Proof PR #164462](https://github.com/lefttosolve2/open-math-agents/pull/164462)
