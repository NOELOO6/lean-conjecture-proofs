/-
Doubling rates of two greedy coprime-sum sequences

What happens when each term of the greedy coprime-sum sequence is divided by its
predicted power of two?

Start with 1 and either 2 or 3. At each step, add the two least integers greater than the
last term that are coprime to the running sum. Petros Hadjicostas predicted the leading
constants when the nth term is divided by 2ⁿ⁺¹. Lean proves both limits exist and
certifies the digits.

Inclusion–exclusion bounds the gap to the next coprime number uniformly in the starting
point. This controls the entire tail after 300 recurrence steps, each computed by the
Lean kernel. A308669 also asks whether the two sequences have equal increments above
doubling infinitely often. That second conjecture remains open here.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A131357.md
-/

module

public import Conjectures.GreedyCoprimePrefix
public import Conjectures.GreedyCoprimeLimit

/-! # OEIS A308669. The limiting coefficient of the coprime-sum recurrence -/
@[expose] public section
namespace Conjectures.CoprimeGaps
open Filter
open scoped Topology
noncomputable section

set_option maxRecDepth 10000 in
private theorem a308669_prefix : value 3 300=16519089394619966345262082748419589276329448867744647500354231419637476516684740157629268730 := by
  have h : run 3 300=some (16519089394619966345262082748419589276329448867744647500354231419637476516684740157629268730,33038178789239932690524165496839178552658897735489295000708462839274953033369480315258535534) := by decide +kernel
  unfold value
  exact_mod_cast congrArg Prod.fst (run_sound (by decide) 300 h)

theorem a308669_asymptotic :
    ∃ c : ℝ, 1.0136719224974731811 ≤ c ∧ c < 1.0136719224974731811+1/10^19 ∧
      Tendsto (fun n : ℕ => (term 3 n:ℝ)/2^(n+1)) atTop (𝓝 c) := by
  obtain ⟨c,hlo,hhi,hc⟩ := enclosed_limit 3 300 (by decide) (2^195) (by positivity)
    (by rw [a308669_prefix];norm_num)
  rw [a308669_prefix] at hlo hhi
  refine ⟨c,le_trans (by rw [show 300+3=150+153 by decide,pow_add _ 150 153];norm_num) hlo,lt_of_le_of_lt hhi (by rw [show 300+3=150+153 by decide,pow_add _ 150 153];norm_num),hc⟩

end
end Conjectures.CoprimeGaps

#print axioms Conjectures.CoprimeGaps.a308669_asymptotic
