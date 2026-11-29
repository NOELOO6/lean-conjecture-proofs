/-
Generating functions for the INRIA set grammar

How do the distinct branches in the INRIA set grammar determine the generating function
for its objects?

A grammar object is a finite set of distinct branches. Each branch consists of a nonempty
unary string and a child object. Seiichi Manyama conjectured two formulas for the first
differences of the branch counts.

Lean proves that the differences count objects, constructs every object as a unique
finite set, and proves Manyama’s double product by grouping branches by their weights.
Taking the formal logarithm gives the exponential formula. Both infinite expressions
stabilize coefficient by coefficient. Vladeta Jovovic and Ilya Gutkovskiy had previously
listed the corresponding product and exponential for the branch series.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A052870.md
-/

module

public import Conjectures.GrammarLogSum

/-! # Manyama's two generating functions for the INRIA set grammar

An object is a finite set of branches, and a branch consists of a
nonempty unary string and an object. The coefficient sequence is the
first difference of the number of branches of successive weights.
Both infinite expressions are interpreted by coefficient stabilization.
-/

@[expose] public section
namespace Conjectures.SetGrammar
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

/-- The binary digits of t specify its distinct branches. Unpairing a
branch recovers the length of the unary string minus one and the code
of its child object. -/
def grammar (m : ℕ → ℕ) : Prop := ∀ t, m t =
  ∑ b ∈ Finset.equivBitIndices t, ((Nat.unpair b).1+1+m (Nat.unpair b).2)
def branches (m : ℕ → ℕ) (n : ℕ) := Nat.card {b : ℕ //
  (Nat.unpair b).1+1+m (Nat.unpair b).2=n}
def differences (m : ℕ → ℕ) (n : ℕ) := branches m (n+1)-branches m n
def series (m : ℕ → ℕ) : ℚ⟦X⟧ := mk fun n => (differences m n:ℚ)
def partialProduct (m : ℕ → ℕ) (N : ℕ) : ℚ⟦X⟧ :=
  ∏ d∈range N,∏ k∈range (d+1),(1+X^(d+1))^differences m k
def partialLog (m : ℕ → ℕ) (N : ℕ) : ℚ⟦X⟧ := ∑ j∈range N,
  C ((-1:ℚ)^((j+1)+1)/((j+1:ℕ):ℚ)) * subst (X^(j+1)) (series m) *
    X^(j+1) * (1-X^(j+1))⁻¹
def logArgument (m : ℕ → ℕ) : ℚ⟦X⟧ := mk fun n => coeff n (partialLog m n)

theorem grammar_unique : ∃! m,grammar m := by
  refine ⟨mass,mass_eq,?_⟩
  intro m hm
  funext t
  induction t using Nat.strong_induction_on with | _ t ih
  rw [hm t,mass_eq]
  exact sum_congr rfl fun b hb => by rw [ih _ (smaller hb)];rfl

theorem branches_eq (n : ℕ) : branches mass n=branchCount n := by
  let s:=(branchPool n).filter fun b => weight b=n
  have eq : ∀ b : ℕ, weight b=n ↔ b∈s := by
    intro b
    simp only [s,mem_filter,mem_pool]
    exact ⟨fun h => ⟨h.le,h⟩,And.right⟩
  change Nat.card {b : ℕ // weight b=n}=s.card
  calc
    _ = Nat.card s := Nat.card_congr (Equiv.subtypeEquivRight eq)
    _ = s.card := by simp [Nat.card_eq_fintype_card]

theorem diff_eq (n : ℕ) : differences mass n=objectCount n := by
  simp only [differences,branches_eq,first_difference]

theorem gram_series : series mass=A := by ext n;simp [series,diff_eq]
theorem gram_product (N : ℕ) : partialProduct mass N=doubleProduct N := by
  simp only [partialProduct,doubleProduct,diff_eq]
theorem gram_log (N : ℕ) : partialLog mass N=∑ j∈range N,logTerm (j+1) := by
  simp only [partialLog,logTerm,signedWeight,gram_series]
theorem gram_argument : logArgument mass=argument := by
  ext n; simp only [logArgument,argument,coeff_mk,gram_log]

theorem manyama : (∃! m,grammar m) ∧ ∀ m,grammar m →
    series m=subst (logArgument m) (PowerSeries.exp ℚ) ∧
    ∀ n N : ℕ,n≤N →
      coeff n (partialProduct m N)=coeff n (series m) ∧
      coeff n (partialLog m N)=coeff n (logArgument m) := by
  refine ⟨grammar_unique,?_⟩
  intro m hm
  have h := grammar_unique.unique hm (show grammar mass from mass_eq)
  subst m
  rw [gram_series,gram_argument]
  exact ⟨manyama_exp,fun n N hn => ⟨by rw [gram_product];exact product_stable hn,
    by rw [gram_log];exact sum_stable hn⟩⟩

end
end Conjectures.SetGrammar
