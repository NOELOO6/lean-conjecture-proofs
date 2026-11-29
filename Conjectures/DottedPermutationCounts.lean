import Conjectures.DottedPermutationDiagrams
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Perm

/-! # The finite sets counted by the decorated diagram model

An embedding assigns a distinct horizontal position to each ordinary rank.
Every unused position is a separator. With no separator the model is
equivalent to the original pattern-avoidance condition on ordinary permutations.
-/
namespace Conjectures.DottedPermutation
open Diagram
noncomputable section
open Classical

def dots {m N : ℕ} (p : Fin m ↪ Fin N) : Points :=
  Set.range fun i : Fin m => ((p i : ℕ), (i : ℕ))

def bars {m N : ℕ} (p : Fin m ↪ Fin N) : Bars :=
  {x | ∃ j : Fin N, (j : ℕ) = x ∧ j ∉ Set.range p}

def Count (m k : ℕ) : ℕ :=
  Nat.card {p : Fin m ↪ Fin (m+k) // Good (dots p) (bars p) ∅}

/-- Positions are indexed by rank. Every inversion must be extendible to
a 231 containing both of its original entries. -/
def Avoids {n : ℕ} (p : Equiv.Perm (Fin n)) : Prop :=
  ∀ a b : Fin n, b < a → p a < p b →
    (∃ z : Fin n, p z < p a ∧ b < z ∧ z < a) ∨
    (∃ z : Fin n, p a < p z ∧ p z < p b ∧ a < z)

theorem no_bars {n : ℕ} (p : Fin n ↪ Fin n) : bars p = ∅ := by
  ext x
  constructor
  · rintro ⟨j,_,hj⟩
    exact False.elim (hj (Finite.surjective_of_injective p.injective j))
  · simp

private theorem castLt {n : ℕ} {i j : Fin n} : ((i : ℕ) : ℤ) < (j : ℕ) ↔ i < j := by
  change (i.val : ℤ) < (j.val : ℤ) ↔ i.val < j.val
  exact Int.ofNat_lt

theorem unbarred_iff {n : ℕ} (p : Equiv.Perm (Fin n)) :
    Good (dots p.toEmbedding) (bars p.toEmbedding) ∅ ↔ Avoids p := by
  rw [no_bars]
  constructor
  · intro h a b hy hx
    rcases h _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ (castLt.mpr hx) (castLt.mpr hy) with
      ⟨_,he,_,_⟩|⟨_,he,_,_⟩|⟨_,⟨z,rfl⟩,h₁,h₂,h₃⟩|⟨_,⟨z,rfl⟩,h₁,h₂,h₃⟩
    · exact False.elim he
    · exact False.elim he
    · exact Or.inl ⟨z,castLt.mp h₁,castLt.mp h₂,castLt.mp h₃⟩
    · exact Or.inr ⟨z,castLt.mp h₁,castLt.mp h₂,castLt.mp h₃⟩
  · rintro h _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ hx hy
    rcases h a b (castLt.mp hy) (castLt.mp hx) with ⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨_,⟨z,rfl⟩,castLt.mpr h₁,castLt.mpr h₂,castLt.mpr h₃⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨_,⟨z,rfl⟩,castLt.mpr h₁,castLt.mpr h₂,castLt.mpr h₃⟩

def permOfEmbedding {n : ℕ} (p : Fin n ↪ Fin n) : Equiv.Perm (Fin n) :=
  Equiv.ofBijective p ⟨p.injective,Finite.surjective_of_injective p.injective⟩

theorem count_zero (n : ℕ) :
    Count n 0 = Nat.card {p : Equiv.Perm (Fin n) // Avoids p} := by
  have back (e : Fin n ↪ Fin n) : (permOfEmbedding e).toEmbedding=e := by ext i; rfl
  apply Nat.card_congr
  exact {
    toFun := fun p => ⟨permOfEmbedding p.1,(unbarred_iff _).mp (by simpa only [back] using p.2)⟩
    invFun := fun p => ⟨p.1.toEmbedding,(unbarred_iff _).mpr p.2⟩
    left_inv := fun _ => by apply Subtype.ext; ext; rfl
    right_inv := fun _ => by apply Subtype.ext; ext; rfl }

end
end Conjectures.DottedPermutation
