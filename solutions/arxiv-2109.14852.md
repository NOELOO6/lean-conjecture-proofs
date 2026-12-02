# Disproof of `arxiv-2109.14852` (Zhang, Conjecture 1.5)

## Overview

This submission disproves `OMA.S_arxiv_2109_14852.main` by showing that for `c = 2`, `d = 5`, `e = 3`, `a = 1`, `m = 2`, and every prime `p = 10k + 3 > max B 20` (of which there are infinitely many by Dirichlet's theorem), the Hasse-type determinant sum `hasse p 5 3 (p * 1 / 2) 2` vanishes identically in `ZMod p`.

## Proof Outline

For `p = 10k + 3` (`k ≥ 1`) and `t = p / 2 = 5k + 1`, with `Nat.gcdA 3 5 % 5 = 2`:

| `(i, j)` | `y p 5 3 t i j` | `x p 5 3 t i j` |
|---|---|---|
| `(0, 0)` | `2` | `k - 1` |
| `(0, 1)` | `0` | `k` |
| `(1, 0)` | `3` | `3k - 1` |
| `(1, 1)` | `1` | `3k` |

Both permutations `1` and `Equiv.swap 0 1` of `Fin 2` achieve the same minimum cost `2 + 1 = 0 + 3 = 3` and satisfy `0 ≤ x` for all `k ≥ 1`, so both are admissible. Their denominator products are identically equal in `ℕ`:
`(k - 1)! · 2! · (3k)! · 1! = 6k · (k - 1)! · (3k - 1)! = k! · 0! · (3k - 1)! · 3!`.
Because `sign 1 = +1` and `sign (Equiv.swap 0 1) = -1`, the two terms cancel identically in `ZMod p`, giving `hasse p 5 3 (p * 1 / 2) 2 = 0`.
