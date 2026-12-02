# Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H2

Proves that for `6 ≤ N` and `A ⊆ Finset.range N`:
1. Every modulo-3 progression `r + i * 3` (`r < 3`, `i < N / 3`) stays strictly below `N`.
2. Partitioning `A` into elements below `3 * (N / 3)` (covered by the three residue classes `r + i * 3`) and the remainder interval `Ico (3 * (N / 3)) N` of size `N % 3 ≤ 2` gives `A.card ≤ ∑_{r < 3} |{i < N / 3 | r + 3i ∈ A}| + 2`.
