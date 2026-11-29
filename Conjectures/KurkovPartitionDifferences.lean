module

public import Conjectures.KurkovPartitionCounts

/-! # Removing a binary denomination by a single finite difference -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

theorem ways_small (j x : ℕ) (h : x<2^(j+1)) : ways (j+1) x=ways j x := by
  simp [ways,Nat.div_eq_of_lt h]

theorem ways_stable (j h x : ℕ) (hx : x<2^(j+1)) : ways (j+h) x=ways j x := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.add_succ,ways_small,ih]
    exact hx.trans_le (Nat.pow_le_pow_right (by decide) (by omega))

theorem ways_binary (j x : ℕ) (hx : 2*x<2^(j+1)) : ways j (2*x)=binary x := by
  unfold binary
  have bound : 2*x<2^(x.log2+1+1) := by
    have := @Nat.lt_log2_self x
    rw [pow_succ];omega
  by_cases h : j≤x.log2+1
  · rw [←ways_stable j (x.log2+1-j) (2*x) hx,Nat.add_sub_of_le h]
  · rw [←ways_stable (x.log2+1) (j-(x.log2+1)) (2*x) bound,Nat.add_sub_of_le (by omega)]

theorem ways_add (j x : ℕ) : ways (j+1) (x+2^(j+1))=
    ways j (x+2^(j+1))+ways (j+1) x := by
  let w := 2^(j+1)
  have hw : 0<w := by positivity
  change ways (j+1) (x+w)=_
  rw [ways,ways,Nat.add_div_right _ hw,sum_range_succ']
  simp only [Nat.mul_zero,Nat.sub_zero]
  rw [add_comm]
  congr 1
  apply sum_congr rfl;intro d _
  congr 1
  change x+w-w*(d+1)=x-w*d
  rw [Nat.mul_succ];omega

def sample (D v h k : ℕ) := ways (D+h) (2*(2^D*k+v))

def pad (f : ℕ → ℚ) (k j : ℕ) := if j≤k then f (k-j) else 0

theorem pad_difference (D v h k j : ℕ) (hv : v<2^D) :
    pad (sample D v h) k j=pad (sample D v (h+1)) k j-pad (sample D v (h+1)) k (j+2^h) := by
  by_cases hj : j≤k
  · rw [pad,if_pos hj,pad,if_pos hj,pad]
    let q := k-j
    let w := 2^h
    have power : 2^(D+h+1)=2*(2^D*w) := by rw [pow_succ,pow_add];ring
    by_cases hp : j+2^h≤k
    · rw [if_pos hp]
      have hq : q=k-(j+w)+w := by dsimp [q,w];omega
      have index : 2*(2^D*q+v)=2*(2^D*(k-(j+w))+v)+2^(D+h+1) := by
        rw [hq,Nat.mul_add,power];ring
      change ways (D+h) (2*(2^D*q+v))=ways (D+h+1) (2*(2^D*q+v))-ways (D+h+1) _
      rw [index,ways_add];ring
    · rw [if_neg hp,sub_zero]
      have hq : q+1≤w := by dsimp [q,w];omega
      have small : 2*(2^D*q+v)<2^(D+h+1) := by
        rw [power]
        have bound := Nat.mul_le_mul_left (2^D) hq
        rw [Nat.mul_succ] at bound
        omega
      exact (ways_small _ _ small).symm
  · simp [pad,hj,show ¬j+2^h≤k from fun hh => hj ((Nat.le_add_right j _).trans hh)]

end Conjectures.KurkovPartitions
