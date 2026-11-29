module

public import Conjectures.PrimeLCMLimit
public import Mathlib.Analysis.Normed.Group.FunctionSeries

/-! # Existence and uniqueness of the root in the secular equation -/
@[expose] public section
namespace Conjectures.PrimeLCM
open Finset Filter
open scoped Topology
noncomputable section

theorem v_sq_summable : Summable (fun i => (v i)^2) := by
  have h := (Real.summable_one_div_nat_pow.mpr (by decide : 1<2)).comp_injective
    (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective
  simpa [v,p,one_div,Function.comp_def] using h

theorem term_eq (x : ℝ) (i : ℕ) : mass x i=(v i)^2/(x-d i) := by unfold mass u;ring

theorem term_bound {a x : ℝ} (ha : 1/4<a) (hx : a≤x) (i : ℕ) :
    mass x i≤(v i)^2/(a-1/4) := by
  rw [term_eq]
  exact div_le_div_of_nonneg_left (sq_nonneg _) (by linarith) (by linarith [d_le i])

theorem mass_summable {x : ℝ} (hx : 1/4<x) : Summable (mass x) := by
  apply Summable.of_nonneg_of_le (fun i => (mass_pos hx i).le) (term_bound hx le_rfl)
  exact v_sq_summable.div_const _

theorem exists_root : ∃ x : ℝ, 1/4<x ∧ HasSum (mass x) 1 := by
  let S := ∑' i,(v i)^2
  have sn : 0≤S := tsum_nonneg (fun _ => sq_nonneg _)
  let B := S+1
  have hb : 1/2≤B := by dsimp [B];linarith
  let F (x : ℝ) := ∑' i,mass x i
  have cont : ContinuousOn F (Set.Icc (1/2) B) := by
    apply continuousOn_tsum (u:=fun i => (v i)^2/(1/2-1/4))
    · intro i
      simp_rw [term_eq];apply continuousOn_const.div (continuousOn_id.sub continuousOn_const)
      intro x hx;change x-d i≠0;have := hx.1;linarith [d_le i]
    · exact v_sq_summable.div_const _
    · intro i x hx;rw [Real.norm_eq_abs,abs_of_pos (mass_pos (by linarith [hx.1] : 1/4<x) _)]
      exact term_bound (by norm_num) hx.1 _
  have hlo : 1≤F (1/2) := by
    have h := (mass_summable (by norm_num : (1:ℝ)/4<1/2)).sum_le_tsum ({0}:Finset ℕ) (fun i _ => (mass_pos (by norm_num) i).le)
    have h0 : mass (1/2) 0=1 := by rw [mass_formula (by norm_num)];norm_num [p,Nat.nth_prime_zero_eq_two]
    simpa only [sum_singleton,h0,F] using h
  have hB : (1:ℝ)/4<B := by linarith
  have hhi : F B≤1 := by
    have h := (mass_summable hB).tsum_le_tsum (term_bound hB le_rfl) (v_sq_summable.div_const _)
    rw [tsum_div_const] at h
    apply h.trans
    apply (div_le_one (by linarith)).2
    change S≤S+1-1/4;linarith
  obtain ⟨x,hx,he⟩ := intermediate_value_Icc' hb cont (show (1:ℝ)∈Set.Icc (F B) (F (1/2)) from ⟨hhi,hlo⟩)
  have good : 1/4<x := by linarith [hx.1]
  exact ⟨x,good,he ▸ (mass_summable good).hasSum⟩

theorem root_unique {x y : ℝ} (hx : 1/4<x) (hy : 1/4<y) (sx : HasSum (mass x) 1) (sy : HasSum (mass y) 1) :
    x=y := tendsto_nhds_unique (finite_limit hx sx) (finite_limit hy sy)

end
end Conjectures.PrimeLCM
