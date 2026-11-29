module

public import Conjectures.SelfCompositionPrimitive

/-! # Integral solutions and quotients of Hanna's self-composition equation

The exponent b + (b²−1)j has successor (b+1)((b−1)j+1).
The integral primitive therefore supplies the proposed quotient at
every index.
-/

@[expose] public section
namespace Conjectures.SelfComposition
open PowerSeries Reversion
open scoped PowerSeries

def degree (b j : ℕ) := (b*b-1)*j+b
def divisor (b j : ℕ) := (b-1)*j+1

def Conclusion (b : ℕ) : Prop :=
  (∃! a : PS ℚ,Defines b a) ∧
  ∀ a : PS ℚ,Defines b a → ∃ z : PS ℤ,map (Int.castRingHom ℚ) z=a ∧
    (∀ n : ℕ,(n:ZMod (b*b-1))≠b → coeff n z=0) ∧
    ∀ j : ℕ,(divisor b j:ℤ)∣coeff (degree b j) z

theorem all_powers {b : ℕ} (hb : 2≤b) : Conclusion b := by
  refine ⟨⟨canonical ℚ b,canonical_defines hb,fun _ h => canonical_unique hb h⟩,?_⟩
  intro a ha
  let z:=canonical ℤ b
  have hz : Defines b z:=canonical_defines hb
  exact ⟨z,(canonical_unique hb (map_defines (Int.castRingHom ℚ) hz)).trans (canonical_unique hb ha).symm,
    support_canonical hb,fun j => coeff_ratio hb hz j⟩

end Conjectures.SelfComposition
