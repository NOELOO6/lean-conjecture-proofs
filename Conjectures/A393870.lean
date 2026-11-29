module

public import Conjectures.HannaDyadicFlow

/-! # A393870: integrality and oddness of Hanna's iteration coefficients

The canonical solution over the odd-denominator rationals reduces to
x/(1−x) modulo two. Given integral earlier coefficients, the defining
iteration equation makes 2ⁿ times the next rational coefficient integral.
Bézout therefore shows the coefficient is an integer. This proves both
observations for every positive index, as well as existence and uniqueness.
-/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries
open scoped PowerSeries
open Conjectures.Reversion Conjectures.OddDenominators
noncomputable section

theorem canonical_integral (d : ℕ) : ∃ z : ℤ, coeff d canonical=(z:ℚ) := by
  induction d using Nat.strong_induction_on with
  | h d ih =>
    rcases d with _|d
    · exact ⟨0,by simpa [coeff_zero_eq_constantCoeff_apply] using canonical_defines.1.1⟩
    rcases d with _|d
    · exact ⟨1,by simpa using canonical_defines.1.2⟩
    rcases d with _|d
    · exact ⟨1,by simpa using canonical_defines.2.1⟩
    let n := d+1
    let D := n+2
    let z (j : ℕ) : ℤ := if hj : j<D then (ih j hj).choose else 0
    let g : ℤ⟦X⟧ := mk z
    let φ := Int.castRingHom ℚ
    let b := map φ g
    have cl : Close D canonical b := by
      apply (close_iff ..).mpr
      intro j hj
      change coeff j canonical=coeff j (map φ (mk z))
      rw [coeff_map,coeff_mk]
      simpa [φ,z,hj] using (ih j hj).choose_spec
    have b0 : coeff 0 b=0 := by
      rw [←(close_iff ..).mp cl 0 (by dsimp [D,n];omega),coeff_zero_eq_constantCoeff_apply]
      exact canonical_defines.1.1
    have bt : Tangent b := ⟨by change constantCoeff b=0; rw [←coeff_zero_eq_constantCoeff_apply];exact b0,
      ((close_iff ..).mp cl 1 (by dsimp [D,n];omega)).symm.trans canonical_defines.1.2⟩
    have gz : Vanish g := by
      change (φ (coeff 0 g))=0 at b0
      change ((coeff 0 g : ℤ):ℚ)=0 at b0
      change constantCoeff g=0
      rw [←coeff_zero_eq_constantCoeff_apply];exact_mod_cast b0
    have bD : coeff D b=0 := by simp [b,g,z,coeff_map]
    have it (k : ℕ) : coeff k (iterate b (2^n))=((coeff k (iterate g (2^n)):ℤ):ℚ) := by
      rw [show iterate b (2^n)=map φ (iterate g (2^n)) from (map_iter φ gz _).symm,coeff_map]
      rfl
    have low := (close_iff ..).mp (iter_close canonical_defines.1 bt D cl (2^n)) (n+1) (by dsimp [D];omega)
    have eq := iter_difference canonical_defines.1 bt D (by dsimp [D];omega) cl (2^n)
    rw [bD,sub_zero,canonical_defines.2.2 n (by dsimp [n];omega),low,it,it] at eq
    push_cast at eq
    let w : ℤ := (n:ℤ)*2^n*coeff (n+1) (iterate g (2^n))-coeff D (iterate g (2^n))
    have scaled : ((coeff D localSeries:Local):ℚ)*2^n=(w:ℚ) := by
      change coeff D canonical*2^n=(w:ℚ)
      dsimp [w];push_cast;linear_combination -eq
    exact integral_of_scaled (coeff D localSeries) n w scaled

theorem canonical_odd (k : ℕ) : ∃ z : ℤ, Odd z ∧ coeff (k+1) canonical=(z:ℚ) := by
  obtain ⟨z,hz⟩ := canonical_integral (k+1)
  obtain ⟨q,hq⟩ := local_odd k
  refine ⟨z,odd_integer z q ?_,hz⟩
  have h := congrArg ringOf.subtype hq
  change ((coeff (k+1) localSeries:Local):ℚ)-1=2*(q:ℚ) at h
  change ((coeff (k+1) localSeries:Local):ℚ)=(z:ℚ) at hz
  linarith

theorem hanna_iteration : (∃! f : ℚ⟦X⟧, Defines f) ∧
    ∀ f : ℚ⟦X⟧, Defines f → ∀ k : ℕ, ∃ z : ℤ, Odd z ∧ coeff (k+1) f=(z:ℚ) := by
  refine ⟨⟨canonical,canonical_defines,fun f hf => unique_defined hf canonical_defines⟩,?_⟩
  intro f hf k
  rw [unique_defined hf canonical_defines]
  exact canonical_odd k

end
end Conjectures.TranslationFlow
