module

public import Conjectures.KurkovPartitionOperators
public import Mathlib.RingTheory.PowerSeries.Trunc

/-! # Clearing the binary denominators and sampling a residue class -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset PowerSeries
open scoped PowerSeries Polynomial
noncomputable section

/-- One independent residue choice for each binary part. -/
def geomP (c m : ℕ) : ℚ[X] := ∑ d∈range m,Polynomial.X^(c*d)

def box (D j : ℕ) : ℚ[X] :=
  ∏ i∈range (j+1),geomP (2^i) (2^(D+1-i))

def sect (w v : ℕ) (f : ℚ⟦X⟧) : ℚ⟦X⟧ := mk fun k => coeff (w*k+v) f

theorem geomP_identity (c m : ℕ) : (1-Polynomial.X^c)*geomP c m=1-Polynomial.X^(c*m) := by
  induction m with
  | zero => simp [geomP]
  | succ m ih =>
    rw [geomP,sum_range_succ,mul_add,←geomP,ih,Nat.mul_succ,pow_add];ring

theorem ways_series_step (j : ℕ) : mk (ways (j+1))*(1-X^(2^(j+1)))=mk (ways j) := by
  ext n
  simp only [mul_sub,mul_one,map_sub,coeff_mul_X_pow',coeff_mk]
  by_cases h : 2^(j+1)≤n
  · rw [if_pos h]
    have eqn := ways_add j (n-2^(j+1))
    rw [Nat.sub_add_cancel h] at eqn
    linarith
  · simp [h,ways_small j n (by omega)]

theorem base_series : mk (ways 0)*(1-X)=1 := by
  ext n
  cases n with
  | zero => simp [mul_sub,ways]
  | succ n => simp [mul_sub,coeff_succ_mul_X,ways]

theorem ways_box (D j : ℕ) (hj : j≤D) :
    mk (ways j)*(1-X^(2^(D+1)))^(j+1)=(box D j:ℚ⟦X⟧) := by
  have ident (i : ℕ) (hi : i≤D+1) : (1-X^(2^i))*(geomP (2^i) (2^(D+1-i)):ℚ⟦X⟧)=1-X^(2^(D+1)) := by
    have h := congrArg (fun p : ℚ[X] => (p:ℚ⟦X⟧)) (geomP_identity (2^i) (2^(D+1-i)))
    simpa [Polynomial.coe_mul,Polynomial.coe_sub,Polynomial.coe_pow,←pow_add,Nat.add_sub_of_le hi] using h
  induction j with
  | zero =>
    rw [pow_one,←ident 0 (by omega)]
    simpa [←mul_assoc,base_series,box] 
  | succ j ih =>
    rw [pow_succ]
    nth_rw 2 [←ident (j+1) (by omega)]
    calc
      _ = (mk (ways (j+1))*(1-X^(2^(j+1))))*(1-X^(2^(D+1)))^(j+1)*
          (geomP (2^(j+1)) (2^(D+1-(j+1))):ℚ⟦X⟧) := by ring
      _ = _ := by rw [ways_series_step,ih (by omega)];simp [box,prod_range_succ,Polynomial.coe_mul]

theorem sect_step (w v : ℕ) (hv : v<w) (f : ℚ⟦X⟧) :
    sect w v (f*(1-X^w))=sect w v f*(1-X) := by
  ext k
  cases k with
  | zero => simp [sect,mul_sub,coeff_mul_X_pow',hv.not_ge]
  | succ k =>
    simp only [sect,coeff_mk,mul_sub,mul_one,map_sub,coeff_mul_X_pow',coeff_succ_mul_X]
    rw [Nat.mul_succ,if_pos (by omega),show w*k+w+v-w=w*k+v by omega]

theorem sect_pow (w v m : ℕ) (hv : v<w) (f : ℚ⟦X⟧) :
    sect w v (f*(1-X^w)^m)=sect w v f*(1-X)^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ,←mul_assoc,sect_step _ _ hv,ih,pow_succ,mul_assoc]

theorem section_box (D v : ℕ) (hv : v<2^D) :
    mk (fun k => ways D (2*(2^D*k+v)))*(1-X)^(D+1)=sect (2^(D+1)) (2*v) (box D D) := by
  have h : 2*v<2^(D+1) := by rw [pow_succ];omega
  rw [←ways_box D D le_rfl,sect_pow _ _ _ h];congr 1
  ext k;simp only [sect,coeff_mk]
  congr 1;rw [pow_succ];ring

end
end Conjectures.KurkovPartitions
