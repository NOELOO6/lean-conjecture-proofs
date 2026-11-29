module

public import Conjectures.SkewOperators

/-! # Counting the allowed positions on successive diagonals

After j northeast steps, the current diagonal has endpoints at heights
zero and 2j. Between two northeast steps a path must travel in one
direction. From height l the cost of reaching height k on the next
diagonal is max(0,k-l-1) northwest steps. The resulting transfer obeys
the same three equations as the operator entries. -/
@[expose] public section
namespace Conjectures.Skew
open Finset
variable {R : Type*} [CommRing R]

def layer (q : R) : ℕ → ℕ → R
  | 0, k => if k=0 then 1 else 0
  | j+1,k => ∑ l ∈ range (2*j+1), layer q j l*q^(k-l-1)

theorem weight_diff (q : R) (k l : ℕ) :
    q^(k+2-l-1)+q*q^(k-l-1)=(q+1)*q^(k+1-l-1)+(if l=k then q-1 else 0) := by
  rcases lt_trichotomy l k with h|rfl|h
  · have h1:k+1-l-1=(k-l-1)+1 := by omega
    have h2:k+2-l-1=((k-l-1)+1)+1 := by omega
    rw [h2,h1,pow_succ,pow_succ,if_neg h.ne];ring
  · simp
    <;>ring
  · simp [show k+2-l-1=0 by omega,show k-l-1=0 by omega,
      show k+1-l-1=0 by omega,h.ne'] <;>ring

theorem layer_diff (q : R) (j k : ℕ) (hk : k ≤ 2*j) :
    layer q (j+1) (k+2)+q*layer q (j+1) k=
      (q+1)*layer q (j+1) (k+1)+(q-1)*layer q j k := by
  have pointwise (l : ℕ) := congrArg (fun z => layer q j l*z) (weight_diff q k l)
  have eq := Finset.sum_congr (s₁:=range (2*j+1)) rfl (fun l _ => pointwise l)
  simp only [mul_add,Finset.sum_add_distrib,mul_ite,mul_zero,Finset.sum_ite_eq',
    if_pos (show k∈range (2*j+1) from mem_range.mpr (by omega))] at eq
  simp only [layer,Finset.mul_sum]
  convert eq using 2 <;> first | rfl | apply sum_congr rfl; intro l _; ring | ring

theorem layer_entry (q : R) (j k : ℕ) (hk : k ≤ 2*j) : layer q j k=entry q j k := by
  induction j generalizing k with
  | zero =>
    obtain rfl : k=0 := by omega
    simp [layer,entry,observe,vacuum]
  | succ j ih =>
    have base : layer q (j+1) 0=entry q (j+1) 0 := by
      rw [entry_left]
      simp only [layer,Nat.zero_sub,pow_zero,mul_one]
      apply sum_congr rfl;intro l hl;exact ih _ (by have:=mem_range.mp hl;omega)
    induction k using Nat.strong_induction_on with
    | h k hk' =>
      match k with
      | 0 => exact base
      | 1 =>
        rw [entry_one,← base]
        simp [layer,show ∀ l : ℕ, 1-l-1=0 by omega]
      | k+2 =>
        have h0:=hk' k (by omega) (by omega)
        have h1:=hk' (k+1) (by omega) (by omega)
        have hp:=ih k (by omega)
        have hw:=layer_diff q j k (by omega)
        have ha:=entry_difference q j k (by omega)
        rw [h0,h1,hp] at hw
        linear_combination hw-ha

end Conjectures.Skew
