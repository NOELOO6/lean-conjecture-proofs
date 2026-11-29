/-
Kagey’s ménage triangle

How do successive entries vary along rows of Kagey’s permutation triangle, and are its
rows unimodal?

Count the permutations of n positions that send 1 to k and avoid both each position and
its circular successor. Peter Kagey conjectured that each row is unimodal and that the
differences on its increasing half are terms of A127548. Lean proves both conjectures for
every row. For example, the row for n = 10 is 54888, 55000, 55004, 55004, 55004, 55004,
55000, 54888. Its first three differences are 112, 4 and 0.

Fixing the first image splits the forbidden squares into two paths. Inclusion-exclusion
counts each set of compatible forbidden squares by the number of ways to complete a
partial permutation. Transferring two vertices between the paths expresses each adjacent
difference as a permutation count, which is nonnegative. Reflection exchanges the paths.
Finally, expanding the companion factorial generating series coefficient by coefficient
identifies that count with A127548(n + 4 − 2k). Kagey’s paper develops the general rook
method for restricted permutations.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A332709.md
-/

module

public import Conjectures.MenageDifferences
public import Conjectures.PathBinomial
public import Mathlib.RingTheory.PowerSeries.PiTopology
public import Mathlib.RingTheory.PowerSeries.WellKnown
public import Mathlib.RingTheory.PowerSeries.Inverse
public import Mathlib.Topology.Instances.Rat

/-! # Peter Kagey's two conjectures on the ménage triangle

The difference is identified with the coefficient of the defining
factorial generating series of OEIS A127548. Each coefficient involves
only finitely many summands, even though the factorial series is formal.
-/

@[expose] public section
namespace Conjectures.Menage
open PowerSeries Finset Conjectures.Rook.Path
open scoped PowerSeries.WithPiTopology
noncomputable section

def gfTerm (s : ℕ) : ℚ⟦X⟧ :=
  C (s.factorial : ℚ) * (X * ((1+X : ℚ⟦X⟧)⁻¹)^2)^s

def gf : ℚ⟦X⟧ := ∑' s, gfTerm s

theorem inverse_plus : (1+X : ℚ⟦X⟧)⁻¹=rescale (-1 : ℚ) (mk 1) := by
  apply (inv_eq_iff_mul_eq_one (by simp)).mpr
  simpa only [map_mul,map_sub,map_one,rescale_neg_one_X,sub_neg_eq_add] using
    congrArg (rescale (-1 : ℚ)) (mk_one_mul_one_sub_eq_one ℚ)

theorem coeff_inverse_pow (a j : ℕ) :
    coeff j (((1+X : ℚ⟦X⟧)⁻¹)^(a+1))=(-1:ℚ)^j*(Nat.choose (a+j) j : ℚ) := by
  rw [inverse_plus,← map_pow,coeff_rescale,mk_one_pow_eq_mk_choose_add,coeff_mk,
    Nat.choose_symm_add]

theorem coeff_term (m s : ℕ) :
    coeff m (gfTerm s)=(s.factorial : ℚ) *
      (if s ≤ m then coeff (m-s) (((1+X : ℚ⟦X⟧)⁻¹)^(2*s)) else 0) := by
  rw [gfTerm,coeff_C_mul,mul_pow,← pow_mul,coeff_X_pow_mul']

theorem hasSum_gf : HasSum gfTerm (mk fun m =>
    ∑ s ∈ range (m+1), coeff m (gfTerm s)) := by
  apply (PowerSeries.WithPiTopology.hasSum_iff_hasSum_coeff ℚ).mpr
  intro m
  rw [coeff_mk]
  apply hasSum_sum_of_ne_finset_zero
  intro s hs
  have h : ¬ s ≤ m := by simpa only [mem_range,Nat.lt_succ_iff] using hs
  simp [coeff_term,h]

theorem gf_coefficient (d : ℕ) : coeff (d+1) gf=(auxiliary d : ℚ) := by
  rw [gf,hasSum_gf.tsum_eq,coeff_mk,Finset.sum_range_succ']
  have z : coeff (d+1) (gfTerm 0)=0 := by simp [gfTerm]
  rw [z,add_zero,← sum_range_reflect (fun s => coeff (d+1) (gfTerm (s+1))) (d+1)]
  unfold auxiliary
  rw [odd_formula,Int.cast_sum]
  apply sum_congr rfl
  intro j hj
  have hjd : j ≤ d := Nat.lt_succ_iff.mp (mem_range.mp hj)
  let s := d-j+1
  change coeff (d+1) (gfTerm (d+1-1-j+1))=_
  rw [show d+1-1-j+1=s by simp [s],coeff_term,if_pos (show s ≤ d+1 by dsimp [s]; omega)]
  rw [show 2*s=(2*s-1)+1 by dsimp [s]; omega,coeff_inverse_pow,
    show d+1-s=j by dsimp [s]; omega,
    show 2*s-1+j=2*d+1-j by dsimp [s]; omega]
  unfold signedFact
  push_cast
  rw [show d+1-j=s by dsimp [s]; omega]
  ring

theorem kagey_difference {n k : ℕ} (hk : 4 ≤ k) (hn : 2*k-3 ≤ n) :
    (entry n k : ℚ)-entry n (k-1)=coeff (n+4-2*k) gf := by
  rw [show n+4-2*k=(n-(2*k-3))+1 by omega,gf_coefficient]
  exact_mod_cast difference hk hn

#print axioms kagey_difference
#print axioms unimodal
end
end Conjectures.Menage
