# Disproof of `arxiv-2307.02560` (Saturation Gap Conjecture)

## Overview

This submission disproves the formalized universal statement `OMA.S_arxiv_2307_02560.main` by exhibiting an explicit parameter tuple `(K, n, d, r) = (ℂ, 1, 2, 1)` that satisfies all hypotheses of the theorem while having an empty predicted-gap set `{e | predicted 1 2 1 e}`.

## Counterexample

Take `K = ℂ` (an algebraically closed field of characteristic zero) and `(n, d, r) = (1, 2, 1)`:

1. **Hypotheses hold:** `0 < 1`, `0 < 2`, `0 < 1`, and
   `hilbertRing 1 2 - 1 = Nat.choose (1 + 2) 1 - 1 = 3 - 1 = 2 > 1 = r`.
2. **Predicted set is empty:** In `predicted 1 2 1 e`, the summation runs over `Finset.range (1 - 3) = Finset.range 0 = ∅` (truncated natural subtraction), so the right-hand side is `0`. Meanwhile, for every `e > 0`,
   `hilbertRing 1 (2 + e) = Nat.choose (1 + (2 + e)) 1 = 3 + e`,
   so the required inequality becomes `(3 + e : ℤ) - 1 ≤ 0`, i.e., `2 + e ≤ 0`, which is impossible.
3. **Contradiction:** Since `{e | predicted 1 2 1 e}` is empty, no `gamma : ℕ` can satisfy `IsLeast {e | predicted 1 2 1 e} gamma`.
