import Mathlib

/-! # Two triangular formulas for an iterated shift and degree operator -/

namespace Conjectures.StirlingBinary
open Finset Function

abbrev Moments := ℕ → ℤ

def transfer (c : ℤ) (f : Moments) (j : ℕ) := f (j+1) + c*j*f j
def degree (f : Moments) (j : ℕ) := (j:ℤ)*f j

def secondRow (c : ℤ) (n j : ℕ) : ℤ :=
  (Nat.stirlingSecond n j : ℤ)*c^(n-j)
def firstRow (c : ℤ) (n j : ℕ) : ℤ :=
  (Nat.stirlingFirst n j : ℤ)*(-c)^(n-j)

lemma second_next (c : ℤ) (n j : ℕ) :
    secondRow c (n+1) (j+1) = secondRow c n j + c*(j+1)*secondRow c n (j+1) := by
  by_cases h : j<n
  · simp only [secondRow,Nat.stirlingSecond_succ_succ,Nat.cast_add,Nat.cast_mul,Nat.cast_one,
      Nat.succ_sub_succ_eq_sub,show n-j=n-(j+1)+1 by omega,pow_succ]
    ring
  · have hz:=Nat.stirlingSecond_eq_zero_of_lt (show n<j+1 by omega)
    simp [secondRow,Nat.stirlingSecond_succ_succ,hz]

lemma first_next (c : ℤ) (n j : ℕ) :
    firstRow c (n+1) (j+1) = firstRow c n j + (-c)*(n:ℤ)*firstRow c n (j+1) := by
  by_cases h : j<n
  · simp only [firstRow,Nat.stirlingFirst_succ_succ,Nat.cast_add,Nat.cast_mul,Nat.cast_one,
      Nat.succ_sub_succ_eq_sub,show n-j=n-(j+1)+1 by omega,pow_succ]
    ring
  · have hz:=Nat.stirlingFirst_eq_zero_of_lt (show n<j+1 by omega)
    simp [firstRow,Nat.stirlingFirst_succ_succ,hz]

/-- Summing a triangular row after one shift, including the two end terms. -/
lemma triangular_step (w v a f : ℕ → ℤ) (n : ℕ)
    (ht : w (n+1)=0) (hb : v 0=a 0*w 0)
    (hr : ∀ j, v (j+1)=w j+a (j+1)*w (j+1)) :
    (∑ j ∈ range (n+2), v j*f j) =
      ∑ j ∈ range (n+1), w j*(f (j+1)+a j*f j) := by
  rw [sum_range_succ' (fun j => v j*f j)]
  simp_rw [hr,add_mul]
  rw [sum_add_distrib,hb]
  have hshift : (∑ j ∈ range (n+1), a (j+1)*w (j+1)*f (j+1)) + a 0*w 0*f 0 =
      ∑ j ∈ range (n+1), a j*w j*f j := by
    have h := sum_range_succ' (fun j => a j*w j*f j) (n+1)
    rw [sum_range_succ,ht,mul_zero,zero_mul,add_zero] at h
    exact h.symm
  rw [add_assoc,hshift,←sum_add_distrib]
  apply sum_congr rfl
  intro j _
  ring

theorem forward_transform (c : ℤ) (d : ℕ) (f : Moments) :
    ((transfer c)^[d] f) 0 = ∑ j ∈ range (d+1), secondRow c d j*f j := by
  induction d generalizing f with
  | zero => simp [secondRow]
  | succ d ih =>
    rw [Function.iterate_succ_apply,ih]
    symm
    exact triangular_step _ _ (fun j => c*(j:ℤ)) f d
      (by simp [secondRow,Nat.stirlingSecond_eq_zero_of_lt (show d<d+1 by omega)])
      (by simp [secondRow])
      (fun j => by simpa only [Nat.cast_add,Nat.cast_one] using second_next c d j)

theorem backward_transform (c : ℤ) (d : ℕ) (f : Moments) :
    f d = ∑ i ∈ range (d+1), firstRow c d i*((transfer c)^[i] f) 0 := by
  induction d generalizing f with
  | zero => simp [firstRow]
  | succ d ih =>
    have hb : firstRow c (d+1) 0 = (-c)*(d:ℤ)*firstRow c d 0 := by
      cases d <;> simp [firstRow]
    rw [triangular_step _ _ (fun _ => (-c)*(d:ℤ)) (fun i => ((transfer c)^[i] f) 0) d
      (by simp [firstRow,Nat.stirlingFirst_eq_zero_of_lt (show d<d+1 by omega)]) hb (first_next c d)]
    calc
      _ = transfer c f d + (-c)*(d:ℤ)*f d := by dsimp [transfer]; ring
      _ = _ := by
        rw [ih (transfer c f),ih f,mul_sum,←sum_add_distrib]
        apply sum_congr rfl
        intro i _
        rw [Function.iterate_succ_apply]
        ring

end Conjectures.StirlingBinary
