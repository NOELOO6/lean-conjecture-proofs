/-
The parameter in the truncated prime-counting asymptotic

Does asymptotic equivalence with the inverse truncated Riemann counting function single
out the parameter 2?

Rocchelli asked whether the displayed expression is asymptotic to the inverse truncated
Riemann counting function exactly when A = 2. Under the usual ratio-one definition, all
values of A give asymptotically equivalent expressions. If 2 works, then 0 works as well.
This disproves the biconditional for the source sequence, for every integration cutoff,
and indeed for any sequence.

The difference of the expressions for A and B is exactly (B−A)n/log n. A sharper error
term could therefore distinguish a coefficient at that scale. Its value for the actual
inverse counting sequence is a separate question.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A397443.md
-/

module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic

/-! # The parameter in Rocchelli's asymptotic equivalence -/
@[expose] public section
namespace Conjectures.TruncatedPrimeCount
open Finset Filter Asymptotics
open scoped Topology
noncomputable section

def expansion (A : ℝ) (n : ℕ) : ℝ :=
  n*(Real.log n+Real.log (Real.log n)-1+(Real.log (Real.log n)-A)/Real.log n)

def count (c x : ℝ) : ℝ :=
  ∑ m∈Icc 1 ⌊Real.log x/Real.log c⌋₊,
    (ArithmeticFunction.moebius m:ℝ)/m * ∫ t in c..x^((m:ℝ)⁻¹), (Real.log t)⁻¹

def source (c : ℝ) (n : ℕ) : ℝ := (sInf {k : ℕ | 2≤k ∧ ⌊count c k⌋=(n:ℤ)} : ℕ)

theorem leading (A : ℝ) : expansion A ~[atTop] (fun n : ℕ => (n:ℝ)*Real.log n) := by
  let L (n : ℕ) := Real.log (n:ℝ)
  have hl : Tendsto L atTop atTop := Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hs : Tendsto (fun n => Real.log (L n)/L n) atTop (𝓝 0) :=
    Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp hl
  have ht : Tendsto (fun n => (L n)⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero.comp hl
  have lim := (((tendsto_const_nhds (x:=(1:ℝ))).add hs).sub ht).add ((hs.sub (ht.const_mul A)).mul ht)
  apply isEquivalent_of_tendsto_one
  apply Tendsto.congr' _ (by simpa using lim)
  filter_upwards [eventually_ge_atTop 2] with n hn
  have hn' : 1<(n:ℝ) := by exact_mod_cast (show 1<n by omega)
  have ln := (Real.log_pos hn').ne'
  have nn : (n:ℝ)≠0 := by positivity
  dsimp [expansion,L]
  field_simp
  <;> ring

theorem impossible (a : ℕ → ℝ) : ¬ (∀ A : ℝ, (expansion A ~[atTop] a) ↔ A=2) := by
  intro h
  have h2 := (h 2).2 rfl
  have h0 := ((leading 0).trans (leading 2).symm).trans h2
  exact (by norm_num : (0:ℝ)≠2) ((h 0).1 h0)

theorem main : (∀ c : ℝ, ¬ (∀ A : ℝ, (expansion A ~[atTop] source c) ↔ A=2)) ∧
    (∀ a : ℕ → ℝ, ¬ (∀ A : ℝ, (expansion A ~[atTop] a) ↔ A=2)) ∧
    (∀ A B : ℝ, expansion A ~[atTop] expansion B) ∧
    (∀ A B : ℝ, ∀ n : ℕ, 2≤n → (expansion A n-expansion B n)/((n:ℝ)/Real.log n)=B-A) := by
  refine ⟨fun c => impossible _,impossible,fun A B => (leading A).trans (leading B).symm,?_⟩
  intro A B n hn
  have hp : 1<(n:ℝ) := by exact_mod_cast (show 1<n by omega)
  have hl := (Real.log_pos hp).ne'
  have hn' : (n:ℝ)≠0 := by positivity
  unfold expansion
  field_simp
  ring

end
end Conjectures.TruncatedPrimeCount
#print axioms Conjectures.TruncatedPrimeCount.main
