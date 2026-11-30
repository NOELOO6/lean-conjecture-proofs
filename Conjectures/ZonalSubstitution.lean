import Conjectures.ZonalPartition

/-! Substitute each power sum by its binomial expansion and collect equal partitions. -/
namespace Conjectures.Zonal
open Finset PowerSeries
noncomputable section
abbrev Idx {n : ℕ} (p : Nat.Partition n) := Fin p.parts.toList.length
def part {n : ℕ} (p : Nat.Partition n) (i : Idx p) := p.parts.toList.get i
lemma part_pos {n : ℕ} (p : Nat.Partition n) (i : Idx p) : 0 < part p i :=
  p.parts_pos (Multiset.mem_toList.mp (List.get_mem ..))
lemma sum_part {n : ℕ} (p : Nat.Partition n) : ∑ i, part p i = n := by
  rw [← List.sum_ofFn]
  change (List.ofFn p.parts.toList.get).sum = n
  rw [List.ofFn_get,← Multiset.sum_coe,Multiset.coe_toList,p.parts_sum]

def allocations {n : ℕ} (p : Nat.Partition n) (d : ℕ) := (univ : Finset (Idx p)).finsuppAntidiag d
abbrev Alloc {n : ℕ} (p : Nat.Partition n) (d : ℕ) := ↥(allocations p d)
def weight {n d : ℕ} (p : Nat.Partition n) (a : Alloc p d) : ℚ :=
  ∏ i, ((part p i - 1 + a.val i).choose (part p i-1) : ℚ)

def shape {n d : ℕ} (p : Nat.Partition n) (a : Alloc p d) : Nat.Partition (n+d) where
  parts := (List.ofFn fun i => part p i + a.val i : List ℕ)
  parts_pos := by
    intro j hj
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp (Multiset.mem_coe.mp hj)
    have := part_pos p i
    omega
  parts_sum := by
    rw [Multiset.sum_coe,List.sum_ofFn,Finset.sum_add_distrib,sum_part]
    rw [(Finset.mem_finsuppAntidiag.mp a.property).1]

lemma shape_card {n d : ℕ} (p : Nat.Partition n) (a : Alloc p d) :
    (shape p a).parts.card = p.parts.card := by
  simp [shape,Idx]

lemma weight_total {n d : ℕ} (hn : 0 < n) (p : Nat.Partition n) :
    ∑ a : Alloc p d, weight p a = ((n-1+d).choose (n-1) : ℚ) := by
  classical
  have hprod : (∏ i, (invOneSubPow ℚ (part p i)).val) = (invOneSubPow ℚ n).val := by
    simp_rw [invOneSubPow_eq_inv_one_sub_pow,Units.val_pow_eq_pow_val]
    rw [Finset.prod_pow_eq_pow_sum,sum_part]
  have h := congrArg (coeff d) hprod
  rw [PowerSeries.coeff_prod,invOneSubPow_val_eq_mk_sub_one_add_choose_of_pos ℚ n hn,coeff_mk] at h
  rw [← Finset.sum_attach] at h
  convert h using 1
  apply Finset.sum_congr rfl
  intro a _
  unfold weight
  apply Finset.prod_congr rfl
  intro i _
  rw [invOneSubPow_val_eq_mk_sub_one_add_choose_of_pos ℚ (part p i) (part_pos p i),coeff_mk]

abbrev Profile (n : ℕ) := Nat.Partition n → ℚ

def transform {n : ℕ} (d : ℕ) (f : Profile n) : Profile (n+d) := fun q =>
  ∑ p : Nat.Partition n, f p * ∑ a : Alloc p d, if shape p a = q then weight p a else 0

lemma moment {n d : ℕ} (hn : 0 < n) (f : Profile n) (h : ℕ → ℚ) :
    ∑ q : Nat.Partition (n+d), transform d f q * h q.parts.card =
      ((n-1+d).choose (n-1) : ℚ) * ∑ p : Nat.Partition n, f p * h p.parts.card := by
  classical
  simp only [transform,Finset.sum_mul]
  rw [Finset.sum_comm,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p _
  calc
    _ = f p * ∑ a : Alloc p d, weight p a * h (shape p a).parts.card := by
      simp_rw [mul_assoc,Finset.sum_mul]
      rw [← Finset.mul_sum, Finset.sum_comm]
      congr 1
      apply Finset.sum_congr rfl
      intro a _
      simp [ite_mul]
    _ = _ := by
      simp_rw [shape_card]
      rw [← Finset.sum_mul,weight_total hn]
      ring
end
end Conjectures.Zonal
