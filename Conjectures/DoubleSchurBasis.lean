import Conjectures.DoubleSchurContent
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! Jacobi–Trudi evaluation of the two Schur factors in each bidegree. -/
namespace Conjectures.DoubleSchur
open Finset PowerSeries Matrix
noncomputable section
variable {K : Type*} [Field K]

def complete {R : Type*} [CommRing R] : List R → ℕ → R
  | [], n => if n=0 then 1 else 0
  | a::as, n => ∑ j ∈ range (n+1), a^j * complete as (n-j)

def schur {R : Type*} [CommRing R] (x : List R) (s : List ℕ) : R :=
  (Matrix.of fun i j : Fin s.length =>
    if i.val ≤ s.get i + j.val then complete x (s.get i + j.val - i.val) else 0).det

lemma schur_one {R : Type*} [CommRing R] (x : List R) (n : ℕ) :
    schur x [n] = complete x n := by
  unfold schur
  rw [Matrix.det_fin_one]
  simp

lemma schur_one_one {R : Type*} [CommRing R] (x : List R) :
    schur x [1,1] = complete x 1 ^2 - complete x 2 * complete x 0 := by
  unfold schur
  rw [Matrix.det_fin_two]
  simp [pow_two]

def wide : Nat.Partition 2 := Nat.Partition.indiscrete 2
def tall : Nat.Partition 2 := ⟨{1,1}, by simp, by decide⟩

lemma wide_rows : rows wide = [2] := by simp [rows,wide]
lemma tall_rows : rows tall = [1,1] := by
  change ({1,1} : Multiset ℕ).sort (· ≥ ·) = [1,1]
  change (1 ::ₘ ({1} : Multiset ℕ)).sort (· ≥ ·) = _
  have h : ∀ b ∈ ({1} : Multiset ℕ), (1:ℕ) ≥ b := by simp
  exact (Multiset.sort_cons 1 ({1} : Multiset ℕ) (· ≥ ·) h).trans (by simp)

lemma two_shapes (p : Nat.Partition 2) : p = wide ∨ p = tall := by
  let l := p.parts.toList
  have hs : l.sum = 2 := by rw [← Multiset.sum_coe]; simpa [l] using p.parts_sum
  have hp : ∀ j ∈ l, 0 < j := fun j hj => p.parts_pos (Multiset.mem_toList.mp hj)
  have hl : (l : Multiset ℕ) = p.parts := Multiset.coe_toList _
  have hm (s : List ℕ) (h : ∀ j ∈ s, 0 < j) : s.length ≤ s.sum := by
    induction s with
    | nil => simp
    | cons a t ih =>
      have ha := h a (by simp)
      have hh := ih (fun j hj => h j (by simp [hj]))
      simp only [List.length_cons,List.sum_cons]
      omega
  have classify (u : List ℕ) (hs : u.sum = 2) (hp : ∀ j ∈ u, 0 < j) : u = [2] ∨ u = [1,1] := by
    have le := hm u hp
    cases u with
    | nil => simp at hs
    | cons a t =>
      cases t with
      | nil => simp at hs; simp [hs]
      | cons b u =>
        cases u with
        | nil =>
          have ha := hp a (by simp)
          have hb := hp b (by simp)
          simp only [List.sum_cons,List.sum_nil,Nat.add_zero] at hs
          have e : a=1 := by omega
          have e' : b=1 := by omega
          simp [e,e']
        | cons c v => simp only [List.length_cons] at le; omega
  rcases classify l hs hp with h|h
  · left
    exact Nat.Partition.ext (by rw [← hl,h]; simp [wide])
  · right
    exact Nat.Partition.ext (by rw [← hl,h]; rfl)

abbrev Series (K : Type*) [Field K] :=
  ℕ → ℕ → List (Laurent K) → List (Laurent K) → Laurent K

def model (G : PowerSeries K) : Series K := fun d e x y =>
  if d=e then ∑ p : Nat.Partition d,
    schur x (rows p) * schur y (rows p) * (embed (content G 0 (rows p)))
  else 0

lemma complete_single {R : Type*} [CommRing R] (a : R) (n : ℕ) :
    complete [a] n = a^n := by
  change (∑ j ∈ range (n+1), a^j * (if n-j=0 then 1 else 0)) = a^n
  rw [Finset.sum_eq_single n]
  · simp
  · intro i hi hne
    have h : n - i ≠ 0 := by have := Finset.mem_range.mp hi; omega
    simp [h]
  · simp

lemma complete_pair {R : Type*} [CommRing R] (a b : R) :
    complete [a,b] 2 = a^2 + a*b + b^2 := by
  change (∑ j ∈ range 3, a^j * complete [b] (2-j)) = _
  simp [complete_single,Finset.sum_range_succ]
  ring

lemma model_one (G : PowerSeries K) : model G 1 1 [1] [1] = (embed (content G 0 [1])) := by
  have hr (p : Nat.Partition 1) : rows p = [1] := by simp [rows]
  simp [model,hr,schur_one,complete_single]

lemma model_two (G : PowerSeries K) (x y : List (Laurent K)) :
    model G 2 2 x y = schur x [2] * schur y [2] * (embed (content G 0 [2])) +
      schur x [1,1] * schur y [1,1] * (embed (content G 0 [1,1])) := by
  classical
  have u : (univ : Finset (Nat.Partition 2)) = {wide,tall} := by
    ext p
    simp [two_shapes p]
  have ne : wide ≠ tall := fun e => by have h := congrArg rows e; simp [wide_rows,tall_rows] at h
  simp [model,u,ne,wide_rows,tall_rows]

lemma model_two_left (G : PowerSeries K) (a b : Laurent K) :
    model G 2 2 [1] [a,b] = (a^2+a*b+b^2) * (embed (content G 0 [2])) := by
  rw [model_two,schur_one,schur_one,schur_one_one]
  simp [complete_single,complete_pair]

lemma model_two_ones (G : PowerSeries K) :
    model G 2 2 [1] [1] = (embed (content G 0 [2])) := by
  rw [model_two,schur_one,schur_one_one]
  simp [complete_single]

end
end Conjectures.DoubleSchur
