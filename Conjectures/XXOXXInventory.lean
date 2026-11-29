module

public import Conjectures.XXOXXBoxes
public import Conjectures.IntegerCoefficientLists
public import Mathlib.RingTheory.PowerSeries.NoZeroDivisors

/-! # Summing the chart generating functions

Multiplication by (1−x⁴) clears either ray denominator, since every
translation cost divides four. Clearing both factors leaves a finite
sum of explicit polynomials, checked by integer coefficient arithmetic.
-/

@[expose] public section
namespace Conjectures.XXOXX
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

private instance weightFinite (o : Base) (b : Box) (n : ℕ) : Finite {p : Contents b // weight o b p=n} := by
  let k := lead o b
  let w := @component (ray₁ b.2) (cap₁ b.2)
  let v := @component (ray₂ b.2) (cap₂ b.2)
  let F := {p : Contents b // w p.1+v p.2=n-k}
  haveI : Finite F := Graded.productFinite w v (n-k)
  let f (p : {p : Contents b // weight o b p=n}) : F := ⟨p.1,by
    have h : k+(w p.1.1+v p.1.2)=n := p.2; omega⟩
  exact Finite.of_injective f (fun _ _ h => Subtype.ext (congrArg (fun u : F => u.val) h))

theorem inventory (o : Base) : Graded.series (label o)=∑ b : Box,
    X^(lead o b)*(Graded.series (@component (ray₁ b.2) (cap₁ b.2))*
      Graded.series (@component (ray₂ b.2) (cap₂ b.2))) := by
  rw [← Graded.congr_series tiles (fun u => weight o u.1 u.2) (label o) (fun u => (tile_weight o u).symm),
    Graded.sigma_series]
  apply sum_congr rfl
  intro b _
  unfold weight
  rw [Graded.shift_series,Graded.product_series]

theorem cleared (o : Base) : D^2*Graded.series (label o)=∑ b : Box,
    X^(lead o b)*(axisFactor (cap₁ b.2) (ray₁ b.2)*axisFactor (cap₂ b.2) (ray₂ b.2)) := by
  rw [inventory,mul_sum]
  apply sum_congr rfl
  intro b _
  rw [← axis_factor,← axis_factor]
  ring

open Conjectures.IntegerPolynomial

def interpret : Coeffs → S
  | [] => 0
  | c::cs => (c:S)+X*interpret cs

private theorem interpret_add (a b : Coeffs) : interpret (add a b)=interpret a+interpret b := by
  induction a generalizing b with
  | nil => simp [add,interpret]
  | cons c cs ih =>
    cases b with
    | nil => simp [add,interpret]
    | cons d ds => simp only [add,interpret,Int.cast_add,ih]; ring

private theorem interpret_scale (c : ℤ) (a : Coeffs) : interpret (scale c a)=c*interpret a := by
  induction a with
  | nil => simp [scale,interpret]
  | cons d ds ih =>
    change (↑(c*d):S)+X*interpret (scale c ds)= (c:S)*((d:S)+X*interpret ds)
    rw [ih,Int.cast_mul]; ring

private theorem interpret_mul (a b : Coeffs) : interpret (mul a b)=interpret a*interpret b := by
  induction a with
  | nil => simp [mul,interpret]
  | cons c cs ih => simp only [mul,interpret_add,interpret_scale,interpret,Int.cast_zero,zero_add,ih]; ring

private theorem interpret_zero (a : Coeffs) (h : a.all (· == 0)=true) : interpret a=0 := by
  induction a with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.all_cons,Bool.and_eq_true,beq_iff_eq] at h
    simp [interpret,h.1,ih h.2]

private theorem interpret_eq (a b : Coeffs) (h : equal a b=true) : interpret a=interpret b := by
  induction a generalizing b with
  | nil => exact (interpret_zero b h).symm
  | cons c cs ih =>
    cases b with
    | nil => exact interpret_zero _ h
    | cons d ds =>
      simp only [equal,Bool.and_eq_true,beq_iff_eq] at h
      simp only [interpret,h.1,ih _ h.2]

def factorList (q : Fin 3) (r : Ray) : Coeffs :=
  if q=2 then if r.cost=1 then [1,1,1,1] else if r.cost=2 then [1,0,1] else [1]
  else [1,0,0,0,-1]

theorem interpret_factor (q : Fin 3) (r : Ray) : interpret (factorList q r)=axisFactor q r := by
  unfold factorList axisFactor short D
  split_ifs <;> simp [interpret] <;> ring

def shiftList : ℕ → Coeffs → Coeffs
  | 0,cs => cs
  | n+1,cs => 0::shiftList n cs

private theorem interpret_shift (n : ℕ) (cs : Coeffs) : interpret (shiftList n cs)=X^n*interpret cs := by
  induction n with
  | zero => simp [shiftList]
  | succ n ih => simp only [shiftList,interpret,Int.cast_zero,zero_add,ih,pow_succ']; ring

def piece (o : Base) (b : Box) : Coeffs :=
  shiftList (lead o b) (mul (factorList (cap₁ b.2) (ray₁ b.2)) (factorList (cap₂ b.2) (ray₂ b.2)))

def finiteSum : (n : ℕ) → (Fin n → Coeffs) → Coeffs
  | 0,_ => []
  | n+1,f => add (f 0) (finiteSum n (fun i => f i.succ))

private theorem interpret_sum (n : ℕ) (f : Fin n → Coeffs) :
    interpret (finiteSum n f)=∑ i,interpret (f i) := by
  induction n with
  | zero => simp [finiteSum,interpret]
  | succ n ih => rw [finiteSum,interpret_add,Fin.sum_univ_succ,ih]

def total (o : Base) : Coeffs :=
  finiteSum 6 fun t => add (piece o (t,none)) (finiteSum 12 fun f =>
    finiteSum 3 fun i => finiteSum 3 fun j => piece o (t,some (f,i,j)))

theorem interpret_total (o : Base) : interpret (total o)=D^2*Graded.series (label o) := by
  rw [cleared]
  simp only [total,interpret_sum,interpret_add,Fintype.sum_prod_type,Fintype.sum_option,
    piece,interpret_shift,interpret_mul,interpret_factor]

def numerator : Base → Coeffs := ![
  [1,9,28,33,33,24,6,-2],
  [1,8,22,38,32,25,11,-4,-2,1],
  [1,8,19,30,37,27,13,5,-6,-2]]

set_option maxHeartbeats 3000000 in
theorem totals (o : Base) : equal (total o) (mul [1,0,1] (numerator o))=true := by
  fin_cases o <;> decide +kernel

theorem series_formula (o : Base) : (1-X^2)*(1-X^4)*Graded.series (label o)=interpret (numerator o) := by
  have h:=interpret_eq _ _ (totals o)
  rw [interpret_total,interpret_mul] at h
  have e : interpret [1,0,1]=1+X^2 := by simp [interpret]; ring
  rw [e] at h
  have nz : (1+X^2:S)≠0 := by
    intro z
    have u:=congrArg constantCoeff z
    simp at u
  apply mul_left_cancel₀ nz
  unfold D at h
  linear_combination h

end
end Conjectures.XXOXX
