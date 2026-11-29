module

public import Conjectures.GreedyCoprimeGrowth
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # A quantitative enclosure of the limiting coefficient -/
@[expose] public section
namespace Conjectures.CoprimeGaps
open Filter
open scoped Topology
noncomputable section

def value (seed i : ℕ) : ℝ := (state seed i).1

theorem value_step (seed i : ℕ) (hs : 1 ≤ seed) :
    2*value seed i≤value seed (i+1) ∧
    (value seed (i+1)-2*value seed i)^2 ≤ (72*16^16)*value seed i := by
  obtain ⟨lo,hi⟩ := increment seed i hs
  constructor
  · unfold value;exact_mod_cast lo
  · unfold value
    norm_cast

theorem tail_envelope (seed N : ℕ) (hs : 1 ≤ seed) (B : ℝ) (hB : 0≤B)
    (hroom : 4*(72*16^16)*(value seed N+B)≤B^2) (t : ℕ) :
    value seed (N+t)+B*(3/2:ℝ)^t ≤ (value seed N+B)*2^t := by
  induction t with
  | zero => simp
  | succ t ih =>
    let A := value seed N
    let a := value seed (N+t)
    let b := value seed (N+t+1)
    have hi : (b-2*a)^2 ≤ (72*16^16)*a := (value_step seed (N+t) hs).2
    have w : (2:ℝ)^t≤((3/2:ℝ)^t)^2 := by
      rw [←pow_mul,Nat.mul_comm t 2,pow_mul];gcongr <;> norm_num
    have K : (0:ℝ)≤72*16^16 := by positivity
    have al : a≤(A+B)*2^t := (le_add_of_nonneg_right (mul_nonneg hB (by positivity))).trans ih
    have u : (b-2*a)^2≤((B/2)*(3/2:ℝ)^t)^2 := by
      calc
        _ ≤ (72*16^16)*((A+B)*2^t) := hi.trans (mul_le_mul_of_nonneg_left al K)
        _ ≤ B^2/4*(2:ℝ)^t := by
          rw [←mul_assoc];exact mul_le_mul_of_nonneg_right (by dsimp [A];linarith) (by positivity)
        _ ≤ B^2/4*((3/2:ℝ)^t)^2 := mul_le_mul_of_nonneg_left w (by positivity)
        _ = _ := by ring
    have h := le_of_sq_le_sq u (mul_nonneg (by linarith) (by positivity))
    change b+B*(3/2:ℝ)^(t+1)≤(A+B)*2^(t+1)
    change a+B*(3/2:ℝ)^t≤(A+B)*2^t at ih
    rw [pow_succ,pow_succ]
    linarith

theorem enclosed_limit (seed N : ℕ) (hs : 1 ≤ seed) (B : ℝ) (hB : 0≤B)
    (hroom : 4*(72*16^16)*(value seed N+B)≤B^2) :
    ∃ c : ℝ, value seed N/2^(N+3)≤c ∧ c≤(value seed N+B)/2^(N+3) ∧
      Tendsto (fun n : ℕ => (term seed n:ℝ)/2^(n+1)) atTop (𝓝 c) := by
  let f (t : ℕ) := value seed (N+t)/2^(N+t+3)
  have mono : Monotone f := monotone_nat_of_le_succ (fun t => by
    have e := (value_step seed (N+t) hs).1
    dsimp [f]
    have d : (2:ℝ)^(N+(t+1)+3)=2^(N+t+3)*2 := by rw [show N+(t+1)+3=(N+t+3)+1 by omega,pow_succ _ (N+t+3)]
    rw [d,div_le_div_iff₀ (by positivity) (by positivity)]
    calc
      _ = (2*value seed (N+t))*2^(N+t+3) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right e (by positivity))
  have upper (t : ℕ) : f t≤(value seed N+B)/2^(N+3) := by
    have e := tail_envelope seed N hs B hB hroom t
    have q : value seed (N+t)≤(value seed N+B)*2^t :=
      (le_add_of_nonneg_right (mul_nonneg hB (by positivity))).trans e
    dsimp [f]
    rw [show N+t+3=t+(N+3) by omega,pow_add,←div_div,div_le_div_iff_of_pos_right (by positivity)]
    exact (div_le_iff₀ (by positivity)).mpr q
  have bdd : BddAbove (Set.range f) := ⟨_,fun _ ⟨t,ht⟩ => ht ▸ upper t⟩
  let c := ⨆ t,f t
  refine ⟨c,?_,ciSup_le upper,?_⟩
  · simpa [f] using (le_ciSup bdd 0)
  · apply (tendsto_add_atTop_iff_nat (N+2)).mp
    apply (tendsto_atTop_ciSup mono bdd).congr'
    filter_upwards [eventually_ge_atTop 1] with t ht
    dsimp [f,value,term]
    simp [show t+(N+2)≠1 by omega,show t+(N+2)≠2 by omega,
      show t+(N+2)-2=N+t by omega,show t+(N+2)+1=N+t+3 by omega]

end
end Conjectures.CoprimeGaps
