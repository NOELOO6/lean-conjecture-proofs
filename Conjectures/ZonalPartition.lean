import Mathlib

/-! The cycle-index factors used by the zonal Hall scalar product. -/
namespace Conjectures.Zonal
open Finset
noncomputable section

def factor (r a : ℕ) : ℚ := (r : ℚ)^a * a.factorial

def z (N : ℕ) (s : Multiset ℕ) : ℚ :=
  ∏ r ∈ Icc 1 N, factor r (s.count r)

lemma z_pos (N : ℕ) (s : Multiset ℕ) : 0 < z N s := by
  apply Finset.prod_pos
  intro r hr
  have : 0 < r := (Finset.mem_Icc.mp hr).1
  unfold factor
  positivity

lemma z_cons {N r : ℕ} (hr : r ∈ Icc 1 N) (s : Multiset ℕ) :
    z N (r ::ₘ s) = (r : ℚ) * (s.count r + 1 : ℕ) * z N s := by
  classical
  unfold z
  rw [← Finset.prod_erase_mul _ _ hr, ← Finset.prod_erase_mul _ (fun j => factor j (s.count j)) hr]
  have hs : ∀ j ∈ (Icc 1 N).erase r, factor j ((r ::ₘ s).count j) = factor j (s.count j) := by
    intro j hj
    simp [(Finset.mem_erase.mp hj).1]
  rw [Finset.prod_congr rfl hs]
  simp [factor, Nat.factorial_succ, pow_succ]
  ring

def erasePart {n r : ℕ} (hr : 0 < r) (hle : r ≤ n) :
    {p : Nat.Partition n // r ∈ p.parts} ≃ Nat.Partition (n-r) where
  toFun p := {
    parts := p.1.parts.erase r
    parts_pos := fun h => p.1.parts_pos (Multiset.mem_of_mem_erase h)
    parts_sum := by
      have e := congrArg Multiset.sum (Multiset.cons_erase p.2)
      simp only [Multiset.sum_cons,p.1.parts_sum] at e
      omega }
  invFun p := ⟨{
    parts := r ::ₘ p.parts
    parts_pos := by intro j h; rcases Multiset.mem_cons.mp h with h|h; exact h ▸ hr; exact p.parts_pos h
    parts_sum := by simp only [Multiset.sum_cons,p.parts_sum]; omega }, Multiset.mem_cons_self ..⟩
  left_inv p := Subtype.ext (Nat.Partition.ext (Multiset.cons_erase p.2))
  right_inv p := Nat.Partition.ext (Multiset.erase_cons_head ..)

def mass (N : ℕ) (v : ℚ) (s : Multiset ℕ) : ℚ := v^s.card / z N s

def K (N : ℕ) (v : ℚ) (n : ℕ) : ℚ := ∑ p : Nat.Partition n, mass N v p.parts

lemma K_zero (N : ℕ) (v : ℚ) : K N v 0 = 1 := by
  simp [K,mass,z,factor]

lemma marked {N r : ℕ} (hr : r ∈ Icc 1 N) (s : Multiset ℕ) (v : ℚ) :
    (r : ℚ) * (s.count r + 1 : ℕ) * mass N v (r ::ₘ s) = v * mass N v s := by
  have hr0 : r ≠ 0 := by have := (Finset.mem_Icc.mp hr).1; omega
  unfold mass
  rw [z_cons hr,Multiset.card_cons,pow_succ]
  field_simp [hr0, (z_pos N s).ne']

lemma degree_count {n : ℕ} (p : Nat.Partition n) :
    ∑ r ∈ Icc 1 n, (r : ℚ) * p.parts.count r = n := by
  have h := p.toFinsuppAntidiag_mem_finsuppAntidiag
  have hn : ∑ r ∈ Icc 1 n, p.parts.count r * r = n := (Finset.mem_finsuppAntidiag.mp h).1
  exact_mod_cast (by simpa [Nat.mul_comm] using hn : ∑ r ∈ Icc 1 n, r * p.parts.count r = n)

end
end Conjectures.Zonal
