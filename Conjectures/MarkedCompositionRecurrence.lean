module

public import Conjectures.MarkedCompositionModes
public import Conjectures.MarkedCompositionPoles
public import Conjectures.DistinctExponentialSums
public import Mathlib.Algebra.Polynomial.BigOperators

/-! # The exact minimum recurrence order of each column -/
@[expose] public section
namespace Conjectures.MarkedComposition
open Finset Polynomial
open Conjectures.ExponentialRecurrence
noncomputable section

def amplitude {k : ℕ} (i : Index k) : ℂ :=
  let j := i.1.val+1
  (-1:ℂ)^(k-j)*(k.choose j:ℂ)*(root j i.2.val*mode j i.2.val/(2*(j:ℂ)))

theorem amplitude_ne {k : ℕ} (i : Index k) : amplitude i≠0 := by
  have hj : i.1.val+1 ≤ k := i.1.isLt
  have hc : (k.choose (i.1.val+1):ℂ)≠0 := by exact_mod_cast (Nat.choose_pos hj).ne'
  unfold amplitude
  dsimp only
  exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ (by norm_num)) hc)
    (div_ne_zero (mul_ne_zero (root_ne_zero (by omega) _) (mode_ne_zero (by omega) _))
      (mul_ne_zero (by norm_num) (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero _))))

private theorem no_letters {n : ℕ} (hn : 0 < n) : unrestricted 0 n=0 := by
  cases n with
  | zero => omega
  | succ n => simp [unrestricted,marks]

theorem column_modes (k n : ℕ) (hn : 0 < n) :
    (column k n:ℂ)=∑ i : Index k,amplitude i*freq i^n := by
  unfold column
  push_cast
  rw [sum_range_succ']
  simp only [no_letters hn,Nat.cast_zero,mul_zero,add_zero]
  rw [Fintype.sum_sigma]
  rw [←Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro j _
  rw [modes_coeff (by omega) hn,mul_sum,←Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro r _
  dsimp [amplitude,freq]
  ring

def factor (j : ℕ) : ℤ[X] := C 2*(X-C 1)^j-X^j

private theorem factor_degree (j : ℕ) : (factor j).Monic ∧ (factor j).natDegree=j := by
  have h : ((X-C (1:ℤ))^j).natDegree=j := by rw [natDegree_pow,natDegree_X_sub_C];simp
  have hm : ((X-C (1:ℤ))^j).Monic := (monic_X_sub_C 1).pow j
  have ec : ((X-C (1:ℤ))^j).coeff j=1 := by simpa only [h] using hm.coeff_natDegree
  have coeff : (factor j).coeff j=1 := by rw [factor,coeff_sub,coeff_C_mul,ec,coeff_X_pow_self];norm_num
  have bound : (factor j).natDegree ≤ j := by
    apply (natDegree_sub_le ..).trans
    apply max_le
    · exact (natDegree_C_mul_le ..).trans h.le
    · exact (natDegree_X_pow j).le
  have deg := natDegree_eq_of_le_of_coeff_ne_zero bound (by rw [coeff];norm_num)
  exact ⟨by change (factor j).coeff (factor j).natDegree=1;simpa [deg] using coeff,deg⟩

def characteristicPolynomial (k : ℕ) : ℤ[X] := ∏ j : Fin k,factor (j.val+1)

theorem polynomial_spec (k : ℕ) : (characteristicPolynomial k).Monic ∧
    (characteristicPolynomial k).natDegree=k*(k+1)/2 := by
  constructor
  · exact monic_prod_of_monic _ _ (fun j _ => (factor_degree (j.val+1)).1)
  · rw [characteristicPolynomial,natDegree_prod_of_monic _ _ (fun j _ => (factor_degree (j.val+1)).1),
      ←count_modes,Fintype.card_sigma]
    simp [factor_degree]

private theorem at_root {j : ℕ} (hj : 0 < j) (r : ℕ) :
    ((factor j).map (Int.castRingHom ℂ)).eval (mode j r)=0 := by
  have hn := sub_ne_zero.mpr (root_ne_one hj r).symm
  have h : mode j r-1=root j r*mode j r := by unfold mode;field_simp;ring
  simp [factor,Polynomial.eval_map] 
  <;> change 2*(mode j r-1)^j-mode j r^j=0
  rw [h,mul_pow,root_power hj];ring

theorem order_exact (k : ℕ) : (∃ p : ℤ[X],p.Monic ∧ p.natDegree=k*(k+1)/2 ∧
     annihilates (column k) (p.map (Int.castRingHom ℂ))) ∧
    ∀ p : ℂ[X],p≠0 → annihilates (column k) p → k*(k+1)/2 ≤ p.natDegree := by
  have e := annihilates_iff (@freq k) (@amplitude k) (column k)
  have eqn (p : ℂ[X]) := e p (freq_inj k) (fun i => mode_ne_zero (by omega) _)
    amplitude_ne (column_modes k)
  constructor
  · obtain ⟨hm,hd⟩ := polynomial_spec k
    refine ⟨_,hm,hd,(eqn _).mpr ?_⟩
    intro i
    simp only [characteristicPolynomial,Polynomial.map_prod,Polynomial.eval_prod]
    exact prod_eq_zero (mem_univ i.1) (at_root (by omega) i.2.val)
  · intro p hp ha
    rw [←count_modes]
    exact lower_bound (@freq k) p hp (freq_inj k) ((eqn p).mp ha)

end
end Conjectures.MarkedComposition
