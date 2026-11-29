module

public import Conjectures.RotatingStarNorm

/-! # Separation of all stars from the third revolution onward -/

@[expose] public section
namespace Conjectures.RotatingStars

private theorem norm_two : padicNorm 2 (2:ℚ)=1/2 := by
  simpa using padicNorm.padicNorm_p (p:=2) (by decide)

private theorem norm_three : padicNorm 2 (3:ℚ)=1 := by
  exact (padicNorm.nat_eq_one_iff (p:=2) 3).mpr (by decide)

theorem levels (t : ℕ) :
    (∀ q, onGrid (stage t).current q → padicNorm 2 q ≤ (2:ℚ)^t) ∧
    (∀ z∈(stage t).older, ∀ q, onGrid z q → padicNorm 2 q < (2:ℚ)^t) ∧
    (2 ≤ t → ∀ q, onGrid (stage t).current q → padicNorm 2 q=(2:ℚ)^t) := by
  induction t with
  | zero =>
    refine ⟨?_,by simp [stage],by omega⟩
    intro q h
    obtain ⟨j,hj⟩:=h
    simpa [stage] using (hj ▸ (show padicNorm 2 ((stage 0).current.phase+(j:ℚ)/(stage 0).current.order) ≤ (2:ℚ)^0 by
      simpa [stage] using (padicNorm.of_int (p:=2) j)))
  | succ t ih =>
    obtain ⟨weak,old,strong⟩:=ih
    have old' : ∀ z∈(stage (t+1)).older, ∀ q,onGrid z q → padicNorm 2 q < (2:ℚ)^(t+1) := by
      intro z hz q hq
      have stepup : (2:ℚ)^t < (2:ℚ)^(t+1) := by
        rw [pow_succ]
        have pos : (0:ℚ)<2^t := by positivity
        linarith
      rcases List.mem_cons.mp hz with rfl|hz
      · exact (weak _ hq).trans_lt stepup
      · exact (old _ hz _ hq).trans stepup
    rcases t with _|t
    · refine ⟨?_,old',by omega⟩
      intro q hq
      obtain ⟨j,hj⟩:=hq
      rw [hj]
      have ph : (stage 1).current.phase= -1/2 := by norm_num [stage,step,lastPoint,nextPoint,nextOn]
      have sz : (stage 1).current.order=2 := rfl
      rw [ph,sz]
      apply padicNorm.nonarchimedean.trans
      apply max_le
      · simpa only [Int.cast_neg,Int.cast_one,Nat.cast_ofNat,Nat.zero_add,pow_one] using fraction_norm (-1) 2 (by decide)
      · simpa using fraction_norm j 2 (by decide)
    · have exactNew : ∀ q, onGrid (stage (t+1+1)).current q →
          padicNorm 2 q=(2:ℚ)^(t+1+1) := by
        apply fun q h => grid_level (by rw [order_at];omega)
          (by rw [order_at];apply order_lt_power;omega) ?_ h
        cases t with
        | zero =>
          have ph : (stage 2).current.phase= -3/4 := by norm_num [stage,step,lastPoint,nextPoint,nextOn, min_def]
          rw [ph,show (4:ℚ)=2*2 by norm_num,padicNorm.div,padicNorm.neg,
            padicNorm.mul,norm_three,norm_two]
          norm_num
        | succ t =>
          let s:=stage (t+1+1)
          let l:=lastPoint s.current
          let u:=nextPoint s.current s.older l
          have hl : padicNorm 2 l=(2:ℚ)^(t+1+1) := strong (by omega) _ (on_last _)
          obtain ⟨z,hz,hit⟩:=neighbor_old (t+1) (by omega)
          have hu : padicNorm 2 u < (2:ℚ)^(t+1+1) := old z hz _ hit
          change padicNorm 2 ((l+u)/2)=_
          rw [padicNorm.div,padicNorm.add_eq_max_of_ne (by rw [hl];exact hu.ne'),
            hl,max_eq_left hu.le,norm_two,pow_succ _ (t+1+1)]
          ring
      exact ⟨fun q h => (exactNew q h).le,old',fun _ => exactNew⟩

theorem prior_mem (i j : ℕ) (lt : i < j) : (stage i).current∈(stage j).older := by
  induction j with
  | zero => omega
  | succ j ih =>
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ lt) with h|rfl
    · exact List.mem_cons_of_mem _ (ih h)
    · exact List.mem_cons_self

end Conjectures.RotatingStars
