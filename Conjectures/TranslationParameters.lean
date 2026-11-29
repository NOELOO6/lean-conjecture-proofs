module

public import Conjectures.TranslationFlow
public import Mathlib.RingTheory.Ideal.Quotient.Defs
public import Mathlib.RingTheory.Ideal.Span

/-! # Dependence of the flow on its coefficients and time parameter -/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries Finset
open scoped PowerSeries
open Conjectures.Reversion
noncomputable section
variable {R : Type*} [CommRing R]

theorem parameter_close (u w : ℕ → R) (t : R) (d : ℕ) (h : ∀ i<d,u i=w i) :
    Close d (velocity u t) (velocity w t) := by
  induction d with
  | zero => simp [Close]
  | succ d ih =>
    have low := ih fun i hi => h i (by omega)
    apply (close_iff ..).mpr
    intro i hi
    by_cases eq : i=d
    · subst i
      rw [coefficient u,coefficient w]
      apply congrArg₂ (·+·)
      · exact (close_iff ..).mp (factor_close low t) d (by omega)
      · apply sum_congr rfl
        intro k hk
        have hh := mem_Icc.mp hk
        rw [h k (by omega),(close_iff ..).mp (term_close low t k) (d-k) (by omega)]
    · exact (close_iff ..).mp low i (by omega)

theorem last_parameter (u w : ℕ → R) (t : R) (n : ℕ) (hn : 0 < n)
    (h : ∀ k<n, u k=w k) :
    coeff n (velocity u t) = coeff n (velocity w t)+(u n-w n)*((n:R)-1) := by
  have low := parameter_close u w t n h
  have f := (close_iff ..).mp (factor_close low t) n (by omega)
  rw [coefficient u,coefficient w,f]
  have he (k : ℕ) (hk : k∈Icc 1 n) : u k*coeff (n-k) (term t (velocity u t) k) =
      w k*coeff (n-k) (term t (velocity w t) k)+ (if k=n then (u n-w n)*((n:R)-1) else 0) := by
    have hh := mem_Icc.mp hk
    by_cases eq : k=n
    · subst k;simp [term_zero];ring
    · rw [h k (by omega),(close_iff ..).mp (term_close low t k) (n-k) (by omega)]
      simp [eq]
  rw [sum_congr rfl he,sum_add_distrib]
  simp [show 1≤n by omega];ring

theorem parameter_reduction (u : ℕ → R) (t : R) (n : ℕ) :
    t ∣ coeff n (velocity u t)-coeff n (velocity u 0) := by
  let I : Ideal R := Ideal.span {t}
  let f := Ideal.Quotient.mk I
  have ft : f t=0 := Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (by simp))
  have a := congrArg (coeff n) (map_velocity f u t)
  have b := congrArg (coeff n) (map_velocity f u 0)
  simp only [coeff_map,ft,map_zero] at a b
  apply Ideal.mem_span_singleton.mp
  change _ ∈ I
  apply Ideal.Quotient.eq_zero_iff_mem.mp
  change f (_-_) = 0
  rw [map_sub,a,b,sub_self]

theorem velocity_at_zero (u : ℕ → R) (d : ℕ) (hd : 0 < d) :
    coeff d (velocity u 0)=∑ k ∈ Icc 1 d, ((k:R)-1)*u k*coeff (d-k) (velocity u 0) := by
  rw [coefficient]
  simp only [factor,map_zero,zero_mul,mul_zero,add_zero,coeff_one,if_neg hd.ne',zero_add]
  apply sum_congr rfl
  intro k _
  have eq : term 0 (velocity u 0) k = velocity u 0 * C ((k:R)-1) := by
    simp [term,factor]
  rw [eq,coeff_mul_C];ring

theorem velocity_weight (u : ℕ → R) (d : ℕ)
    (h : ∀ k, 0 < k → k≤d → (2:R)^k ∣ ((k:R)-1)*u k) :
    (2:R)^d ∣ coeff d (velocity u 0) := by
  induction d using Nat.strong_induction_on with
  | h d ih =>
    rcases Nat.eq_zero_or_pos d with rfl|hd
    · simp
    rw [velocity_at_zero _ _ hd]
    apply dvd_sum
    intro k hk
    have hh := mem_Icc.mp hk
    have a := h k hh.1 hh.2
    have b := ih (d-k) (by omega) (fun j hj hl => h j hj (by omega))
    have q := mul_dvd_mul a b
    rwa [←pow_add,Nat.add_sub_of_le hh.2] at q

end
end Conjectures.TranslationFlow
