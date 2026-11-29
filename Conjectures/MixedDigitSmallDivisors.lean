module

public import Conjectures.MixedRadixDigitSums
public import Conjectures.MixedDigitResidues

/-! # Joint divisibility by a divisor of the lower place value -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset
noncomputable section

def both (R : Radix) (d n : ℕ) : ℝ := mark (d∣n ∧ d∣digitSum R 0 n)

def total (f : ℕ → ℝ) (L H : ℕ) := ∑ j∈range L,f (L*H+j)

theorem total_nonneg {f : ℕ → ℝ} (h : ∀ n, 0≤f n) (L H : ℕ) : 0≤total f L H :=
  sum_nonneg fun n _ => h _

theorem both_nonneg (R : Radix) (d n : ℕ) : 0≤both R d n := mark_nonneg _
theorem both_le (R : Radix) (d n : ℕ) : both R d n ≤ 1 := mark_le_one _

theorem small_block (R : Radix) (k H d : ℕ) (hd : 0<d) (hw : d∣weight R k) :
    |total (both R d) (weight R (k+1)) H - (weight R (k+1):ℝ)/d^2| ≤ (weight R k:ℝ)/d := by
  let W := weight R k
  let r := R.r k
  have hr := radix_pos R k
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have split (u x : ℕ) (hu : u<r) (hx : x<W) :
      both R d (weight R (k+1)*H+(W*u+x)) =
      mark (d∣x)*mark (d∣(digitSum R 0 x+digitSum R (k+1) H)+u) := by
    have ep : weight R (k+1)*H+(W*u+x)=W*(r*H+u)+x := by
      rw [weight_next];dsimp [W,r];ring
    have ds := split_digits R 0 k (r*H+u) x hx
    change digitSum R 0 (W*(r*H+u)+x)=_ at ds
    rw [both,ep,mark_and,ds,Nat.zero_add,digits_step R k (r*H+u)]
    have dm := dvd_mul_of_dvd_left hw (r*H+u)
    rw [Nat.dvd_add_right dm]
    simp only [r,Nat.mul_add_mod,Nat.mul_add_div hr,Nat.mod_eq_of_lt hu,Nat.div_eq_of_lt hu,
      Nat.add_zero]
    simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  have count₀ : ∑ x∈range W,mark (d∣x)=(W:ℝ)/d := by
    obtain ⟨q,eq⟩ := hw
    change W=d*q at eq
    have qd : W=q*d := eq.trans (Nat.mul_comm _ _)
    have h := full_residues d 0 q hd
    rw [← qd] at h
    simpa only [Nat.zero_add] using h.trans (by rw [qd];push_cast;field_simp)
  let A := fun x => ∑ u∈range r, mark (d∣(digitSum R 0 x+digitSum R (k+1) H)+u)
  have expand : total (both R d) (weight R (k+1)) H =
      ∑ x∈range W,mark (d∣x)*A x := by
    unfold total
    conv_lhs => arg 1;rw [weight_next,Nat.mul_comm]
    rw [blocks_sum,sum_comm]
    apply sum_congr rfl
    intro x hx
    dsimp only [A]
    rw [mul_sum]
    exact sum_congr rfl fun u hu => split u x (mem_range.mp hu) (mem_range.mp hx)
  have center : (weight R (k+1):ℝ)/d^2 = ∑ x∈range W,mark (d∣x)*((r:ℝ)/d) := by
    rw [← sum_mul,count₀,weight_next]
    push_cast
    dsimp [W,r]
    field_simp
  rw [expand,center,← sum_sub_distrib]
  calc
    _ ≤ ∑ x∈range W,|mark (d∣x)*A x-mark (d∣x)*((r:ℝ)/d)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ x∈range W,mark (d∣x) := by
      apply sum_le_sum
      intro x _
      rw [← mul_sub,abs_mul,abs_of_nonneg (mark_nonneg _)]
      exact (mul_le_mul_of_nonneg_left (residue_error d _ r hd) (mark_nonneg _)).trans_eq (mul_one _)
    _ = _ := count₀

end
end Conjectures.MixedDigit
