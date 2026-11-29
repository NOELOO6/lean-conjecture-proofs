/-
Recurrence orders for marked compositions

What is the smallest possible recurrence order for counting decorated partitions that use
every letter of a fixed alphabet?

A part of size d carries a weakly increasing word of length d on a k-letter alphabet.
Every letter must occur somewhere. Václav Kotěšovec conjectured that the kth counting
sequence has minimum recurrence order k(k+1)/2. An integer recurrence attains this order.
The proof excludes every shorter recurrence, even with complex coefficients and an
arbitrarily long initial exception.

For j available letters the poles are the solutions of (1−x)^j=1/2. Inclusion-exclusion
preserves all of them because different alphabet sizes give disjoint root sets and each
residue is nonzero. The unique dominant pole also gives the exact leading asymptotic. If
s=2^(−1/k), the count is asymptotic to [s/(2k(1−s))]·[1/(1−s)]^n.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A261781.md
-/

module

public import Conjectures.MarkedCompositionRecurrence

/-! # Kotěšovec's marked-composition conjecture

The kth column of OEIS A261781 has minimum recurrence order k(k+1)/2.
For k>0 put s=2^(−1/k). The growth constant is 1/(1−s) and the
leading coefficient is s/(2k(1−s)).
-/
@[expose] public section
namespace Conjectures.MarkedComposition
open Finset Filter Topology
noncomputable section

def leading (k : ℕ) : ℝ := radius k*growth k/(2*k)

private def dominant (k : ℕ) : Index (k+1) := ⟨Fin.last k,0⟩

private theorem top_freq (k : ℕ) : freq (dominant k)=(growth (k+1):ℂ) := mode_real _

private theorem top_weight (k : ℕ) : amplitude (dominant k)=(leading (k+1):ℂ) := by
  simp [amplitude,dominant,leading,root,mode_real]

private theorem below_top {k : ℕ} (i : Index (k+1)) (hi : i≠dominant k) :
    ‖freq i‖ < growth (k+1) := by
  rcases i with ⟨j,r⟩
  by_cases e : j.val=k
  · have he : j=Fin.last k := Fin.ext e
    subst j
    have h : r.val≠0 := by
      intro h
      obtain rfl : r=0 := Fin.ext h
      exact hi rfl
    exact mode_strict (by omega) r.isLt h
  · exact (mode_bound (by omega : 0 < j.val+1) r.val).trans_lt
      (growth_strict (by omega) (by have := j.isLt;omega))

theorem column_limit (k : ℕ) (hk : 0 < k) :
    Tendsto (fun n => (column k n:ℝ)/(leading k*growth k^n)) atTop (𝓝 1) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  have hg := growth_pos (j:=k+1) (by omega)
  have hgc : (growth (k+1):ℂ)≠0 := by exact_mod_cast hg.ne'
  have hc : 0 < leading (k+1) := by
    unfold leading;exact div_pos (mul_pos (radius_pos _) hg) (by positivity)
  have single (i : Index (k+1)) : Tendsto
      (fun n : ℕ => amplitude i*(freq i/(growth (k+1):ℂ))^n)
      atTop (𝓝 (if i=dominant k then amplitude i else 0)) := by
    by_cases h : i=dominant k
    · subst i
      simp [top_freq,hgc]
    · have hnorm : ‖freq i/(growth (k+1):ℂ)‖ < 1 := by
        rw [norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hg,div_lt_one hg]
        exact below_top i h
      simpa [h] using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hnorm).const_mul (amplitude i)
  have res := tendsto_finsetSum univ (fun i _ => single i)
  simp only [sum_ite_eq',mem_univ,if_true,top_weight] at res
  have hcplx : Tendsto (fun n : ℕ => (column (k+1) n:ℂ)/(growth (k+1):ℂ)^n)
      atTop (𝓝 (leading (k+1):ℂ)) := by
    apply res.congr'
    filter_upwards [eventually_gt_atTop 0] with n hn
    rw [column_modes _ _ hn,sum_div]
    apply sum_congr rfl
    intro i _
    rw [div_pow];ring
  have realLim : Tendsto (fun n : ℕ => (column (k+1) n:ℝ)/growth (k+1)^n)
      atTop (𝓝 (leading (k+1))) := by
    simpa [Function.comp_def,←Complex.ofReal_intCast,←Complex.ofReal_pow,←Complex.ofReal_div]
      using (Complex.continuous_re.tendsto _).comp hcplx
  have answer := realLim.div_const (leading (k+1))
  simp only [div_self hc.ne'] at answer
  refine answer.congr (fun n => ?_)
  dsimp
  ring

end
end Conjectures.MarkedComposition
