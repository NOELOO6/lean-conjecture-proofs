import Conjectures.ZonalPartition

/-! Marking a part computes the two diagonal scalar products. -/
namespace Conjectures.Zonal
open Finset
noncomputable section

lemma marked_sum {n N r : ℕ} (hr : r ∈ Icc 1 n) (hn : n ≤ N) (v : ℚ) :
    (∑ p : Nat.Partition n, (r : ℚ) * p.parts.count r * mass N v p.parts) =
      v * K N v (n-r) := by
  classical
  let f := fun p : Nat.Partition n => (r : ℚ) * p.parts.count r * mass N v p.parts
  let P := fun p : Nat.Partition n => r ∈ p.parts
  have hz : ∀ p : {p : Nat.Partition n // ¬ P p}, f p = 0 := by
    intro p
    have h : r ∉ p.1.parts := p.2
    simp [f,Multiset.count_eq_zero.mpr h]
  have hs := Fintype.sum_subtype_add_sum_subtype P f
  change (∑ p, f p) = _
  rw [← hs]
  simp only [hz,Finset.sum_const_zero,add_zero]
  let e := erasePart (Finset.mem_Icc.mp hr).1 (Finset.mem_Icc.mp hr).2
  rw [K,Finset.mul_sum, ← e.sum_comp]
  apply Finset.sum_congr rfl
  intro p _
  have hh := marked (N:=N) (r:=r) (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hr).1,(Finset.mem_Icc.mp hr).2.trans hn⟩) (p.1.parts.erase r) v
  have hc := congrArg (Multiset.count r) (Multiset.cons_erase p.2)
  simp only [Multiset.count_cons_self] at hc
  change (r : ℚ) * p.1.parts.count r * mass N v p.1.parts = v * mass N v (p.1.parts.erase r)
  simpa only [Multiset.cons_erase p.2,hc] using hh

lemma newton {n N : ℕ} (hn : n ≤ N) (v : ℚ) :
    (n : ℚ) * K N v n = v * ∑ j ∈ range n, K N v j := by
  classical
  change (n : ℚ) * (∑ p : Nat.Partition n, mass N v p.parts) = _
  rw [Finset.mul_sum]
  calc
    _ = ∑ p : Nat.Partition n, ∑ r ∈ Icc 1 n, (r : ℚ) * p.parts.count r * mass N v p.parts := by
      apply Finset.sum_congr rfl
      intro p _
      rw [← Finset.sum_mul,degree_count]
    _ = ∑ r ∈ Icc 1 n, v * K N v (n-r) := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl (fun r hr => marked_sum hr hn v)
    _ = _ := by
      rw [← Finset.mul_sum]
      congr 1
      rw [← Finset.Ico_add_one_right_eq_Icc,Finset.sum_Ico_eq_sum_range]
      simp only [Nat.add_sub_cancel]
      rw [← Finset.sum_range_reflect (K N v) n]
      apply Finset.sum_congr rfl
      intro i hi
      congr 1
      omega

lemma K_step {n N : ℕ} (hn : n+1 ≤ N) (v : ℚ) :
    (n+1 : ℕ) * K N v (n+1) = ((n:ℚ)+v)*K N v n := by
  have ha := newton hn v
  have hb := newton (n:=n) (by omega : n ≤ N) v
  rw [Finset.sum_range_succ,mul_add] at ha
  linarith

def oddProduct : ℕ → ℕ
  | 0 => 1
  | n+1 => (2*n+1) * oddProduct n

lemma odd_pos (n : ℕ) : 0 < oddProduct n := by
  induction n with
  | zero => decide
  | succ n ih => simpa [oddProduct] using Nat.mul_pos (by omega : 0 < 2*n+1) ih

lemma row_mass {N n : ℕ} (hn : n ≤ N) :
    (2:ℚ)^n * n.factorial * K N (1/2) n = oddProduct n := by
  induction n with
  | zero => simp [K_zero,oddProduct]
  | succ n ih =>
    have hi := ih (by omega)
    have hs := K_step hn (1/2)
    push_cast at *
    rw [pow_succ,Nat.factorial_succ,oddProduct]
    push_cast
    linear_combination 2 * (2:ℚ)^n * n.factorial * hs + (2*(n:ℚ)+1) * hi

lemma col_mass {N n : ℕ} (hn : n ≤ N) :
    (n.factorial:ℚ) * K N 2 n = (n+1).factorial := by
  induction n with
  | zero => simp [K_zero]
  | succ n ih =>
    have hi := ih (by omega)
    have hs := K_step hn 2
    simp only [Nat.cast_add,Nat.cast_one] at hs
    rw [Nat.factorial_succ (n+1), Nat.factorial_succ n]
    rw [Nat.factorial_succ n] at hi
    push_cast at *
    linear_combination (n.factorial:ℚ) * hs + ((n:ℚ)+2) * hi
end
end Conjectures.Zonal
