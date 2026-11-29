module

public import Mathlib.RingTheory.PowerSeries.Expand
public import Mathlib.RingTheory.MvPowerSeries.Expand
public import Mathlib.FieldTheory.Finite.Basic

/-! # Squaring a formal series over the field of two elements -/

@[expose] public section
namespace Conjectures.Hanna.Binary
open PowerSeries
open scoped PowerSeries
noncomputable section

abbrev R := (ZMod 2)⟦X⟧
abbrev E := expand 2 (by decide : (2:ℕ)≠0) (R := ZMod 2)
theorem two_zero : (2:R)=0 := by
  rw [← map_ofNat (C (R := ZMod 2)) 2,show (2:ZMod 2)=0 by decide,map_zero]

theorem square (v : R) : v^2=E v := by
  have h := MvPowerSeries.map_frobenius_expand (R := ZMod 2) (f := v) 2 (by decide)
  rw [ZMod.frobenius_zmod,MvPowerSeries.map_id] at h
  exact h.symm

theorem double_pow (v : R) (k : ℕ) : v^(2*k)=E (v^k) := by
  rw [mul_comm,pow_mul,square]

end
end Conjectures.Hanna.Binary
