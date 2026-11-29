import BinomialPeak
import Mathlib.Tactic.LinearCombination
namespace Conjectures.LucasOdd
open OMA.S_oeis_a399306

theorem nonsquare_test {n d : ℕ} (hd : d ≤ n) (hpar : (n+1)%2=d%2)
    (hl : 5*d^2 < (n+1)^2) (hu : (n+1)^2 < 5*d^2+8*d+4) : ¬IsSquare (M n) := by
  let a:=(n+d)/2
  let b:=a+1-d
  have ha : a+1+b=n+1 := by dsimp [a,b]; omega
  have hb : b+d=a+1 := by dsimp [a,b]; omega
  have hp : 0 < b := by dsimp [a,b]; omega
  have hbot : d ≤ a := by dsimp [a]; omega
  have hval : (a+1+b)^2=4*((a+1)*b)+d^2 := by
    rw [←hb]; ring
  rw [ha] at hval
  have hlow : d^2 < (a+1)*b := by omega
  have hupp : (a+1)*b < (d+1)^2 := by nlinarith
  rw [peak hd hl hu]
  rintro ⟨k,hk⟩
  have mid : middle n d=a.choose d*(a+1).choose d := by
    unfold middle
    rw [show (n+d+1)/2=a+1 by dsimp [a]; omega]
  rw [mid] at hk
  have hratio := Nat.choose_mul_succ_eq a d
  change a.choose d*(a+1)=(a+1).choose d*b at hratio
  have hc : 0 < (a+1).choose d := Nat.choose_pos (by omega)
  have hab : IsSquare (((a+1)*b:ℕ) : ℚ) := by
    refine ⟨((a+1:ℕ):ℚ)*k/((a+1).choose d:ℚ),?_⟩
    have hr : (a.choose d:ℚ)*((a+1:ℕ):ℚ)=((a+1).choose d:ℚ)*b := by exact_mod_cast hratio
    have he : (a.choose d:ℚ)*((a+1).choose d:ℚ)=(k:ℚ)*k := by exact_mod_cast hk
    have hn : ((a+1).choose d:ℚ)≠0 := by exact_mod_cast hc.ne'
    push_cast at *
    field_simp
    linear_combination ((a:ℚ)+1)*he - ((a+1).choose d:ℚ)*hr
  obtain ⟨j,hj⟩:=Rat.isSquare_natCast_iff.mp hab
  by_cases h : j ≤ d
  · have hsq:=Nat.pow_le_pow_left h 2; simp only [pow_two] at hsq hlow; omega
  · have hsq : (d+1)^2 ≤ j^2 := Nat.pow_le_pow_left (by omega) 2
    simp only [pow_two] at hsq hupp; omega
end Conjectures.LucasOdd
