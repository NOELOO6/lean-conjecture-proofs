import Conjectures.DombRecurrence

/-! Zhi-Hong Sun's finite binomial identity for the Domb numbers, including both endpoints. -/
namespace DombTelescoping
open Finset

def domb (n : ℕ) : ℤ :=
  ∑ j ∈ range (n+1), (n.choose j : ℤ)^2*((2*n-2*j).choose (n-j))*((2*j).choose j)

private theorem rat_choose (n k : ℕ) (h : k≤n) :
    (n.choose k:ℚ)=fac n/(fac k*fac (n-k)) := by
  apply (eq_div_iff (mul_ne_zero (fac_ne _) (fac_ne _))).mpr
  rw [← mul_assoc]
  unfold fac
  exact_mod_cast Nat.choose_mul_factorial_mul_factorial h

private theorem left_value (n k : ℕ) (h : k≤n) :
    L n k=(n.choose k:ℚ)^2*((2*n-2*k).choose (n-k))*((2*k).choose k) := by
  obtain ⟨j,rfl⟩:=Nat.exists_eq_add_of_le h
  rw [L,if_pos (by omega),show k+j-k=j by omega,show 2*(k+j)-2*k=2*j by omega]
  rw [rat_choose _ _ (by omega),rat_choose (2*j) j (by omega),rat_choose (2*k) k (by omega)]
  simp only [show k+j-k=j by omega,show 2*j-j=j by omega,show 2*k-k=k by omega,leftTerm]
  field_simp [fac_ne] <;> ring

private theorem right_value (n k : ℕ) (h : 2*k≤n) :
    R n k=(4:ℚ)^(n-2*k)*((2*k).choose k:ℚ)^2*((3*k).choose k)*((n+k).choose (3*k)) := by
  obtain ⟨j,rfl⟩:=Nat.exists_eq_add_of_le h
  rw [R,if_pos (by omega),show 2*k+j-2*k=j by omega,show 2*k+j+k=3*k+j by omega]
  rw [rat_choose (2*k) k (by omega),rat_choose (3*k) k (by omega),rat_choose (3*k+j) (3*k) (by omega)]
  simp only [show 2*k-k=k by omega,show 3*k-k=2*k by omega,show 3*k+j-3*k=j by omega,rightTerm]
  field_simp [fac_ne] <;> ring

theorem sun_identity (n : ℕ) : domb n = ∑ k ∈ range (n/2+1),
    (4:ℤ)^(n-2*k)*(((2*k).choose k^2*(3*k).choose k : ℕ):ℤ)*((n+k).choose (3*k):ℤ) := by
  have a : total L n=(domb n:ℚ) := by
    simp only [domb,total,Int.cast_sum,Int.cast_mul,Int.cast_pow,Int.cast_natCast]
    exact sum_congr rfl fun k hk => left_value n k (by have:=mem_range.mp hk;omega)
  have shorten : ∑ k ∈ range (n/2+1),R n k=total R n := by
    apply sum_subset (range_mono (by omega))
    intro k _ h
    simp only [mem_range] at h
    simp [R,show ¬2*k≤n by omega]
  have b : (domb n:ℚ) = ∑ k ∈ range (n/2+1),
      (4:ℚ)^(n-2*k)*((2*k).choose k:ℚ)^2*((3*k).choose k)*((n+k).choose (3*k)) := by
    rw [← a,totals_eq,← shorten]
    exact sum_congr rfl fun k hk => right_value n k (by have:=mem_range.mp hk;omega)
  exact_mod_cast (by simpa only [mul_assoc] using b :
    (domb n:ℚ)=∑ k ∈ range (n/2+1),(4:ℚ)^(n-2*k)*
      (((2*k).choose k:ℚ)^2*((3*k).choose k))*((n+k).choose (3*k)))

#print axioms sun_identity
end DombTelescoping
