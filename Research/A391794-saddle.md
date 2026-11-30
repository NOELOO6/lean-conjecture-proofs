# Both asymptotic conjectures for A391794

For Alejandro Radišić's even alternating partial sums, the two conjectures hold with the explicit constant $C=\log(\pi/32)$. More precisely,
\[
 a_n=\frac{\pi}{32}\,n^{-7/4}e^{\pi\sqrt n}\bigl(1+O(n^{-1/2})\bigr),
 \qquad b_n=\frac18\,n^{-5/4}e^{\pi\sqrt n}\bigl(1+O(n^{-1/2})\bigr).
\]
Here $b_n$ is the cubic partition function A002513. The argument controls the signed part of the cutoff on the coefficient-extraction circle. [A391794](https://oeis.org/A391794) · [A002513](https://oeis.org/A002513)

**Cutoff parity.** Let $B(q)=\prod_{j\ge1}[(1-q^j)(1-q^{2j})]^{-1}$, $P(q)=(1-q)B(q)$, and let $U_k$ be the product in the registered statement. Set $U_{-1}=0$, $G_k=U_k-U_{k-1}$ for $k\ge0$, and $G_k=0$ for $k<0$. Pairing terms in the even partial sums gives
\[
 A(q)=\sum_{k\ {\rm even}}G_k(q)=\tfrac12(P(q)+E(q)),\qquad
 E(q)=\sum_{k\ge0}(-1)^kG_k(q).
\]
These identities hold coefficientwise and absolutely on compact subsets of the unit disc. In fact $G_k$ counts objects with largest cutoff $k$ and has nonnegative coefficients. For $k\ge1$, $G_k=U_k H_k$ where
\[
 H_k=q^{k+1}+q^{2k}-q^{3k+1},\qquad U_{k-1}=U_k(1-H_k).
\]

**The central arc.** Write $q=e^{-t+i\theta}$, $r=e^{-t}$, with $t\downarrow0$. For $|\theta|\le t$, $|1-q|\le2t$. With $\Delta G_k=G_k-G_{k-1}$, absolute convergence gives $4E=\sum_{k\ge0}(-1)^k\Delta^2G_k$. For $k\ge3$ put $d=r^k$. Each monomial in $H_k$ is a geometric progression in $k$ of ratio $q$, $q^2$, or $q^3$. Thus $|H_{k-i}|\ll d$ for $i\in\{0,1,2\}$, the first differences are $O(td)$ and the second differences are $O(t^2d)$ uniformly. Expanding
\[
 \Delta^2G_k/U_k=H_k-2(1-H_k)H_{k-1}
                  +(1-H_k)(1-H_{k-1})H_{k-2}
\]
gives a linear term $\Delta^2 H_k$, a quadratic term $H_k(H_{k-1}-H_{k-2})+H_{k-1}(H_k-H_{k-2})$, and a cubic term. Consequently $|\Delta^2 G_k|\ll U_k(r)(t^2d+td^2+d^3)$.

The omitted factors of the infinite product give
\[
 U_k(r)/P(r)\le \prod_{j\ge k+2}(1-r^j)\le \exp[-r^{k+2}/(1-r)]\le e^{-c r^k/t}.
\]
For each fixed $j>0$, $\sum_{k\ge0}(r^k)^j e^{-c r^k/t}=O(t^{j-1})$. Indeed the summand as a function of continuous $k$ is unimodal, has maximum $O(t^j)$, and its integral is at most $t^{-1}\int_0^1 y^{j-1}e^{-cy/t}\,dy=O(t^{j-1})$. The first three differences cost $O(U_2(r))$, exponentially small relative to $P(r)$. It follows that $|E(q)|\ll t^2P(r)$ uniformly for $|\theta|\le t$.

**The other arcs.** Let $J=\lfloor1/t\rfloor$. For $k<J$, the preceding omitted-factor bound gives $U_k(r)\ll P(r)e^{-c_1/t}$. For $k\ge J$ the factors of $U_k$ at the consecutive indices $2,\ldots,J$ give
\[
 |U_k(q)|/U_k(r)\le\exp\!\left[-c_2\sum_{j=2}^J(1-\cos(j\theta))\right].
\]
For each factor, square its modulus ratio and use $|1-r^je^{ij\theta}|^2=(1-r^j)^2+2r^j(1-\cos j\theta)$, with $r^j\ge e^{-1}$. The cosine sum in the displayed bound is $\gg 1/t$ for $t\le|\theta|\le\pi$. For $t\le|\theta|\le8t$ restrict to $1/(10t)\le j\le1/(8t)$; there $j|\theta|$ stays between $1/10$ and $1$. For larger angles the geometric sum of exponentials has modulus at most $\pi/|\theta|$, leaving at least a fixed positive fraction of $J$ in the sum of $1-\cos$. Also $|H_k|\ll r^k$. Summation yields $|E(q)|\ll t^{-1}P(r)e^{-c_3/t}$ off the central arc. The same consecutive-factor estimate bounds $|P(q)|/P(r)$ and $|B(q)|/B(r)$ there. Cauchy's coefficient formula now implies
\[
 |[q^n]E(q)|\ll e^{nt}P(r)t^3.
\]

**The eta product.** Put $D=\pi^2/4$, $w=t-i\theta$. Dedekind's eta transformation, applied at $w$ and $2w$, gives uniformly for $|\theta|\le t$
\[
 B(e^{-w})=\frac{w}{\pi\sqrt2}e^{D/w}(1+O(t)),\qquad
 P(e^{-w})=\frac{w^2}{\pi\sqrt2}e^{D/w}(1+O(t)).
\]
The product correction is exponentially small since $\Re(1/w)\ge1/(2t)$; the elementary factor for $B$ is $e^{-w/8}$. [Dedekind eta transformation](https://dlmf.nist.gov/23.18)

Choose $t=\sqrt{D/n}$. For $j=1,2$ the saddle integral of $w^j e^{D/w+nw}$ divided by $2\pi$ is
\[
 \frac{t^{j+3/2}e^{2D/t}}{2\sqrt{\pi D}}\,(1+O(t)).
\]
For detail put $\theta=t^{3/2}v$. The real part of the exponent minus $2D/t$ is exactly $-Dv^2/(1+tv^2)$, so the range $|v|>t^{-1/12}$ inside the central arc is exponentially small. On the remaining range,
\[
 (w/t)^j e^{D/w+nw-2D/t}
 = e^{-Dv^2}\left[1-i\sqrt t(jv+Dv^3)+O\!\left(t(1+|v|^8)\right)\right].
\]
The odd term integrates to zero on the symmetric interval and the error integrates to $O(t)$. A uniform relative $O(t)$ in the eta formula costs the same order by the displayed Gaussian bound.

Thus $b_n=\tfrac18 n^{-5/4}e^{\pi\sqrt n}(1+O(n^{-1/2}))$ and $[q^n]P=\tfrac{\pi}{16}n^{-7/4}e^{\pi\sqrt n}(1+O(n^{-1/2}))$. The coefficient bound on $E$ is $O(t^{3/2})$ relative to this main term, because $[q^n]P$ has order $e^{nt}P(r)t^{3/2}$. From $A=(P+E)/2$ we obtain the claimed asymptotics, eventual positivity, the logarithmic error term, and $a_n\sim(\pi/4)b_n/\sqrt n$.
