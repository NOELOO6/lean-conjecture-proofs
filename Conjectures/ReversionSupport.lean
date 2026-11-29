module

public import Conjectures.ReversionFixedPoint
public import Mathlib.Data.ZMod.Basic

/-! # Sparse exponents of the defining generating series -/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries Finset
open scoped PowerSeries
noncomputable section
variable {R : Type*} [CommRing R]

def Supported (m : ℕ) (c : ZMod m) (f : PS R) : Prop :=
  ∀ n : ℕ,(n:ZMod m)≠c → coeff n f=0

theorem supported_zero (m : ℕ) (c : ZMod m) : Supported m c (0:PS R) := by intro n _; simp
theorem supported_X (m : ℕ) : Supported m 1 (X:PS R) := by
  intro n h; rw [coeff_X,if_neg (by rintro rfl; exact h (by simp))]
theorem supported_one (m : ℕ) : Supported m 0 (1:PS R) := by
  intro n h; rw [coeff_one,if_neg (by rintro rfl; exact h (by simp))]
theorem supported_add {m : ℕ} {c : ZMod m} {a b : PS R} (ha : Supported m c a) (hb : Supported m c b) :
    Supported m c (a+b) := by intro n h; simp [ha n h,hb n h]
theorem supported_sub {m : ℕ} {c : ZMod m} {a b : PS R} (ha : Supported m c a) (hb : Supported m c b) :
    Supported m c (a-b) := by intro n h; simp [ha n h,hb n h]
theorem supported_scale {m : ℕ} {c : ZMod m} {a : PS R} (r : R) (h : Supported m c a) :
    Supported m c (C r*a) := by intro n hn; rw [coeff_C_mul,h _ hn,mul_zero]

theorem supported_mul {m : ℕ} {c d : ZMod m} {a b : PS R} (h : Supported m c a) (g : Supported m d b) :
    Supported m (c+d) (a*b) := by
  intro n hn
  rw [coeff_mul]
  apply sum_eq_zero
  rintro ⟨i,j⟩ hij
  have e : i+j=n := mem_antidiagonal.mp hij
  by_cases h₀ : (i:ZMod m)=c
  · have h₁ : (j:ZMod m)≠d := fun k => hn (by rw [← e,Nat.cast_add,h₀,k])
    simp [g j h₁]
  · simp [h i h₀]

theorem supported_pow {m : ℕ} {c : ZMod m} {a : PS R} (h : Supported m c a) (k : ℕ) :
    Supported m (c*k) (a^k) := by
  induction k with
  | zero => simpa using (supported_one (R:=R) m)
  | succ k ih => simpa only [pow_succ,Nat.cast_succ,mul_add,mul_one] using supported_mul ih h

theorem supported_comp {m : ℕ} {c : ZMod m} {a f : PS R} (ha : Vanish a)
    (h : Supported m 1 a) (g : Supported m c f) : Supported m c (subst a f) := by
  intro n hn
  rw [coeff_comp _ _ ha]
  apply sum_eq_zero
  intro j _
  by_cases hc : (j:ZMod m)=c
  · have hp : (n:ZMod m)≠1*j := by simpa [hc] using hn
    rw [supported_pow h j n hp,mul_zero]
  · rw [g j hc,zero_mul]

theorem canonical_support (k : ℕ) :
    Supported (2*k) 1 (canonical R k).1 ∧ Supported (2*k) 2 (canonical R k).2 := by
  let m:=2*k
  have factor : (2:ZMod m)*(k:ZMod m)=0 := by
    change (2:ZMod (2*k))*(k:ZMod (2*k))=0
    simpa only [Nat.cast_mul,Nat.cast_ofNat] using ZMod.natCast_self (2*k)
  have h (n : ℕ) : Supported m 1 (approximant R k n).1 ∧ Supported m 2 (approximant R k n).2 := by
    induction n with
    | zero => exact ⟨supported_zero _ _,supported_zero _ _⟩
    | succ n h =>
      obtain ⟨ha,hb⟩ := h
      have hz:=(approx_normal (R:=R) k n).1
      have ca:=supported_comp hz ha ha
      have cb:=supported_comp hz ha hb
      constructor
      · apply supported_add (supported_X _)
        apply supported_scale
        simpa only [factor,add_zero] using supported_mul ca (supported_pow cb k)
      · apply supported_add
        · apply supported_sub
          · simpa using supported_pow (supported_X (R:=R) m) 2
          · simpa using supported_pow (supported_sub ha (supported_X m)) 2
        · simpa only [Nat.cast_add,Nat.cast_one,mul_add,mul_one,factor,zero_add] using supported_pow cb (k+1)
  constructor
  · intro n hn; simp only [canonical,coeff_mk]; exact (h (n+1)).1 n hn
  · intro n hn; simp only [canonical,coeff_mk]; exact (h (n+1)).2 n hn

end
end Conjectures.Reversion
