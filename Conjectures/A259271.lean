module

public import Conjectures.ReversionIntegers
public import Conjectures.ReversionResidues

/-! # Odd coefficients in Hanna’s integral reversion series

Proves that the integral coefficient of the second series at degree 2n
is odd precisely when n is a power of two. Hanna calls the second
component A in this entry and writes the first as half its derivative.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries
open scoped PowerSeries Classical
noncomputable section

theorem hanna259271 : (∃! p : Pair ℚ, Defines 1 p) ∧
    ∀ p : Pair ℚ, Defines 1 p → ∃ a b : ℤ⟦X⟧,
      p.1=map (Int.castRingHom ℚ) a ∧ p.2=map (Int.castRingHom ℚ) b ∧
      (∀ n : ℕ,(n:ZMod 2)≠1 → coeff n a=0) ∧
      (∀ n : ℕ,(n:ZMod 2)≠2 → coeff n b=0) ∧
      ∀ n : ℕ, 0<n → (((coeff (2*n) b:ℤ):ZMod 2)=1 ↔ ∃ j : ℕ,n=2^j) := by
  refine ⟨unique_rational 1 (by decide),?_⟩
  intro p hp
  have h:=integer_origin (by decide : 0<1) hp
  let g := canonical ℤ 1
  refine ⟨g.1,g.2,congrArg Prod.fst h,congrArg Prod.snd h,(canonical_support 1).1,(canonical_support 1).2,?_⟩
  intro n _
  change ((coeff (2*n) (canonical ℤ 1).2:ℤ):ZMod 2)=1 ↔ _
  letI : Fact (Nat.Prime (1+1)) := ⟨by decide⟩
  rw [integer_residue 1 (by decide)]
  classical
  have e : (∃ j : ℕ,2*n=2*(1+1)^j) ↔ ∃ j : ℕ,n=2^j := by
    constructor <;> rintro ⟨j,h⟩
    · exact ⟨j,by change 2*n=2*2^j at h; omega⟩
    · exact ⟨j,by rw [h]⟩
  by_cases yes : ∃ j : ℕ,n=2^j
  · simp [e.mpr yes,yes]
  · simp [fun h => yes (e.mp h),yes]

#print axioms hanna259271
end
end Conjectures.Reversion
