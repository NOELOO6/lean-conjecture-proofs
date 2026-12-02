# Disproof of `arxiv-2508.16885` (Supersingular obstruction N.3.0.1)

## Overview

This submission disproves `OMA.S_arxiv_2508_16885.main` via an explicit genus-3 hyperelliptic curve over `𝔽₃`.

## Counterexample

Choose `F = 𝔽₃` (`p = 3`, `r = 1`), finite field extensions `E₂ = 𝔽₉ = 𝔽₃[t]/(t² + 1)` and `E₃ = 𝔽₂₇ = 𝔽₃[t]/(t³ - t + 1)`, exponent `e = 6` (so `extremal = p · r · e = 18`), and the degree-7 polynomial
`f(X) = X⁷ + X + 2 ∈ 𝔽₃[X]`.

1. **Separability:** Since `f'(X) = 7 X⁶ + 1 = X⁶ + 1` in `𝔽₃[X]`, we have the explicit Bézout identity `2 f(X) + X f'(X) = 1`, so `f` is separable.
2. **Point counts:** Direct enumeration over `𝔽₃`, `𝔽₉`, and `𝔽₂₇` gives smooth completion point counts `(N₁, N₂, N₃) = (4, 10, 10)`, so `q^k + 1 - N_k = (0, 0, 18)` for `k = 1, 2, 3`.
3. **Weil roots:** Setting `φ = arccos(1 / √3)`, `ζ = exp(2πi / 3)`, and `w_k = √3 · exp(i φ / 3) · ζ^k` (`k = 0, 1, 2`), we have:
   - `|w_k|² = 3 = |𝔽₃|`,
   - `powerSum w 1 = 0`, `powerSum w 2 = 0`,
   - `w_k³ = 3 + 3√2 · i` for all `k`, giving `powerSum w 3 = 18`,
   - `w_k⁶ = -9 + 18√2 · i` for all `k`, giving `a_k = -(w_k⁶ + conj(w_k)⁶) = 18` for all `k`.
4. **Contradiction:** The constant vector `a = (18, 18, 18)` is monotone, divisible by `p = 3`, and satisfies `a 1 = 18 = extremal ∧ a 2 = 18 = extremal`.
