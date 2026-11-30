import Conjectures.StirlingBinaryWords

namespace Conjectures.StirlingBinary
open Finset Function

def signedStirling (j i : ℕ) : ℤ :=
  (-1 : ℤ) ^ (j-i) * (Nat.stirlingFirst j i : ℤ)

def satisfiesRecurrence (q : ℕ) (b : ℕ → ℤ) : Prop :=
  b 0 = 1 ∧ ∀ m n k : ℕ,
    b (2^m*(2^n*(2*k+1)-1)) =
      ∑ i ∈ Icc 1 (m+1), b (2^i*k) * (-(q:ℤ))^(m+1-i) *
        ∑ j ∈ Icc i (m+1), (j:ℤ)^n*signedStirling j i*(Nat.stirlingSecond (m+1) j:ℤ)

lemma weight_sign (q : ℤ) {D j i : ℕ} (hi : i≤j) (hj : j≤D) :
    (-q)^(D-j)*q^(j-i)=(-q)^(D-i)*(-1:ℤ)^(j-i) := by
  rw [show D-i=(D-j)+(j-i) by omega,pow_add,mul_assoc,←mul_pow]
  simp

theorem obeys (q : ℕ) : satisfiesRecurrence q (sequence q) := by
  constructor
  · simp [sequence,moments_zero,initial]
  intro m n k
  rw [read_word]
  let v (j i : ℕ) := secondRow (-(q:ℤ)) (m+1) j *
    ((j:ℤ)^n*(firstRow (-q) j i*sequence q (2^i*k)))
  have small (j i : ℕ) (h : j<i) : v j i=0 := by
    simp [v,firstRow,Nat.stirlingFirst_eq_zero_of_lt h]
  calc
    _ = ∑ j ∈ range (m+2), ∑ i ∈ range (m+2), v j i := by
      apply sum_congr rfl
      intro j hj
      simp_rw [mul_sum]
      apply sum_subset (range_mono (by have := mem_range.mp hj; omega))
      intro i _ hi
      exact small j i (by simpa using hi)
    _ = ∑ i ∈ Icc 1 (m+1), ∑ j ∈ Icc i (m+1), v j i := by
      rw [sum_comm]
      symm
      calc
        _ = ∑ i ∈ Icc 1 (m+1), ∑ j ∈ range (m+2), v j i := by
          apply sum_congr rfl
          intro i _
          apply sum_subset (by intro j h; have := (mem_Icc.mp h).2; simpa using (show j<m+2 by omega))
          intro j hj hn
          have htop := mem_range.mp hj
          exact small j i (by simp only [mem_Icc,not_and] at hn; omega)
        _ = _ := by
          apply sum_subset (by intro i h; have := (mem_Icc.mp h).2; simpa using (show i<m+2 by omega))
          intro i hi hn
          have htop := mem_range.mp hi
          have hz : i=0 := by simp only [mem_Icc,not_and] at hn; omega
          subst i
          apply sum_eq_zero
          intro j _
          cases j <;> simp [v,firstRow,secondRow]
    _ = _ := by
      apply sum_congr rfl
      intro i hi
      rw [mul_sum]
      apply sum_congr rfl
      intro j hj
      obtain ⟨hij,hjm⟩:=mem_Icc.mp hj
      dsimp only [v,secondRow,firstRow,signedStirling]
      rw [neg_neg]
      linear_combination
        (Nat.stirlingSecond (m+1) j : ℤ) * (j:ℤ)^n * (Nat.stirlingFirst j i : ℤ) *
          sequence q (2^i*k) * weight_sign (q:ℤ) hij hjm

theorem recurrence_unique (q : ℕ) {b a : ℕ → ℤ}
    (hb : satisfiesRecurrence q b) (ha : satisfiesRecurrence q a) : b=a := by
  funext N
  induction N using Nat.strong_induction_on with
  | h N ih =>
    by_cases hz : N=0
    · simpa [hz] using hb.1.trans ha.1.symm
    obtain ⟨m,u,⟨t,ht⟩,hu⟩ := Nat.exists_eq_two_pow_mul_odd hz
    obtain ⟨r,v,⟨k,hk⟩,hv⟩ := Nat.exists_eq_two_pow_mul_odd (show t+1≠0 by omega)
    have hu' : u=2*t+1 := by omega
    have hv' : v=2*k+1 := by omega
    have hh : 2^(r+1)*(2*k+1)=2*(t+1) := by rw [←hv',pow_succ,←hv]; ring
    have hx : N=2^m*(2^(r+1)*(2*k+1)-1) := by rw [hh,hu,hu']; congr 1; omega
    rw [hx,hb.2,ha.2]
    apply sum_congr rfl
    intro i hi
    have hi' := (mem_Icc.mp hi).2
    have hp : 1≤2^r := by positivity
    have hsmall : 2*k<2*t+1 := by
      have hge : 2*k+1 ≤ t+1 := by
        rw [hv,hv']; exact Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _)
      omega
    have hlt : 2^i*k<N := calc
      _ ≤ 2^(m+1)*k := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hi')
      _ = 2^m*(2*k) := by ring
      _ < 2^m*(2*t+1) := Nat.mul_lt_mul_of_pos_left hsmall (Nat.two_pow_pos _)
      _ = N := by rw [hu,hu']
    rw [ih _ hlt]

end Conjectures.StirlingBinary
