module

public import Conjectures.FourSquareRecords

/-! # Strict growth along all three infinite record chains -/

@[expose] public section
namespace Conjectures.FourSquareBalance

def high (j : ℕ) := if j%3=0 then 96*4^(j/3+2)
  else if j%3=1 then 176*4^(j/3+2) else 224*4^(j/3+2)
def enumerate : ℕ → ℕ
  | 0 => 1 | 1 => 11 | 2 => 53 | 3 => 96 | 4 => 224 | 5 => 384 | 6 => 896
  | j+7 => high j

theorem high_succ (j : ℕ) : high j<high (j+1) ∧ gap (high j)<gap (high (j+1)) := by
  let k:=j/3+2
  have hk : 2≤k := by dsimp [k];omega
  have pos : 0<4^k := by positivity
  rcases (show j%3=0 ∨ j%3=1 ∨ j%3=2 by omega) with h|h|h
  · have e : (j+1)/3+2=k := by dsimp [k];omega
    simp only [high,if_pos h,if_neg (show (j+1)%3≠0 by omega),if_pos (show (j+1)%3=1 by omega),e]
    exact ⟨by change 96*4^k<176*4^k;omega,scaled_jump (by decide) (by decide) hk jump_one⟩
  · have e : (j+1)/3+2=k := by dsimp [k];omega
    simp only [high,if_neg (show j%3≠0 by omega),if_pos h,if_neg (show (j+1)%3≠0 by omega),
      if_neg (show (j+1)%3≠1 by omega),e]
    exact ⟨by change 176*4^k<224*4^k;omega,scaled_jump (by decide) (by decide) hk jump_two⟩
  · have e : (j+1)/3+2=k+1 := by dsimp [k];omega
    simp only [high,if_neg (show j%3≠0 by omega),if_neg (show j%3≠1 by omega),
      if_pos (show (j+1)%3=0 by omega),e]
    rw [show 96*4^(k+1)=384*4^k by ring]
    exact ⟨by change 224*4^k<384*4^k;omega,scaled_jump (by decide) (by decide) hk jump_three⟩

theorem enum_succ (j : ℕ) : enumerate j<enumerate (j+1) ∧
    gap (enumerate j)<gap (enumerate (j+1)) := by
  by_cases h : j<7
  · interval_cases j <;> norm_num [enumerate,high,gap1,gap11,gap53,gap96,gap224,gap384,gap896,gap1536]
  · let k:=j-7
    have e : j=k+7 := by dsimp [k];omega
    rw [e];exact high_succ k

theorem position_mono : StrictMono enumerate := strictMono_nat_of_lt_succ fun j => (enum_succ j).1
theorem values_mono : StrictMono (fun j => gap (enumerate j)) :=
  strictMono_nat_of_lt_succ fun j => (enum_succ j).2

theorem listed_enum {n : ℕ} (h : listed n) : ∃ j,enumerate j=n := by
  rcases h with rfl|rfl|rfl|⟨k,rfl⟩|⟨k,rfl⟩|⟨k,rfl⟩
  · exact ⟨0,rfl⟩
  · exact ⟨1,rfl⟩
  · exact ⟨2,rfl⟩
  · cases k with
    | zero => exact ⟨3,rfl⟩
    | succ k => cases k with
      | zero => exact ⟨5,rfl⟩
      | succ k => exact ⟨3*k+7,by simp [enumerate,high]⟩
  · cases k with
    | zero => exact ⟨4,rfl⟩
    | succ k => cases k with
      | zero => exact ⟨6,rfl⟩
      | succ k => exact ⟨(3*k+2)+7,by
          have a : (3*k+2)%3=2 := by omega
          have b : (3*k+2)/3=k := by omega
          simp [enumerate,high,a,b] <;> ring⟩
  · exact ⟨(3*k+1)+7,by
      have a : (3*k+1)%3=1 := by omega
      have b : (3*k+1)/3=k := by omega
      simp [enumerate,high,a,b] <;> ring⟩

theorem earlier_record {n : ℕ} (hn : 0<n) : ∃ j,j≤n ∧ record j ∧ gap n≤gap j := by
  induction n using Nat.strong_induction_on with | _ n ih
  by_cases h : record n
  · exact ⟨n,le_rfl,h,le_rfl⟩
  have other : ∃ k,0<k ∧ k<n ∧ gap n≤gap k := by
    by_contra! no
    exact h ⟨hn,fun k hk lt => no k hk lt⟩
  obtain ⟨k,pk,lt,v⟩:=other
  obtain ⟨j,l,r,ge⟩:=ih k lt pk
  exact ⟨j,by omega,r,v.trans ge⟩

theorem characterize (three : ThreeSquares) (n : ℕ) : record n ↔ listed n := by
  refine ⟨record_listed three,?_⟩
  intro h;obtain ⟨i,rfl⟩:=listed_enum h
  have p:=position_mono.monotone (Nat.zero_le i)
  have f:enumerate 0=1 := rfl
  refine ⟨by omega,?_⟩
  intro k hk lt;obtain ⟨j,le,r,g⟩:=earlier_record hk
  obtain ⟨t,et⟩:=listed_enum (record_listed three r)
  have tj : t < i := position_mono.lt_iff_lt.mp (by omega)
  have step:=values_mono tj
  change gap (enumerate t)<gap (enumerate i) at step
  rw [et] at step
  exact g.trans_lt step

end Conjectures.FourSquareBalance
