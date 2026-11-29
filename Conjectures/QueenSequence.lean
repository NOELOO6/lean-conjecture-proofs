module

public import Conjectures.QueenRounds

/-! # Identifying every move with its shell index -/

@[expose] public section
namespace Conjectures.QueenSpiral
noncomputable section

theorem ring_board (k : ℕ) : Board (state (2*k+3)) (1-(k+3:ℕ):ℤ) ((k+3:ℕ)-1:ℤ)
    (1-(k+3:ℕ):ℤ) ((k+3:ℕ)-1:ℤ) := by
  induction k with
  | zero => exact base_board
  | succ k ih =>
    have hr : 3≤k+3 := by omega
    have a:=(right_move hr ih).2
    have b:=(top_move hr a).2
    have c:=(left_move hr b).2
    have d:=(bottom_move hr c).2
    rw [show 2*k.succ+3=(2*k+3)+1+1 by omega,state,state]
    convert d using 1 <;> push_cast <;> ring

theorem first_round (k : ℕ) : blackTerm (2*k+3)=index (k+3) .right ∧
    redTerm (2*k+3)=index (k+3) .top := by
  have hr : 3≤k+3 := by omega
  obtain ⟨black,b⟩:=right_move hr (ring_board k)
  exact ⟨black,(top_move hr b).1⟩

theorem second_round (k : ℕ) : blackTerm (2*k+4)=index (k+3) .left ∧
    redTerm (2*k+4)=index (k+3) .bottom := by
  have hr : 3≤k+3 := by omega
  obtain ⟨_,a⟩:=right_move hr (ring_board k)
  obtain ⟨_,b⟩:=top_move hr a
  obtain ⟨black,c⟩:=left_move hr b
  have red:=(bottom_move hr c).1
  change blackMove (state ((2*k+3)+1))=_ ∧ redMove (afterBlack (state ((2*k+3)+1)))=_
  rw [state];exact ⟨black,red⟩

theorem index_cast {r : ℕ} (hr : 3≤r) (s : Side) :
    (index r s:ℤ)=(2*(r:ℤ)-1)^2+offset r s := by
  have h:=(offset_bounds (r:=(r:ℤ)) (by exact_mod_cast hr) s).1
  simp only [index,start,Nat.cast_add,Nat.cast_pow,Nat.cast_sub (by omega : 1≤2*r),
    Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one,Int.toNat_of_nonneg h]

def increment : Side → ℕ
  | .right => 58
  | .top => 62
  | .left => 66
  | .bottom => 70

theorem shell_shift (k : ℕ) (s : Side) :
    index (k+2+3) s=index (k+3) s+16*k+increment s := by
  apply Int.ofNat_inj.mp
  rw [Nat.cast_add,Nat.cast_add,Nat.cast_mul,index_cast (by omega),index_cast (by omega)]
  push_cast
  have p : ((k:ℤ)+2+3)%2=((k:ℤ)+3)%2 := by omega
  have m : (-((k:ℤ)+2+3))%2=(-((k:ℤ)+3))%2 := by omega
  have a : rCol ((k:ℤ)+2+3)=rCol ((k:ℤ)+3) := by simp only [rCol,p]
  have b : rCol (-((k:ℤ)+2+3))=rCol (-((k:ℤ)+3)) := by simp only [rCol,m]
  cases s <;> simp only [offset,increment,p,m,a,b] <;> norm_num <;> ring

theorem red_recurrence (n : ℕ) : redTerm (n+4)=redTerm n+8*n+38 := by
  by_cases h : n<3
  · interval_cases n
    · change redTerm (2*0+4)=redMove (afterBlack b0)+8*0+38
      rw [(second_round 0).2,m1];decide +kernel
    · change redTerm (2*1+3)=redTerm 1+8*1+38
      rw [(first_round 1).2,redTerm,state_one,m3];decide +kernel
    · change redTerm (2*1+4)=redTerm 2+8*2+38
      rw [(second_round 1).2,redTerm,state_two,m5];decide +kernel
  · let k:=(n-3)/2
    have e : n=2*k+3 ∨ n=2*k+4 := by dsimp [k];omega
    rcases e with e|e
    · rw [e,show 2*k+3+4=2*(k+2)+3 by omega,(first_round (k+2)).2,(first_round k).2,shell_shift]
      simp only [increment];omega
    · rw [e,show 2*k+4+4=2*(k+2)+4 by omega,(second_round (k+2)).2,(second_round k).2,shell_shift]
      simp only [increment];omega

theorem black_recurrence (n : ℕ) (hn : 2≤n) : blackTerm (n+4)=blackTerm n+8*n+34 := by
  by_cases h : n=2
  · subst n;change blackTerm (2*1+4)=blackTerm 2+8*2+34
    rw [(second_round 1).1,blackTerm,state_two,m4];decide +kernel
  · let k:=(n-3)/2
    have e : n=2*k+3 ∨ n=2*k+4 := by dsimp [k];omega
    rcases e with e|e
    · rw [e,show 2*k+3+4=2*(k+2)+3 by omega,(first_round (k+2)).1,(first_round k).1,shell_shift]
      simp only [increment];omega
    · rw [e,show 2*k+4+4=2*(k+2)+4 by omega,(second_round (k+2)).1,(second_round k).1,shell_shift]
      simp only [increment];omega
end
end Conjectures.QueenSpiral
