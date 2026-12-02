import OMAReductions.R_Erdos142_erdos_142_variants_lower_R41_H1_R2_H1_R1

/-!
# Proof of `Erdos142.erdos_142.variants.lower.R41.H1.R2.H1.R1.H2`: Iterated-logarithm polynomial bound

We prove `OMA.R_Erdos142_erdos_142_variants_lower_R41_H1_R2_H1_R1.H2`: for every `C > 0` and
`k : ℕ`, eventually in `N : ℕ`, every `q : ℕ` with `(q : ℝ) ≤ (Real.log N) ^ 4` satisfies
`C * (2 + Real.log q) ^ k ≤ Real.log N`.

## Proof outline
1. For every `y ≥ 0` and `k : ℕ`, applying `Real.add_one_le_exp` to `y / (k + 1)` and raising
   both sides to the `(k + 1)`-th power gives `y ^ (k + 1) ≤ (k + 1) ^ (k + 1) * Real.exp y`.
2. Set `Y₀ = max 1 (C * 6 ^ k * (k + 1) ^ (k + 1))` and `N₀ = ⌈Real.exp (Real.exp Y₀)⌉₊ + 1`.
3. For every `N ≥ N₀`, monotonicity of `Real.log` gives `x := Real.log N ≥ Real.exp Y₀ > 1` and
   `y := Real.log x ≥ Y₀ ≥ 1`.
4. For any `q : ℕ` with `(q : ℝ) ≤ x ^ 4`, we have `0 ≤ Real.log q ≤ 4 * y`, hence
   `0 ≤ 2 + Real.log q ≤ 6 * y`, and therefore
   `C * (2 + Real.log q) ^ k ≤ C * 6 ^ k * y ^ k ≤ y ^ (k + 1) / (k + 1) ^ (k + 1) ≤ Real.exp y = x`.
-/

namespace Erdos142IteratedLogBound

open Filter Real

