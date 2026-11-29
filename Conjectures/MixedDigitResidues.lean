module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Positivity
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity

/-! # Counting residue classes in mixed-radix blocks -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset
noncomputable section

open Classical in
def mark (P : Prop) : ℝ := if P then 1 else 0

theorem mark_nonneg (P : Prop) : 0≤mark P := by unfold mark; split <;> norm_num
theorem mark_le_one (P : Prop) : mark P≤1 := by unfold mark; split <;> norm_num

theorem mark_and (P Q : Prop) : mark (P ∧ Q)=mark P*mark Q := by
  by_cases h : P <;> by_cases e : Q <;> simp [mark,h,e]

theorem blocks_sum (f : ℕ → ℝ) (q w : ℕ) :
    ∑ n∈range (q*w),f n = ∑ j∈range q,∑ x∈range w,f (w*j+x) := by
  induction q with
  | zero => simp
  | succ q ih => rw [Nat.succ_mul,sum_range_add,ih,sum_range_succ,Nat.mul_comm q w]

theorem residue_period (d a : ℕ) (hd : 0<d) :
    ∑ u∈range d, mark (d ∣ a+u) = 1 := by
  letI : NeZero d := ⟨hd.ne'⟩
  let v := (-(a:ZMod d)).val
  have hv : v<d := ZMod.val_lt _
  have he : (v:ZMod d)= -(a:ZMod d) := ZMod.natCast_zmod_val _
  have hdv : d∣a+v := by
    apply (ZMod.natCast_eq_zero_iff _ _).mp
    push_cast
    rw [he,add_neg_cancel]
  rw [sum_eq_single v]
  · simp [mark,hdv]
  · intro b hb hne
    have h : ¬ d∣a+b := by
      intro h
      have e := (ZMod.natCast_eq_zero_iff _ _).mpr h
      push_cast at e
      have eq : (b:ZMod d) = (v:ZMod d) := by rw [he]; exact eq_neg_of_add_eq_zero_right e
      have := congrArg ZMod.val eq
      apply hne
      simpa [ZMod.val_natCast,Nat.mod_eq_of_lt (mem_range.mp hb),Nat.mod_eq_of_lt hv] using this
    simp [mark,h]
  · exact fun h => (h (mem_range.mpr hv)).elim

theorem full_residues (d a q : ℕ) (hd : 0<d) :
    ∑ u∈range (q*d), mark (d∣a+u) = q := by
  rw [blocks_sum]
  have h (j : ℕ) : (∑ u∈range d,mark (d∣a+(d*j+u)))=1 := by
    simpa only [Nat.add_assoc] using residue_period d (a+d*j) hd
  simp_rw [h]
  simp

theorem residue_error (d a L : ℕ) (hd : 0<d) :
    |(∑ u∈range L,mark (d∣a+u)) - (L:ℝ)/d| ≤ 1 := by
  let q := L/d
  let r := L%d
  have e : q*d+r=L := Nat.div_add_mod' L d
  have hr : r<d := Nat.mod_lt _ hd
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have hrr : (r:ℝ)/d ≤ 1 := (div_le_one hd').mpr (by exact_mod_cast hr.le)
  have part := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun u => mark (d∣(a+q*d)+u))
    (range_mono hr.le) (fun _ _ _ => mark_nonneg _)
  rw [residue_period d _ hd] at part
  have p0 : 0 ≤ ∑ u∈range r, mark (d∣(a+q*d)+u) := sum_nonneg fun _ _ => mark_nonneg _
  have eql : (L:ℝ)/d=q+(r:ℝ)/d := by
    have eq : (q:ℝ)*d+r=L := by exact_mod_cast e
    rw [← eq,add_div,mul_div_cancel_right₀ _ hd'.ne']
  conv_lhs => arg 1;lhs;rw [← e,sum_range_add,full_residues d a q hd]
  simp only [← Nat.add_assoc] at *
  rw [eql,abs_le]
  constructor <;> linarith [show 0≤(r:ℝ)/d by positivity]

end
end Conjectures.MixedDigit
