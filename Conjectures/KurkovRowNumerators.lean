module

public import Conjectures.KurkovPartitionSeries

/-! # Degree and binomial coefficients of the row numerators -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset PowerSeries
open scoped PowerSeries Polynomial
noncomputable section

theorem geomP_degree (c m : ℕ) : (geomP c m).natDegree≤c*(m-1) := by
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro d hd
  rw [Polynomial.natDegree_X_pow]
  exact Nat.mul_le_mul_left _ (by have := mem_range.mp hd;omega)

theorem box_degree (D j : ℕ) (hj : j≤D) :
    (box D j).natDegree+2^(j+1)≤(j+1)*2^(D+1)+1 := by
  have bd (i : ℕ) (hi : i≤D+1) :
      (geomP (2^i) (2^(D+1-i))).natDegree+2^i≤2^(D+1) := by
    have hp : 0<2^(D+1-i) := by positivity
    have e : 2^i*(2^(D+1-i)-1)+2^i=2^(D+1) := by
      rw [←Nat.mul_succ,Nat.succ_eq_add_one,show 2^(D+1-i)-1+1=2^(D+1-i) by omega,←pow_add,Nat.add_sub_of_le hi]
    have h := geomP_degree (2^i) (2^(D+1-i))
    omega
  induction j with
  | zero =>
    have h := bd 0 (by omega)
    simp [box] at *;omega
  | succ j ih =>
    have prev := ih (by omega)
    have h := bd (j+1) (by omega)
    have split : box D (j+1)=box D j*geomP (2^(j+1)) (2^(D+1-(j+1))) := prod_range_succ ..
    rw [split,pow_succ (n:=j+1),Nat.succ_mul]
    have deg := Polynomial.natDegree_mul_le (p:=box D j) (q:=geomP (2^(j+1)) (2^(D+1-(j+1))))
    omega

theorem row_denominator (m : ℕ) : (1-(X:ℚ⟦X⟧))^m =
    ∑ j∈range (m+1),X^j*C (((-1:ℚ)^j)*(m.choose j:ℚ)) := by
  rw [sub_eq_neg_add,add_pow]
  apply sum_congr rfl;intro j _
  simp only [map_mul,map_pow,map_neg,map_one,one_pow,mul_one,map_natCast]
  rw [show -(X:ℚ⟦X⟧)=(-1)*X by ring,mul_pow];ring

theorem row_coefficient (f : ℕ → ℚ) (m k : ℕ) :
    coeff k (mk f*(1-X)^m)=∑ j∈range (k+1),(m.choose j:ℚ)*f (k-j)*(-1)^j := by
  rw [row_denominator,mul_sum,map_sum]
  have ew (j : ℕ) : coeff k (mk f*(X^j*C ((-1:ℚ)^j*(m.choose j:ℚ))))=
      if j≤k then (m.choose j:ℚ)*f (k-j)*(-1)^j else 0 := by
    rw [←mul_assoc,coeff_mul_C,coeff_mul_X_pow']
    split <;> simp [coeff_mk] <;> ring
  simp_rw [ew]
  by_cases h : k≤m
  · symm
    apply sum_subset_zero_on_sdiff (range_mono (by omega : k+1≤m+1)) _ _
    · intro j hj;have h := (mem_sdiff.mp hj).2;simp only [mem_range] at h;rw [if_neg (by omega)]
    · intro j hj;rw [if_pos (by have := mem_range.mp hj;omega)]
  · apply sum_subset_zero_on_sdiff (range_mono (by omega : m+1≤k+1)) _ _
    · intro j hj;have hh := (mem_sdiff.mp hj).2;simp only [mem_range] at hh
      simp [Nat.choose_eq_zero_of_lt (by omega : m<j)]
    · intro j hj;rw [if_pos (by have := mem_range.mp hj;omega)]

theorem row_tail (n k : ℕ) (hn : 0<n) (hk : n.log2+1≤k) :
    coeff k (mk (array n)*(1-X)^(n.log2+1+1))=0 := by
  let D := n.log2+1
  let w := 2^(D+1)
  have eqn : array n=fun k => ways D (2*(2^D*k+n)) := funext (fun k => array_ways n k hn)
  rw [eqn,section_box _ _ Nat.lt_log2_self,sect,coeff_mk,Polynomial.coeff_coe]
  apply Polynomial.coeff_eq_zero_of_natDegree_lt
  have hh := box_degree D D le_rfl
  have bound := Nat.mul_le_mul_left w hk
  change w*D≤w*k at bound
  change (box D D).natDegree<w*k+2*n
  change (box D D).natDegree+w≤(D+1)*w+1 at hh
  rw [Nat.succ_mul,Nat.mul_comm D w] at hh;omega

end
end Conjectures.KurkovPartitions
