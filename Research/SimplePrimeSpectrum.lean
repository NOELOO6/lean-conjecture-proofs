module
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.Data.Nat.PrimeFin
public import Mathlib.Data.Nat.Find
public import Mathlib.Tactic
@[expose] public section

namespace SimpleSpectrum
/-- Mazurov's finiteness theorem, in its corollary on group orders. -/
def FiniteSpectrumBound : Prop := ∀ P : Finset ℕ, ∃ M : ℕ,
  ∀ (G : Type) [Group G] [Finite G], IsSimpleGroup G → (∃ x y : G, x*y ≠ y*x) →
    (Nat.card G).primeFactors ⊆ P → Nat.card G ≤ M

/-- An increasing sequence of finite sets of bounded cardinality has a largest member. -/
theorem bounded_support (F : ℕ → Finset ℕ) (hF : Monotone F) {B : ℕ}
    (h : ∀ n, (F n).card ≤ B) : ∃ j, ∀ n, F n ⊆ F j := by
  classical
  let pred := fun b : ℕ => ∃ n, (F n).card = b
  have someVal : pred ((F 0).card) := ⟨0,rfl⟩
  obtain ⟨j,hj⟩ := Nat.findGreatest_spec (P := pred) (h 0) someVal
  refine ⟨j,fun n => ?_⟩
  rcases le_total n j with hn|hn
  · exact hF hn
  · have hn' := Nat.le_findGreatest (P := pred) (h n) (show pred (F n).card from ⟨n,rfl⟩)
    have eq := Finset.eq_of_subset_of_card_le (hF hn) (show (F n).card ≤ (F j).card by simpa [hj] using hn')
    exact eq.ge

/-- The strictly ascending version of MathOverflow 441151 follows immediately from the fixed-spectrum theorem. -/
theorem no_chain (known : FiniteSpectrumBound) :
    ¬ ∃ (S : ℕ → Type) (_ : ∀ k, Group (S k)) (_ : ∀ k, Finite (S k)),
      (∀ k, IsSimpleGroup (S k) ∧ ∃ a b : S k, a*b ≠ b*a) ∧
      (∀ k, ∃ f : S k →* S (k+1), Function.Injective f ∧ ¬ Function.Surjective f) ∧
      ∃ B : ℕ, ∀ k, (Nat.card (S k)).primeFactors.card ≤ B := by
  classical
  rintro ⟨S,grp,fin,sim,inc,B,bd⟩
  let F := fun n => (Nat.card (S n)).primeFactors
  have mono : Monotone F := monotone_nat_of_le_succ fun n => by
    obtain ⟨f,hf,_⟩ := inc n
    exact Nat.primeFactors_mono (Subgroup.card_dvd_of_injective f hf) Nat.card_pos.ne'
  obtain ⟨j,hj⟩ := bounded_support F mono bd
  obtain ⟨M,hM⟩ := known (F j)
  have step (n : ℕ) : Nat.card (S n) < Nat.card (S (n+1)) := by
    obtain ⟨f,hf,hn⟩ := inc n
    letI := Fintype.ofFinite (S n)
    letI := Fintype.ofFinite (S (n+1))
    simpa only [Nat.card_eq_fintype_card] using Fintype.card_lt_of_injective_not_surjective f hf hn
  have grow : ∀ n, n ≤ Nat.card (S n) := by
    intro n
    induction n with
    | zero => omega
    | succ n ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (step n))
  have bound := hM (S (M+1)) (sim _).1 (sim _).2 (hj _)
  have := grow (M+1)
  omega
end SimpleSpectrum
