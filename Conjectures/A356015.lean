/-
Kotesovec’s factorial harmonic-sum constant

What limit is obtained by dividing the sequence by the factorial, and do its initial
decimal digits match the prediction?

For A356015 the quotient a(n)/n! tends to the sum of log(1+1/k)/k! over k ≥ 1. The proof
certifies the predicted interval from 0.95488757 to 0.95488758.

Grouping indices with floor(n/i)=k gives a difference of harmonic numbers. Its limit is
log(1+1/k), and its uniform bound allows passage to the infinite sum. The first eleven
logarithms are enclosed by rational Taylor sums. The remaining factorial tail is bounded
by a geometric series. Lean checks the arithmetic enclosures in the kernel.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A356015.md
-/

module

public import Conjectures.HarmonicLogBounds
public import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent

/-! # A356015. The limiting constant of the factorial and harmonic sum

The finite decimal integers below bound explicit rational Taylor sums.
The proof of each bound uses the kernel evaluator.
-/

@[expose] public section
namespace Conjectures.FactorialAverages
open Finset Filter Topology

private def rounded (i : ℕ) : ℕ :=
  [69314718055,20273255405,4794701207,929764797,151934630,21409816,2649432,292120,29034,2626,217][i]?.getD 0

private theorem rational_enclosure : ∀ z : Fin 11,
    let j:=z.val+1
    (rounded z.val:ℚ)/100000000000 ≤ logCut j/(j.factorial:ℚ) ∧
    logCut j/(j.factorial:ℚ) ≤ (rounded z.val+1:ℚ)/100000000000 := by
  decide +kernel

private theorem inside (i : ℕ) (hi : i < 11) :
    (rounded i:ℝ)/100000000000 ≤ harmonicLimit i ∧
    harmonicLimit i ≤ (rounded i+2:ℝ)/100000000000 := by
  obtain ⟨al,au⟩:=rational_enclosure ⟨i,hi⟩
  have lower : (rounded i:ℝ)/100000000000 ≤ (logCut (i+1):ℝ)/((i+1).factorial:ℝ) := by
    have h:= (Rat.cast_le (K:=ℝ)).mpr al
    push_cast at h;exact h
  have upper : (logCut (i+1):ℝ)/((i+1).factorial:ℝ) ≤ ((rounded i:ℝ)+1)/100000000000 := by
    have h:= (Rat.cast_le (K:=ℝ)).mpr au
    push_cast at h;exact h
  have fac : 1 ≤ ((i+1).factorial:ℝ) := by exact_mod_cast Nat.factorial_pos (i+1)
  obtain ⟨lo,up⟩:=log_bounds (i+1) (by omega)
  push_cast at lo up
  unfold harmonicLimit
  constructor
  · exact lower.trans (div_le_div_of_nonneg_right lo (by positivity))
  · have extra : (1/100000000000:ℝ)/((i+1).factorial:ℝ) ≤ 1/100000000000 :=
      div_le_self (by norm_num) fac
    have h:=div_le_div_of_nonneg_right up (by positivity : (0:ℝ) ≤ (i+1).factorial)
    rw [add_div] at h
    linarith

theorem harmonic_interval : (0.95488757:ℝ) ≤ ∑' i,harmonicLimit i ∧
    (∑' i,harmonicLimit i) ≤ (0.95488758:ℝ) := by
  have summable:=Summable.of_nonneg_of_le harmonic_nonneg harmonic_le_fact inv_factorial_sum
  have lower:=summable.sum_le_tsum (range 11) (fun i _ => harmonic_nonneg i)
  have eq:=summable.sum_add_tsum_nat_add 11
  have tail:=tail_geometric harmonicLimit harmonic_nonneg harmonic_le_fact 11
  have sl:=sum_le_sum (s:=range 11) (fun i hi => (inside i (mem_range.mp hi)).1)
  have su:=sum_le_sum (s:=range 11) (fun i hi => (inside i (mem_range.mp hi)).2)
  have a : (0.95488757:ℝ) ≤ ∑ i∈range 11,(rounded i:ℝ)/100000000000 := by
    norm_num [sum_range_succ,rounded]
  have b : (∑ i∈range 11,(rounded i+2:ℝ)/100000000000)+2*((11+1).factorial:ℝ)⁻¹ ≤ (0.95488758:ℝ) := by
    norm_num [sum_range_succ,rounded,Nat.factorial]
  exact ⟨a.trans (sl.trans lower),by linarith⟩

theorem harmonic_prediction : ∃ c : ℝ, (0.95488757 : ℝ) ≤ c ∧ c ≤ 0.95488758 ∧
    Asymptotics.IsEquivalent Filter.atTop (fun n : ℕ => (harmonicSum n : ℝ))
      (fun n : ℕ => c * (n.factorial : ℝ)) := by
  let c:=∑' i,harmonicLimit i
  obtain ⟨a,b⟩:=harmonic_interval
  refine ⟨c,a,b,Asymptotics.isEquivalent_of_tendsto_one ?_⟩
  have pos : c≠0 := by dsimp [c];linarith
  have lim:=harmonic_asymptotic.div_const c
  have eq : (fun n : ℕ => (harmonicSum n:ℝ))/(fun n : ℕ => c*(n.factorial:ℝ))=
      fun n : ℕ => (harmonicSum n:ℝ)/(n.factorial:ℝ)/c := by
    funext n;simp only [Pi.div_apply,div_div,mul_comm]
  rw [eq]
  simpa only [show (∑' i,harmonicLimit i)=c by rfl,div_self pos] using lim

end Conjectures.FactorialAverages
