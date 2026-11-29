module

public import Conjectures.PrimeLCMSections

/-! # Convergence of the largest eigenvalue of the rounded incidence matrix -/
@[expose] public section
namespace Conjectures.PrimeLCM
open Finset Matrix Filter
open scoped Topology
noncomputable section

theorem square_pos {x : ℝ} (hx : 1/4<x) (k : ℕ) (hk : 0<k) : 0<sqPrefix x k := by
  apply sum_pos' (fun i _ => sq_nonneg _)
  exact ⟨0,mem_range.mpr hk,sq_pos_of_pos (u_pos hx _)⟩

theorem lower_div {x : ℝ} (hx : 1/4<x) (hs : HasSum (mass x) 1) (N k : ℕ)
    (hN : 0<N) (hk : 0<k) (hkn : k≤N.primeCounting) :
    x*massSum x k-((totalU x k)^2/sqPrefix x k)/(N:ℝ)≤lamMax N/N := by
  have hh := fixed_lower hx hs N k (lt_of_lt_of_le hk hkn) hkn
  have pn : (0:ℝ)<N := by exact_mod_cast hN
  have pk := square_pos hx k hk
  rw [le_div_iff₀ pn]
  apply (le_of_mul_le_mul_right (a:=sqPrefix x k) ?_ pk)
  field_simp [pk.ne',pn.ne']
  linarith

theorem finite_limit {x : ℝ} (hx : 1/4<x) (hs : HasSum (mass x) 1) :
    Tendsto (fun N : ℕ => lamMax N/(N:ℝ)) atTop (𝓝 x) := by
  have xp : 0<x := by linarith
  have tail : Tendsto (fun k => x*massSum x k) atTop (𝓝 x) := by
    simpa only [mul_one,massSum] using hs.tendsto_sum_nat.const_mul x
  apply tendsto_order.mpr
  constructor
  · intro a ha
    obtain ⟨k,hk,ak⟩ := (eventually_ge_atTop 1 |>.and ((tendsto_order.mp tail).1 _ ha)).exists
    have lim := tendsto_const_div_atTop_nhds_zero_nat ((totalU x k)^2/sqPrefix x k)
    have guess : Tendsto (fun N : ℕ => x*massSum x k-((totalU x k)^2/sqPrefix x k)/(N:ℝ)) atTop (𝓝 (x*massSum x k)) := by
      simpa using (tendsto_const_nhds (x:=x*massSum x k)).sub lim
    filter_upwards [(tendsto_order.mp guess).1 _ ak,Nat.tendsto_primeCounting.eventually_ge_atTop k,eventually_gt_atTop 0] with N hN hn pos
    exact hN.trans_le (lower_div hx hs N k pos hk hn)
  · intro b hb
    filter_upwards [Nat.tendsto_primeCounting.eventually_gt_atTop 0,eventually_gt_atTop 0] with N hn pos
    apply lt_of_le_of_lt _ hb
    rw [div_le_iff₀ (by exact_mod_cast pos : (0:ℝ)<N),mul_comm x]
    exact upper hx hs N hn

theorem submitted : ∀ x : ℝ, 1/4<x →
    HasSum (fun i : ℕ => 1/(x*(p i:ℝ)^2-(p i:ℝ)+1)) 1 →
    Filter.Tendsto (fun N : ℕ => lamMax N/(N:ℝ)) Filter.atTop (nhds x) := by
  intro x hx hs
  apply finite_limit hx
  convert hs using 1
  funext i;exact mass_formula hx i

end
end Conjectures.PrimeLCM
