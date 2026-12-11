import SmallAutomata
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Tactic.LinearCombination

namespace A372846.CarryGeometry
open A372846.SmallAutomata A372846.SuffixValues
open scoped goldenRatio

/-- Coefficients of the algebraic integer recovered from D(z),D(gz). -/
def constant (s : Raw) : ℤ := 2*s.e-3*s.d
def linear (s : Raw) : ℤ := 2*s.d-s.e
noncomputable def embed (t : ℝ) (s : Raw) : ℝ := (constant s:ℝ)+linear s*t

theorem embed_step {t : ℝ} (ht : t^2=t+1) (n : ℕ) (s : Raw) (c : Digit) :
    embed t (advance n s c)=t*embed t s+delta n c := by
  unfold embed constant linear advance
  push_cast
  linear_combination ((s.e:ℝ)-2*s.d)*ht

private theorem fibCarry_linear (s : Raw) (r : ℕ) :
    fibCarry s.d s.e r=Nat.fib (r+2)*constant s+Nat.fib (r+3)*linear s := by
  induction r using Nat.twoStepInduction with
  | zero => simp [fibCarry,Nat.fib,constant,linear]; ring
  | one => simp [fibCarry,Nat.fib,constant,linear]; ring
  | more r hi hj =>
    rw [fibCarry,hi,hj]
    change _ + (↑(Nat.fib (r+3))*constant s+↑(Nat.fib (r+4))*linear s) =
      ↑(Nat.fib (r+4))*constant s+↑(Nat.fib (r+5))*linear s
    have e4 : Nat.fib (r+4) = Nat.fib (r+2)+Nat.fib (r+3) := Nat.fib_add_two
    have e5 : Nat.fib (r+5) = Nat.fib (r+3)+Nat.fib (r+4) := Nat.fib_add_two
    simp only [e5,e4,Nat.cast_add]
    ring

/-- Equation (1) of the manuscript, with the exact last-digit carry semantics. -/
theorem binet_carry (s : Raw) (r : ℕ) :
    (fibCarry s.d s.e r:ℝ) =
      (φ^(r+2)*embed φ s - ψ^(r+2)*embed ψ s)/Real.sqrt 5 := by
  rw [fibCarry_linear]
  push_cast
  rw [Real.coe_fib_eq,Real.coe_fib_eq]
  unfold embed
  rw [show r+3=r+2+1 by omega,pow_succ,pow_succ]
  ring

/-- The conjugate window depends on whether the last digit is one. -/
def window : Bool → ℝ → Prop
  | false, x => -1<x ∧ x < -ψ
  | true, x => -ψ<x ∧ x < φ

theorem window_wide {a : Bool} {x : ℝ} (h : window a x) : -1<x ∧ x<φ := by
  have hn := Real.goldenConj_neg
  have hg := Real.goldenRatio_add_goldenConj
  cases a <;> simp only [window] at h <;> constructor <;> linarith [h.1,h.2]

theorem window_step {a c : Bool} {x : ℝ} (h : window a x)
    (ok : ¬(a=true ∧ c=true)) : window c (ψ*x+c.toNat) := by
  have hn := Real.goldenConj_neg
  have hg := Real.goldenRatio_add_goldenConj
  have hprod := Real.goldenConj_mul_goldenRatio
  have hsq := Real.goldenConj_sq
  have hw := window_wide h
  have upper := mul_lt_mul_of_neg_left hw.1 hn
  cases c with
  | false =>
    have lower := mul_lt_mul_of_neg_left hw.2 hn
    simp only [window,Bool.toNat_false,Nat.cast_zero,add_zero]
    constructor <;> nlinarith
  | true =>
    have ha : a=false := by cases a <;> simp_all
    subst a
    have lower := mul_lt_mul_of_neg_left h.2 hn
    simp only [window,Bool.toNat_true,Nat.cast_one]
    constructor <;> nlinarith

def readDigits (t x : ℝ) (w : List Bool) : ℝ :=
  w.foldl (fun z d => t*z+d.toNat) x

theorem read_window (w : List Bool) (a : Bool) (x : ℝ) (h : window a x)
    (ok : Valid (a::w)) : window (w.getLastD a) (readDigits ψ x w) := by
  induction w generalizing a x with
  | nil => simpa [readDigits] using h
  | cons c w ih =>
    have bits := (valid_double a c w).mp ok
    simpa only [readDigits,List.getLastD_cons,List.foldl_cons] using ih c _ (window_step h bits.1) bits.2

def readRaw (n : ℕ) (s : Raw) (w : List Digit) : Raw := w.foldl (advance n) s

theorem read_embed {t : ℝ} (ht : t^2=t+1) (n : ℕ) (w : List Digit) (s : Raw)
    (x y : ℝ) (hs : embed t s=y-(n:ℝ)*x) :
    embed t (readRaw n s w) =
      readDigits t y (w.map Prod.snd) - (n:ℝ)*readDigits t x (w.map Prod.fst) := by
  induction w generalizing s x y with
  | nil => simpa [readRaw,readDigits] using hs
  | cons c w ih =>
    apply ih
    rw [embed_step ht,hs]
    unfold delta
    push_cast
    ring

/-- Every carry obtained from a valid prefix pair lies in the difference of
the two explicit open conjugate windows. -/
theorem reachable_conjugate (n : ℕ) (w : List Digit)
    (hx : Valid (w.map Prod.fst)) (hy : Valid (w.map Prod.snd)) :
    ∃ x y : ℝ, window ((w.map Prod.fst).getLastD false) x ∧
      window ((w.map Prod.snd).getLastD false) y ∧
      embed ψ (readRaw n origin w)=y-(n:ℝ)*x := by
  have zero : window false 0 := ⟨by norm_num,by linarith [Real.goldenConj_neg]⟩
  refine ⟨_,_,read_window _ false 0 zero ((valid_false_cons _).mpr hx),
    read_window _ false 0 zero ((valid_false_cons _).mpr hy),?_⟩
  exact read_embed Real.goldenConj_sq n w origin 0 0 (by simp [embed,origin,constant,linear])

end A372846.CarryGeometry
