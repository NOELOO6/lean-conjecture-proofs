module

public import Conjectures.MixedDigitSmallDivisors
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Tactic.LinearCombination

/-! # Common large prime divisors occupy at most two places in each digit rectangle -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset
noncomputable section

private theorem grid_bound (W r s A C p : ℕ) (hp : p.Prime) (hW : ¬p∣W) (hr : 1<r)
    (hrp : r≤p) (hs : s≤2*p) :
    (∑ v∈range s,∑ u∈range r,mark (p∣A+W*(u+r*v) ∧ p∣C+u+v)) ≤ 2 := by
  letI : Fact p.Prime := ⟨hp⟩
  let pick := fun z : ℕ×ℕ => p∣A+W*(z.2+r*z.1) ∧ p∣C+z.2+z.1
  let cells := ((range s) ×ˢ (range r)).filter pick
  have neq : (r:ZMod p) ≠ 1 := by
    intro e
    have eq := (ZMod.natCast_eq_natCast_iff' r 1 p).mp (by simpa using e)
    rw [Nat.mod_eq_of_lt hp.one_lt] at eq
    rcases eq_or_lt_of_le hrp with h|h
    · simp [h] at eq
    · rw [Nat.mod_eq_of_lt h] at eq;omega
  have W0 : (W:ZMod p) ≠ 0 := fun e => hW ((ZMod.natCast_eq_zero_iff _ _).mp e)
  have conn {u v u' v' : ℕ} (h1 : pick (v,u)) (h2 : pick (v',u')) :
      (v:ZMod p)=(v':ZMod p) ∧ (u:ZMod p)=(u':ZMod p) := by
    have e1 := (ZMod.natCast_eq_zero_iff _ _).mpr h1.1
    have e2 := (ZMod.natCast_eq_zero_iff _ _).mpr h2.1
    have f1 := (ZMod.natCast_eq_zero_iff _ _).mpr h1.2
    have f2 := (ZMod.natCast_eq_zero_iff _ _).mpr h2.2
    dsimp only at e1 e2 f1 f2
    push_cast at e1 e2 f1 f2
    have ez : (W:ZMod p)*((r:ZMod p)-1)*((v:ZMod p)-v')=0 := by
      linear_combination e1-e2-(W:ZMod p)*(f1-f2)
    have ev := sub_eq_zero.mp ((mul_eq_zero.mp ez).resolve_left (mul_ne_zero W0 (sub_ne_zero.mpr neq)))
    refine ⟨ev,?_⟩
    rw [ev] at f1
    linear_combination f1-f2
  have card : cells.card ≤ (range 2).card := by
    apply Finset.card_le_card_of_injOn (fun z : ℕ×ℕ => z.1/p)
    · rintro ⟨v,u⟩ hz
      have hrange := (mem_product.mp (mem_filter.mp hz).1).1
      apply mem_range.mpr
      exact (Nat.div_lt_iff_lt_mul hp.pos).mpr (by have := mem_range.mp hrange; omega)
    · rintro ⟨v,u⟩ hv ⟨v',u'⟩ hv' eq
      have H := conn (mem_filter.mp hv).2 (mem_filter.mp hv').2
      have ev := (ZMod.natCast_eq_natCast_iff' _ _ _).mp H.1
      have eu := (ZMod.natCast_eq_natCast_iff' _ _ _).mp H.2
      change v/p=v'/p at eq
      have lv := Nat.div_add_mod v p
      have lv' := Nat.div_add_mod v' p
      have eu₁ := (mem_range.mp (mem_product.mp (mem_filter.mp hv).1).2).trans_le hrp
      have eu₂ := (mem_range.mp (mem_product.mp (mem_filter.mp hv').1).2).trans_le hrp
      rw [Nat.mod_eq_of_lt eu₁,Nat.mod_eq_of_lt eu₂] at eu
      rw [eq,ev] at lv
      exact Prod.ext (by omega) eu
  have rep : (cells.card:ℝ) = ∑ v∈range s,∑ u∈range r,mark (pick (v,u)) := by
    rw [← sum_product',show (cells.card:ℝ)=_ from Finset.natCast_card_filter _ _]
    apply sum_congr rfl
    intro z _
    by_cases h : pick z <;> simp_all [mark,pick]
  rw [← rep]
  exact_mod_cast (by simpa using card : cells.card ≤ 2)

theorem large_block (R : Radix) (k H p : ℕ) (hp : p.Prime) (hpR : R.r k≤p) :
    total (both R p) (weight R (k+2)) H ≤ 2*weight R k := by
  let W := weight R k
  let r := R.r k
  let s := R.r (k+1)
  let L := weight R (k+2)
  have hr := radix_pos R k
  have hs := radix_pos R (k+1)
  have eL : L=s*(r*W) := by dsimp [L,W,r,s];rw [weight_next,weight_next];ring
  have hW : ¬p∣W := fun h => (Nat.not_lt_of_ge hpR) ((R.factors k p hp).mp h)
  have entry (v u x : ℕ) (hv : v<s) (hu : u<r) (hx : x<W) :
      both R p (L*H+(r*W*v+(W*u+x))) =
      mark (p∣(L*H+x)+W*(u+r*v) ∧ p∣(digitSum R 0 x+digitSum R (k+2) H)+u+v) := by
    have idx : L*H+(r*W*v+(W*u+x))=W*(r*(s*H+v)+u)+x := by rw [eL];ring
    have ds := split_digits R 0 k (r*(s*H+v)+u) x hx
    rw [Nat.zero_add,digits_step R k (r*(s*H+v)+u)] at ds
    simp only [r,Nat.mul_add_mod,Nat.mul_add_div hr,Nat.mod_eq_of_lt hu,Nat.div_eq_of_lt hu,
      Nat.add_zero] at ds
    rw [digits_step R (k+1) (s*H+v)] at ds
    simp only [s,Nat.mul_add_mod,Nat.mul_add_div hs,Nat.mod_eq_of_lt hv,Nat.div_eq_of_lt hv,
      Nat.add_zero] at ds
    change digitSum R 0 (W*(r*(s*H+v)+u)+x)=_ at ds
    unfold both
    rw [idx,ds,← idx]
    congr 1
    have eq : L*H+(r*W*v+(W*u+x))=L*H+x+W*(u+r*v) := by ring
    rw [eq]
    simp only [show k+1+1=k+2 by omega,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  have expand : total (both R p) L H =
      ∑ x∈range W,∑ v∈range s,∑ u∈range r,
      mark (p∣(L*H+x)+W*(u+r*v) ∧ p∣(digitSum R 0 x+digitSum R (k+2) H)+u+v) := by
    unfold total
    conv_lhs => arg 1;rw [eL]
    rw [blocks_sum]
    simp_rw [blocks_sum (q:=r) (w:=W)]
    calc
      _ = ∑ v∈range s,∑ u∈range r,∑ x∈range W,
            mark (p∣(L*H+x)+W*(u+r*v) ∧ p∣(digitSum R 0 x+digitSum R (k+2) H)+u+v) :=
        sum_congr rfl fun v hv => sum_congr rfl fun u hu => sum_congr rfl fun x hx =>
          entry v u x (mem_range.mp hv) (mem_range.mp hu) (mem_range.mp hx)
      _ = _ := by
        conv_lhs => rw [← sum_product',sum_comm]
        apply sum_congr rfl
        intro x _
        rw [sum_product]
  change total _ L H ≤ _
  rw [expand]
  calc
    _ ≤ ∑ _x∈range W,(2:ℝ) := sum_le_sum fun x _ =>
      grid_bound W r s _ _ p hp hW (by have := R.lower k;dsimp [r];omega) hpR
        ((R.step_le k).trans (Nat.mul_le_mul_left 2 hpR))
    _ = _ := by simp [W,mul_comm]

end
end Conjectures.MixedDigit
