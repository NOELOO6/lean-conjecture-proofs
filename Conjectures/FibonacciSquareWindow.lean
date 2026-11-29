module

public import Conjectures.FibonacciCylinders
public import Mathlib.Data.Nat.Sqrt

/-! # Comparing square roots with consecutive Fibonacci ratios -/

@[expose] public section
namespace Conjectures.FibonacciCF

noncomputable def fracRoot (m : ℕ) : ℝ := Real.sqrt m-(m.sqrt:ℝ)

def oval (p q : ℤ) := p^2+p*q-q^2

theorem oval_next (p q : ℤ) : oval q (p+q) = -oval p q := by unfold oval;ring

theorem fib_oval (n : ℕ) :
    oval (Nat.fib n) (Nat.fib (n+1)) = -1 ∨ oval (Nat.fib n) (Nat.fib (n+1)) = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.fib_add_two (n:=n),Nat.cast_add,oval_next]
    rcases ih with h|h <;> rw [h] <;> norm_num

theorem fraction_data {m : ℕ} (hm : ¬IsSquare m) :
    0 < m.sqrt ∧ 0 < fracRoot m ∧ fracRoot m < 1 ∧ Irrational (fracRoot m) := by
  have irr:=irrational_sqrt_natCast_iff.mpr hm
  have mpos : 0 < m := by
    by_contra! zero
    have eq : m=0 := by omega
    exact hm ⟨0,eq⟩
  have a : 0 < m.sqrt := Nat.le_sqrt.mpr (by omega)
  have low : (m.sqrt:ℝ)^2 ≤ m := by exact_mod_cast Nat.sqrt_le' m
  have high : (m:ℝ) < ((m.sqrt:ℝ)+1)^2 := by exact_mod_cast Nat.lt_succ_sqrt' m
  have sq:=Real.sq_sqrt (by positivity : (0:ℝ) ≤ m)
  have pos:=Real.sqrt_nonneg (m:ℝ)
  have sub : Irrational (fracRoot m) := irr.sub_natCast _
  refine ⟨a,?_,?_,sub⟩
  · apply lt_of_le_of_ne _ sub.ne_zero.symm
    unfold fracRoot
    nlinarith [Nat.cast_nonneg (α:=ℝ) m.sqrt]
  · unfold fracRoot
    nlinarith [Nat.cast_nonneg (α:=ℝ) m.sqrt]

def width (m : ℕ) : ℤ := 2*(m.sqrt:ℤ)-1
def height (m : ℕ) : ℤ := (m:ℤ)-(m.sqrt:ℤ)^2-1

private theorem signed_identity (m : ℕ) (p q : ℤ) (hq : 0 < q) :
    ((q*(height m*q-width m*p)-oval p q:ℤ):ℝ)=
      (q:ℝ)^2*(fracRoot m-(p:ℝ)/q)*(Real.sqrt m+m.sqrt+(p:ℝ)/q) := by
  have sq:=Real.sq_sqrt (by positivity : (0:ℝ) ≤ m)
  have pos : (q:ℝ)≠0 := by exact_mod_cast hq.ne'
  unfold height width oval fracRoot
  push_cast
  field_simp
  nlinarith only [sq,congrArg (fun x : ℝ => x*(q:ℝ)^2) sq]

theorem lower_endpoint (m : ℕ) (p q : ℤ) (ha : 0 < m.sqrt) (hp : 0 ≤ p) (hq : 0 < q)
    (h : oval p q= -1) :
    (p:ℝ)/q < fracRoot m ↔ width m*p ≤ height m*q := by
  have qr : (0:ℝ)<q := by exact_mod_cast hq
  have pr : (0:ℝ)≤p := by exact_mod_cast hp
  have ar : (0:ℝ)<m.sqrt := by exact_mod_cast ha
  have positive : (0:ℝ) < Real.sqrt m+m.sqrt+(p:ℝ)/q := by positivity
  have sign : (0:ℤ) < q*(height m*q-width m*p)-oval p q ↔ (p:ℝ)/q < fracRoot m := by
    rw [← Int.cast_lt (R:=ℝ),Int.cast_zero,signed_identity _ _ _ hq,
      mul_pos_iff_of_pos_right positive,mul_pos_iff_of_pos_left (sq_pos_of_pos qr),sub_pos]
  rw [← sign,h]
  constructor
  · intro lt
    by_contra! bad
    have := Int.mul_le_mul_of_nonneg_left (show height m*q-width m*p ≤ -1 by omega) hq.le
    nlinarith
  · intro ge
    have := mul_nonneg hq.le (sub_nonneg.mpr ge)
    omega

theorem upper_endpoint (m : ℕ) (p q : ℤ) (ha : 0 < m.sqrt) (hp : 0 ≤ p) (hq : 0 < q)
    (h : oval p q=1) :
    fracRoot m < (p:ℝ)/q ↔ height m*q ≤ width m*p := by
  have qr : (0:ℝ)<q := by exact_mod_cast hq
  have pr : (0:ℝ)≤p := by exact_mod_cast hp
  have ar : (0:ℝ)<m.sqrt := by exact_mod_cast ha
  have positive : (0:ℝ) < Real.sqrt m+m.sqrt+(p:ℝ)/q := by positivity
  have sign : q*(height m*q-width m*p)-oval p q < (0:ℤ) ↔ fracRoot m < (p:ℝ)/q := by
    rw [← Int.cast_lt (R:=ℝ),Int.cast_zero,signed_identity _ _ _ hq,
      mul_neg_iff,mul_neg_iff]
    have hs:=sq_pos_of_pos qr
    constructor
    · rintro (⟨_,hp⟩|⟨hh,_⟩)
      · linarith
      · rcases hh with ⟨_,h⟩|⟨h,_⟩ <;> linarith
    · intro lt;exact Or.inr ⟨Or.inl ⟨hs,sub_neg.mpr lt⟩,positive⟩

  rw [← sign,h]
  constructor
  · intro lt
    by_contra! bad
    have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ height m*q-width m*p by omega) hq.le
    nlinarith
  · intro ge
    have := mul_nonpos_of_nonneg_of_nonpos hq.le (sub_nonpos.mpr ge)
    omega

end Conjectures.FibonacciCF
