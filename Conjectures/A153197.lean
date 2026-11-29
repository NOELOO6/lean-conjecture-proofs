module

public import Conjectures.BesselJacobi
public import Conjectures.BesselBinomialCoefficients

/-! # Adamson's two-cycle for the Bessel numbers (OEIS A153197)

In either alternating order, every pair of transforms fixes two more
coefficients. The two limits are the Bessel Jacobi fraction A006789 and
its binomial transform A153197. The proof applies to every initial
rational sequence, without a condition on its Hankel determinants.
-/

@[expose] public section
namespace Conjectures.Bessel
open PowerSeries Conjectures.Reversion
open scoped PowerSeries
noncomputable section

def firstBinom (f : S) := strip 1 (binom f)
def firstInvert (f : S) := binom (strip 1 f)

theorem cycle : binom (jacobi 1)=jacobi 2 ∧ strip 1 (jacobi 2)=jacobi 1 :=
  ⟨binom_jacobi 1,(jacobi_eq 1).symm⟩

theorem iterates (r : ℕ) (f : S) :
    Close (2*r) (firstBinom^[r] f) (jacobi 1) ∧
    Close (2*r) (firstInvert^[r] f) (jacobi 2) := by
  induction r with
  | zero => simp [Close]
  | succ r ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply',Nat.mul_succ]
    constructor
    · have h := strip_close 1 (binom_close ih.1)
      rw [cycle.1,cycle.2] at h
      exact h
    · have h := binom_close (strip_close 1 ih.2)
      rw [cycle.2,cycle.1] at h
      exact h

theorem stabilization (f : S) (r n : ℕ) (hn : n < 2*r) :
    coeff n (firstBinom^[r] f)=coeff n (jacobi 1) ∧
    coeff n (binom (firstBinom^[r] f))=coeff n (jacobi 2) ∧
    coeff n (firstInvert^[r] f)=coeff n (jacobi 2) ∧
    coeff n (strip 1 (firstInvert^[r] f))=coeff n (jacobi 1) := by
  obtain ⟨h,k⟩ := iterates r f
  have h' := binom_close h
  have k' := strip_close 1 k
  rw [cycle.1] at h'
  rw [cycle.2] at k'
  exact ⟨(close_iff ..).mp h n hn,(close_iff ..).mp h' n hn,
    (close_iff ..).mp k n hn,(close_iff ..).mp k' n (by omega)⟩

#print axioms stabilization
end
end Conjectures.Bessel
