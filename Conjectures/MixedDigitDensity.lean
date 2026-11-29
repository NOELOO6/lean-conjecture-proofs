module

public import Conjectures.MixedDigitSieve
public import Conjectures.MixedDigitPrimeTail

/-! # Natural density of integers coprime to their mixed-radix digit sum -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset Filter Topology
noncomputable section

theorem compare (R : Radix) (K n : ℕ) (hK : 0<K) :
    visible R n ≤ passed R K n ∧
    passed R K n ≤ visible R n+bigHit R (R.r K) n := by
  let D := digitSum R 0 n
  let g := Nat.gcd n D
  by_cases cop : n.Coprime D
  · have hg : g=1 := cop
    have pass : g.Coprime (weight R K) := by rw [hg];exact Nat.coprime_one_left _
    change mark (n.Coprime D) ≤ mark (g.Coprime _) ∧ mark (g.Coprime _) ≤ mark (n.Coprime D)+_
    have hn : 0≤bigHit R (R.r K) n := mark_nonneg _
    unfold mark
    rw [if_pos cop,if_pos pass]
    constructor <;> linarith
  by_cases pass : g.Coprime (weight R K)
  · have nz : n≠0 := by
      intro hn
      have g0 : g=0 := by simp [g,D,hn,digits_zero]
      have hW : weight R K≠1 := by
        have ht := weight_strict R hK
        change 1<weight R K at ht
        omega
      rw [g0,Nat.coprime_zero_left] at pass
      exact hW pass
    let p := g.minFac
    have hg : g≠1 := cop
    have hp : p.Prime := Nat.minFac_prime hg
    have hd : p∣g := Nat.minFac_dvd _
    have hpW : ¬p∣weight R K := fun h => hp.not_dvd_one (pass ▸ Nat.dvd_gcd hd h)
    have hc : R.r K≤p := le_of_not_gt (fun lt => hpW ((R.factors K p hp).mpr lt))
    have hit : 0<n ∧ ∃ q, q.Prime ∧ R.r K≤q ∧ q∣n ∧ q∣D :=
      ⟨Nat.pos_of_ne_zero nz,p,hp,hc,(Nat.dvd_gcd_iff.mp hd).1,(Nat.dvd_gcd_iff.mp hd).2⟩
    change mark (n.Coprime D) ≤ mark (g.Coprime _) ∧ mark (g.Coprime _) ≤
      mark (n.Coprime D)+mark (0<n ∧ ∃ q, q.Prime ∧ R.r K≤q ∧ q∣n ∧ q∣D)
    unfold mark
    rw [if_neg cop,if_pos pass,if_pos hit]
    norm_num
  · have hn : 0≤bigHit R (R.r K) n := mark_nonneg _
    change mark (n.Coprime D) ≤ mark (g.Coprime _) ∧ mark (g.Coprime _) ≤ mark (n.Coprime D)+_
    unfold mark
    rw [if_neg cop,if_neg pass]
    constructor <;> linarith

theorem compare_means (R : Radix) (K N : ℕ) (hK : 0<K) :
    |mean (visible R) N-mean (passed R K) N| ≤ mean (bigHit R (R.r K)) N := by
  have f := Finset.sum_le_sum (s:=range N) (fun n _ => (compare R K n hK).1)
  have g := Finset.sum_le_sum (s:=range N) (fun n _ => (compare R K n hK).2)
  rw [sum_add_distrib] at g
  have n0 : (0:ℝ)≤N := by positivity
  rw [mean,mean,mean,abs_of_nonpos (sub_nonpos.mpr (div_le_div_of_nonneg_right f n0))]
  have h := div_le_div_of_nonneg_right g n0
  rw [add_div] at h
  linarith

theorem density (R : Radix) : Tendsto (mean (visible R)) atTop (𝓝 (6/Real.pi^2)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have e : 0<ε/8 := by linarith
  have rtop : Tendsto R.r atTop atTop :=
    tendsto_atTop_mono (fun k => by change k≤R.r k;have := R.lower k;omega) tendsto_id
  have s := (Metric.tendsto_nhds.mp (sieve_limit R)) _ e
  have t := (tailSq_limit.comp rtop).eventually_lt_const e
  obtain ⟨K,hK,hs,ht⟩ := ((eventually_gt_atTop 0).and (s.and t)).exists
  have a := (Metric.tendsto_nhds.mp (passed_limit R K)) _ e
  have b := (remainder_limit R).eventually_lt_const e
  filter_upwards [a,b,eventually_ge_atTop (weight R 3)] with N ha hb hn
  have diff := (compare_means R K N hK).trans (bad_mean R (R.r K) hn)
  rw [Real.dist_eq] at ha hs ⊢
  change tailSq (R.r K)<ε/8 at ht
  have triangle := abs_add_le (mean (visible R) N-mean (passed R K) N)
    (mean (passed R K) N-6/Real.pi^2)
  have inner := abs_add_le (mean (passed R K) N-sieveValue R K) (sieveValue R K-6/Real.pi^2)
  rw [sub_add_sub_cancel] at triangle inner
  linarith

/-- A direct digit algorithm for the two OEIS statements. -/
def raw (r : ℕ → ℕ) (i n : ℕ) : ℕ :=
  if n=0 then 0 else if h : 1<r i then n%r i+raw r (i+1) (n/r i) else 0
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) h

theorem raw_eq (R : Radix) (i n : ℕ) : raw R.r i n=digitSum R i n := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    by_cases z : n=0
    · simp [z,raw,digits_zero]
    · have rad : 1<R.r i := by have := R.lower i;omega
      rw [raw,if_neg z,dif_pos rad,digits_step,ih _ (Nat.div_lt_self (by omega) rad)]

def frequency (r : ℕ → ℕ) (N : ℕ) : ℝ :=
  (((range N).filter (fun n => n.Coprime (raw r 0 n))).card:ℝ)/N

theorem frequency_eq (R : Radix) : frequency R.r=mean (visible R) := by
  funext N
  rw [frequency,mean,Finset.natCast_card_filter]
  apply congrArg (·/(N:ℝ))
  apply sum_congr rfl
  intro n _
  rw [raw_eq]
  by_cases h : n.Coprime (digitSum R 0 n) <;> simp [visible,mark,h]

end
end Conjectures.MixedDigit
