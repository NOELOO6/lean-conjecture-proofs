import Conjectures.SchurGridAlternants

namespace Conjectures.SchurGrid
variable {K : Type*} [Field K] [CharZero K]
open Finset Matrix

noncomputable def sorted {n : ℕ} (e : Fin n → ℕ) := e ∘ Tuple.sort e
noncomputable def sortSign {n : ℕ} (e : Fin n → ℕ) : K := sgn (Tuple.sort e).symm

def regular {m n d : ℕ} (a : Atom m n d) : Prop :=
  Function.Injective (shifted (rowDegree a)) ∧ Function.Injective (shifted (colDegree a))

noncomputable def terms (m n d : ℕ) : Finset (Atom m n d) := by
  classical
  exact Finset.univ.filter regular

abbrev Label (m n : ℕ) := (Fin m → ℕ) × (Fin n → ℕ)
noncomputable def label {m n d : ℕ} (a : Atom m n d) : Label m n :=
  (sorted (shifted (rowDegree a)), sorted (shifted (colDegree a)))

noncomputable def labels (m n d : ℕ) : Finset (Label m n) := (terms m n d).image label
noncomputable def signedWeight {m n d : ℕ} (w : K) (a : Atom m n d) : K :=
  weight w a * sortSign (shifted (rowDegree a)) * sortSign (shifted (colDegree a))

/-- Each strictly increasing exponent tuple represents the partition obtained by subtracting the staircase and reversing. -/
noncomputable def schurCoeff {m n : ℕ} (d : ℕ) (w : K) (l : Label m n) : K :=
  ∑ a ∈ (terms m n d).filter (fun a => label a=l), signedWeight w a

noncomputable def schur {n : ℕ} (x : Fin n → K) (l : Fin n → ℕ) : K :=
  alternant x l / alternant x stair

lemma sort_alternant {n : ℕ} (x : Fin n → K) (e : Fin n → ℕ) :
    alternant x e=sortSign e * alternant x (sorted e) := by
  let M : Matrix (Fin n) (Fin n) K := Matrix.of fun i j => x i ^ sorted e j
  have eq : M.submatrix id (Tuple.sort e).symm = Matrix.of (fun i j => x i ^ e j) := by
    ext i j
    simp [M,sorted,Matrix.submatrix]
  have h := Matrix.det_permute' (Tuple.sort e).symm M
  rw [eq] at h
  exact h

lemma repeated_zero {n : ℕ} (x : Fin n → K) (e : Fin n → ℕ) (h : ¬ Function.Injective e) : alternant x e=0 := by
  classical
  obtain ⟨i,j,eq,ne⟩ := Function.not_injective_iff.mp h
  apply Matrix.det_zero_of_column_eq ne
  intro k
  simp [eq]

lemma canonical_labels {m n d : ℕ} {l : Label m n} (hl : l ∈ labels m n d) :
    StrictMono l.1 ∧ StrictMono l.2 := by
  classical
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hl
  have h : regular a := (Finset.mem_filter.mp ha).2
  exact ⟨(Tuple.monotone_sort _).strictMono_of_injective (h.1.comp (Tuple.sort _).injective),
    (Tuple.monotone_sort _).strictMono_of_injective (h.2.comp (Tuple.sort _).injective)⟩

set_option maxHeartbeats 2000000 in
theorem bialternant_identity {m n : ℕ} (d : ℕ) (w : K) (x : Fin m → K) (y : Fin n → K) :
    productCoeff d w x y * alternant x stair * alternant y stair =
      ∑ l ∈ labels m n d, schurCoeff d w l * alternant x l.1 * alternant y l.2 := by
  classical
  rw [project_separated]
  let term := fun a : Atom m n d => weight w a * alternant x (shifted (rowDegree a)) *
    alternant y (shifted (colDegree a))
  have drop : (∑ a, term a) = ∑ a ∈ terms m n d, term a := by
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro a _ ha
    have hn : ¬ regular a := fun h => ha (Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩)
    rcases not_and_or.mp hn with hx|hy
    · simp [term,repeated_zero _ _ hx]
    · simp [term,repeated_zero _ _ hy]
  change (∑ a, term a)=_
  rw [drop]
  have group := Finset.sum_fiberwise_of_maps_to (s:=terms m n d) (t:=labels m n d)
    (g:=label) (fun a ha => Finset.mem_image_of_mem label ha) term
  rw [← group]
  apply Finset.sum_congr rfl
  intro l _
  rw [schurCoeff,Finset.sum_mul,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro a ha
  have hl : label a=l := (Finset.mem_filter.mp ha).2
  subst l
  rw [show term a = weight w a * alternant x (shifted (rowDegree a)) * alternant y (shifted (colDegree a)) from rfl,
    sort_alternant x (shifted (rowDegree a)),sort_alternant y (shifted (colDegree a))]
  unfold label signedWeight
  ring

theorem schur_expansion {m n : ℕ} (d : ℕ) (w : K) (x : Fin m → K) (y : Fin n → K)
    (hx : alternant x stair ≠ 0) (hy : alternant y stair ≠ 0) :
    productCoeff d w x y = ∑ l ∈ labels m n d, schurCoeff d w l * schur x l.1 * schur y l.2 := by
  apply mul_right_cancel₀ (mul_ne_zero hx hy)
  rw [← mul_assoc,bialternant_identity,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro l _
  unfold schur
  field_simp

end Conjectures.SchurGrid
