module

public import Conjectures.KimberlingSubstitution
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum

/-! # A contracting discrepancy for every prefix -/

@[expose] public section
namespace Conjectures.KimberlingWord
open List
noncomputable section

def s : ℝ := (Real.sqrt 13-1)/2
def r : ℝ := (5+Real.sqrt 13)/2
def err (a : List Bool) : ℝ := a.length - s*a.count true

theorem slope : (5:ℝ)/4<s ∧ s<4/3 ∧ s^2+s=3 := by
  have a:=Real.sq_sqrt (show (0:ℝ)≤13 by norm_num)
  have b:=Real.sqrt_nonneg (13:ℝ)
  unfold s
  constructor
  · nlinarith
  constructor <;> nlinarith

theorem err_append (a b : List Bool) : err (a++b) = err a + err b := by
  simp [err];ring

theorem err_image (a : List Bool) : err (morph a) = (1-s)*err a := by
  rw [err,err,image_length,image_ones]
  push_cast
  have h := congrArg (fun t : ℝ => (a.count true : ℝ)*t) slope.2.2
  nlinarith

theorem contracted {x : ℝ} (h : -1<x ∧ x<1) :
    -(1:ℝ)/3 < (1-s)*x ∧ (1-s)*x < 1/3 := by
  have hn : 1-s<0 := by linarith [slope.1]
  constructor
  · linarith [mul_lt_mul_of_neg_left h.2 hn,slope.2.1]
  · linarith [mul_lt_mul_of_neg_left h.1 hn,slope.2.1]

theorem prefix_err (t : ℕ) (p : List Bool) (hp : p <+: iter t) :
    -1 < err p ∧ err p < 1 := by
  induction t generalizing p with
  | zero =>
    have h : p = [] ∨ p = [true] := by
      have eq:=List.prefix_iff_eq_take.mp hp
      cases h : p.length with
      | zero => exact Or.inl (by simpa using h)
      | succ k => exact Or.inr (by simpa [h,iter] using eq)
    rcases h with rfl|rfl <;> norm_num [err] <;> constructor <;> linarith [slope.1,slope.2.1]
  | succ t ih =>
    obtain ⟨a,b,pa,fr,eq⟩:=cut (iter t) p.length
    have ep : p=morph a++b := (List.prefix_iff_eq_take.mp hp).trans eq
    rw [ep,err_append,err_image]
    have h:=contracted (ih a pa)
    unfold err at h
    rcases fr with rfl|rfl|rfl|rfl <;> norm_num [err] at ⊢ <;>
      constructor <;> linarith [slope.1,slope.2.1]

theorem one_bound {j v : ℕ} (hv : occurs true j v) : -1 < j*s-v ∧ j*s-v < 1 := by
  obtain ⟨t,a,z,e,h,len⟩:=hv
  have hp : a++[true] <+: iter t := ⟨z,by simp [e]⟩
  have q:=prefix_err t _ hp
  rw [← h,← len]
  simp [err] at q
  push_cast
  constructor <;> linarith

end
end Conjectures.KimberlingWord
