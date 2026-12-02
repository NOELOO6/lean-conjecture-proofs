# Disproof of `arxiv-2605.29186` (Uniqueness for regularized ADSC discretization)

## Overview

This submission disproves the fixed-mesh uniqueness statement `OMA.S_arxiv_2605_29186.main` via an explicit counterexample on the `m = 3` mesh (`2 × 2` interior grid).

## Counterexample

Choose mesh parameter `m = 3` (`h = 1/3`), physical/scheme parameters
- `diffusion = 1`, `betaX = 12`, `betaY = 0`, `delta = 1`, `gammaMin = 1`, `gammaMax = 1`, `kappa = 4`
(yielding Péclet number `Pe = 2`, `baseline = 1`, `reinforcement = 2`),

and the monotone 1000-Lipschitz activation function
- `s(t) = max(0, min(1, 1000 · (t - 998/1000)))`, satisfying `s(0) = 0` and `s([0, ∞)) ⊆ [0, 1]`.

Consider the two distinct interior grids (constant in the `j`-direction):
- `u0 = [[44, 44], [3, 3]]`
- `v0 = [[25, 25], [0, 0]]`

Direct evaluation gives:
1. For `u0`: `score(0, j) = 4675968 / 4687633 < 998 / 1000` and `score(1, j) = 0`, so `activation(u0) = 0` at every grid point, and `applied p0 s0 u0 = [[4275, 4275], [-2475, -2475]]`.
2. For `v0`: `score(0, j) = 1620000 / 1620001 > 999 / 1000` and `score(1, j) = 0`, so `activation(v0)` equals `1` at `(0, 0), (0, 1)` and `0` elsewhere, and `applied p0 s0 v0 = [[4275, 4275], [-2475, -2475]]`.

Thus `applied p0 s0 u0 = applied p0 s0 v0` while `u0 0 0 = 44 ≠ 25 = v0 0 0`, refuting fixed-mesh uniqueness.
