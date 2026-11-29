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

/-! # OEIS A131357. The limiting coefficient of the coprime-sum recurrence -/
@[expose] public section
namespace Conjectures.CoprimeGaps
open Filter
open scoped Topology
noncomputable section

set_option maxRecDepth 10000 in
private theorem a131357_prefix : value 2 300=16089967025238675989618474835917803663091400705924391749503191120443323751411570097652785148 := by
  have h : run 2 300=some (16089967025238675989618474835917803663091400705924391749503191120443323751411570097652785148,32179934050477351979236949671835607326182801411848783499006382240886647502823140195305568398) := by decide +kernel
  unfold value
  exact_mod_cast congrArg Prod.fst (run_sound (by decide) 300 h)

theorem a131357_asymptotic :
    ∃ c : ℝ, 0.9873393997556885598467 ≤ c ∧ c < 0.9873393997556885598467+1/10^22 ∧
      Tendsto (fun n : ℕ => (term 2 n:ℝ)/2^(n+1)) atTop (𝓝 c) := by
  obtain ⟨c,hlo,hhi,hc⟩ := enclosed_limit 2 300 (by decide) (2^195) (by positivity)
    (by rw [a131357_prefix];norm_num)
  rw [a131357_prefix] at hlo hhi
  refine ⟨c,le_trans (by rw [show 300+3=150+153 by decide,pow_add _ 150 153];norm_num) hlo,lt_of_le_of_lt hhi (by rw [show 300+3=150+153 by decide,pow_add _ 150 153];norm_num),hc⟩

end
end Conjectures.CoprimeGaps

#print axioms Conjectures.CoprimeGaps.a131357_asymptotic
