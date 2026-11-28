module

public import Conjectures.InvolutionMarks
public import Conjectures.InvolutionMomentLimits
public import Mathlib.Data.Nat.Choose.Sum

/-! # Recovering point probabilities from binomial moments

Binomial inversion is finite at every n. Its alternating sum can
also be written as an infinite sum, since no involution on n points
has more than floor(n/2) adjacent transpositions.
-/

@[expose] public section
namespace Conjectures.Involution
open Finset
noncomputable section
open scoped Classical

def frequency (n r : ℕ) := ((univ : Finset (Inv (Fin n))).filter fun σ => (marks σ).card=r).card
def probability (n r : ℕ) : ℝ := frequency n r/pop n

theorem alt_choose (n a : ℕ) (h : a≤n) :
    (∑ j∈range (n+1), (-1:ℝ)^j*(a.choose j:ℝ))=if a=0 then 1 else 0 := by
  have e : (∑ j∈range (a+1), (-1:ℝ)^j*(a.choose j:ℝ))=if a=0 then 1 else 0 := by
    split <;> rename_i hx
    · subst a; simp
    · exact_mod_cast Int.alternating_sum_range_choose_of_ne hx
  rw [←e]
  symm
  apply sum_subset (range_mono (Nat.succ_le_succ h))
  intro i _ hi
  rw [Nat.choose_eq_zero_of_lt (by simp only [mem_range] at hi; omega)]
  simp

theorem invert_binomial (n a r : ℕ) (ha : a≤n) :
    (∑ j∈range (n+1), (-1:ℝ)^j*((r+j).choose r:ℝ)*(a.choose (r+j):ℝ))=
      if a=r then 1 else 0 := by
  have term (j : ℕ) : (-1:ℝ)^j*((r+j).choose r:ℝ)*(a.choose (r+j):ℝ)=
      (a.choose r:ℝ)*((-1:ℝ)^j*((a-r).choose j:ℝ)) := by
    have e := Nat.choose_mul (n:=a) (k:=r+j) (s:=r) (by omega)
    rw [Nat.add_sub_cancel_left] at e
    have q := congrArg (fun z : ℕ => (z:ℝ)) e
    push_cast at q
    linear_combination (-1:ℝ)^j*q
  simp only [term,←mul_sum,alt_choose n (a-r) (by omega)]
  by_cases h : a=r
  · simp [h]
  · by_cases le : a<r
    · simp [Nat.choose_eq_zero_of_lt le,h]
    · simp [show a-r≠0 by omega,h]

theorem marks_bound {n : ℕ} (σ : Inv (Fin n)) : (marks σ).card≤n := by
  calc
    _ ≤ (range n).card := card_le_card (fun i hi => by
      obtain ⟨x,e,_⟩ := mem_marks.mp hi
      exact mem_range.mpr (e ▸ x.isLt))
    _ = _ := card_range n

theorem prob_sum (n r : ℕ) : probability n r=∑ j∈range (n+1),
    (-1:ℝ)^j*((r+j).choose r:ℝ)*moment n (r+j) := by
  have f : (frequency n r:ℝ)=∑ σ : Inv (Fin n), if (marks σ).card=r then 1 else 0 := by
    rw [←sum_filter]
    simp [frequency]
  have m (k : ℕ) : ∑ σ : Inv (Fin n), ((marks σ).card.choose k:ℝ)=
      ((n-k).choose k:ℝ)*pop (n-2*k) := by unfold pop; exact_mod_cast moments n k
  rw [probability,f]
  simp_rw [←invert_binomial n _ r (marks_bound _)]
  rw [sum_comm,sum_div]
  apply sum_congr rfl
  intro j _
  rw [←mul_sum,m]
  unfold moment
  ring

theorem prob_tsum (n r : ℕ) : probability n r=∑' j : ℕ,
    (-1:ℝ)^j*((r+j).choose r:ℝ)*moment n (r+j) := by
  rw [prob_sum,tsum_eq_sum (s:=range (n+1))]
  intro j hj
  rw [moment_above (by simp only [mem_range] at hj; omega),mul_zero]

end
end Conjectures.Involution
