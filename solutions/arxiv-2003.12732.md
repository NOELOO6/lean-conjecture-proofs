# Disproof of `arxiv-2003.12732` (Continuous-time realizability of uniform quantum walks)

## Overview

This submission disproves `OMA.S_arxiv_2003_12732.main` (`Realizable`) by showing that the 1D bilateral shift on `ℓ²(ℤ, ℂ)` is a uniform quantum walk that admits no uniform continuous-time realization.

## Proof Outline

Take `d = 1`, `H = lp (fun _ : ℤ => ℂ) 2`, the strongly continuous position-dual representation `(q(k) f)_n = exp(i k₀ n) f_n`, and the bilateral shift `(u f)_n = f_{n - 1}`:

1. **Uniformity:** Direct calculation gives `q(k) u q(-k) = exp(i k₀) • u`, which is continuous in operator norm.
2. **Commutativity of shift-invariant operators:** Any bounded linear operators `A, B : H →L[ℂ] H` commuting with `u` commute with all integer shifts `shiftMap m`. Expanding `A(B e₀)` and `B(A e₀)` in the standard basis `e_m = lp.single 2 m 1` yields the convolution sum `∑' m, B(e₀)_m A(e₀)_{r - m} = ∑' m, A(e₀)_m B(e₀)_{r - m}`, proving `A ∘ B = B ∘ A`.
3. **Continuous path of commuting involutions:** Assuming `Realizable` yields a uniform unitary square root `w = v(1/2)` with `w² = u`. Then `w`, `w⁻¹`, and every conjugate `W(t) = q(t) w q(-t)` commute with `u` and therefore pairwise commute. Setting
   `S(t) = exp(-i t / 2) • (W(t) ∘ w⁻¹)`
   produces an operator-norm continuous path `S : ℝ → (H →L[ℂ] H)` of pairwise commuting involutions (`S(t)² = id`, `‖S(t)‖ ≤ 1`).
4. **Locally constant contradiction:** Whenever `‖S(t₁) - S(t₂)‖ < 2`, the idempotent `P = (1/2) • (id - S(t₁) ∘ S(t₂)) = (1/2) • ((S(t₂) - S(t₁)) ∘ S(t₂))` satisfies `‖P‖ < 1` and `‖P‖ ≤ ‖P‖²`, forcing `P = 0` and `S(t₁) = S(t₂)`. Hence `S` is locally constant on the connected space `ℝ`, so `S(2π) = S(0)`. Yet `q(2π) = 1` gives `S(0) = id` while `S(2π) = exp(-iπ) • id = -id`, contradicting `1 ≠ -1` at `(e₀)_0`.
