module

public import Conjectures.MixedDigitDivisorLimits
public import Conjectures.WythoffMobiusSeries
public import Mathlib.Analysis.Normed.Group.Tannery

/-! # Finite sieving of the mixed-radix digit sum -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset Filter ArithmeticFunction Topology
noncomputable section

def passed (R : Radix) (K n : ℕ) : ℝ :=
  mark ((Nat.gcd n (digitSum R 0 n)).Coprime (weight R K))

def visible (R : Radix) (n : ℕ) : ℝ := mark (n.Coprime (digitSum R 0 n))

def sieveValue (R : Radix) (K : ℕ) :=
  ∑ d∈(weight R K).divisors, (moebius d:ℝ)*invsq d

theorem passed_formula (R : Radix) (K n : ℕ) : passed R K n =
    ∑ d∈(weight R K).divisors, (moebius d:ℝ)*both R d n := by
  let W := weight R K
  let D := digitSum R 0 n
  let g := Nat.gcd (Nat.gcd n D) W
  have hw : W≠0 := (weight_pos R K).ne'
  have hg : g≠0 := (Nat.gcd_pos_of_pos_right _ (weight_pos R K)).ne'
  have fs : W.divisors.filter (fun d => d∣n ∧ d∣D)=g.divisors := by
    ext d
    simp only [mem_filter,Nat.mem_divisors,hw,hg,ne_eq,not_false_eq_true,and_true,g,Nat.dvd_gcd_iff]
    tauto
  have F := Conjectures.Wythoff.coprime_indicator g
  change mark (g=1) = _
  have e : mark (g=1) = ∑ d∈g.divisors,(moebius d:ℝ) := by
    rw [F]; by_cases h : g=1 <;> simp [mark,h]
  rw [e,← fs,sum_filter]
  apply sum_congr rfl
  intro d _
  by_cases h : d∣n ∧ d∣D <;> simp [both,mark,D] at h ⊢ <;> simp_all [D]

theorem passed_mean (R : Radix) (K N : ℕ) : mean (passed R K) N =
    ∑ d∈(weight R K).divisors, (moebius d:ℝ)*mean (both R d) N := by
  simp only [mean,passed_formula,sum_comm (s:=range N),sum_div,mul_div_assoc,← mul_sum]

theorem passed_limit (R : Radix) (K : ℕ) :
    Tendsto (mean (passed R K)) atTop (𝓝 (sieveValue R K)) := by
  simp only [funext (passed_mean R K),sieveValue]
  apply tendsto_finsetSum
  intro d hd
  exact (divisor_converges R (Nat.pos_of_mem_divisors hd) (Nat.dvd_of_mem_divisors hd)).const_mul _

theorem squarefree_caught (R : Radix) {d K : ℕ} (hd : Squarefree d) (hK : d ≤ K) :
    d∣weight R K := by
  rw [← Nat.prod_primeFactors_of_squarefree hd]
  apply (Nat.prod_primeFactors_dvd_iff (weight_pos R K).ne').mpr
  intro p hp
  obtain ⟨prime,dv,hn⟩ := Nat.mem_primeFactors.mp hp
  have le := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) dv
  exact Nat.mem_primeFactors.mpr ⟨prime,(R.factors K p prime).mpr
    (by have := R.lower K;omega),(weight_pos R K).ne'⟩

theorem sieve_limit (R : Radix) : Tendsto (sieveValue R) atTop (𝓝 (6/Real.pi^2)) := by
  let f := fun K d : ℕ => if d∣weight R K then (moebius d:ℝ)*invsq d else 0
  have hs : Summable invsq := by exact (show Summable (fun n : ℕ => ((n:ℝ)^2)⁻¹) from Real.summable_nat_pow_inv.mpr (by decide : 1<2)) |>.congr (fun n => by simp only [invsq,one_div])
  have h : Tendsto (fun K => ∑' d, f K d) atTop (𝓝 (∑' d, (moebius d:ℝ)*invsq d)) := by
    apply tendsto_tsum_of_dominated_convergence hs
    · intro d
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_ge_atTop d] with K hK
      by_cases hsq : Squarefree d
      · simp [f,squarefree_caught R hsq hK]
      · simp [f,moebius_eq_zero_of_not_squarefree hsq]
    · apply Eventually.of_forall
      intro K d
      dsimp [f]
      split
      · rw [abs_mul,abs_of_nonneg (invsq_nonneg _)]
        have m : |(moebius d:ℝ)| ≤ 1 := by exact_mod_cast (abs_moebius_le_one (n:=d))
        simpa using mul_le_mul_of_nonneg_right m (invsq_nonneg d)
      · simpa using invsq_nonneg d
  have eq (K : ℕ) : (∑' d, f K d)=sieveValue R K := by
    rw [tsum_eq_sum (s:=(weight R K).divisors) (fun d hd => by
      have nd : ¬d∣weight R K := fun dv => hd (Nat.mem_divisors.mpr ⟨dv,(weight_pos R K).ne'⟩)
      simp [f,nd])]
    apply sum_congr rfl
    intro d hd
    simp [f,Nat.dvd_of_mem_divisors hd]
  simp_rw [eq] at h
  simpa only [invsq,mul_one_div,Conjectures.Wythoff.mobius_series_value] using h

end
end Conjectures.MixedDigit
