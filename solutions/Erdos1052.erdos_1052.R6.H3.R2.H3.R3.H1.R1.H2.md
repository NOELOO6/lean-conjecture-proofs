# Erdos1052.erdos_1052.R6.H3.R2.H3.R3.H1.R1.H2

Proves that in the `5 ∤ n`, `4 ∣ v₂(n)`, `v₂(n) ≥ 50`, `p^{e_p} ≡ 1 (mod 3)` branch of the unitary-perfect number equation `∏ (1 + p^{e_p}) = 2n` with a repeated prime `q ≥ 17` (`q² ∣ n`), the set `S` of odd repeated prime factors satisfies `11/9 < E`, `7 ∈ S → 27/20 < E`, and `3 ≤ S.card`, where `E = ∏_{p ∈ S} p / (p - 1)`.

## Proof Outline
1. Take logarithms of `∏_{p ∣ n} (1 + 1 / p^{e_p}) = 2` and use `log(1 + x) ≤ x` to obtain `log 2 ≤ 1 / 2^{v₂(n)} + ∑_{p ∈ S} 1 / p^{e_p} + ∑_{p ∈ T} 1 / p`, where `T` is the set of odd primes with `e_p = 1`.
2. Prove by finite induction on `S` that the reciprocal sum over any finite set of `S`-smooth integers `> 1` is at most `E - 1`.
3. For each `p ∈ T`, factor `p + 1 = 2^{b_p} s_p t_p` into its `2`-part, `S`-part, and `T`-part. Because `v_r(2n) = 1` for every `r ∈ T`, each `r ∈ T` divides `p + 1` for at most one `p ∈ T`, giving an injective map `f(p) = (t_p).minFac` on `{p ∈ T | 1 < t_p}` with `2 f(p) ≤ p + 1`.
4. Bound the `t_p = 1` sum via geometric series on odd/even `b_p` and the finite Euler product bound, and bound the `t_p > 1` sum via `f` (handling `7` and `13` explicitly so `p = 25` is excluded). In all four subcases (`7 ∈ S`, `7 ∉ S ∪ T`, `7 ∈ T ∧ 13 ∉ T`, `7 ∈ T ∧ 13 ∈ T`), the total is strictly `< 0.693 < log 2` (`Real.log_two_gt_d9`), contradiction.
5. Finally, `q ∈ S` (`q ≥ 17`) forces `3 ≤ S.card` since `17/16 < 11/9`, `(17/16)(11/10) < 11/9`, and `(17/16)(7/6) < 27/20`.
