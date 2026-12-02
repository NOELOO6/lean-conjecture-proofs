# Disproof of `arxiv-2405.19881` (Hyperuniformity of perturbed lattices)

## Overview

This submission disproves `OMA.S_arxiv_2405_19881.main` (`Hyperuniformity`) in dimension `d = 1` via an explicit countable-state block-collapse stationary displacement field.

## Counterexample

Take `d = 1`, `A = (WithLp.linearEquiv 2 ℝ (Fin 1 → ℝ)).symm`, `L k = 4 · 4^k`, and `Omega = Σ k : ℕ, Fin (L k)` with the discrete measurable space and probability measure `mu` giving each state `⟨k, s⟩` mass `2^{-(k+1)} / L k`.

Define the displacement field `pField z ⟨k, s⟩ = -((z 0 + s) mod L k)`:

1. **Stationarity:** Translating `z ↦ z + a` acts by the weight-preserving bijection `⟨k, s⟩ ↦ ⟨k, (s + a 0) mod L k⟩` on `Omega`, so `Measure.map (fun ω z => pField (z + a) ω) mu = Measure.map (fun ω z => pField z ω) mu`.
2. **Almost sure finiteness:** In state `⟨k, s⟩`, each lattice point moves by at most `L k`, so `count A1 pField r ω < ∞` for all `ω` with `ω.2 ∈ cube 1`.
3. **Failure of hyperuniformity:** At `r_k = 4^k` (`k ≥ 2`), within layer `k`, `count = 4 r_k` whenever `1 ≤ s < r_k` (measure `≥ 2^{-(k+1)} / 8`) and `count = 0` whenever `r_k + 2 ≤ s < 3 r_k` (measure `≥ 2^{-(k+1)} / 8`). For any mean `m`, at least one of `|4 r_k - m|` or `|0 - m|` is at least `2 r_k`, giving
   `evariance / r_k ≥ (2 r_k)² · (2^{-(k+1)} / 8) / r_k = 2^k / 4 ≥ 1`
   for all `k ≥ 2`, refuting convergence to `0`.
