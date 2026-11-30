import Mathlib

/-! Content products and the two weights which determine them. -/
namespace Conjectures.DoubleSchur
open Finset PowerSeries
noncomputable section
variable {K : Type*} [Field K]

def rows {n : ℕ} (p : Nat.Partition n) : List ℕ := p.parts.sort (· ≥ ·)

def content (G : PowerSeries K) (i : ℕ) : List ℕ → PowerSeries K
  | [] => 1
  | k::ks => (∏ j ∈ range k, rescale ((j : K)-i) G) * content G (i+1) ks

lemma content_one (G : PowerSeries K) :
    content G 0 [1] = C (constantCoeff G) := by simp [content]

lemma content_two (G : PowerSeries K) :
    content G 0 [2] = C (constantCoeff G) * G := by simp [content,Finset.prod_range_succ]

lemma rows_pos {n : ℕ} (p : Nat.Partition n) {r : ℕ} (hr : r ∈ rows p) : 0 < r := by
  apply p.parts_pos
  simpa [rows] using (Multiset.mem_coe.mpr hr : r ∈ ((rows p : List ℕ) : Multiset ℕ))

lemma null_content (G : PowerSeries K) (h : constantCoeff G = 0)
    {n : ℕ} (p : Nat.Partition n) : content G 0 (rows p) = content 0 0 (rows p) := by
  cases he : rows p with
  | nil => rfl
  | cons r rs =>
    have hr : 0 < r := rows_pos p (by rw [he]; simp)
    have hv (T : PowerSeries K) (ht : constantCoeff T=0) :
        (∏ j ∈ range r, rescale ((j : K)-(0:ℕ)) T) = 0 := by
      apply Finset.prod_eq_zero (Finset.mem_range.mpr hr : 0 ∈ range r)
      simp [ht]
    simp only [content,hv G h,hv 0 (by simp),zero_mul]

abbrev Laurent (K : Type*) [Field K] := HahnSeries ℤ K

def embed (F : PowerSeries K) : Laurent K := HahnSeries.ofPowerSeries ℤ K F

def reconstruct (v w : Laurent K) : PowerSeries K :=
  PowerSeries.mk fun n => w.coeff (n:ℤ) / v.coeff 0

lemma recover_coeff (G : PowerSeries K) (n : ℕ) :
    coeff n (reconstruct (embed (content G 0 [1])) (embed (content G 0 [2]))) =
      constantCoeff G * coeff n G / constantCoeff G := by
  rw [reconstruct,coeff_mk,content_one,content_two]
  change (HahnSeries.ofPowerSeries ℤ K _).coeff (n:ℤ) / (HahnSeries.ofPowerSeries ℤ K _).coeff ((0:ℕ):ℤ) = _
  rw [HahnSeries.ofPowerSeries_apply_coeff,HahnSeries.ofPowerSeries_apply_coeff]
  simp [PowerSeries.coeff_C_mul]

lemma reconstruct_eq (G : PowerSeries K) (h : constantCoeff G ≠ 0) :
    reconstruct (embed (content G 0 [1])) (embed (content G 0 [2])) = G := by
  ext n
  rw [recover_coeff]
  field_simp

lemma reconstruct_zero (G : PowerSeries K) (h : constantCoeff G = 0) :
    reconstruct (embed (content G 0 [1])) (embed (content G 0 [2])) = 0 := by
  ext n
  simp [recover_coeff,h]

end
end Conjectures.DoubleSchur
