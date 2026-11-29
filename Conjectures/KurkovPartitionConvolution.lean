module

public import Conjectures.KurkovPartitionDifferences

/-! # Thue–Morse inversion of the two binary partition columns -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

/-- Each block is the previous block followed by its sign reversal. -/
def signBlock : ℕ → ℕ → ℚ
  | 0,_ => 1
  | h+1,j => if j<2^h then signBlock h j else -signBlock h (j-2^h)

def thue (j : ℕ) := signBlock (j.log2+1) j

theorem sign_stable (h d j : ℕ) (hj : j<2^h) : signBlock (h+d) j=signBlock h j := by
  induction d with
  | zero => rfl
  | succ d ih =>
    have hd : j<2^(h+d) := hj.trans_le (Nat.pow_le_pow_right (by decide) (by omega))
    simpa [Nat.add_succ,signBlock,hd] using ih

theorem sign_thue (h j : ℕ) (hj : j<2^h) : signBlock h j=thue j := by
  unfold thue
  have hx := @Nat.lt_log2_self j
  by_cases he : h≤j.log2+1
  · simpa only [Nat.add_sub_of_le he] using (sign_stable h (j.log2+1-h) j hj).symm
  · have he' : j.log2+1≤h := by omega
    simpa only [Nat.add_sub_of_le he'] using sign_stable (j.log2+1) (h-(j.log2+1)) j hx

theorem inversion (D v h k : ℕ) (hv : v<2^D) :
    (∑ j∈range (2^h),signBlock h j*pad (sample D v h) k j)=sample D v 0 k := by
  induction h with
  | zero => simp [signBlock,pad]
  | succ h ih =>
    rw [←ih,pow_succ,Nat.mul_two,sum_range_add]
    simp only [signBlock]
    have small (j : ℕ) (hj : j∈range (2^h)) : j<2^h := mem_range.mp hj
    have first := sum_congr (s₁:=range (2^h)) rfl (fun j hj =>
      congrArg (·*pad (sample D v (h+1)) k j) (if_pos (small j hj) :
      (if j<2^h then signBlock h j else -signBlock h (j-2^h))=signBlock h j))
    rw [first,←sum_add_distrib]
    apply sum_congr rfl;intro j hj
    rw [if_neg (Nat.not_lt.mpr (Nat.le_add_right _ _)),Nat.add_sub_cancel_left,
      pad_difference D v h k j hv,Nat.add_comm (2^h) j]
    ring

theorem convolution (D v k : ℕ) (hv : v<2^D) :
    ways D (2*(2^D*k+v))=∑ j∈range (k+1),thue j*binary (2^D*(k-j)+v) := by
  let h := k.log2+1
  have hk : k<2^h := Nat.lt_log2_self
  change sample D v 0 k=_
  rw [←inversion D v h k hv]
  symm
  apply sum_subset_zero_on_sdiff (range_mono (by omega : k+1≤2^h)) _ _
  · intro j hj
    have hp := (mem_sdiff.mp hj).2
    simp only [mem_range] at hp
    simp [pad,show ¬j≤k by omega]
  · intro j hj
    have hle := Nat.le_of_lt_succ (mem_range.mp hj)
    rw [sign_thue _ _ (by omega),pad,if_pos hle,sample,ways_binary]
    have qm : k-j+1≤2^h := by omega
    have bound := Nat.mul_le_mul_left (2^D) qm
    rw [Nat.mul_succ] at bound
    rw [pow_succ,pow_add]
    omega

end Conjectures.KurkovPartitions
