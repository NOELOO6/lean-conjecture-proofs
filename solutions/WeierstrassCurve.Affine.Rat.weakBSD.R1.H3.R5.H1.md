# Proof of `WeierstrassCurve.Affine.Rat.weakBSD.R1.H3.R5.H1`

Proves absolute convergence (`LSeriesSummable`) of the Hasse–Weil L-series `∑ E.LFunction n / n^s` at `s = 2` for every rational elliptic curve `E : WeierstrassCurve.Affine ℚ`.

Adapted under the Apache License 2.0 from `proofs/WeierstrassCurve.Affine.Rat.weakBSD.R1.H3.R1.H1.lean` (commit `f9feccc94c0a9272c6584addb26dfa78d2ec6f0f`, credited to `@yhay81` and `@alex036`), which establishes Stepanov's polynomial-method weak Hasse bound `|p + 1 - #E(𝔽_p)| ≤ 35 √p` for primes `p ≥ 900` and Euler-product absolute convergence on `Re s > 3/2`, specialized here to `s = 2`.
