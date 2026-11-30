# Prime inputs in MathOverflow 461219

The original conjecture asks whether $\varphi(2n^2)\mid\sigma(4n^2-1)$ forces $2n-1$ to be prime. Here $\sigma$ is the sum of positive divisors. We prove the implication whenever $n$ is prime.

Write $n=p$. For $p=2,3$ the lower neighbour $2p-1$ is prime. For $p\ge5$, $p$ divides $\varphi(2p^2)=p(p-1)$, so it divides $\sigma(4p^2-1)$. The two odd neighbours $2p-1$ and $2p+1$ are coprime. Multiplicativity of $\sigma$ and primeness of $p$ give one neighbour $N$ and a maximal prime-power factor $m=q^e$ of $N$ such that $p\mid S=\sigma(q^e)$. Write $N=mc$, where $q\nmid c$. Since $N$ is odd, $q\ge3$ and $c$ is odd.

Set $t=1+q+\cdots+q^{e-1}\ge1$. Then $S=t+m=1+qt$, whence
$$3m=2S+1+(q-3)t.$$
If $c>1$, then $c\ge3$, giving $2p+1\ge N\ge3m\ge2S+1\ge2p+1$. Equality throughout forces $c=q=3$, contradicting $q\nmid c$. Hence $m=N$.

For $m=2p-1$, the positive multiple $S$ of $p$ satisfies $2p\le S<3p$. Thus $S=2p$, $t=S-m=1$, and $q=S-1=2p-1$ is prime. For $m=2p+1$, the same identity gives $2p<S<4p$, so $S=3p$ and $t=p-1$. Substitution now gives $(q-3)(p-1)=2$, impossible for $p\ge5$. This proves the claim.

The original conjecture remains open for composite inputs. The checked reduction separates proper prime powers from integers with at least two distinct prime factors. The earlier reduction by cgaray separates inputs by parity. [Formal reduction](https://github.com/lefttosolve2/open-math-agents/pull/142011) · [Pinned verification](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46369583260)
