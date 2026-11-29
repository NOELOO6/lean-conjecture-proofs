import Conjectures.A397059
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.LiminfLimsup

/-! # Strict separation of the upper exponential growth rates

The finite decoration estimate applies at every sufficiently large size.
It gives a strict gap between the limsups of the nth roots, without assuming
the existence of either ordinary limit.
-/
namespace Conjectures.Polyplet
open Filter Finset
open scoped Topology
noncomputable section

private theorem bound_any (n k b : ℕ) (hn : 2 ≤ n) (hb : 0 < b) (h : 9*(b*k) ≤ n) :
    count true n*b^k ≤ (8*(n+k))*count false (n+k)*512^k :=
  (choices_lower hn hb h).trans ((choices_upper n k).trans
    (Nat.mul_le_mul_right _ (rooted_bound _ _)))

theorem lower_positive {x : ℝ} (hx : 0 < x) (c b : ℕ) (hb : 2048*x < b) :
    ∃ S R : ℝ, 0 < S ∧ S < x ∧ x < R ∧ 2048*R^(c+1) < (b:ℝ)*S^c := by
  have mid : (2048:ℝ)*x^(c+1) < (b:ℝ)*x^c := by
    rw [pow_succ]
    nlinarith only [mul_pos (sub_pos.mpr hb) (pow_pos hx c)]
  have hnb : {t : ℝ | 2048*(x+t)^(c+1) < (b:ℝ)*(x-t)^c} ∈ 𝓝 0 :=
    (isOpen_lt (by fun_prop) (by fun_prop)).mem_nhds (by simpa using mid)
  obtain ⟨δ,hδ,hball⟩ := Metric.mem_nhds_iff.mp hnb
  let t := min (δ/2) (x/2)
  have ht : 0 < t := lt_min (by positivity) (by positivity)
  have hd : t < δ := (min_le_left ..).trans_lt (by linarith)
  have hxt : t < x := (min_le_right ..).trans_lt (by linarith)
  exact ⟨x-t,x+t,by linarith,by linarith,by linarith,hball (by
    simpa [Metric.mem_ball,Real.dist_eq,abs_of_pos ht] using hd)⟩

theorem small_tree_tail (c b : ℕ) (hcdef : c=9*b) (hb : 0 < b)
    {S R : ℝ} (hS : 0 < S) (hSR : S < R)
    (hgap : 2048*R^(c+1) < (b:ℝ)*S^c)
    (hA : ∀ᶠ n : ℕ in atTop, (count false n:ℝ) ≤ R^n) :
    ∀ᶠ n : ℕ in atTop, (count true n:ℝ) ≤ S^n := by
  have hc : 0 < c := by rw [hcdef]; positivity
  have hR := hS.trans hSR
  have hratio : 1 < (b*S^c)/(2048*R^(c+1)) :=
    (one_lt_div (by positivity)).mpr hgap
  obtain ⟨K,hK⟩ := eventually_atTop.1 ((tendsto_pow_atTop_atTop_of_one_lt hratio).eventually_ge_atTop ((R/S)^c))
  obtain ⟨N,hN⟩ := eventually_atTop.1 hA
  filter_upwards [eventually_ge_atTop (c*(max K (8*(c+1)))),eventually_ge_atTop N,eventually_ge_atTop 2] with n hlarge hNn hn
  let k := n/c
  let r := n%c
  have hk : max K (8*(c+1)) ≤ k := (Nat.le_div_iff_mul_le hc).mpr (by simpa [Nat.mul_comm] using hlarge)
  have hsplit : r+c*k=n := Nat.mod_add_div n c
  have hr : r < c := Nat.mod_lt n hc
  have hA' := hN (n+k) (by omega)
  have hpoly : 8*(n+k) ≤ 4^k := by
    have h1 : k+1 ≤ 2^k := Nat.lt_two_pow_self
    have h2 : 8*(c+1) ≤ k := (le_max_right ..).trans hk
    calc
      _ ≤ (8*(c+1))*(k+1) := by nlinarith only [hsplit,hr]
      _ ≤ 2^k*2^k := Nat.mul_le_mul (h2.trans (by omega)) h1
      _ = _ := by rw [←mul_pow]; rfl
  have hg := bound_any n k b hn hb (by rw [←Nat.mul_assoc,←hcdef]; omega)
  have hnat : count true n*b^k ≤ count false (n+k)*2048^k := calc
    _ ≤ _ := hg
    _ ≤ 4^k*count false (n+k)*512^k := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hpoly)
    _ = _ := by rw [show (2048:ℕ)=4*512 by decide,mul_pow]; ring
  have hcast : (count true n:ℝ)*(b:ℝ)^k ≤ (count false (n+k):ℝ)*2048^k := by exact_mod_cast hnat
  have hrem : (R/S)^r ≤ (R/S)^c := pow_le_pow_right₀ (by rw [le_div_iff₀ hS]; linarith) hr.le
  have hfrac := hrem.trans (hK k ((le_max_left ..).trans hk))
  rw [div_pow,div_pow] at hfrac
  have cross := (div_le_div_iff₀ (pow_pos hS _) (by positivity)).mp hfrac
  have hnn : n+k=r+(c+1)*k := by nlinarith only [hsplit]
  apply (le_of_mul_le_mul_right (a:=(b:ℝ)^k) · (by positivity))
  calc
    _ ≤ _ := hcast
    _ ≤ R^(n+k)*2048^k := mul_le_mul_of_nonneg_right hA' (by positivity)
    _ = R^r*(2048*R^(c+1))^k := by rw [hnn,pow_add,pow_mul,mul_pow]; ring
    _ ≤ S^r*((b:ℝ)*S^c)^k := by simpa [mul_comm] using cross
    _ = S^n*(b:ℝ)^k := by rw [←hsplit,pow_add,pow_mul,mul_pow]; ring

end
end Conjectures.Polyplet
