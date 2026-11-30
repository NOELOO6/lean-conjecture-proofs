import Conjectures.PartialMatchingDigits

/-! # The diagonal partial-matching numbers

The vertex-deletion and diagonal lemmas are the finite matching calculation
from the catalogue's A358631 proof. They connect the binary block recurrence
to the partial permutations in A002720.
-/
namespace Conjectures.PartialMatchingBinary
open Finset FirstKind

private lemma match_term (a b r : ℕ) :
    ((r+1).factorial:ℚ)*(a.choose r:ℚ)*((b+1).choose (r+1):ℚ) =
      (b+1:ℚ)*((r.factorial:ℚ)*a.choose r*b.choose r) := by
  rw [Nat.factorial_succ, Nat.cast_mul]
  have h := Nat.add_one_mul_choose_eq b r
  have hc : ((b:ℚ)+1)*(b.choose r:ℚ) = ((b+1).choose (r+1):ℚ)*((r:ℚ)+1) := by exact_mod_cast h
  push_cast
  linear_combination -(r.factorial:ℚ)*(a.choose r:ℚ)*hc

private lemma matching_step (a b : ℕ) :
    matching (a+1) (b+1) = matching a (b+1)+(b+1:ℚ)*matching a b := by
  have term (r : ℕ) : ((r+1).factorial:ℚ)*((a+1).choose (r+1):ℚ)*((b+1).choose (r+1):ℚ) =
      (r+1).factorial*(a.choose (r+1):ℚ)*((b+1).choose (r+1):ℚ)+
      (b+1:ℚ)*((r.factorial:ℚ)*a.choose r*b.choose r) := by
    rw [Nat.choose_succ_succ a r, Nat.cast_add]
    linear_combination match_term a b r
  unfold matching
  rw [Finset.sum_range_succ' (n:=a+1)]
  simp_rw [term]
  rw [Finset.sum_add_distrib, ←Finset.mul_sum, Finset.sum_range_succ (n:=a) (f:=fun k =>
    ((k+1).factorial:ℚ)*(a.choose (k+1):ℚ)*((b+1).choose (k+1):ℚ)),
    Finset.sum_range_succ' (n:=a) (f:=fun k => (k.factorial:ℚ)*a.choose k*(b+1).choose k)]
  simp;ring

private lemma match_extend (a b t : ℕ) (ht : a ≤ t) :
    matching a b = ∑ r∈range (t+1), (r.factorial:ℚ)*a.choose r*b.choose r := by
  unfold matching;apply Finset.sum_subset_zero_on_sdiff (by intro i hi;simp at hi ⊢;omega)
  · intro i hi;simp only [Finset.mem_sdiff, Finset.mem_range] at hi
    rw [Nat.choose_eq_zero_of_lt (by omega : a < i)];simp
  · intro i hi;rfl

private lemma match_symm (a b : ℕ) : matching a b = matching b a := by
  rw [match_extend a b (a+b) (by omega), match_extend b a (a+b) (by omega)]
  apply Finset.sum_congr rfl;intro i hi;ring

private lemma diagonal (a b : ℕ) :
    matching (a+2) (b+2) = ((a:ℚ)+b+4)*matching (a+1) (b+1)-
      ((a:ℚ)+1)*((b:ℚ)+1)*matching a b := by
  rw [matching_step (a+1) (b+1)]
  have hd : matching (a+1) (b+2) = matching (a+1) (b+1)+((a:ℚ)+1)*matching a (b+1) := by
    rw [match_symm (a+1) (b+2), matching_step (b+1) a, match_symm (b+1) (a+1), match_symm (b+1) a]
  rw [hd]
  have he := matching_step a b
  push_cast
  linear_combination -((a:ℚ)+1)*he


lemma diagonal_count (n : ℕ) : matching n n=(a n:ℚ) := by
  simp [matching,a,pow_two,Nat.cast_sum,Nat.cast_mul,mul_assoc]

theorem identify_diagonal (n : ℕ) : (A052852 (n+1):ℚ)=((n:ℚ)+1)*matching n n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => norm_num [A052852,matching]
    | 1 => norm_num [A052852,matching,Finset.sum_range_succ]
    | n+2 =>
      have h₀ := ih n (by omega)
      have h₁ := ih (n+1) (by omega)
      rw [show n+2+1=(n+1)+2 by omega,A052852]
      push_cast
      rw [h₀,h₁,diagonal n n]
      push_cast
      ring

end Conjectures.PartialMatchingBinary
