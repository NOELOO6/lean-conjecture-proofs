import ProgressionAnalysis

open Finset Real
namespace ProgressionEstimate
noncomputable section

/-- Number of terms in the class represented by s in 1,...,3 at most N. -/
def count (N s : ℕ) : ℕ := (N + 3 - s) / 3

theorem count_endpoint {N s : ℕ} (hs : 1 ≤ s) (hu : s ≤ 3) :
    N < s + 3 * count N s ∧ s + 3 * count N s ≤ N + 3 := by
  dsimp [count]
  omega

theorem log_le_two_sqrt {y : ℝ} (hy : 0 ≤ y) : Real.log y ≤ 2 * √y := by
  have hh := Real.log_sqrt hy
  by_cases hz : y = 0
  · simp [hz]
  have h := Real.log_le_sub_one_of_pos (Real.sqrt_pos.2 (lt_of_le_of_ne hy (Ne.symm hz)))
  linarith

/-- A logarithmic error, uniform over the scales used in the certificate. -/
theorem progression_error {X t : ℝ} {N s : ℕ} (hX : 65536 ≤ X)
    (ht : 1 ≤ t) (htX : t ≤ X) (hN₁ : (N:ℝ) ≤ t) (hN₂ : t < (N:ℝ)+1)
    (hs : 1 ≤ s) (hu : s ≤ 3) :
    |logAP 3 s (count N s) - H t / 3| ≤ (18/256:ℝ) * √X := by
  let k := count N s
  let E : ℝ := s + 3*(k:ℝ)
  have he := count_endpoint (N:=N) hs hu
  have het : t ≤ E := by
    have hh : (N:ℝ)+1 ≤ E := by
      dsimp [E, k]; exact_mod_cast (Nat.succ_le_of_lt he.1)
    linarith
  have he' : E ≤ (N:ℝ) + 3 := by dsimp [E, k]; exact_mod_cast he.2
  have heX : E ≤ 2*X := by linarith
  have hX0 : 0 ≤ X := by linarith
  have hE0 : 0 < E := by linarith
  have hspos : (0:ℝ) < s := by exact_mod_cast (show 0<s by omega)
  have hsQ : (s:ℝ) ≤ 3 := by exact_mod_cast hu
  have hs1 : (1:ℝ) ≤ s := by exact_mod_cast hs
  have hslog := Real.log_nonneg hs1
  have hel := Real.log_nonneg (ht.trans het)
  have hrX : 256 ≤ √X := (Real.le_sqrt (by norm_num) hX0).2 (by linarith)
  have hsr : H s ≤ 3 * 4 := by
    have hh := Real.log_le_sub_one_of_pos hspos
    dsimp [H]; nlinarith [mul_le_mul_of_nonneg_left hh hspos.le,
      mul_nonneg (sub_nonneg.mpr hsQ) (sub_nonneg.mpr hsQ),mul_nonneg hspos.le (sub_nonneg.mpr hsQ)]
  have hsrl : -(3:ℝ) ≤ H s := by dsimp [H]; nlinarith [mul_nonneg hspos.le hslog]
  have hi := H_increment (show 0<t by linarith) het
  have hb := logAP_bracket 3 s k (by decide) (by omega)
  change H E - H s - 3 * (Real.log E - Real.log s) ≤ 3 * logAP 3 s k ∧
    3 * logAP 3 s k ≤ H E - H s at hb
  have hdiff : H E - H t ≤ 3 * Real.log E := by
    apply hi.2.trans; apply mul_le_mul_of_nonneg_right _ hel; linarith
  have hinc : 0 ≤ H E - H t := (mul_nonneg (sub_nonneg.mpr het) (Real.log_nonneg ht)).trans hi.1
  have hlE := Real.log_le_log hE0 heX
  have h2 : Real.log 2 ≤ 7/10 := by
    have hn : (2:ℝ) ≤ (1007/1000:ℝ)^100 := by norm_num
    have hh := Real.log_le_log (by norm_num : (0:ℝ)<2) hn
    rw [Real.log_pow] at hh
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<1007/1000)]
  have hlog : Real.log (2*X) = 17*Real.log 2 + Real.log (X/65536) := by
    rw [show 2*X=(2:ℝ)^17*(X/65536) by ring,Real.log_mul (by positivity) (by positivity),Real.log_pow]; norm_num
  have htail := log_le_two_sqrt (show 0≤X/65536 by positivity)
  rw [Real.sqrt_div hX0,show Real.sqrt 65536 = 256 from (Real.sqrt_eq_iff_eq_sq (by norm_num) (by norm_num)).2 (by norm_num)] at htail
  change |logAP 3 s k - H t / 3| ≤ _
  rw [abs_le]; constructor <;> linarith only [hlE,h2,hlog,htail,hrX,hsr,hsrl,hslog,hdiff,hinc,hb.1,hb.2]
end
end ProgressionEstimate
