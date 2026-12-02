# Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R1.H1.R2.H2.R3.H1.R2.H2.R1.H2.R2.H1

Proves that `2 ≤ C`, `0 < B`, `0 < s ≤ N`, and `C * (2 + log (N / s)) ^ B ≤ log N` imply:
1. `48 ≤ N`, since `log (N / s) ≥ 0` forces `4 ≤ C * (2 + log (N / s)) ^ B ≤ log N`, so `N ≥ exp 4 > 2.7^4 = 53.1441 > 48`.
2. `log N - C * (2 + log (N / s)) ^ B ≤ log ⌊N / 3⌋`, since `48 ≤ N` yields `N ≤ 4 * ⌊N / 3⌋ ≤ ⌊N / 3⌋ * exp 4`, hence `log N ≤ log ⌊N / 3⌋ + 4`.
