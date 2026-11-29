module

public import Conjectures.GreedyGrayWalk

/-! # The skew-binary carry at each step of the walk

Skew digit i has weight 2^(i+1)−1. At most one digit is two, and every
less significant digit is then zero. Incrementing clears that two and
increments the next digit, or increments digit zero if no two is
present. The bit selected by the greedy walk is exactly the highest
position changed by this ordinary skew-binary increment.
-/

@[expose] public section
namespace Conjectures.GreedyGray
open Finset
noncomputable section

def digit (n i : ℕ) := if i+1=button n then 2 else ((vertex n).testBit i).toNat
def weight (i : ℕ) := 2^(i+1)-1
def updateDigit (d : ℕ → ℕ) (k i : ℕ) := if i=k then d i+1 else if i+1=k then 0 else d i

theorem digit_two (n i : ℕ) : digit n i=2 ↔ i+1=button n := by
  unfold digit;split_ifs with h
  · simp [h]
  · cases (vertex n).testBit i <;> simp [h]

theorem low_bit {n i : ℕ} (lt : i<button n) : (vertex n).testBit i=false := by
  obtain ⟨q,_,e⟩:=quotient n
  rw [e,Nat.testBit_mul_two_pow];simp [Nat.not_le.mpr lt]

theorem selected_bit (n : ℕ) :
    (vertex n).testBit (button n)=decide (button n<level (row n+1)) := by
  obtain ⟨q,h,e⟩:=quotient n
  rw [e,Nat.testBit_mul_two_pow]
  simp only [more_iff h]
  simp [Nat.testBit_eq_decide_div_mod_eq,Nat.odd_iff]

theorem digit_bound (n i : ℕ) : digit n i≤2 := by
  unfold digit;split_ifs <;> cases (vertex n).testBit i <;> decide

theorem low_digits {n i b : ℕ} (two : digit n i=2) (lt : b < i) : digit n b=0 := by
  have eq:=(digit_two n i).mp two
  simp [digit,show b+1≠button n by omega,low_bit (show b<button n by omega)]

theorem digit_init (i : ℕ) : digit 0 i=0 := by simp [digit,at_zero.2.1,at_zero.2.2]

theorem digit_next (n i : ℕ) : digit (n+1) i=updateDigit (digit n) (button n) i := by
  have bit := selected_bit n
  by_cases more : button n<level (row n+1)
  · have b:=(next_inside more).2
    simp only [more,decide_true] at bit
    by_cases eq : i=button n
    · subst i;simp [updateDigit,digit,b,bit]
    · have h : i+1≠button n+1 := by omega
      by_cases prev : i+1=button n
      · have low:=low_bit (show i<button n by omega)
        simp [updateDigit,digit,b,h,eq,prev,toggle,Nat.testBit_xor,Nat.testBit_two_pow,Ne.symm eq,low]
      · simp [updateDigit,digit,b,h,eq,prev,toggle,Nat.testBit_xor,Nat.testBit_two_pow,Ne.symm eq]
  · have b:=(next_last more).2
    simp only [more,decide_false] at bit
    by_cases eq : i=button n
    · subst i;simp [updateDigit,digit,b,bit,toggle,Nat.testBit_xor,Nat.testBit_two_pow]
    · by_cases prev : i+1=button n
      · have low:=low_bit (show i<button n by omega)
        simp [show button n≠0 by omega,updateDigit,digit,b,eq,prev,toggle,Nat.testBit_xor,Nat.testBit_two_pow,Ne.symm eq,low]
      · simp [updateDigit,digit,b,eq,prev,toggle,Nat.testBit_xor,Nat.testBit_two_pow,Ne.symm eq]

theorem highest_change (n : ℕ) : digit (n+1) (button n)=digit n (button n)+1 ∧
    ∀ i,button n < i → digit (n+1) i=digit n i := by
  refine ⟨by rw [digit_next];simp [updateDigit],?_⟩
  intro i h;rw [digit_next];simp [updateDigit,show i≠button n by omega,show i+1≠button n by omega]

theorem weight_succ (k : ℕ) : weight (k+1)=2*weight k+1 := by
  unfold weight
  have h : 0<2^(k+1) := by positivity
  rw [pow_succ 2 (k+1)];omega

theorem represents (n N : ℕ) (hn : n≤N) :
    ∑ i∈range N,digit n i*weight i=n := by
  induction n with
  | zero => simp [digit_init]
  | succ n ih =>
    let k:=button n
    have hk : k<N := by dsimp [k,button];omega
    have point (i : ℕ) :
        digit (n+1) i*weight i+(if i+1=k then 2*weight i else 0)=
        digit n i*weight i+(if i=k then weight i else 0) := by
      rw [digit_next]
      by_cases e : i=k
      · subst i;simp [updateDigit,k,Nat.add_mul]
      · by_cases h : i+1=k
        · have two:=(digit_two n i).mpr h;simp [updateDigit,show button n=k from rfl,e,h,two]
        · simp [updateDigit,show button n=k from rfl,e,h]
    have h:=sum_congr (s₁:=range N) rfl (fun i _ => point i)
    simp only [sum_add_distrib] at h
    rw [ih (by omega),Finset.sum_ite_eq',if_pos (mem_range.mpr hk)] at h
    by_cases z : k=0
    · have zero : (∑ i∈range N,if i+1=k then 2*weight i else 0)=0 := by simp [z]
      rw [zero,add_zero,show weight k=1 by rw [z];decide] at h
      exact h
    · have le : k-1<N := by omega
      simp_rw [show ∀ i : ℕ,i+1=k ↔ i=k-1 by intro i;omega] at h
      rw [Finset.sum_ite_eq',if_pos (mem_range.mpr le)] at h
      have successor_weight :=weight_succ (k-1)
      rw [show k-1+1=k by omega] at successor_weight
      omega

end
end Conjectures.GreedyGray
