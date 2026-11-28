module

public import Conjectures.LozengeOrthant

/-! # Summing a local deletion over a triangular board

An orthant with lower bounds a,b,c cuts out a smaller triangle
whose side parameter is reduced by a+b+c. This gives a finite sum
of shifted triangular numbers for each matching recurrence coefficient.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching

def boundSize (a : Bound) := a.1+a.2.1+a.2.2

def tri2 (m s : ℕ) : ℤ :=
  if s≤m then ((m:ℤ)-s+1)*((m:ℤ)-s+2) else 0

theorem bases_card (m : ℕ) : 2*(bases m).card=(m+1)*(m+2) := by
  have e := sum_bases m (fun _ => (1:ℕ))
  simp only [sum_const,card_range,nsmul_eq_mul,mul_one] at e
  change (bases m).card=∑ x∈range (m+1), (m-x+1) at e
  rw [e]
  have hr := sum_range_reflect (fun i => i+1) (m+1)
  simp only [Nat.add_sub_cancel] at hr
  rw [hr,sum_add_distrib]
  simp only [sum_const,card_range,nsmul_eq_mul,mul_one]
  have h := sum_range_id_mul_two (m+1)
  simp only [Nat.add_sub_cancel] at h
  nlinarith

theorem filtered_bases (m : ℕ) (a : Bound) :
    (bases m).filter (fun p => fits p a)=if boundSize a≤m then
      (bases (m-boundSize a)).image (fun q => q+coords a.1 a.2.1 a.2.2) else ∅ := by
  ext p
  rw [mem_filter,mem_bases]
  by_cases h : boundSize a≤m
  · rw [if_pos h,mem_image]
    constructor
    · rintro ⟨⟨hp,ht⟩,ha⟩
      refine ⟨p-coords a.1 a.2.1 a.2.2,mem_bases.mpr ⟨?_,?_⟩,sub_add_cancel ..⟩
      · dsimp [nonneg,coords,fits] at *; omega
      · rw [total_sub,ht,Nat.cast_sub h]; simp [total,coords,boundSize]
    · rintro ⟨q,hq,rfl⟩
      obtain ⟨hq,ht⟩ := mem_bases.mp hq
      rw [total_add,ht,Nat.cast_sub h]
      dsimp [nonneg,coords,fits,total,boundSize] at *
      omega
  · rw [if_neg h]
    simp only [notMem_empty,iff_false]
    rintro ⟨⟨_,ht⟩,ha⟩
    dsimp [total,fits,boundSize] at *
    omega

theorem sum_indicator (m : ℕ) (a : Bound) (c : ℤ) :
    2*(∑ p∈bases m, if fits p a then c else 0)=c*tri2 m (boundSize a) := by
  rw [← sum_filter,filtered_bases]
  by_cases h : boundSize a≤m
  · rw [if_pos h]
    simp only [sum_const,nsmul_eq_mul,card_image_of_injective _ (add_left_injective _)]
    have e : 2*((bases (m-boundSize a)).card:ℤ)=
        ((m:ℤ)-boundSize a+1)*((m:ℤ)-boundSize a+2) := by
      have f := bases_card (m-boundSize a)
      simpa only [Nat.cast_sub h] using
        (show (2:ℤ)*((bases (m-boundSize a)).card:ℤ)=
          (((m-boundSize a:ℕ):ℤ)+1)*(((m-boundSize a:ℕ):ℤ)+2) by exact_mod_cast f)
    unfold tri2
    rw [if_pos h,← e]
    ring
  · simp [h,tri2]

def termSum (m : ℕ) : Terms → ℤ
  | [] => 0
  | (a,c)::xs => c*tri2 m (boundSize a)+termSum m xs

theorem sum_value (m : ℕ) (xs : Terms) :
    2*(∑ p∈bases m, value p xs)=termSum m xs := by
  induction xs with
  | nil => simp [value,termSum]
  | cons x xs ih =>
    rcases x with ⟨a,c⟩
    simp only [value,termSum,sum_add_distrib,mul_add,sum_indicator,ih]

theorem kernel_roots (m k : ℕ) : 2*kernelSum m k 0=termSum m (rootTerms k) := by
  rw [←sum_value,kernelSum]
  congr 1
  exact sum_congr rfl fun p hp => (root_value (mem_bases.mp hp).1 k).symm

theorem local_shift (p : Pos) (j k : ℕ) (F : List Vtx) :
    localValue p (unitAt (j+1)) (k+1) F=localValue p (unitAt j) k F := by
  induction k generalizing F with
  | zero =>
    induction F with
    | nil => simp [localValue,removeValues,unitAt,eq_comm]
    | cons v F ih =>
      change localValue p (unitAt (j+1)) 1 F-three _=_
      rw [ih]
      simp [localValue,unitAt,three]
  | succ k ih =>
    induction F with
    | nil => simp [localValue,removeValues,unitAt]
    | cons v F tail =>
      change localValue p (unitAt (j+1)) (k+2) F-three _=localValue p (unitAt j) (k+1) F-three _
      rw [tail]
      congr 1
      apply congrArg three
      funext i
      split <;> first | apply ih | rfl

theorem kernel_shift (m k j : ℕ) (h : j≤k) : kernelSum m k j=kernelSum m (k-j) 0 := by
  induction j generalizing k with
  | zero => simp
  | succ j ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [Nat.succ_sub_succ_eq_sub,←ih k (by omega)]
      apply sum_congr rfl
      intro p _
      apply congrArg three
      funext i
      exact local_shift ..

theorem tri2_polynomial {m s : ℕ} (h : s≤m+2) :
    tri2 m s=((m:ℤ)-s+1)*((m:ℤ)-s+2) := by
  unfold tri2
  split
  · rfl
  · have e : (s:ℤ)=m+1 ∨ (s:ℤ)=m+2 := by omega
    rcases e with e|e <;> rw [e] <;> ring

end Conjectures.Lozenge