/-- Elementary exponential-over-polynomial bound `y ^ (k + 1) ≤ (k + 1) ^ (k + 1) * exp y`
for `y ≥ 0`, proved directly from `1 + t ≤ exp t`. -/
lemma pow_succ_le_const_mul_exp (k : ℕ) {y : ℝ} (hy : 0 ≤ y) :
    y ^ (k + 1) ≤ ((k + 1 : ℕ) : ℝ) ^ (k + 1) * Real.exp y := by
  have hkpos : (0 : ℝ) < ((k + 1 : ℕ) : ℝ) := Nat.cast_pos.mpr (Nat.succ_pos k)
  have ht_nn : 0 ≤ y / ((k + 1 : ℕ) : ℝ) := div_nonneg hy hkpos.le
  have hstep : y / ((k + 1 : ℕ) : ℝ) ≤ Real.exp (y / ((k + 1 : ℕ) : ℝ)) := by
    linarith [Real.add_one_le_exp (y / ((k + 1 : ℕ) : ℝ))]
  have hpow : (y / ((k + 1 : ℕ) : ℝ)) ^ (k + 1) ≤
      (Real.exp (y / ((k + 1 : ℕ) : ℝ))) ^ (k + 1) :=
    pow_le_pow_left₀ ht_nn hstep (k + 1)
  have hexp : (Real.exp (y / ((k + 1 : ℕ) : ℝ))) ^ (k + 1) = Real.exp y := by
    rw [← Real.exp_nat_mul, mul_div_cancel₀ _ hkpos.ne']
  rw [div_pow, hexp] at hpow
  have hdenom_pos : (0 : ℝ) < ((k + 1 : ℕ) : ℝ) ^ (k + 1) := pow_pos hkpos (k + 1)
  have hmul := mul_le_mul_of_nonneg_left hpow hdenom_pos.le
  rwa [mul_div_cancel₀ _ hdenom_pos.ne'] at hmul

/-- Main proof of `OMA.R_Erdos142_erdos_142_variants_lower_R41_H1_R2_H1_R1.H2`. -/
theorem main_proof : OMA.R_Erdos142_erdos_142_variants_lower_R41_H1_R2_H1_R1.H2 := by
  intro C hC k
  let K : ℝ := ((k + 1 : ℕ) : ℝ) ^ (k + 1)
  have hK_pos : 0 < K := pow_pos (Nat.cast_pos.mpr (Nat.succ_pos k)) (k + 1)
  let Y₀ : ℝ := max 1 (C * (6 : ℝ) ^ k * K)
  have hY₀_ge1 : 1 ≤ Y₀ := le_max_left _ _
  have hY₀_geC : C * (6 : ℝ) ^ k * K ≤ Y₀ := le_max_right _ _
  let N₀ : ℕ := ⌈Real.exp (Real.exp Y₀)⌉₊ + 1
  rw [Filter.eventually_atTop]
  refine ⟨N₀, fun N hN q hq => ?_⟩
  have hN_ge_exp : Real.exp (Real.exp Y₀) ≤ (N : ℝ) := by
    calc
      Real.exp (Real.exp Y₀) ≤ (⌈Real.exp (Real.exp Y₀)⌉₊ : ℝ) := Nat.le_ceil _
      _ ≤ (N : ℝ) := by exact_mod_cast (show ⌈Real.exp (Real.exp Y₀)⌉₊ ≤ N by omega)
  have hexp_pos : 0 < Real.exp (Real.exp Y₀) := Real.exp_pos _
  set x : ℝ := Real.log (N : ℝ)
  have hx_ge_exp : Real.exp Y₀ ≤ x := by
    have h := Real.log_le_log hexp_pos hN_ge_exp
    rwa [Real.log_exp] at h
  have hexpY₀_pos : 0 < Real.exp Y₀ := Real.exp_pos _
  have hx_pos : 0 < x := lt_of_lt_of_le hexpY₀_pos hx_ge_exp
  have hx_ge1 : 1 ≤ x := by
    have h1 : (1 : ℝ) ≤ Real.exp Y₀ := by
      have := Real.add_one_le_exp Y₀
      linarith
    exact h1.trans hx_ge_exp
  set y : ℝ := Real.log x
  have hy_ge_Y₀ : Y₀ ≤ y := by
    have h := Real.log_le_log hexpY₀_pos hx_ge_exp
    rwa [Real.log_exp] at h
  have hy_ge1 : 1 ≤ y := hY₀_ge1.trans hy_ge_Y₀
  have hy_nn : 0 ≤ y := by linarith
  have hlogq_nn : 0 ≤ Real.log (q : ℝ) := by
    rcases eq_or_ne q 0 with rfl | hq0
    · simp
    · exact Real.log_nonneg (by exact_mod_cast (Nat.one_le_iff_ne_zero.mpr hq0))
  have hlogq_le : Real.log (q : ℝ) ≤ 4 * y := by
    rcases eq_or_ne q 0 with rfl | hq0
    · simp only [Nat.cast_zero, Real.log_zero]
      linarith
    · have hq_pos : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hq0)
      have h1 := Real.log_le_log hq_pos hq
      rwa [Real.log_pow, Nat.cast_ofNat] at h1
  have hbase_le : 2 + Real.log (q : ℝ) ≤ 6 * y := by linarith
  have hbase_nn : 0 ≤ 2 + Real.log (q : ℝ) := by linarith
  have hpow_le : (2 + Real.log (q : ℝ)) ^ k ≤ (6 : ℝ) ^ k * y ^ k := by
    calc
      (2 + Real.log (q : ℝ)) ^ k ≤ (6 * y) ^ k := pow_le_pow_left₀ hbase_nn hbase_le k
      _ = (6 : ℝ) ^ k * y ^ k := mul_pow 6 y k
  have hyk_nn : 0 ≤ y ^ k := pow_nonneg hy_nn k
  have hcoeff : C * (6 : ℝ) ^ k * K ≤ y := hY₀_geC.trans hy_ge_Y₀
  have hexp_y : Real.exp y = x := Real.exp_log hx_pos
  have hmain_K : K * (C * (2 + Real.log (q : ℝ)) ^ k) ≤ K * x := by
    calc
      K * (C * (2 + Real.log (q : ℝ)) ^ k)
          ≤ K * (C * ((6 : ℝ) ^ k * y ^ k)) :=
            mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hpow_le hC.le) hK_pos.le
      _ = (C * (6 : ℝ) ^ k * K) * y ^ k := by ring
      _ ≤ y * y ^ k := mul_le_mul_of_nonneg_right hcoeff hyk_nn
      _ = y ^ (k + 1) := by rw [pow_succ']
      _ ≤ K * Real.exp y := pow_succ_le_const_mul_exp k hy_nn
      _ = K * x := by rw [hexp_y]
  exact le_of_mul_le_mul_left hmain_K hK_pos

end Erdos142IteratedLogBound

theorem OMA.solution : OMA.R_Erdos142_erdos_142_variants_lower_R41_H1_R2_H1_R1.H2 :=
  Erdos142IteratedLogBound.main_proof
