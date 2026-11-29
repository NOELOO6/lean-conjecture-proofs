module

public import Conjectures.CoprimeIntervalSieve

/-! # Consecutive reduced residues and the number of prime factors -/
@[expose] public section
namespace Conjectures.CoprimeGaps
open Finset
noncomputable section

def window (s : ℕ) := 2*4^s.primeFactors.card

theorem density_lower (s : ℕ) : 1 ≤ (2:ℝ)^s.primeFactors.card*density s := by
  rw [density,←prod_const (s:=s.primeFactors),←prod_mul_distrib]
  apply Finset.one_le_prod
  intro p hp
  have he : (2:ℝ)≤p := by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).two_le
  have e : 1/(p:ℝ)≤1/2 := by gcongr <;> norm_num
  linarith

theorem window_hit (s t : ℕ) (hs : 0<s) :
    ∃ x, t<x ∧ x≤t+window s ∧ x.Coprime s := by
  have h := (abs_le.mp (block_error s t (window s) hs)).1
  have d := density_lower s
  have p : (1:ℝ)≤2^s.primeFactors.card := one_le_pow₀ (by norm_num)
  have w : (window s:ℝ)=2*(2:ℝ)^s.primeFactors.card*2^s.primeFactors.card := by
    unfold window;push_cast;rw [show (4:ℝ)=2*2 by norm_num,mul_pow];ring
  rw [w] at h
  have positive : 0<block s t (window s) := by
    nlinarith [mul_le_mul_of_nonneg_left d (by positivity : (0:ℝ)≤2^s.primeFactors.card)]
  by_contra! bad
  have z : block s t (window s)=0 := by
    apply sum_eq_zero
    intro i hi
    have hi' := mem_range.mp hi
    have e := bad (t+i+1) (by omega) (by omega)
    simp [mark,e]
  linarith

theorem omega_bound (s : ℕ) (hs : 0<s) : 16^s.primeFactors.card ≤ 16^16*s := by
  let P := s.primeFactors
  have hsmall : (P.filter (·<16)).card≤16 := by
    refine (card_le_card (show P.filter (·<16) ⊆ range 16 from fun p hp => mem_range.mpr (mem_filter.mp hp).2)).trans ?_
    simp
  have hf (p : ℕ) (hp : p∈P) : 16≤(if p<16 then 16 else 1)*p := by
    have h := (Nat.prime_of_mem_primeFactors hp).two_le
    split <;> omega
  calc
    _ = ∏ _p∈P,16 := by simp [P]
    _ ≤ ∏ p∈P,(if p<16 then 16 else 1)*p := prod_le_prod' hf
    _ = 16^(P.filter (·<16)).card * ∏ p∈P,p := by
      rw [prod_mul_distrib,prod_ite];simp
    _ ≤ _ := Nat.mul_le_mul (Nat.pow_le_pow_right (by decide) hsmall)
      (Nat.le_of_dvd hs s.prod_primeFactors_dvd)

theorem window_sq (s : ℕ) (hs : 0<s) : (3*window s)^2≤(36*16^16)*s := by
  have e : (3*window s)^2=36*16^s.primeFactors.card := by
    unfold window;rw [mul_pow,mul_pow,←pow_mul,Nat.mul_comm _ 2,pow_mul];ring
  rw [e,Nat.mul_assoc]
  exact Nat.mul_le_mul_left _ (omega_bound s hs)

end
end Conjectures.CoprimeGaps
