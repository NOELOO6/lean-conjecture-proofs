module

public import Conjectures.WythoffDivisorLimits
public import Conjectures.WythoffMobiusSeries
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.Real.Pi.Bounds

/-! Möbius inversion counts the primitive rows; the uniform divisor bound
allows passage to the limit in the resulting absolutely convergent series. -/

@[expose] public section
namespace Conjectures.Wythoff
open Finset ArithmeticFunction Classical Filter Topology
noncomputable section

def primitiveCount (N : ℕ) := ((range N).filter fun x => primitive (x+1)).card
def nonprimitiveCount (N : ℕ) := ((range N).filter fun x => ¬primitive (x+1)).card

theorem sum_indicator (N x : ℕ) (hx : x<N) :
    (∑ d∈range (width N+1), if d ∣ x ∧ d ∣ beat (x+1) then (moebius d:ℝ) else 0) =
    if primitive (x+1) then 1 else 0 := by
  let g:=Nat.gcd x (beat (x+1))
  have bp : 0<beat (x+1) := by
    apply Nat.le_floor
    have : (1:ℝ) ≤ (x+1:ℕ) := by exact_mod_cast (show 1≤x+1 by omega)
    simpa using one_le_mul_of_one_le_of_one_le this Real.one_lt_goldenRatio.le
  have gp : 0<g := Nat.gcd_pos_of_pos_right _ bp
  have cut : (range (width N+1)).filter (fun d => d ∣ x ∧ d ∣ beat (x+1))=g.divisors := by
    ext d
    rw [mem_filter,Nat.mem_divisors,mem_range]
    constructor
    · rintro ⟨_,h⟩;exact ⟨Nat.dvd_gcd h.1 h.2,gp.ne'⟩
    · rintro ⟨hg,_⟩
      have div:=Nat.dvd_gcd_iff.mp hg
      refine ⟨?_,div⟩
      by_contra! hn
      have hmem : x∈rowsWithDivisor N d := mem_filter.mpr ⟨mem_range.mpr hx,div⟩
      rw [too_large _ _ (by omega)] at hmem
      exact notMem_empty _ hmem
  rw [← sum_filter,cut,coprime_indicator]
  have iff : primitive (x+1) ↔ g=1 := by simpa [g,Nat.Coprime] using primitive_iff (x+1)
  by_cases hg : g=1 <;> simp [iff,hg]

theorem primitive_frequency (N : ℕ) :
    (primitiveCount N:ℝ)/N=∑' d : ℕ,(moebius d:ℝ)*frequency N d := by
  rw [tsum_eq_sum (s:=range (width N+1)) (fun d hd => by
    have big : width N<d := by simp only [mem_range,not_lt] at hd;omega
    simp [frequency,too_large N d big])]
  simp only [frequency,← mul_div_assoc,← sum_div]
  congr 1
  calc
    (primitiveCount N:ℝ) = ∑ x∈range N,if primitive (x+1) then 1 else 0 := by
      rw [primitiveCount,natCast_card_filter]
    _ = ∑ x∈range N,∑ d∈range (width N+1),if d ∣ x ∧ d ∣ beat (x+1) then (moebius d:ℝ) else 0 :=
      sum_congr rfl fun x hx => (sum_indicator N x (mem_range.mp hx)).symm
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro d _
      rw [← sum_filter,sum_const,nsmul_eq_mul,mul_comm]
      rfl

theorem primitive_density :
    Tendsto (fun N : ℕ => (primitiveCount N:ℝ)/N) atTop (𝓝 (6/Real.pi^2)) := by
  simp_rw [primitive_frequency]
  rw [← mobius_series_value]
  have summ : Summable (fun d : ℕ => 40000/(d:ℝ)^2) := by
    simpa [div_eq_mul_inv] using (Real.summable_nat_pow_inv.mpr (by decide : 1<2)).mul_left (40000:ℝ)
  apply tendsto_tsum_of_dominated_convergence summ
  · intro d
    by_cases hd : d=0
    · subst d;simp
    · simpa only [div_eq_mul_inv,one_mul] using (divisor_limit d (Nat.pos_of_ne_zero hd)).const_mul (moebius d:ℝ)
  · apply Eventually.of_forall
    intro N d
    by_cases hd : d=0
    · subst d;simp
    · have h:=uniform_bound N d (Nat.pos_of_ne_zero hd)
      have m : |(moebius d:ℝ)| ≤ 1 := by exact_mod_cast (abs_moebius_le_one (n:=d))
      rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg h.1]
      exact (mul_le_mul_of_nonneg_right m h.1).trans (by simpa using h.2)

theorem nonprimitive_density :
    Tendsto (fun N : ℕ => (nonprimitiveCount N:ℝ)/N) atTop (𝓝 (1-6/Real.pi^2)) := by
  apply (tendsto_const_nhds.sub primitive_density).congr'
  filter_upwards [eventually_gt_atTop 0] with N hN
  have h : primitiveCount N + nonprimitiveCount N=N := by
    simpa [primitiveCount,nonprimitiveCount] using
      card_filter_add_card_filter_not (s:=range N) (fun x => primitive (x+1))
  have e : (primitiveCount N:ℝ)+(nonprimitiveCount N:ℝ)=N := by exact_mod_cast h
  have nz : (N:ℝ)≠0 := by exact_mod_cast hN.ne'
  change 1-_/(_ : ℝ)=_/_
  field_simp;linarith

theorem numerical_density :
    (0.6075:ℝ)<6/Real.pi^2 ∧ 6/Real.pi^2<(0.6085:ℝ) := by
  rw [lt_div_iff₀ (by positivity),div_lt_iff₀ (by positivity)]
  have h:=sq_lt_sq' (by linarith [Real.pi_pos] : -(3.1416:ℝ)<Real.pi) Real.pi_lt_d4
  have k:=sq_lt_sq' (by linarith [Real.pi_pos] : -Real.pi<(3.1415:ℝ)) Real.pi_gt_d4
  constructor <;> nlinarith

end
end Conjectures.Wythoff
