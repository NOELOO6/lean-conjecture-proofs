module

public import Conjectures.PrimeLCMOperator

/-! # A396695 · The leading eigenvalue of the floored prime LCM matrix

For primes at most N form the symmetric matrix with entries floor(N/lcm(p,q)).
Munari conjectured that its largest eigenvalue divided by N tends to the
spectral radius of the infinite reciprocal-LCM matrix on square-summable
prime-indexed sequences.

The infinite matrix is a bounded diagonal plus the outer product of the
vector (1/p) with itself. Its positive eigenvector bounds the finite
floored matrices from above. Testing against a fixed finite prefix of that
vector costs at most a constant after rounding, which vanishes after division
by N. The secular equation has a root, and the resolvent computation
identifies this root with the true spectral radius.

Source: https://oeis.org/A396695
-/
@[expose] public section
namespace Conjectures.A396695
open PrimeLCM Filter
open scoped Topology
noncomputable section

/-- The infinite operator has precisely the reciprocal prime LCM as each matrix entry. -/
theorem entries (i j : ℕ) : primeOperator (lp.single 2 j (1:ℝ)) i =
    1 / (Nat.lcm (p i) (p j) : ℝ) := matrix_entry i j

/-- Munari's original limit, with the spectral radius of the actual bounded operator. -/
theorem conjecture : Tendsto (fun N : ℕ => lamMax N / (N:ℝ)) atTop
    (𝓝 (spectralRadius ℝ primeOperator).toReal) := by
  obtain ⟨x,hx,hs⟩ := exists_root
  rw [spectral_radius hx hs, ENNReal.toReal_ofReal (by linarith)]
  exact finite_limit hx hs

/-- The radius is the unique real number above 1/4 satisfying the prime sum equation. -/
theorem secular_characterization : ∃! x : ℝ, 1/4 < x ∧
    HasSum (fun i : ℕ => 1/(x*(p i : ℝ)^2-(p i : ℝ)+1)) 1 := by
  obtain ⟨x,hx,hs⟩ := exists_root
  have eqn {y : ℝ} (hy : 1/4 < y) : mass y = fun i => 1/(y*(p i:ℝ)^2-(p i:ℝ)+1) :=
    funext (mass_formula hy)
  refine ⟨x, ⟨hx,eqn hx ▸ hs⟩, ?_⟩
  rintro y ⟨hy,sy⟩
  exact root_unique hy hx (eqn hy ▸ sy) hs

end
end Conjectures.A396695

#print axioms Conjectures.A396695.conjecture
#print axioms Conjectures.A396695.secular_characterization
