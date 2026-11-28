module

public import Conjectures.LozengeTriangleSums
public import Conjectures.LozengeFiveData
public import Conjectures.LozengeSixData

/-! # The first six columns of the triangular lozenge matching table

The doubled recurrence sums over the lozenge marked in a matching.
Each coefficient is a finite linear combination of shifted triangular
numbers, determined by the certified local deletions.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching
noncomputable section

theorem doubled_count (m k : ℕ) :
    2*((k+1:ℕ):ℤ)*count (board m) (k+1)=
    ∑ j∈range (k+1), termSum m (rootTerms (k-j))*count (board m) j := by
  rw [mul_assoc,count_kernel,mul_sum]
  calc
    _ = ∑ j : Fin (k+1), termSum m (rootTerms (k-j.val))*count (board m) j.val := by
      apply sum_congr rfl
      intro j _
      rw [←mul_assoc,kernel_shift m k j.val (by omega),kernel_roots]
    _ = _ := Fin.sum_univ_eq_sum_range (fun j => termSum m (rootTerms (k-j))*count (board m) j) (k+1)

theorem kernel0 (m : ℕ) : termSum m (rootTerms 0)=(3)*tri2 m 0 := by
  rw [FiveData.roots_0]
  simp only [termSum,boundSize]
  norm_num1 <;> ring

theorem kernel1 (m : ℕ) : termSum m (rootTerms 1)=(-9)*tri2 m 0 + (-6)*tri2 m 1 := by
  rw [FiveData.roots_1]
  simp only [termSum,boundSize]
  norm_num1 <;> ring

theorem kernel2 (m : ℕ) : termSum m (rootTerms 2)=(27)*tri2 m 0 + (54)*tri2 m 1 + (6)*tri2 m 2 := by
  rw [FiveData.roots_2]
  simp only [termSum,boundSize]
  norm_num1 <;> ring

theorem kernel3 (m : ℕ) : termSum m (rootTerms 3)=(-81)*tri2 m 0 + (-342)*tri2 m 1 + (-120)*tri2 m 2 := by
  rw [FiveData.roots_3]
  simp only [termSum,boundSize]
  norm_num1 <;> ring

theorem kernel4 (m : ℕ) : termSum m (rootTerms 4)=(243)*tri2 m 0 + (1890)*tri2 m 1 + (1350)*tri2 m 2 + (60)*tri2 m 3 := by
  rw [FiveData.roots_4]
  simp only [termSum,boundSize]
  norm_num1 <;> ring

theorem kernel5 (m : ℕ) : termSum m (rootTerms 5)=(-729)*tri2 m 0 + (-9774)*tri2 m 1 + (-11850)*tri2 m 2 + (-1464)*tri2 m 3 := by
  rw [SixData.roots_5]
  simp only [termSum,boundSize]
  norm_num1 <;> ring

def qcount (m k : ℕ) : ℚ := (count (board m) k : ℤ)

theorem cast_count (m k : ℕ) : ((count (board m) k:ℤ):ℚ)=qcount m k := rfl

theorem qcount0 (m : ℕ) : qcount m 0=1 := by simp [qcount,zero_count]

def poly1 (n : ℚ) := 3*n*(n-1)/2

theorem qcount1 (m : ℕ) : qcount m 1=poly1 ((m:ℚ)+2) := by
  have e := doubled_count m 0
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.reduceAdd,Nat.reduceSub,zero_add,
    kernel0] at e
  rw [tri2_polynomial (m:=m) (s:=0) (by omega)] at e
  have h := congrArg (fun z : ℤ => (z:ℚ)) e
  push_cast at h
  simp only [cast_count,qcount0] at h
  unfold poly1 at *
  linear_combination (1/2:ℚ)*h

def poly2 (n : ℚ) := 3*(n-1)*(n-2)*(3*n^2+3*n-4)/8

theorem qcount2 (m : ℕ) : qcount m 2=poly2 ((m:ℚ)+2) := by
  have e := doubled_count m 1
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.reduceAdd,Nat.reduceSub,zero_add,
    kernel0,kernel1] at e
  rw [tri2_polynomial (m:=m) (s:=0) (by omega),tri2_polynomial (m:=m) (s:=1) (by omega)] at e
  have h := congrArg (fun z : ℤ => (z:ℚ)) e
  push_cast at h
  simp only [cast_count,qcount0,qcount1 m] at h
  simp only [poly1,poly2] at *
  linear_combination (1/4:ℚ)*h

