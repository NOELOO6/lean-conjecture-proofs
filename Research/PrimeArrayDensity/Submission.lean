module
public import Sieve
public import EulerDensity
@[expose] public section
namespace OMA.R_oeis_a117351_R1
open OMA.S_oeis_a117351

/-- Missing positive values strictly below n. -/
noncomputable def omissions (A : ℕ → ℕ → ℕ) (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range n).filter (fun m => 0<m ∧ ∀ r c, A r c≠m)).card

/-- Remaining question: would a single omission force positive upper density? -/
def H1 : Prop := ∀ A : ℕ → ℕ → ℕ,
    (∀ r c, IsLeast {m | Eligible A r c m} (A r c)) →
    (∃ m : ℕ, 0<m ∧ ∀ r c, A r c≠m) →
    ∃ k : ℕ, ∀ N : ℕ, ∃ n≥N, n<k*omissions A n

/-- The greedy array exists, is injective, and represents a density-one set. -/
def H2 : Prop := ∃ A : ℕ → ℕ → ℕ,
    (∀ r c, IsLeast {m | Eligible A r c m} (A r c)) ∧
    Function.Injective (fun cell : ℕ × ℕ => A cell.1 cell.2) ∧
    ∀ k : ℕ, ∃ N : ℕ, ∀ n≥N, k*omissions A n≤n

theorem main : H1 → H2 → ∃ A : ℕ → ℕ → ℕ,
      (∀ r c, IsLeast {m | Eligible A r c m} (A r c)) ∧
      ∀ m : ℕ, 0 < m → ∃! cell : ℕ × ℕ, A cell.1 cell.2 = m := by
  rintro spread ⟨A,greedy,inj,thin⟩
  refine ⟨A,greedy,fun m hm => ?_⟩
  have exists_cell : ∃ rc : ℕ × ℕ, A rc.1 rc.2=m := by
    by_contra absent
    obtain ⟨k,hk⟩ := spread A greedy ⟨m,hm,fun r c e => absent ⟨(r,c),e⟩⟩
    obtain ⟨N,hN⟩ := thin k
    obtain ⟨n,hn,large⟩ := hk N
    exact (hN n hn).not_gt large
  obtain ⟨rc,he⟩ := exists_cell
  exact ⟨rc,he,fun other h => inj (h.trans he.symm)⟩
end OMA.R_oeis_a117351_R1
theorem OMA.solution : OMA.R_oeis_a117351_R1.H2 := by
  classical
  refine ⟨PrimeArray.arr,PrimeArray.least,PrimeArray.injective,?_⟩
  let missing := fun m : ℕ => 0<m ∧ ∀ r c, PrimeArray.arr r c≠m
  choose a ha using (fun p : Nat.Primes => PrimeArray.represented_class p.val p.prop)
  have avoid (x : ℕ) (hx : missing x) (p : Nat.Primes) : x%p.val≠(a p).val := by
    intro eq
    obtain ⟨r,c,he⟩ := ha p x hx.1 eq
    exact hx.2 r c he
  exact PrimeArray.Density.zero_density a missing avoid

#print axioms OMA.solution
