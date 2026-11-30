module
public import Sharp
@[expose] public section
namespace OMA.R_oeis_a117351_R1
open OMA.S_oeis_a117351

/-- Residual case: if the first-column sums stabilize at even parity, do all odds occur? -/
def H1 : Prop := ∀ A : ℕ → ℕ → ℕ,
    (∀ r c, IsLeast {m | Eligible A r c m} (A r c)) →
    (∃ R : ℕ, ∀ r ≥ R, ((Finset.range r).sum (fun i => A i 0)) % 2 = 0) →
    ∀ m : ℕ, 0 < m → m % 2 = 1 → ∃ i j, A i j = m

/-- Existence, uniqueness of occurrences, coverage of all evens, and density one.
An odd omission forces the parity of the first-column prefix sums to stabilize. -/
def H2 : Prop := ∃ A : ℕ → ℕ → ℕ,
    (∀ r c, IsLeast {m | Eligible A r c m} (A r c)) ∧
    Function.Injective (fun cell : ℕ × ℕ => A cell.1 cell.2) ∧
    (∀ m : ℕ, 0 < m → m % 2 = 0 → ∃ i j, A i j = m) ∧
    (∀ m : ℕ, 0 < m → m % 2 = 1 → (∀ i j, A i j ≠ m) →
        ∃ R : ℕ, ∀ r ≥ R, ((Finset.range r).sum (fun i => A i 0)) % 2 = 0) ∧
    ∀ k : ℕ, ∃ N : ℕ, ∀ n ≥ N,
      k * (@Finset.filter ℕ (fun m => 0 < m ∧ ∀ r c, A r c ≠ m)
          (Classical.decPred _) (Finset.range n)).card ≤ n

end OMA.R_oeis_a117351_R1
namespace OMA.R_oeis_a117351_R1_H1_R1
open OMA.S_oeis_a117351

/-- Special case of Erdős 455: no strictly convex sequence of primes is asymptotic to n². -/
def H1 : Prop := ¬(∃ q : ℕ → ℕ, StrictMono q ∧
    (∀ n, (q n).Prime ∧ q (n + 1) - q n < q (n + 2) - q (n + 1)) ∧
    ∀ k : ℕ, ∃ L, ∀ n ≥ L, k * n^2 ≤ (k + 1) * q n ∧ k * q n ≤ (k + 1) * n^2)

/-- An omission in this specific array would produce exactly such a prime sequence. -/
def H2 : Prop := ∀ A : ℕ → ℕ → ℕ,
    (∀ r c, IsLeast {m | Eligible A r c m} (A r c)) →
    (∃ m : ℕ, 0 < m ∧ ∀ r c, A r c ≠ m) →
    ∃ q : ℕ → ℕ, StrictMono q ∧
    (∀ n, (q n).Prime ∧ q (n + 1) - q n < q (n + 2) - q (n + 1)) ∧
    ∀ k : ℕ, ∃ L, ∀ n ≥ L, k * n^2 ≤ (k + 1) * q n ∧ k * q n ≤ (k + 1) * n^2

theorem main : H1 → H2 → OMA.R_oeis_a117351_R1.H1 := by
  intro excludes obstruction A greedy _ m hm _
  by_contra! absent
  exact excludes (obstruction A greedy ⟨m,hm,absent⟩)
end OMA.R_oeis_a117351_R1_H1_R1
theorem OMA.solution : OMA.R_oeis_a117351_R1_H1_R1.H2 := by
  rintro A greedy ⟨m,hm,absent⟩
  obtain rfl := PrimeArray.unique_array greedy
  exact PrimeArray.sharp_witness hm absent

#print axioms OMA.solution
