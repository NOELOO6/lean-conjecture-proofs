import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Tactic

/-! # An exponential counting inequality excludes a common growth rate -/
namespace Conjectures.Polyplet
open Filter
open scoped Topology

noncomputable def rate (f : ℕ → ℕ) (n : ℕ) : ℝ := (f n : ℝ) ^ (n⁻¹ : ℝ)

private theorem multi_atTop (c : ℕ) (hc : 0 < c) :
    Tendsto (fun k : ℕ => c*k) atTop atTop := by
  apply tendsto_atTop.2
  intro a
  filter_upwards [eventually_ge_atTop a] with k hk
  exact hk.trans (by simpa using Nat.mul_le_mul_right k hc)

private theorem sampled {f : ℕ → ℕ} {L : ℝ} (hf : Tendsto (rate f) atTop (𝓝 L))
    (c : ℕ) (hc : 0 < c) :
    Tendsto (fun k : ℕ => (f (c*k) : ℝ) ^ (k⁻¹ : ℝ)) atTop (𝓝 (L^c)) := by
  apply ((hf.comp (multi_atTop c hc)).pow c).congr'
  filter_upwards [eventually_ge_atTop 1] with k hk
  change ((f (c*k) : ℝ) ^ ((c*k : ℕ)⁻¹ : ℝ))^c = _
  rw [←Real.rpow_mul_natCast (by positivity)]
  congr 1
  push_cast
  have : (c : ℝ) ≠ 0 := by exact_mod_cast hc.ne'
  field_simp

theorem incompatible {T A : ℕ → ℕ}
    (nonzero : ∀ n, 0<n → 0 < A n)
    (bound : ∀ b k : ℕ, 0 < b → 0 < k → T ((9*b)*k)*b^k ≤
      (8*((9*b+1)*k))*A ((9*b+1)*k)*512^k) :
    ¬∃ L : ℝ, Tendsto (rate T) atTop (𝓝 L) ∧ Tendsto (rate A) atTop (𝓝 L) := by
  rintro ⟨L,hT,hA⟩
  have hL : 1 ≤ L := by
    apply ge_of_tendsto hA
    filter_upwards [eventually_ge_atTop 1] with n hn
    apply Real.one_le_rpow
    · exact_mod_cast nonzero n (by omega)
    · positivity
  obtain ⟨b,hb⟩ := exists_nat_gt (2048*L)
  have hbpos : 0 < b := by exact_mod_cast (show (0:ℝ) < b by linarith)
  let c := 9*b
  have hc : 0 < c := by dsimp [c]; positivity
  have hlim : L^c*(b:ℝ) ≤ L^(c+1)*2048 := by
    apply le_of_tendsto_of_tendsto ((sampled hT c hc).mul_const (b:ℝ))
      ((sampled hA (c+1) (by omega)).mul_const 2048)
    filter_upwards [eventually_ge_atTop (8*(c+1)),eventually_ge_atTop 1] with k hbig hk
    have ht : k ≤ 2^k := Nat.lt_two_pow_self.le
    have hpoly : 8*((c+1)*k) ≤ 4^k := calc
      8*((c+1)*k) = (8*(c+1))*k := by ring
      _ ≤ 2^k*2^k := Nat.mul_le_mul (hbig.trans ht) ht
      _ = 4^k := by rw [←mul_pow]; rfl
    have hn : T (c*k)*b^k ≤ A ((c+1)*k)*2048^k := calc
      _ ≤ (8*((c+1)*k))*A ((c+1)*k)*512^k := bound b k hbpos (by omega)
      _ ≤ (4^k)*A ((c+1)*k)*512^k := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hpoly)
      _ = _ := by rw [show (2048:ℕ)=4*512 by decide,mul_pow]; ring
    have hr : (T (c*k):ℝ)*(b:ℝ)^k ≤ (A ((c+1)*k):ℝ)*2048^k := by exact_mod_cast hn
    have hh := Real.rpow_le_rpow (by positivity : 0 ≤ (T (c*k):ℝ)*(b:ℝ)^k) hr
      (by positivity : 0 ≤ (k⁻¹ : ℝ))
    rw [Real.mul_rpow (by positivity) (by positivity),Real.mul_rpow (by positivity) (by positivity),
      Real.pow_rpow_inv_natCast (by positivity) (by omega),
      Real.pow_rpow_inv_natCast (by positivity) (by omega)] at hh
    exact hh
  have hpos : 0 < L^c := pow_pos (by linarith) _
  rw [pow_succ] at hlim
  have hb' : (b:ℝ) ≤ L*2048 := by nlinarith only [hlim,hpos,mul_pos hpos (show 0 < (b:ℝ)-L*2048 by linarith)]
  linarith

end Conjectures.Polyplet
