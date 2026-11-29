/-
Kimberling’s substitution word

Do the proposed prefix-count estimates and limiting slopes agree with the word generated
by the binary substitution?

Starting from 1, repeatedly replace 0 by 1 and 1 by 1101. The published prefix-count
estimates fail already at lengths one and three. Its two printed slopes also fail the
stated reciprocal identity.

Kimberling’s own code refers to the positions of the zeros and ones. With s = (√13 − 1)/2
and r = (5 + √13)/2, the j-th zero U and j-th one V satisfy 0 < jr − U < 2 and −1 < js −
V < 1 at every rank. Each input one produces exactly one zero at U = V + 3j − 1. Under a
whole substitution the discrepancy of a prefix, its length minus s times its number of
ones, is multiplied by 1 − s. Checking the proper prefixes of 1101 keeps the discrepancy
strictly between −1 and 1.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A284386.md
-/

module

public import Conjectures.KimberlingPositions
public import Conjectures.KimberlingBalance
public import Mathlib.Tactic.FieldSimp

/-! # A284386. Counterexamples and the occurrence-position estimates

The literal prefix-count bounds fail at lengths one and three. For the
occurrence positions referenced by the author's code, both estimates
hold at every positive rank after correcting the larger slope.
-/

@[expose] public section
namespace Conjectures.KimberlingWord
noncomputable section

def printedR : ℝ := (5+Real.sqrt 3)/2

theorem slopes_add : r=s+3 := by unfold r s;ring

theorem complementary : 1/r+1/s=1 := by
  have hs : 0<s := by linarith [slope.1]
  rw [slopes_add]
  field_simp [hs.ne',show s+3≠0 by linarith]
  nlinarith [slope.2.2]

theorem printed_counterexamples :
    2 ≤ printedR-prefixCount false 1 ∧
    1 ≤ 3*s-prefixCount true 3 ∧ 1/printedR+1/s≠1 := by
  have h₁ : prefixCount false 1 = 0 := by decide
  have h₃ : prefixCount true 3 = 2 := by decide
  rw [h₁,h₃]
  constructor
  · unfold printedR
    push_cast
    linarith [Real.sqrt_nonneg (3:ℝ)]
  constructor
  · push_cast;linarith [slope.1]
  · intro eq
    have invs : (printedR)⁻¹=r⁻¹ := by simpa only [one_div] using
      (add_right_cancel (eq.trans complementary.symm))
    have e := inv_injective invs
    unfold printedR r at e
    have hh : Real.sqrt 3=Real.sqrt 13 := by linarith
    have a:=Real.sq_sqrt (show (0:ℝ)≤3 by norm_num)
    rw [hh,Real.sq_sqrt (by norm_num)] at a
    norm_num at a

theorem unique_occurrence (b : Bool) (j : ℕ) (hj : 1≤j) : ∃! p, occurs b j p := by
  obtain ⟨p,hp⟩:=exists_occurs b hj
  exact ⟨p,hp,fun _ h => occurs_unique b h hp⟩

theorem estimates (j u v : ℕ) (hu : occurs false j u) (hv : occurs true j v) :
    0 < j*r-u ∧ j*r-u < 2 ∧ -1 < j*s-v ∧ j*s-v < 1 := by
  have hit:=match_positions hv
  have hu' := occurs_unique false hu hit
  obtain ⟨t,a,z,_,h,len⟩:=hv
  have natEq : u+1=v+3*j := by omega
  have eq : (u:ℝ)+1=(v:ℝ)+3*j := by exact_mod_cast natEq
  have bounds:=one_bound (show occurs true j v from ⟨t,a,z,by assumption,h,len⟩)
  rw [slopes_add]
  constructor
  · nlinarith [bounds.1]
  exact ⟨by nlinarith [bounds.2],bounds⟩

end
end Conjectures.KimberlingWord
