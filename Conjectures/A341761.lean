/-
The subword complexity polynomial

What is the leading-degree coefficient of the polynomial counting distinct contiguous
subwords across all words of a fixed length?

Shiyao Guo asked for the coefficient of xⁿ in the polynomial obtained by summing, over
all length-n words on an x-letter alphabet, the number of distinct nonempty contiguous
subwords. It is n(n+1)/2, including n = 0. The proof constructs the unique integer
polynomial from the actual words and verifies its value at every finite alphabet size.

Group the words by the equivalence relation recording which positions carry the same
letter. A pattern with k classes can be labeled in x(x−1)⋯(x−k+1) ways. The only degree-n
contribution comes from the all-distinct pattern, in which each of the n(n+1)/2
contiguous windows has different contents.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A341761.md
-/

import Conjectures.SubwordComplexity
import Mathlib.Data.Setoid.Basic
import Mathlib.Data.Fintype.CardEmbedding
import Mathlib.RingTheory.Polynomial.Pochhammer
import Mathlib.Algebra.Polynomial.Roots

/-! # The leading coefficient of Shiyao Guo's subword polynomial

Group words by their equality relation on the positions. For a fixed
relation with k classes, a word chooses an injection of those classes
into the alphabet. All such words have the same complexity, giving a
polynomial term in the falling factorial basis. Only the discrete
relation can contribute to degree n.
-/

namespace A341761
noncomputable section
open Finset Polynomial Conjectures.Subword
variable {n q : ℕ}

private noncomputable instance relations (n : ℕ) : Fintype (Setoid (Fin n)) := by
  classical
  let : Finite (Setoid (Fin n)) := Finite.of_injective
    (fun r : Setoid (Fin n) => r.r) fun _ _ h => Setoid.eq_iff_rel_eq.mpr h
  exact Fintype.ofFinite _

def total (n q : ℕ) : ℕ := ∑ w : Fin n → Fin q, complexity w

private abbrev label (r : Setoid (Fin n)) := @Quotient.mk'' _ r

private def fiberEquiv (r : Setoid (Fin n)) (q : ℕ) :
    {w : Fin n → Fin q // Setoid.ker w=r} ≃ (Quotient r ↪ Fin q) where
  toFun w := ⟨Quotient.lift w.val w.property.ge,
    (Setoid.lift_injective_iff_ker_eq_of_le w.property.ge).mpr w.property⟩
  invFun e := ⟨fun i => e (label r i), Setoid.ext fun _ _ => e.injective.eq_iff.trans Quotient.eq⟩
  left_inv _ := rfl
  right_inv e := by ext ⟨i⟩; rfl

def P (n : ℕ) : ℤ[X] :=
  ∑ r : Setoid (Fin n), C (complexity (label r) : ℤ) * descPochhammer ℤ (Nat.card (Quotient r))

theorem eval_P (n q : ℕ) : (P n).eval (q:ℤ) = total n q := by
  classical
  unfold P total
  push_cast
  rw [← (Equiv.sigmaFiberEquiv (Setoid.ker (α:=Fin n) (β:=Fin q))).sum_comp
    (fun w => (complexity w:ℤ)),Fintype.sum_sigma]
  rw [eval_finsetSum]
  apply sum_congr rfl
  intro r _
  rw [← (fiberEquiv r q).symm.sum_comp]
  simp only [eval_mul,eval_C,descPochhammer_eval_eq_descFactorial]
  have he (e : Quotient r ↪ Fin q) :
      complexity (((fiberEquiv r q).symm e).val) = complexity (label r) :=
    complexity_rename (label r) e
  simp only [Equiv.sigmaFiberEquiv_apply,he,sum_const,card_univ,nsmul_eq_mul]
  simp [Nat.card_eq_fintype_card,mul_comm]

theorem coefficient (n : ℕ) : (P n).coeff n = (n*(n+1)/2 : ℕ) := by
  classical
  unfold P
  rw [finsetSum_coeff,sum_eq_single (⊥ : Setoid (Fin n))]
  · rw [coeff_C_mul]
    have hb : Nat.card (Quotient (⊥ : Setoid (Fin n)))=n := by
      simpa using Nat.card_congr (Setoid.quotientBotEquiv (α:=Fin n))
    have hi : Function.Injective (label (⊥ : Setoid (Fin n))) :=
      fun _ _ h => Quotient.exact h
    have hc := (monic_descPochhammer ℤ n).coeff_natDegree
    rw [descPochhammer_natDegree] at hc
    rw [hb,hc,mul_one,complexity_injective _ hi]
  · intro r _ hr
    have hi : ¬ Function.Injective (label r) := by
      intro hi
      exact hr (by simpa using Setoid.ker_eq_bot_iff.mpr hi)
    have hs := Fintype.card_lt_of_surjective_not_injective (label r) Quotient.mk''_surjective hi
    rw [coeff_C_mul,coeff_eq_zero_of_natDegree_lt,mul_zero]
    simpa [Nat.card_eq_fintype_card,descPochhammer_natDegree] using hs
  · simp

theorem unique_polynomial (n : ℕ) (p : ℤ[X]) (hp : ∀ q : ℕ, p.eval (q:ℤ)=total n q) :
    p=P n := by
  apply Polynomial.eq_of_infinite_eval_eq
  apply (Set.infinite_range_of_injective (Nat.cast_injective (R:=ℤ))).mono
  rintro _ ⟨q,rfl⟩
  exact (hp q).trans (eval_P n q).symm

/-- The polynomial for each row and its coefficient are determined by the
actual subword counts at every finite alphabet size, including zero. -/
theorem conjecture (n : ℕ) :
    (∃ p : ℤ[X], ∀ q : ℕ, p.eval (q:ℤ) = total n q) ∧
    ∀ p : ℤ[X], (∀ q : ℕ, p.eval (q:ℤ) = total n q) →
      p.coeff n = (n*(n+1)/2 : ℕ) := by
  refine ⟨⟨P n,eval_P n⟩,?_⟩
  intro p hp
  rw [unique_polynomial n p hp,coefficient]

#print axioms conjecture
end
end A341761
