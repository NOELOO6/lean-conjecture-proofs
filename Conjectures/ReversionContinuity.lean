module

public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Substitution
public import Mathlib.Tactic

/-! # Coefficientwise continuity of normalized substitution

Agreement in degrees below n is divisibility of the difference by xⁿ.
Composition preserves this agreement when the inner series have
constant term zero. Multiplying two such series improves the agreement
by one degree when both factors vary.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries Finset
open scoped PowerSeries
noncomputable section
variable {R : Type*} [CommRing R]
abbrev PS (R : Type*) [CommRing R] := PowerSeries R
abbrev Vanish (a : PS R) := constantCoeff a=0
abbrev Close (n : ℕ) (a b : PS R) := X^n ∣ a-b

theorem close_iff (n : ℕ) (a b : PS R) :
    Close n a b ↔ ∀ i<n,coeff i a=coeff i b := by simp only [Close,X_pow_dvd_iff,map_sub,sub_eq_zero]

theorem close_refl (n : ℕ) (a : PS R) : Close n a a := by simp [Close]
theorem close_add {n : ℕ} {a b f g : PS R} (h : Close n a b) (k : Close n f g) :
    Close n (a+f) (b+g) := by
  convert dvd_add h k using 1 <;> ring
theorem close_sub {n : ℕ} {a b f g : PS R} (h : Close n a b) (k : Close n f g) :
    Close n (a-f) (b-g) := by
  change X^n ∣ (a-f)-(b-g)
  rw [show (a-f)-(b-g)=(a-b)-(f-g) by ring]
  exact dvd_sub h k
theorem close_const_mul {n : ℕ} (c : PS R) {a b : PS R} (h : Close n a b) :
    Close n (c*a) (c*b) := by simpa only [Close,← mul_sub] using dvd_mul_of_dvd_right h c

theorem close_prod {n : ℕ} {a b f g : PS R} (h : Close n a b) (k : Close n f g)
    (ha : Vanish a) (hg : Vanish g) : Close (n+1) (a*f) (b*g) := by
  have p := mul_dvd_mul (X_dvd_iff.mpr ha) k
  have q := mul_dvd_mul h (X_dvd_iff.mpr hg)
  rw [← pow_succ'] at p
  rw [← pow_succ] at q
  convert dvd_add p q using 1 <;> ring

theorem close_pow {n : ℕ} {a b : PS R} (h : Close n a b) (k : ℕ) : Close n (a^k) (b^k) :=
  h.trans (sub_dvd_pow_sub_pow a b k)

theorem vanish_pow {a : PS R} (h : Vanish a) {k : ℕ} (hk : 0<k) : Vanish (a^k) := by
  simp only [Vanish,map_pow,h,zero_pow hk.ne']

theorem close_pow_succ {n : ℕ} {a b : PS R} (h : Close n a b) (ha : Vanish a) (hb : Vanish b)
    (j : ℕ) (hj : 0<j) : Close (n+1) (a^(j+1)) (b^(j+1)) := by
  rw [pow_succ,pow_succ]
  exact close_prod (close_pow h j) h (vanish_pow ha hj) hb

theorem coeff_comp (a f : PS R) (ha : Vanish a) (n : ℕ) :
    coeff n (subst a f)=∑ j∈range (n+1),coeff j f*coeff n (a^j) := by
  rw [coeff_subst' (HasSubst.of_constantCoeff_zero' ha)]
  have hb : Function.support (fun j => coeff j f • coeff n (a^j)) ⊆ (range (n+1) : Set ℕ) := by
    intro j hj
    by_contra h
    have lt : n<j := by change j∉range (n+1) at h; simp only [mem_range] at h; omega
    apply hj
    obtain ⟨p,ep⟩ := X_dvd_iff.mpr ha
    change coeff j f • coeff n (a^j)=0
    rw [ep,mul_pow,coeff_X_pow_mul',if_neg (by omega)]
    exact smul_zero _
  rw [finsum_eq_sum_of_support_subset _ hb]
  simp only [smul_eq_mul]

theorem comp_constant {a : PS R} (ha : Vanish a) (f : PS R) :
    constantCoeff (subst a f)=constantCoeff f := by
  rw [← coeff_zero_eq_constantCoeff_apply,coeff_comp _ _ ha]
  simp [coeff_zero_eq_constantCoeff_apply]

theorem close_comp {n : ℕ} {a b f g : PS R} (ha : Vanish a) (hb : Vanish b)
    (ab : Close n a b) (fg : Close n f g) : Close n (subst a f) (subst b g) := by
  apply (close_iff ..).mpr
  intro k hk
  rw [coeff_comp _ _ ha,coeff_comp _ _ hb]
  apply sum_congr rfl
  intro j hj
  rw [(close_iff ..).mp fg j (by simp only [mem_range] at hj; omega),
    (close_iff ..).mp (close_pow ab j) k hk]

end
end Conjectures.Reversion
