module

public import Conjectures.InvolutionInversion
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Expand
public import Mathlib.RingTheory.PowerSeries.WellKnown

/-! # The ordinary series for avoiding adjacent pairs

The inclusion–exclusion sum is the coefficient form of
A(x) = I(x/(1+x²))/(1+x²), where I is the generating series
for unrestricted involutions.
-/

@[expose] public section
namespace Conjectures.Involution
open Finset PowerSeries
noncomputable section
open scoped Classical
abbrev PS := PowerSeries ℝ

def I : PS := mk pop
def B : PS := 1+X^2
def H : PS := expand 2 (by decide) (rescale (-1:ℝ) (invOneSubPow ℝ 1).val)
def arg : PS := X*H
def avoidingSeries : PS := H*I.subst arg

theorem BH : B*H=1 := by
  have e := (invOneSubPow ℝ 1).inv_val
  rw [invOneSubPow_inv_eq_one_sub_pow,pow_one] at e
  have he := congrArg (fun s : PS => expand 2 (by decide) (rescale (-1:ℝ) s)) e
  simpa [B,H,rescale_X,expand_X] using he

theorem arg_subst : HasSubst arg := HasSubst.of_constantCoeff_zero' (by simp [arg])

theorem H_power (m : ℕ) : H^(m+1)=expand 2 (by decide) (rescale (-1:ℝ) (invOneSubPow ℝ (m+1)).val) := by
  unfold H
  rw [←map_pow,←map_pow]
  congr 2
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ,ih,invOneSubPow_add ℝ (m+1) 1]; rfl

theorem H_coeff (m l : ℕ) : coeff l (H^(m+1))=
    if 2∣l then (-1:ℝ)^(l/2)*((m+l/2).choose m:ℝ) else 0 := by
  rw [H_power,coeff_expand]
  simp only [coeff_rescale,invOneSubPow_val_succ_eq_mk_add_choose,coeff_mk]

theorem reflect_even {R : Type*} [AddCommMonoid R] (n : ℕ) (f : ℕ → ℕ → R) :
    (∑ d∈range (n+1), if 2∣n-d then f d ((n-d)/2) else 0)=
    ∑ j∈range (n/2+1), f (n-2*j) j := by
  rw [←sum_filter]
  apply sum_bij' (fun d _ => (n-d)/2) (fun j _ => n-2*j)
  · intro d hd; simp only [mem_filter,mem_range] at *; omega
  · intro j hj; simp only [mem_filter,mem_range] at *; omega
  · intro d hd; simp only [mem_filter,mem_range] at *; omega
  · intro j hj; simp only [mem_range] at *; omega
  · intro d hd; simp only [mem_filter,mem_range] at hd; congr 2 <;> omega

theorem freq_zero_sum (n : ℕ) : (frequency n 0:ℝ)=
    ∑ j∈range (n/2+1), (-1:ℝ)^j*((n-j).choose j:ℝ)*pop (n-2*j) := by
  have e := prob_sum n 0
  simp only [probability,moment,zero_add,Nat.choose_zero_right,Nat.cast_one,mul_one] at e
  have eq : (frequency n 0:ℝ)=∑ j∈range (n+1), (-1:ℝ)^j*((n-j).choose j:ℝ)*pop (n-2*j) := by
    apply (div_left_inj' (pop_pos n).ne').mp
    rw [sum_div]
    convert e using 2 <;> ring
  rw [eq]
  symm
  apply sum_subset (range_mono (by omega))
  intro j _ hj
  have h : n-j<j := by simp only [mem_range] at hj; omega
  simp [Nat.choose_eq_zero_of_lt h]

theorem coeff_avoiding (n : ℕ) : coeff n avoidingSeries=(frequency n 0:ℝ) := by
  have lift : (X*I).subst arg=X*avoidingSeries := by
    rw [subst_mul arg_subst,subst_X arg_subst,avoidingSeries,arg,mul_assoc]
  have work := congrArg (coeff (n+1)) lift
  rw [show X*avoidingSeries=avoidingSeries*X by ring,coeff_succ_mul_X,coeff_subst' arg_subst] at work
  have bound : Function.support (fun d => coeff d (X*I) • coeff (n+1) (arg^d)) ⊆
      (range (n+2) : Set ℕ) := by
    intro d hd
    by_contra hn
    have h : ¬d≤n+1 := by change d∉range (n+2) at hn; simp only [mem_range] at hn; omega
    apply hd
    simp [arg,mul_pow,coeff_X_pow_mul',h]
  rw [finsum_eq_sum_of_support_subset _ bound,sum_range_succ'] at work
  simp only [pow_zero,coeff_zero_eq_constantCoeff_apply,map_mul,constantCoeff_X,zero_mul,zero_smul,add_zero] at work
  rw [←work,freq_zero_sum,←reflect_even n (fun d j => (-1:ℝ)^j*((n-j).choose j:ℝ)*pop d)]
  apply sum_congr rfl
  intro d hd
  have hd' : d≤n := Nat.le_of_lt_succ (mem_range.mp hd)
  rw [mul_comm X I,coeff_succ_mul_X,I,coeff_mk,arg,mul_pow,coeff_X_pow_mul',if_pos (by omega),
    Nat.succ_sub_succ_eq_sub,H_coeff,smul_eq_mul]
  split <;> rename_i h
  · have he : d+(n-d)/2=n-(n-d)/2 := by omega
    have hj : (n-(n-d)/2)-d=(n-d)/2 := by omega
    rw [he,←Nat.choose_symm (by omega : d≤n-(n-d)/2),hj]
    ring
  · simp

end
end Conjectures.Involution