def poly3 (n : ℚ) := (n-2)*(9*n^5-9*n^4-81*n^3+81*n^2+160*n-192)/16

theorem qcount3 (m : ℕ) : qcount m 3=poly3 ((m:ℚ)+2) := by
  have e := doubled_count m 2
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.reduceAdd,Nat.reduceSub,zero_add,
    kernel0,kernel1,kernel2] at e
  rw [tri2_polynomial (m:=m) (s:=0) (by omega),tri2_polynomial (m:=m) (s:=1) (by omega),tri2_polynomial (m:=m) (s:=2) (by omega)] at e
  have h := congrArg (fun z : ℤ => (z:ℚ)) e
  push_cast at h
  simp only [cast_count,qcount0,qcount1 m,qcount2 m] at h
  simp only [poly1,poly2,poly3] at *
  linear_combination (1/6:ℚ)*h

def poly4 (n : ℚ) := 3*(n-2)*(n-3)*(9*n^6+9*n^5-135*n^4-81*n^3+670*n^2+104*n-1216)/128

theorem qcount4 (m : ℕ) : qcount m 4=poly4 ((m:ℚ)+2) := by
  have e := doubled_count m 3
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.reduceAdd,Nat.reduceSub,zero_add,
    kernel0,kernel1,kernel2,kernel3] at e
  rw [tri2_polynomial (m:=m) (s:=0) (by omega),tri2_polynomial (m:=m) (s:=1) (by omega),tri2_polynomial (m:=m) (s:=2) (by omega)] at e
  have h := congrArg (fun z : ℤ => (z:ℚ)) e
  push_cast at h
  simp only [cast_count,qcount0,qcount1 m,qcount2 m,qcount3 m] at h
  simp only [poly1,poly2,poly3,poly4] at *
  linear_combination (1/8:ℚ)*h

def poly5 (n : ℚ) := 3*(n-3)*(n+3)*(27*n^8-135*n^7-387*n^6+2835*n^5-168*n^4-18732*n^3+19568*n^2+36992*n-56320)/1280

theorem qcount5 (m : ℕ) (hm : 1≤m) : qcount m 5=poly5 ((m:ℚ)+2) := by
  have e := doubled_count m 4
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.reduceAdd,Nat.reduceSub,zero_add,
    kernel0,kernel1,kernel2,kernel3,kernel4] at e
  rw [tri2_polynomial (m:=m) (s:=0) (by omega),tri2_polynomial (m:=m) (s:=1) (by omega),tri2_polynomial (m:=m) (s:=2) (by omega),tri2_polynomial (m:=m) (s:=3) (by omega)] at e
  have h := congrArg (fun z : ℤ => (z:ℚ)) e
  push_cast at h
  simp only [cast_count,qcount0,qcount1 m,qcount2 m,qcount3 m,qcount4 m] at h
  simp only [poly1,poly2,poly3,poly4,poly5] at *
  linear_combination (1/10:ℚ)*h

def poly6 (n : ℚ) := (81*n^12-486*n^11-2835*n^10+21870*n^9+26775*n^8-384786*n^7+131751*n^6+3275730*n^5-3798716*n^4-13254088*n^3+22481984*n^2+19678080*n-42024960)/5120

theorem qcount6 (m : ℕ) (hm : 1≤m) : qcount m 6=poly6 ((m:ℚ)+2) := by
  have e := doubled_count m 5
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.reduceAdd,Nat.reduceSub,zero_add,
    kernel0,kernel1,kernel2,kernel3,kernel4,kernel5] at e
  rw [tri2_polynomial (m:=m) (s:=0) (by omega),tri2_polynomial (m:=m) (s:=1) (by omega),tri2_polynomial (m:=m) (s:=2) (by omega),tri2_polynomial (m:=m) (s:=3) (by omega)] at e
  have h := congrArg (fun z : ℤ => (z:ℚ)) e
  push_cast at h
  simp only [cast_count,qcount0,qcount1 m,qcount2 m,qcount3 m,qcount4 m,qcount5 m hm] at h
  simp only [poly1,poly2,poly3,poly4,poly5,poly6] at *
  linear_combination (1/12:ℚ)*h

end
end Conjectures.Lozenge
