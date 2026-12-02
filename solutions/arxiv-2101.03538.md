# Disproof of `arxiv-2101.03538` (Looping bases for the generalized singular Hecke algebra)

## Overview

This submission disproves `OMA.S_arxiv_2101_03538.main` at `q = 1`, `n = 2`, `d = 1`, `prime = false`, showing that the proposed looping candidate family fails to span the degree-1 homogeneous component `component 1 2 1`.

## Counterexample

Define a 2-dimensional complex algebra representation `rep : Hecke 1 2 →ₐ[ℂ] Matrix (Fin 2) (Fin 2) ℂ` on generators by:
- `t, t⁻¹ ↦ T = !![0, 1; 1, 0]` (`T² = I`),
- `g, g⁻¹ ↦ I`,
- `p ↦ P = !![1, 0; 0, 0]`.

All relations in `Relations 1 2` are preserved (in particular, `tMixed` holds because `T · I · T · P = P = P · T · I · T`). Under `rep`:
1. Every degree-1 type-A word maps to `P`, whose second column vanishes.
2. Left multiplication by any `2 × 2` matrix preserves the subspace `colZero` of matrices with zero second column, so every element of `Submodule.span ℂ (candidates 1 2 1 false)` maps into `colZero`.
3. However, `p * t = word 1 [.crossing (.singular 0), .loop false]` lies in `component 1 2 1` and maps to `P * T = !![0, 1; 0, 0]`, whose `(0, 1)` entry is `1 ≠ 0`.
