# Counterexamples to six sparse-ruler conjectures

Anonymous constructed arbitrarily large complete restricted rulers of span $N$ and mark count $m$ with $125m^2\le374N$. Lluis Eriksson strengthened this to $25m^2\le73N$ and published a complete Lean proof. Both results were public on November 29, 2026. The bundled construction follows Eriksson’s MIT-licensed v1.0.0, commit 52f50fbbce0503d5d1af4abc076ee1d17593d467. The new Lean corollaries connect his bound to five OEIS formulations and the eventual Wichmann conjecture. [Anonymous’s original theorem](https://doi.org/10.5281/zenodo.24646267) · [Eriksson’s theorem and code](https://github.com/lluiseriksson/erdos-170-sparse-rulers/releases/tag/v1.0.0)

For a Wichmann ruler with parameters $r,s$, the number of marks is $m=4r+s+3$ and the span is $W=4r(r+s+2)+3(s+1)$. Expanding gives $m^2+3m-3W=(2r-s)^2+12r+9$. A sufficiently large ruler from Eriksson’s theorem satisfies $3N>m^2+3m$ and therefore beats every Wichmann ruler at that mark count.

| Entry | Exact consequence |
|---|---|
| A308766 | The minimum number of marks falls below the ties-to-even rounded prediction at arbitrarily large spans. [Proof PR](https://github.com/lefttosolve2/open-math-agents/pull/141623) |
| A004137 | The maximum possible span exceeds the Wichmann maximum at arbitrarily large mark counts. [Proof PR](https://github.com/lefttosolve2/open-math-agents/pull/141637) |
| A349978 | There are optimal spans above 58 that no Wichmann ruler having the same number of marks realizes. [Signed proof on the pending statement](https://github.com/lefttosolve2/open-math-agents/pull/128086#issuecomment-7271406104) |
| A326499 | For some segment counts above 12, no Wichmann ruler is optimal. The proof uses minimum cardinality at the counterexample span, preserving the registered definition of perfection. [Signed proof on the pending statement](https://github.com/lefttosolve2/open-math-agents/pull/123775#issuecomment-7271237052) |
| A395909 | Some optimal rulers with more than 13 segments have neither the Wichmann form nor its reflected form. The proof also handles truncation in the registered reflection. [Proof PR](https://github.com/lefttosolve2/open-math-agents/pull/142052) |
| Eventual Wichmann conjecture | For every proposed length threshold there is a larger optimal ruler whose gap list and reversed gap list both differ from every Wichmann list. [Formal Conjectures proof PR](https://github.com/lefttosolve2/open-math-agents/pull/142221) |

[Construction and the first four corollaries](../Research/WichmannRulers.lean) · [Two optimality corollaries](../Research/WichmannOptimality.lean)

The six theorems compile together against the registry’s pinned Lean and Mathlib versions. [Combined build and axiom audit](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46371771124)
