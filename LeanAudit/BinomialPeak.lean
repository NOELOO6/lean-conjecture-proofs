import LucasOddTarget
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
namespace Conjectures.LucasOdd
open Finset OMA.S_oeis_a399306

def middle (n r : ℕ) := ((n+r)/2).choose r*((n+r+1)/2).choose r

theorem smooth (a b r : ℕ) (hr : r ≤ a) (hab : a ≤ b) :
    a.choose r*(b+1).choose r ≤ (a+1).choose r*b.choose r := by
  have ha := Nat.choose_mul_succ_eq a r
  have hb := Nat.choose_mul_succ_eq b r
  have hpos : 0 < (a+1-r)*(b+1-r) := by apply Nat.mul_pos <;> omega
  apply Nat.le_of_mul_le_mul_right (c:=(a+1-r)*(b+1-r))
  · have h0 : (b+1)*(a+1-r) ≤ (a+1)*(b+1-r) := by
      have ta : a+1-r+r=a+1 := by omega
      have tb : b+1-r+r=b+1 := by omega
      nlinarith [congrArg (·*r) ta,congrArg (·*r) tb,congrArg (·*(b+1-r)) ta,
        congrArg (·*(a+1-r)) tb,Nat.mul_le_mul_right r (show a+1-r ≤ b+1-r by omega)]
    calc
      _ = a.choose r*(a+1-r)*((b+1).choose r*(b+1-r)) := by ring
      _ = (a.choose r*b.choose r)*((b+1)*(a+1-r)) := by rw [←hb]; ring
      _ ≤ (a.choose r*b.choose r)*((a+1)*(b+1-r)) := Nat.mul_le_mul_left _ h0
      _ = (a.choose r*(a+1))*(b.choose r*(b+1-r)) := by ring
      _ = _ := by rw [ha]; ring
  · exact hpos

private theorem smooth_total (a b r : ℕ) (hr : r ≤ a) (hab : a ≤ b) :
    a.choose r*b.choose r ≤ ((a+b)/2).choose r*((a+b+1)/2).choose r := by
  induction h : b-a using Nat.strong_induction_on generalizing a b with
  | h k ih =>
    by_cases small : b ≤ a+1
    · have ha : (a+b)/2=a := by omega
      have hb : (a+b+1)/2=b := by omega
      rw [ha,hb]
    · have hm:=smooth a (b-1) r hr (by omega)
      rw [show b-1+1=b by omega] at hm
      have H:=ih ((b-1)-(a+1)) (by omega) (a+1) (b-1) (by omega) (by omega) rfl
      rw [show a+1+(b-1)=a+b by omega] at H
      exact hm.trans H

theorem balanced_bound (n i j : ℕ) (hji : j ≤ i) (hin : i ≤ n) :
    i.choose j*(n-j).choose (n-i) ≤ middle n (i-j) := by
  let r:=i-j
  have h1 : i.choose j=i.choose r := Nat.choose_symm_of_eq_add (by dsimp [r]; omega)
  have h2 : (n-j).choose (n-i)=(n-j).choose r := Nat.choose_symm_of_eq_add (by dsimp [r]; omega)
  rw [h1,h2]
  have first (a b : ℕ) (hr : r ≤ a) (hab : a ≤ b) (hs : a+b=n+r) :
      a.choose r*b.choose r ≤ middle n r := by
    simpa [middle,hs] using smooth_total a b r hr hab
  by_cases h : i ≤ n-j
  · apply first _ _ (by dsimp [r]; omega) h; dsimp [r]; omega
  · rw [Nat.mul_comm]
    apply first _ _ (by dsimp [r]; omega) (by omega); dsimp [r]; omega

theorem middle_le_M (n r : ℕ) (hr : r ≤ n) : middle n r ≤ M n := by
  let i:=(n+r)/2
  let j:=i-r
  have hir : r ≤ i := by dsimp [i]; omega
  have hi : i ≤ n := by dsimp [i]; omega
  have hj : j ≤ i := by dsimp [j]; omega
  have he : n-j=(n+r+1)/2 := by dsimp [i,j]; omega
  have eq1 : i.choose j=i.choose r := Nat.choose_symm hir
  have eq2 : (n-j).choose (n-i)=(n-j).choose r := Nat.choose_symm_of_eq_add (by dsimp [j]; omega)
  have hm : (i,j)∈((range (n+1) ×ˢ range (n+1)).filter fun p : ℕ×ℕ => p.2 ≤ p.1) := by simp [*]; omega
  have hh := Finset.le_sup (f:=fun p : ℕ×ℕ => p.1.choose p.2*(n-p.2).choose (n-p.1)) hm
  change i.choose j*(n-j).choose (n-i) ≤ M n at hh
  rwa [eq1,eq2,he] at hh

