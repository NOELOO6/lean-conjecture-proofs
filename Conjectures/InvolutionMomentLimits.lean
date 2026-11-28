module

public import Conjectures.InvolutionRatios

/-! # Bounds and limits for binomial moments of adjacent transpositions -/

@[expose] public section
namespace Conjectures.Involution
open Filter
open scoped Topology
noncomputable section

def moment (n k : ℕ) : ℝ := ((n-k).choose k:ℝ)*pop (n-2*k)/pop n

theorem moment_zero (n : ℕ) : moment n 0=1 := by simp [moment,(pop_pos n).ne']

theorem pop_two (n : ℕ) : pop (n+2)=((n:ℝ)+1+ratio n)*pop n := by
  rw [pop_rec,ratio]
  field_simp [(pop_pos n).ne']
  <;> ring

theorem moment_step (n k : ℕ) :
    moment (n+2*(k+1)) (k+1)=moment (n+2*k) k*factor n k/(k+1) := by
  have e := congrArg (fun z : ℕ => (z:ℝ)) (Nat.add_one_mul_choose_eq (n+k) k)
  push_cast at e
  unfold moment factor
  rw [show n+2*(k+1)-(k+1)=n+k+1 by omega,show n+2*k-k=n+k by omega,
    Nat.add_sub_cancel,Nat.add_sub_cancel,show n+2*(k+1)=n+2*k+2 by omega,pop_two]
  push_cast
  have a := pop_pos (n+2*k)
  have b := ratio_pos (n+2*k)
  have hp : (n:ℝ)+2*k+1+ratio (n+2*k)≠0 := by positivity
  field_simp
  linear_combination pop n*e*(-1)

theorem moment_nonneg (n k : ℕ) : 0≤moment n k := by
  have := pop_pos (n-2*k)
  have := pop_pos n
  unfold moment
  positivity

theorem moment_above {n k : ℕ} (h : n<2*k) : moment n k=0 := by
  have hk : n-k<k := by omega
  simp [moment,Nat.choose_eq_zero_of_lt hk]

theorem offset_bound (n k : ℕ) : moment (n+2*k) k≤1/(k.factorial:ℝ) := by
  induction k with
  | zero => simp [moment_zero]
  | succ k ih =>
    rw [moment_step,Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ]
    have h : moment (n+2*k) k*factor n k≤moment (n+2*k) k :=
      mul_le_of_le_one_right (moment_nonneg ..) (factor_le ..)
    have hk : 0<(k:ℝ)+1 := by positivity
    apply (div_le_iff₀ hk).mpr
    calc
      _ ≤ 1/(k.factorial:ℝ) := h.trans ih
      _ = _ := by field_simp

theorem moment_bound (n k : ℕ) : moment n k≤1/(k.factorial:ℝ) := by
  by_cases h : 2*k≤n
  · obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le' h
    exact offset_bound m k
  · rw [moment_above (by omega)]
    positivity

theorem offset_limit (k : ℕ) :
    Tendsto (fun n => moment (n+2*k) k) atTop (𝓝 (1/(k.factorial:ℝ))) := by
  induction k with
  | zero => simp [moment_zero,tendsto_const_nhds]
  | succ k ih =>
    simp only [moment_step]
    have h := (ih.mul (factor_limit k)).div_const ((k:ℝ)+1)
    simpa [Nat.factorial_succ,div_eq_mul_inv,mul_comm,mul_assoc,mul_left_comm] using h

theorem moment_limit (k : ℕ) : Tendsto (fun n => moment n k) atTop (𝓝 (1/(k.factorial:ℝ))) :=
  (tendsto_add_atTop_iff_nat (2*k)).mp (offset_limit k)

end
end Conjectures.Involution
