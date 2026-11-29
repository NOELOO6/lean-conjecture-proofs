module

public import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Fixed points of coefficientwise contracting maps

If agreement through degree n−1 implies that the next iterates agree through
degree n, iteration starting at zero determines a unique formal power series.
-/

@[expose] public section
namespace Conjectures.SeriesFixedPoint
open PowerSeries
open scoped PowerSeries
noncomputable section
variable {R : Type*} [CommRing R]

abbrev Agree (n : ℕ) (a b : R⟦X⟧) := X^n ∣ a-b

theorem coefficients (n : ℕ) (a b : R⟦X⟧) :
    Agree n a b ↔ ∀ i<n, coeff i a=coeff i b := by
  simp only [Agree,X_pow_dvd_iff,map_sub,sub_eq_zero]

def approximant (f : R⟦X⟧ → R⟦X⟧) : ℕ → R⟦X⟧
  | 0 => 0
  | n+1 => f (approximant f n)

def limit (f : R⟦X⟧ → R⟦X⟧) : R⟦X⟧ := mk fun n => coeff n (approximant f (n+1))

def Contracting (f : R⟦X⟧ → R⟦X⟧) := ∀ n a b, Agree n a b → Agree (n+1) (f a) (f b)

private theorem consecutive {f : R⟦X⟧ → R⟦X⟧} (hf : Contracting f) (n : ℕ) :
    Agree n (approximant f n) (approximant f (n+1)) := by
  induction n with
  | zero => simp [Agree]
  | succ n h => exact hf n _ _ h

private theorem close {f : R⟦X⟧ → R⟦X⟧} (hf : Contracting f) (n : ℕ) :
    Agree n (approximant f n) (limit f) := by
  apply (coefficients ..).mpr
  intro i hi
  rw [limit,coeff_mk]
  induction n,hi using Nat.le_induction with
  | base => rfl
  | succ n hn ih => exact (((coefficients ..).mp (consecutive hf n)) i hn).symm.trans ih

theorem fixed {f : R⟦X⟧ → R⟦X⟧} (hf : Contracting f) : limit f=f (limit f) := by
  ext n
  change coeff n (mk _) = _
  rw [coeff_mk]
  exact (coefficients ..).mp (hf n _ _ (close hf n)) n (by omega)

theorem unique {f : R⟦X⟧ → R⟦X⟧} (hf : Contracting f) {a : R⟦X⟧} (ha : a=f a) :
    a=limit f := by
  have h (n : ℕ) : Agree n a (limit f) := by
    induction n with
    | zero => simp [Agree]
    | succ n ih => simpa only [← ha, ← fixed hf] using hf n _ _ ih
  ext n
  exact (coefficients ..).mp (h (n+1)) n (by omega)

end
end Conjectures.SeriesFixedPoint
