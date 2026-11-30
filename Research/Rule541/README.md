## Proof of the two left-axis Rule 541 conjectures

The registered decimal and binary readings follow from the same Rule 541 axis identity. The geometric argument and the design of its driven-octant certificate are due to **mw079**, who published them for the companion right-axis sequence. We apply that argument to these left-axis statements, give an independent exact-integer implementation of the finite replay, and check the implication from the finite certificate to each complete registered statement in Lean. [mw079's source](https://github.com/lefttosolve2/open-math-agents/pull/139305)

Let $b_t(j)$ be the bit at $(-j,0)$ after $t$ steps. The update and initial state are invariant under horizontal reflection. The octant argument therefore gives, for $t\ge30$,
$$
b_{t+4}(j)=b_t(j)\quad(0\le j<14),\qquad b_{t+4}(j)=b_t(j-4)\quad(14\le j\le t+4).
$$
For completeness, the finite hypotheses that imply this are exactly the existence of the five checked periodicity masks for the packed state at time 3500, six boundary identities for each $1\le n<3788$, and the corner-bit tests for $0\le t<3648$. The mask periods are 4, 144, 100, 28 and 44. The coverage and neighbour-read checks establish that every update reads values whose periods are compatible. Induction on time extends the window identities indefinitely, and the reflected axis yields the two displayed formulas. The Lean files below check this full implication against the registered cell dynamics.

The verifier packs the sites $0\le x\le y\le1300$ into an integer with stride 1302, starts at the single live cell, and performs each update with integer bit operations. It checks 3,799 sets of six boundary identities, 3,770 corner tests for $30\le t<3800$ (the earlier predicate is true by definition), and every field of the mask certificate on the 293 frames starting at 3500. Its SHA-256 digest of the ten full masks is `786114b4e0f0102fc1945785a6804b781eed7d96dc664998ee8b9b8729a666dd`. Running `python verify.py` reproduces all checks using the standard library. [Pinned verifier source](https://github.com/NOELOO6/lean-conjecture-proofs/blob/b820cc3/Research/Rule541/verify.py)

For $B=2$ or 10 put $A_B(t)=\sum_{j=0}^t b_t(j)B^j$. Splitting at radius 14 gives
$$
A_B(t+4)-B^4A_B(t)=\sum_{j<14} b_t(j)B^j-B^4\sum_{j<10}b_t(j)B^j.
$$
The right-hand side is four-periodic from $t=30$. Subtracting its value four steps earlier gives the claimed recurrence from $t=38$. The four initial recurrence instances at $t=34,35,36,37$ follow from the direct initial-cell calculation included in each checked implication. Thus for every $n\ge34$,
$$
A_B(n)=(1+B^4)A_B(n-4)-B^4 A_B(n-8).
$$
Multiplication by $1-(1+B^4)X^4+B^4X^8$ now leaves a polynomial of degree at most 33. Its initial coefficients agree with all coefficients of the numerator in each registered statement.

The decimal generating-function deduction builds on eskrishnaram-ai's reduction, and the binary deduction uses qu1r0ra's accepted reduction and its merged initial-values proof. Both linked runs verify the integer certificate and kernel-check the full implication from those finite conditions to the registered statement. The all-in-Lean standalone submissions subsequently passed the pinned kernel and its axiom audit. [A282984 verified run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46369945025) · [A282986 verified run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46369972744) · [Decimal reduction](https://github.com/lefttosolve2/open-math-agents/pull/123253) · [Binary reduction](https://github.com/lefttosolve2/open-math-agents/pull/39000) · [Binary initial coefficients](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a282986.R1.H2.lean)

[Upstream decimal proof](https://github.com/lefttosolve2/open-math-agents/pull/18199#issuecomment-7271294669) · [Upstream binary proof](https://github.com/lefttosolve2/open-math-agents/pull/17727#issuecomment-7271295175)

## Standalone kernel proofs

Each file proves the full registered statement with the finite simulation checked in Lean. The pinned kernel accepted both files with the three standard axioms. The successful audits used one Lean worker and sequential declaration elaboration. [A282984 proof PR](https://github.com/lefttosolve2/open-math-agents/pull/143300) · [A282984 kernel audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46373217106) · [A282986 proof PR](https://github.com/lefttosolve2/open-math-agents/pull/143302) · [A282986 kernel audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46373244417)
