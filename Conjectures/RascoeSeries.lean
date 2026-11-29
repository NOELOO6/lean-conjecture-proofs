module

public import Conjectures.RascoeWords
public import Mathlib.RingTheory.PowerSeries.Inverse
public import Mathlib.Algebra.BigOperators.NatAntidiagonal

/-! # Counting labeled forests by their total weight

The generating function for a sequence of trees is the reciprocal of
one minus the generating function for a single tree. Coefficients count
the actual finite set of level words by the unique decomposition.
-/
@[expose] public section
namespace Conjectures.Rascoe
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def Forest.cost (b : ℕ → ℕ) (k : ℕ) : Forest → ℕ
  | .nil => 0
  | .node c s => b k+1+c.cost b (k+1)+s.cost b k

theorem Forest.cost_word (f : Forest) (b : ℕ → ℕ) (k : ℕ) :
    f.cost b k = ((f.word k).map fun a => b a+1).sum := by
  induction f generalizing k with
  | nil => rfl
  | node c s hc hs => simp [cost,word,hc,hs,Nat.add_assoc]

def join (p : Forest × Forest) : Forest := .node p.1 p.2

theorem join_inj : Function.Injective join := by rintro ⟨a,b⟩ ⟨c,d⟩ h;cases h;rfl

def bounded : ℕ → Finset Forest
  | 0 => {.nil}
  | n+1 => insert .nil (((bounded n) ×ˢ (bounded n)).image join)

theorem in_bounded (f : Forest) (b : ℕ → ℕ) (k n : ℕ) (h : f.cost b k ≤ n) : f∈bounded n := by
  induction n generalizing f k with
  | zero =>
    cases f with
    | nil => simp [bounded]
    | node c s => simp [Forest.cost] at h
  | succ n ih =>
    cases f with
    | nil => simp [bounded]
    | node c s =>
      rw [bounded]; apply mem_insert_of_mem
      apply mem_image.mpr; refine ⟨(c,s),mem_product.mpr ⟨ih c (k+1) ?_,ih s k ?_⟩,rfl⟩ <;>
        simp only [Forest.cost] at h <;> omega

def slice (b : ℕ → ℕ) (k n : ℕ) := (bounded n).filter (fun f => f.cost b k=n)

@[simp] theorem mem_slice {b : ℕ → ℕ} {k n : ℕ} {f : Forest} : f∈slice b k n ↔ f.cost b k=n := by
  simp only [slice,mem_filter];exact ⟨And.right,fun h => ⟨in_bounded f b k n h.le,h⟩⟩

theorem slice_zero (b : ℕ → ℕ) (k : ℕ) : slice b k 0 = {.nil} := by
  ext f;cases f <;> simp [Forest.cost]

def joined (b : ℕ → ℕ) (k : ℕ) (ij : ℕ × ℕ) : Finset Forest :=
  ((slice b (k+1) ij.1) ×ˢ (slice b k ij.2)).image join

@[simp] theorem mem_joined {b : ℕ → ℕ} {k : ℕ} {ij : ℕ × ℕ} {c s : Forest} :
    .node c s ∈ joined b k ij ↔ c.cost b (k+1)=ij.1 ∧ s.cost b k=ij.2 := by
  simp [joined,join]

theorem slice_shift (b : ℕ → ℕ) (k n : ℕ) :
    slice b k (b k+1+n)=(antidiagonal n).biUnion (joined b k) := by
  ext f
  cases f with
  | nil => simp [Forest.cost,joined,join];omega
  | node c s =>
    simp only [mem_slice, Forest.cost,mem_biUnion,HasAntidiagonal.mem_antidiagonal,mem_joined]
    constructor
    · intro h
      exact ⟨(c.cost b (k+1), s.cost b k),by dsimp;omega,rfl,rfl⟩
    · rintro ⟨⟨i,j⟩,h,hi,hj⟩;dsimp at *;omega

theorem count_shift (b : ℕ → ℕ) (k n : ℕ) :
    (slice b k (b k+1+n)).card =
    ∑ ij∈antidiagonal n,(slice b (k+1) ij.1).card*(slice b k ij.2).card := by
  rw [slice_shift,card_biUnion]
  · apply sum_congr rfl;intro ij h;rw [joined,card_image_of_injective _ join_inj,card_product]
  · intro i hi j hj hne;apply Finset.disjoint_left.mpr
    intro f hfi hfj
    cases f with
    | nil => simpa [joined,join] using hfi
    | node c s =>
      obtain ⟨h₁,h₂⟩ := mem_joined.mp hfi;obtain ⟨h₃,h₄⟩ := mem_joined.mp hfj
      exact hne (Prod.ext (h₁.symm.trans h₃) (h₂.symm.trans h₄))

theorem slice_low {b : ℕ → ℕ} {k n : ℕ} (hn : 0 < n) (h : n < b k+1) : slice b k n=∅ := by
  ext f;cases f <;> simp [Forest.cost] <;> omega

def F (b : ℕ → ℕ) (k : ℕ) : ℚ⟦X⟧ := PowerSeries.mk fun n => (slice b k n).card

theorem series_eq (b : ℕ → ℕ) (k : ℕ) :
    F b k = 1 + X^(b k+1)*(F b (k+1)*F b k) := by
  ext n
  rw [map_add,coeff_X_pow_mul']
  by_cases h : b k+1 ≤ n
  · rw [if_pos h,coeff_one,if_neg (by omega),zero_add,coeff_mul]
    obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le h
    simpa [F,count_shift] using (show ((slice b k (b k+1+s)).card : ℚ) =
      ∑ ij ∈ antidiagonal s,((slice b (k+1) ij.1).card : ℚ)*(slice b k ij.2).card by
        exact_mod_cast count_shift b k s)
  · rw [if_neg h,add_zero]
    by_cases hn : n=0
    · subst n;simp [F,slice_zero]
    · simp [F,slice_low (Nat.pos_of_ne_zero hn) (Nat.lt_of_not_ge h),coeff_one,hn]

def stepSeries (e : ℕ) (A : ℚ⟦X⟧) : ℚ⟦X⟧ := (1-X^(e+1)*A)⁻¹

theorem F_fraction (b : ℕ → ℕ) (k : ℕ) : F b k = stepSeries (b k) (F b (k+1)) := by
  symm;unfold stepSeries
  apply (inv_eq_iff_mul_eq_one (ψ:=1-X^(b k+1)*F b (k+1)) (by simp)).mpr
  have h:=series_eq b k
  linear_combination h

def wordSlice (b : ℕ → ℕ) (k n : ℕ) : Finset (List ℕ) := (slice b k n).image (Forest.word k)

theorem mem_wordSlice {b : ℕ → ℕ} {k n : ℕ} {w : List ℕ} :
    w∈wordSlice b k n ↔ good k w ∧ (w.map fun a => b a+1).sum=n := by
  constructor
  · intro h;obtain ⟨f,hf,rfl⟩ := mem_image.mp h
    exact ⟨f.word_good _,f.cost_word b k ▸ mem_slice.mp hf⟩
  · rintro ⟨hw,hn⟩;obtain ⟨f,rfl⟩ := good_has_forest k w hw
    exact mem_image.mpr ⟨f,mem_slice.mpr ((f.cost_word _ _).trans hn),rfl⟩

theorem word_coefficient (b : ℕ → ℕ) (k n : ℕ) :
    coeff n (F b k) = ((wordSlice b k n).card : ℚ) := by
  simp [F,wordSlice,card_image_of_injective _ (Forest.word_injective _)]

end
end Conjectures.Rascoe
