import WheelPattern
import Mathlib.Data.Nat.Squarefree
namespace FiroozCount.PrimeParity
open Nat
private def first (s a : ℕ) := if a%s=0 then 0 else s-a%s

private theorem first_ok {s : ℕ} (hs : 0 < s) (a i : ℕ) :
    s ∣ a+i ↔ first s a ≤ i ∧ s ∣ i-first s a := by
  by_cases z : a%s=0
  · rw [first,if_pos z,Nat.sub_zero,and_iff_right (Nat.zero_le _)]
    exact Nat.dvd_add_right (Nat.dvd_of_mod_eq_zero z)
  have rem:=Nat.mod_lt a hs
  have multiple : s∣a+first s a := by
    apply Nat.dvd_of_mod_eq_zero
    rw [first,if_neg z,←Nat.mod_add_mod,show a%s+(s-a%s)=s by omega,Nat.mod_self]
  by_cases low : i < first s a
  · have small : a%s+i<s := by unfold first at low;rw [if_neg z] at low;omega
    have nonzero : (a+i)%s≠0 := by
      rw [←Nat.mod_add_mod,Nat.mod_eq_of_lt small];omega
    exact iff_of_false (fun h=>nonzero (Nat.mod_eq_zero_of_dvd h)) (fun h=>by omega)
  · rw [and_iff_right (by omega : first s a ≤ i)]
    calc s∣a+i ↔ s∣(a+first s a)+(i-first s a) := by rw [show (a+first s a)+(i-first s a)=a+i by omega]
         _ ↔ _ := Nat.dvd_add_right multiple

private theorem one_bit (j : ℕ) : (1:ℕ).testBit j=true ↔ j=0 := by
  cases j <;> simp [Nat.testBit_succ]

def squareRow (a w k : ℕ) : ℕ :=
  let s:=k^2
  let offset:=first s a
  if w ≤ offset then 0 else
    (if w ≤ s then 1 else Wheel30.copies s 1 ((w/s+2).log2+1)) <<< offset

theorem square_row_ok {a w k i : ℕ} (hk : 0 < k) (hi : i < w) :
    (squareRow a w k).testBit i = true ↔ k^2∣a+i := by
  let s:=k^2
  have pos : 0<s := pow_pos hk _
  rw [first_ok pos]
  unfold squareRow
  change (if w ≤ first s a then 0 else _ <<< first s a).testBit i = true ↔ _
  split
  · simp only [Nat.zero_testBit,Bool.false_eq_true,false_iff];omega
  · rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq]
    by_cases inrange : first s a ≤ i
    · simp only [inrange,true_and]
      split
      · have lim : i-first s a < s := by omega
        rw [one_bit,Nat.dvd_iff_mod_eq_zero,Nat.mod_eq_of_lt lim]
      · rw [Wheel30.copies_spec pos (fun j h=>by rw [one_bit] at h;omega),one_bit,
          and_iff_right (by change i-first s a < s*2^((w/s+2).log2+1);have := row_fits (width:=w) pos;omega),Nat.dvd_iff_mod_eq_zero]
    · simp [inrange]

def squareRows (a w : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => squareRows a w k ||| squareRow a w (k+2)

theorem square_rows_ok {a w i : ℕ} (hi : i < w) (k : ℕ) :
    (squareRows a w k).testBit i=true ↔ ∃ j, 2 ≤ j ∧ j ≤ k+1 ∧ j^2 ∣ a+i := by
  induction k with
  | zero => simp only [squareRows,Nat.zero_testBit,Bool.false_eq_true,false_iff];omega
  | succ k ih =>
    rw [squareRows,Nat.testBit_or,Bool.or_eq_true,ih,square_row_ok (by omega) hi]
    constructor
    · rintro (⟨j,l,h,d⟩|end')
      · exact ⟨j,l,by omega,d⟩
      · exact ⟨k+2,by omega,by omega,end'⟩
    · rintro ⟨j,l,h,d⟩
      by_cases last : j=k+2
      · right;simpa [last] using d
      · left;exact ⟨j,l,by omega,d⟩

theorem squarefree_window {a w limit i : ℕ} (two : 2 ≤ limit) (hi : i < w)
    (pos : 0 < a) (high : a+w ≤ (limit+1)^2) :
    Squarefree (a+i) ↔ (squareRows a w (limit-1)).testBit i=false := by
  rw [Bool.eq_false_iff]
  change Squarefree (a+i) ↔ ¬((squareRows a w (limit-1)).testBit i = true)
  rw [square_rows_ok (a:=a) hi, Nat.sub_add_cancel (by omega : 1 ≤ limit)]
  constructor
  · intro sf ⟨j,l,_,dv⟩
    have u:=Nat.isUnit_iff.mp (sf j (by simpa [pow_two] using dv))
    omega
  · intro none j dv
    by_cases unit : j ≤ 1
    · have nonzero : j≠0 := by rintro rfl;simp at dv;omega
      rw [show j=1 by omega];exact isUnit_one
    · exfalso
      have prod := Nat.le_of_dvd (by omega : 0<a+i) dv
      have le : j ≤ limit := by
        by_contra! h
        have sq:=Nat.pow_le_pow_left (by omega : limit+1 ≤ j) 2
        rw [pow_two j] at sq;omega
      exact none ⟨j,by omega,le,by simpa [pow_two] using dv⟩

end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.squarefree_window