theorem middle_ratio (n r : ℕ) :
    middle n (r+1)*(r+1)^2=middle n r*(((n+r+1)/2-r)*((n+r)/2+1)) := by
  let a:=(n+r)/2
  let b:=(n+r+1)/2
  have h1:=Nat.choose_succ_right_eq b r
  have h2:=(Nat.add_one_mul_choose_eq a r).symm
  unfold middle
  rw [show (n+(r+1))/2=b by dsimp [b]; omega,show (n+(r+1)+1)/2=a+1 by dsimp [a]; omega]
  change b.choose (r+1)*(a+1).choose (r+1)*(r+1)^2=a.choose r*b.choose r*((b-r)*(a+1))
  calc
    _ = (b.choose (r+1)*(r+1))*((a+1).choose (r+1)*(r+1)) := by ring
    _ = _ := by rw [h1,h2]; ring

private theorem ratio_bounds (n r : ℕ) (hr : r ≤ n) :
    (n+1)^2 ≤ 4*(((n+r+1)/2-r)*((n+r)/2+1))+(r+1)^2 ∧
    4*(((n+r+1)/2-r)*((n+r)/2+1))+r^2 ≤ (n+1)^2 := by
  let a:=(n+r)/2
  let b:=(n+r+1)/2
  let c:=b-r
  change (n+1)^2 ≤ 4*(c*(a+1))+(r+1)^2 ∧ 4*(c*(a+1))+r^2 ≤ (n+1)^2
  have hc : c+r=b := by dsimp [c,b]; omega
  have hsum : a+b=n+r := by dsimp [a,b]; omega
  have h : b=a ∨ b=a+1 := by dsimp [a,b]; omega
  rcases h with h|h
  · have hn : n=c+c+r := by omega
    have ha : a=c+r := by omega
    rw [hn,ha]; constructor <;> nlinarith
  · have hn : n+1=c+c+r := by omega
    have ha : a+1=c+r := by omega
    rw [hn,ha]; constructor <;> nlinarith

theorem peak {n d : ℕ} (hd : d ≤ n) (hl : 5*d^2 < (n+1)^2) (hu : (n+1)^2 < 5*d^2+8*d+4) :
    M n=middle n d := by
  have ups (r : ℕ) (hr : r < d) : middle n r ≤ middle n (r+1) := by
    have H:=(ratio_bounds n r (by omega)).1
    have hsq:=Nat.pow_le_pow_left (show r+1 ≤ d by omega) 2
    have rat:=middle_ratio n r
    apply Nat.le_of_mul_le_mul_right (c:=(r+1)^2)
    · rw [rat]; apply Nat.mul_le_mul_left; omega
    · positivity
  have downs (r : ℕ) (hr : d ≤ r) (hrn : r ≤ n) : middle n (r+1) ≤ middle n r := by
    have H:=(ratio_bounds n r hrn).2
    have hsq:=Nat.pow_le_pow_left hr 2
    have hsq' : (d+1)^2 ≤ (r+1)^2 := Nat.pow_le_pow_left (show d+1 ≤ r+1 by omega) 2
    have hex : 5*d^2+8*d+4=d^2+4*(d+1)^2 := by ring
    rw [hex] at hu
    apply Nat.le_of_mul_le_mul_right (c:=(r+1)^2)
    · rw [middle_ratio]; apply Nat.mul_le_mul_left; omega
    · positivity
  apply le_antisymm _ (middle_le_M n d hd)
  apply Finset.sup_le
  rintro ⟨i,j⟩ hp
  simp only [mem_filter,mem_product,mem_range] at hp
  apply (balanced_bound n i j hp.2 (by omega)).trans
  by_cases hle : i-j ≤ d
  · obtain ⟨k,hk⟩:=Nat.exists_eq_add_of_le hle
    have climb (k : ℕ) (hk : i-j+k ≤ d) : middle n (i-j) ≤ middle n (i-j+k) := by
      induction k with
      | zero => simp
      | succ k ih => exact (ih (by omega)).trans (ups _ (by omega))
    rw [hk]; apply climb; omega
  · obtain ⟨k,hk⟩:=Nat.exists_eq_add_of_le (show d ≤ i-j by omega)
    have descend (k : ℕ) (hk : d+k ≤ n) : middle n (d+k) ≤ middle n d := by
      induction k with
      | zero => simp
      | succ k ih => exact (downs (d+k) (Nat.le_add_right _ _) (by omega)).trans (ih (by omega))
    rw [hk]; apply descend; omega

end Conjectures.LucasOdd
