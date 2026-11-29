/-
The Kurepa determinant

Does the determinant of Meštrović’s matrix have Kotěšovec’s proposed signed factorial
asymptotic?

Václav Kotěšovec conjectured that the determinant of Meštrović’s integer matrix of order
n−4 is asymptotic to −(−1)ⁿ n! exp(−1)/n⁴. The proof evaluates the determinant exactly.
Put n = k+6 and let q be the sum of (−1)ʲ/j! from j = 0 through k+3. The determinant is
(−1)^(k+1) (k+1)! [6+(k+3)q]. Subtracting the first row from each interior row and
forming one linear combination of columns leaves a single nonzero entry in the last
column. Its cofactor is triangular. The signed asymptotic follows from the exponential
series.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A236401.md
-/

module

public import Conjectures.KurepaDeterminant
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # Kotěšovec's asymptotic for the Kurepa determinant (OEIS A236401)

Meštrović's integer determinant has size n−4. Its signed asymptotic is
−(−1)ⁿ n! exp(−1)/n⁴, as conjectured by Václav Kotěšovec in 2017.
-/

@[expose] public section
namespace Conjectures.Kurepa
open Filter
noncomputable section

def equivalent (n : ℕ) : ℝ :=
  -((-1:ℝ)^n) * (n.factorial:ℝ) * Real.exp (-1) / (n:ℝ)^4

private def rat (a b k : ℕ) : ℝ := ((k:ℝ)+a)/((k:ℝ)+b)

private theorem small (a : ℝ) (b : ℕ) :
    Tendsto (fun k : ℕ => a/((k:ℝ)+b)) atTop (nhds 0) := by
  simpa only [Function.comp_def,Nat.cast_add] using
    (tendsto_const_div_atTop_nhds_zero_nat a).comp (tendsto_add_atTop_nat b)

private theorem rat_one (a b : ℕ) (hb : 0 < b) :
    Tendsto (rat a b) atTop (nhds 1) := by
  have h := tendsto_const_nhds (x:= (1:ℝ)) (f:=atTop (α:=ℕ)) |>.add (small ((a:ℝ)-b) b)
  simp only [add_zero] at h
  refine h.congr (fun k => ?_)
  dsimp [rat]
  have hp : (k:ℝ)+b≠0 := by positivity
  field_simp
  ring

private theorem normalize (k : ℕ) : (kurepa (k+6):ℝ)/equivalent (k+6) =
    rat 6 2 k * rat 6 3 k * rat 6 4 k * rat 6 5 k *
      (6/((k:ℝ)+6) + rat 3 6 k*q (k+1)) / Real.exp (-1) := by
  rw [exact_value]
  unfold equivalent rat
  have hf : ((k+6).factorial:ℝ) =
      ((k+1).factorial:ℝ)*((k:ℝ)+2)*((k:ℝ)+3)*((k:ℝ)+4)*((k:ℝ)+5)*((k:ℝ)+6) := by
    simp only [Nat.factorial_succ (k+5),Nat.factorial_succ (k+4),
      Nat.factorial_succ (k+3),Nat.factorial_succ (k+2),Nat.factorial_succ (k+1),
      Nat.cast_mul,Nat.cast_succ,Nat.cast_add,Nat.cast_ofNat]
    ring
  rw [hf,pow_add (-1:ℝ) k 6,pow_succ]
  push_cast
  have hn : (-1:ℝ)^k≠0 := pow_ne_zero _ (by norm_num)
  have hf' : ((k+1).factorial:ℝ)≠0 := by positivity
  have he := Real.exp_ne_zero (-1)
  field_simp
  <;> ring

theorem asymptotic : Tendsto (fun n => (kurepa n:ℝ)/equivalent n) atTop (nhds 1) := by
  apply (tendsto_add_atTop_iff_nat 6).mp
  simp_rw [normalize]
  have hq := q_limit.comp (tendsto_add_atTop_nat 1)
  have a := (rat_one 6 2 (by decide)).mul (rat_one 6 3 (by decide))
  have b := (a.mul (rat_one 6 4 (by decide))).mul (rat_one 6 5 (by decide))
  have c := (small 6 6).add ((rat_one 3 6 (by decide)).mul hq)
  simpa [Function.comp_def,Real.exp_ne_zero] using (b.mul c).div_const (Real.exp (-1))

end
end Conjectures.Kurepa
