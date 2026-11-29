module

public import Mathlib.NumberTheory.Real.GoldenRatio
public import Mathlib.Tactic

/-! # Primitive rows of Kimberling's Wythoff array

The kth entry in row n is F(k+1) floor(nφ) + (n−1) F(k), with row and column
indices starting at one. Adjacent entries follow the Fibonacci rule.
-/

@[expose] public section
namespace Conjectures.Wythoff
open scoped goldenRatio
noncomputable section

def beat (n : ℕ) : ℕ := ⌊(n:ℝ)*Real.goldenRatio⌋₊
def row (n k : ℕ) : ℕ := Nat.fib (k+1)*beat n + (n-1)*Nat.fib k
def primitive (n : ℕ) : Prop := ∀ k : ℕ, (row n (k+1)).Coprime (row n (k+2))

theorem row_next (n k : ℕ) : row n (k+2)=row n k+row n (k+1) := by
  simp only [row,show k+2+1=k+1+2 by omega,Nat.fib_add_two (n:=k+1),Nat.fib_add_two (n:=k)]
  ring

theorem row_gcd (n k : ℕ) : (row n k).gcd (row n (k+1))=(n-1).gcd (beat n) := by
  induction k with
  | zero => simp [row,Nat.gcd_comm]
  | succ k ih => rw [row_next,Nat.gcd_add_self_right,Nat.gcd_comm];exact ih

theorem primitive_iff (n : ℕ) : primitive n ↔ (n-1).Coprime (beat n) := by
  simp [primitive,Nat.Coprime,row_gcd]

theorem golden_bounds : 1618/1000 < Real.goldenRatio ∧ Real.goldenRatio < 1619/1000 := by
  have sq := Real.goldenRatio_sq
  have hp := Real.one_lt_goldenRatio
  constructor <;> nlinarith

theorem beat_lower (n : ℕ) : (beat n:ℝ) ≤ n*Real.goldenRatio :=
  Nat.floor_le (by positivity [Real.goldenRatio_pos])
theorem beat_upper (n : ℕ) : (n:ℝ)*Real.goldenRatio < beat n+1 := Nat.lt_floor_add_one _

theorem even_among_three (n : ℕ) : ∃ j ∈ ({n,n+2,n+4}:Finset ℕ), 2 ∣ beat j := by
  by_contra! bad
  have b₀ := bad n (by simp)
  have b₂ := bad (n+2) (by simp)
  have b₄ := bad (n+4) (by simp)
  have lo (i : ℕ) : beat i+3 ≤ beat (i+2) := by
    have h := beat_upper (i+2)
    push_cast at h
    have t := beat_lower i
    have e : (beat i:ℝ)+3 < beat (i+2)+1 := by nlinarith [golden_bounds.1]
    exact Nat.lt_succ_iff.mp (by exact_mod_cast e)
  have hi : beat (n+4) ≤ beat n+7 := by
    have h := beat_lower (n+4)
    push_cast at h
    have e : (beat (n+4):ℝ) < (beat n+8:ℕ) := by push_cast; nlinarith [beat_upper n,golden_bounds.2]
    exact Nat.lt_succ_iff.mp (by exact_mod_cast e)
  have l := lo n
  have r := lo (n+2)
  change beat (n+2)+3 ≤ beat (n+4) at r
  omega

theorem six_contains_nonprimitive (n : ℕ) (hn : 1 ≤ n) :
    ∃ j : ℕ, n ≤ j ∧ j < n+6 ∧ ¬ primitive j := by
  let m := if n%2=1 then n else n+1
  have hm : n ≤ m ∧ m ≤ n+1 ∧ m%2=1 := by dsimp [m];split <;> omega
  obtain ⟨j,hj,hb⟩ := even_among_three m
  simp only [Finset.mem_insert,Finset.mem_singleton] at hj
  have jpos : n ≤ j ∧ j < n+6 ∧ 2 ∣ j-1 := by rcases hj with rfl|rfl|rfl <;> omega
  refine ⟨j,jpos.1,jpos.2.1,fun h => ?_⟩
  have g := Nat.dvd_gcd jpos.2.2 hb
  rw [(primitive_iff j).mp h] at g
  omega

theorem five_primitive : ∀ j : ℕ, 36 ≤ j → j ≤ 40 → primitive j := by
  intro j lo hi
  rw [primitive_iff]
  have hb (m t : ℕ) (h₁ : (t:ℝ) ≤ m*(1618/1000)) (h₂ : (m:ℝ)*(1619/1000) ≤ t+1) (hm : 0<m) : beat m=t := by
    apply (Nat.floor_eq_iff (by positivity [Real.goldenRatio_pos])).mpr
    have hp : (0:ℝ)<m := by exact_mod_cast hm
    constructor <;> nlinarith [mul_pos hp (sub_pos.mpr golden_bounds.1),mul_pos hp (sub_pos.mpr golden_bounds.2)]
  interval_cases j
  · rw [hb 36 58 (by norm_num) (by norm_num) (by decide)];decide
  · rw [hb 37 59 (by norm_num) (by norm_num) (by decide)];decide
  · rw [hb 38 61 (by norm_num) (by norm_num) (by decide)];decide
  · rw [hb 39 63 (by norm_num) (by norm_num) (by decide)];decide
  · rw [hb 40 64 (by norm_num) (by norm_num) (by decide)];decide

end
end Conjectures.Wythoff
