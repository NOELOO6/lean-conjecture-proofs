# Disproof of `arxiv-2007.01660` (Trivial-bundle embedding for Yang-Mills extensions)

## Overview

This submission disproves `OMA.S_arxiv_2007_01660.main` by showing that the `IsSum` relation on `Extension` (which intersects `correctionDomain` sets) cannot be compatible with an `AddCommGroup` structure on `Extension S g d.val` whenever `d.val` has at least two elements.

## Counterexample

Instantiate the statement with `P = H = G = Ghat = V = Unit`, `A = C = F = B = ℝ`, trivial `MulAction Unit ℝ`, `includeGauge = MonoidHom.id Unit`, `vertical _ _ v = v`, and zero `curvature`, `pairing`, `integrate` (so `ymtAction = 0`).

On the full domain `d = full`, define two extensions `x0` and `x1` with identically zero `extendedAction`, `correction`, and `delta`, and distinct singleton correction domains `{⟨0, trivial⟩}` and `{⟨1, trivial⟩}`. Both satisfy `IsSum x0 x0 x0` and `IsSum x1 x1 x1`. Compatibility with the assumed `AddCommGroup` structure gives `x0 + x0 = x0` and `x1 + x1 = x1`, whence `x0 = 0 = x1` by cancellation, contradicting `{⟨0, trivial⟩} ≠ {⟨1, trivial⟩}`.
