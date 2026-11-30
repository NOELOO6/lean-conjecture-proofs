import Mathlib

/-!
Myungheon Lee and collaborators proposed reflecting a signed half-permutation around zero.
This reduction separates the ordering of the positive magnitudes from the choice of signs.
-/
namespace QuadraticPermutations.Reduction

/-- An unsigned ordering with an admissible discriminant at each triple. -/
def HalfPath (n : ℕ) : Prop := ∃ b : ℕ → ℤ,
    Set.BijOn b (Set.Iio n) (Set.Icc 1 (n : ℤ)) ∧ ∀ i, i+2 < n → (IsSquare (b (i+1)^2 - 4*b i*b (i+2)) ∨ IsSquare (b (i+1)^2 + 4*b i*b (i+2)))

def H1 : Prop := ∀ n, HalfPath n

/-- The signs allowed independently by the triples can be realized simultaneously. -/
def H2 : Prop := ∀ (n : ℕ) (b : ℕ → ℤ), (∀ i, i+2 < n → (IsSquare (b (i+1)^2 - 4*b i*b (i+2)) ∨ IsSquare (b (i+1)^2 + 4*b i*b (i+2)))) →
    ∃ s : ℕ → ℤ, (∀ i, s i = b i ∨ s i = -b i) ∧
      ∀ i, i+2 < n → IsSquare (s (i+1)^2 - 4*s i*s (i+2))

def Arrangement (N : ℕ) : Prop := ∃ a : ℕ → ℤ,
    Set.BijOn a (Set.Icc 0 (2 * N)) (Set.Icc (-(N : ℤ)) (N : ℤ)) ∧
    ∀ i : ℕ, 0 < i → i < 2 * N → IsSquare (a i ^ 2 - 4 * a (i - 1) * a (i + 1))

theorem from_half (n : ℕ) (path : HalfPath n) (signs : H2) : Arrangement n := by
  obtain ⟨b, hb, tests⟩ := path
  obtain ⟨s, hs, sq⟩ := signs n b tests
  let a (i : ℕ) : ℤ := if i < n then s i else if i=n then 0 else -s (2*n-i)
  have left (i : ℕ) (h : i < n) : a i = s i := if_pos h
  have mid : a n = 0 := by simp [a]
  have right (i : ℕ) (h : n < i) : a i = -s (2*n-i) := by simp [a,show ¬i < n by omega,ne_of_gt h]
  have bounds (i : ℕ) (hi : i < n) : 1 ≤ b i ∧ b i ≤ (n:ℤ) := hb.mapsTo hi
  have abs_s (i : ℕ) (hi : i < n) : |s i| = b i := by
    rcases hs i with h|h <;> rw [h] <;> simp [abs_of_nonneg (show 0≤b i by have := bounds i hi; omega)]
  have maps : Set.MapsTo a (Set.Icc 0 (2*n)) (Set.Icc (-(n:ℤ)) (n:ℤ)) := by
    intro i hi
    obtain ⟨_,hi⟩ := hi
    change -(n:ℤ) ≤ a i ∧ a i ≤ n
    rcases lt_trichotomy i n with h|h|h
    · rw [left i h]; exact abs_le.mp ((abs_s i h).le.trans (bounds i h).2)
    · subst i; rw [mid]; omega
    · rw [right i h]
      have hj : 2*n-i < n := by omega
      have z := abs_le.mp ((abs_s _ hj).le.trans (bounds _ hj).2)
      omega
  have surj : Set.SurjOn a (Set.Icc 0 (2*n)) (Set.Icc (-(n:ℤ)) (n:ℤ)) := by
    intro z hz
    by_cases h : z=0
    · subst z; exact ⟨n,⟨by omega,by omega⟩,mid⟩
    have hab : |z| ∈ Set.Icc 1 (n:ℤ) := ⟨by have := abs_pos.mpr h; omega,abs_le.mpr hz⟩
    obtain ⟨i,hi,e⟩ := hb.surjOn hab
    change i < n at hi
    rcases abs_eq_abs.mp ((abs_s i hi).trans e) with e'|e'
    · exact ⟨i,⟨by omega,by omega⟩,(left i hi).trans e'⟩
    · refine ⟨2*n-i,⟨by omega,by omega⟩,?_⟩
      rw [right _ (by omega), show 2*n-(2*n-i)=i by omega,e',neg_neg]
  have inj : Set.InjOn a (Set.Icc 0 (2*n)) := by
    refine Set.injOn_of_ncard_image_eq ?_ (Set.finite_Icc _ _)
    rw [Set.Subset.antisymm maps.image_subset surj, Set.ncard_Icc_nat,
      ← Finset.coe_Icc, Set.ncard_coe_finset, Int.card_Icc]
    omega
  refine ⟨a,⟨maps,inj,surj⟩,?_⟩
  intro i hi htop
  by_cases lo : i+1 < n
  · rw [left i (by omega),left (i-1) (by omega),left (i+1) lo]
    simpa only [show i-1+1=i by omega,show i-1+2=i+1 by omega] using sq (i-1) (by omega)
  by_cases pre : i+1=n
  · rw [pre,mid]; simpa using (IsSquare.sq (a i))
  by_cases ce : i=n
  · subst i
    rw [mid,left (n-1) (by omega),right (n+1) (by omega),show 2*n-(n+1)=n-1 by omega]
    exact ⟨2*s (n-1),by ring⟩
  by_cases post : i=n+1
  · rw [show i-1=n by omega,mid]; simpa using (IsSquare.sq (a i))
  rw [right i (by omega),right (i-1) (by omega),right (i+1) (by omega)]
  let j := 2*n-(i+1)
  have e1 : j+1=2*n-i := by dsimp [j]; omega
  have e2 : j+2=2*n-(i-1) := by dsimp [j]; omega
  have w := sq j (by dsimp [j]; omega)
  rw [e1,e2] at w
  convert w using 1 <;> dsimp [j] <;> ring

theorem main (paths : H1) (signs : H2) (n : ℕ) : Arrangement n :=
  from_half n (paths n) signs

end QuadraticPermutations.Reduction

namespace QuadraticPermutations.SignLift
open QuadraticPermutations.Reduction

private noncomputable def sign (b : ℕ → ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => 1
  | i+2 => @ite ℤ (IsSquare (b (i+1)^2 - 4*b i*b (i+2))) (Classical.propDecidable _)
      (sign b i) (-sign b i)

private lemma unitSign (b : ℕ → ℤ) (i : ℕ) : sign b i = 1 ∨ sign b i = -1 := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    rcases i with _ | i
    · simp [sign]
    rcases i with _ | i
    · simp [sign]
    have prev := ih i (by omega)
    rw [sign]
    split <;> omega

theorem main : H2 := by
  intro n b tests
  refine ⟨fun j => sign b j * b j, ?_, ?_⟩
  · intro i
    rcases unitSign b i with h|h <;> simp [h]
  · intro i hi
    change IsSquare ((sign b (i+1)*b (i+1))^2 -
      4*(sign b i*b i)*(sign b (i+2)*b (i+2)))
    have hu := unitSign b i
    have hv := unitSign b (i+1)
    have recur : sign b (i+2) =
        @ite ℤ (IsSquare (b (i+1)^2 - 4*b i*b (i+2))) (Classical.propDecidable _)
          (sign b i) (-sign b i) := by rw [sign]
    by_cases minus : IsSquare (b (i+1)^2 - 4*b i*b (i+2))
    · rw [recur, if_pos minus]
      convert minus using 1 <;> rcases hu with h|h <;> rcases hv with g|g <;> rw [h,g] <;> ring
    · have plus := (tests i hi).resolve_left minus
      rw [recur, if_neg minus]
      convert plus using 1 <;> rcases hu with h|h <;> rcases hv with g|g <;> rw [h,g] <;> ring
end QuadraticPermutations.SignLift


namespace QuadraticPermutations

/-- Unsigned permutations satisfying the discriminant test, including a repeated rational root. -/
def Good (l : List ℕ) : Prop :=
  l.length = 15 ∧ l.toFinset = (Finset.range 15).image (· + 1) ∧
  ∀ i : Fin 13, let a : ℤ := l.getD i 0
                let b : ℤ := l.getD (i.val+1) 0
                let c : ℤ := l.getD (i.val+2) 0
                IsSquare (b^2-4*a*c) ∨ IsSquare (b^2+4*a*c)

private def sample : List (List ℕ) := [
  [1, 5, 6, 8, 14, 15, 11, 2, 9, 4, 13, 3, 10, 7, 12],
  [1, 6, 8, 14, 15, 11, 2, 9, 4, 13, 3, 10, 7, 12, 5],
  [1, 6, 8, 14, 15, 11, 2, 9, 5, 4, 12, 7, 10, 3, 13],
  [1, 9, 14, 5, 6, 11, 4, 7, 15, 2, 8, 10, 3, 13, 12],
  [1, 12, 11, 15, 14, 8, 6, 5, 4, 9, 2, 7, 3, 10, 13],
  [1, 12, 11, 15, 14, 8, 6, 5, 4, 9, 13, 10, 3, 7, 2],
  [1, 12, 13, 3, 10, 8, 2, 15, 7, 4, 11, 6, 5, 14, 9],
  [1, 15, 14, 8, 6, 5, 11, 2, 9, 4, 13, 3, 10, 7, 12],
  [2, 7, 3, 10, 13, 4, 9, 5, 14, 8, 6, 1, 12, 11, 15],
  [2, 7, 3, 10, 13, 9, 4, 5, 1, 6, 8, 14, 15, 11, 12],
  [2, 7, 3, 10, 13, 9, 4, 5, 6, 1, 12, 11, 15, 14, 8],
  [2, 7, 3, 10, 13, 9, 4, 5, 6, 8, 14, 15, 11, 12, 1],
  [2, 11, 15, 14, 1, 3, 10, 7, 6, 13, 5, 8, 4, 12, 9],
  [2, 15, 13, 6, 7, 5, 12, 4, 8, 3, 11, 10, 1, 9, 14],
  [3, 5, 12, 7, 1, 6, 8, 14, 15, 11, 2, 9, 4, 13, 10],
  [3, 10, 13, 4, 9, 2, 11, 15, 14, 8, 6, 1, 7, 12, 5],
  [4, 5, 9, 2, 11, 15, 14, 8, 6, 1, 7, 10, 3, 13, 12],
  [4, 5, 9, 2, 11, 15, 14, 8, 6, 1, 12, 13, 3, 10, 7],
  [4, 13, 10, 3, 7, 2, 9, 5, 14, 8, 6, 1, 12, 11, 15],
  [4, 15, 11, 2, 9, 5, 14, 8, 6, 1, 7, 10, 3, 13, 12],
  [4, 15, 11, 2, 9, 5, 14, 8, 6, 1, 12, 13, 3, 10, 7],
  [4, 15, 11, 12, 1, 6, 8, 14, 5, 9, 2, 7, 3, 10, 13],
  [4, 15, 14, 3, 5, 8, 13, 6, 7, 2, 9, 10, 1, 11, 12],
  [5, 1, 6, 8, 14, 15, 11, 2, 9, 4, 13, 3, 10, 7, 12],
  [5, 3, 14, 15, 11, 2, 9, 4, 13, 12, 1, 6, 7, 10, 8],
  [5, 4, 9, 2, 11, 15, 14, 8, 6, 1, 7, 10, 3, 13, 12],
  [5, 4, 9, 2, 11, 15, 14, 8, 6, 1, 12, 13, 3, 10, 7],
  [5, 9, 2, 7, 4, 11, 15, 14, 8, 6, 1, 12, 13, 3, 10],
  [5, 9, 4, 13, 12, 1, 6, 7, 10, 8, 2, 3, 14, 11, 15],
  [5, 9, 4, 13, 12, 1, 6, 7, 10, 8, 2, 3, 14, 15, 11],
  [5, 12, 7, 1, 6, 8, 14, 15, 11, 2, 9, 4, 13, 3, 10],
  [5, 12, 7, 1, 6, 8, 14, 15, 11, 2, 9, 4, 13, 10, 3],
  [5, 12, 7, 10, 3, 13, 4, 9, 2, 11, 15, 14, 8, 6, 1],
  [5, 13, 6, 7, 10, 8, 2, 3, 9, 12, 4, 1, 14, 15, 11],
  [6, 13, 5, 8, 4, 12, 7, 10, 3, 1, 14, 15, 11, 2, 9],
  [7, 2, 9, 5, 14, 8, 6, 1, 12, 11, 15, 4, 3, 10, 13],
  [7, 10, 3, 4, 15, 11, 2, 9, 5, 14, 8, 6, 1, 12, 13],
  [7, 10, 3, 13, 12, 1, 6, 5, 4, 9, 2, 11, 15, 14, 8],
  [7, 10, 3, 13, 12, 1, 6, 8, 14, 5, 9, 2, 11, 15, 4],
  [7, 10, 3, 13, 12, 1, 6, 8, 14, 15, 11, 2, 9, 4, 5],
  [7, 10, 3, 13, 12, 1, 6, 8, 14, 15, 11, 2, 9, 5, 4],
  [7, 10, 8, 2, 3, 14, 15, 11, 12, 1, 6, 5, 4, 9, 13],
  [7, 15, 2, 8, 6, 1, 12, 13, 4, 9, 5, 14, 3, 11, 10],
  [8, 5, 3, 14, 15, 11, 2, 9, 4, 13, 12, 1, 6, 7, 10],
  [8, 5, 3, 14, 15, 11, 12, 1, 6, 7, 2, 9, 4, 13, 10],
  [8, 6, 1, 7, 12, 5, 3, 14, 15, 11, 2, 9, 4, 13, 10],
  [8, 10, 3, 4, 1, 14, 15, 11, 2, 13, 6, 7, 5, 12, 9],
  [8, 10, 7, 6, 1, 12, 13, 4, 9, 2, 11, 15, 14, 3, 5],
  [8, 12, 4, 5, 9, 2, 11, 15, 14, 1, 3, 10, 7, 6, 13],
  [8, 13, 6, 7, 10, 3, 1, 14, 15, 11, 2, 9, 5, 4, 12],
  [8, 14, 5, 9, 2, 7, 6, 1, 12, 11, 15, 4, 3, 10, 13],
  [8, 14, 5, 9, 2, 11, 15, 4, 3, 10, 7, 6, 1, 12, 13],
  [8, 14, 15, 1, 6, 5, 11, 2, 9, 4, 13, 3, 10, 7, 12],
  [8, 14, 15, 11, 2, 9, 4, 5, 1, 6, 7, 10, 3, 13, 12],
  [8, 14, 15, 11, 2, 9, 4, 5, 6, 1, 7, 10, 3, 13, 12],
  [8, 14, 15, 11, 2, 9, 4, 5, 6, 1, 12, 13, 3, 10, 7],
  [8, 14, 15, 11, 12, 1, 6, 5, 4, 9, 2, 7, 3, 10, 13],
  [8, 14, 15, 11, 12, 1, 6, 5, 4, 9, 13, 10, 3, 7, 2],
  [8, 15, 7, 2, 9, 4, 13, 12, 1, 6, 5, 14, 3, 11, 10],
  [9, 2, 11, 15, 14, 1, 3, 10, 7, 6, 13, 5, 8, 4, 12],
  [9, 2, 11, 15, 14, 1, 3, 10, 7, 12, 4, 8, 5, 13, 6],
  [9, 2, 11, 15, 14, 8, 6, 1, 5, 4, 12, 7, 10, 3, 13],
  [9, 2, 11, 15, 14, 8, 6, 5, 1, 4, 12, 7, 10, 3, 13],
  [9, 10, 1, 2, 15, 13, 6, 7, 5, 12, 4, 8, 3, 11, 14],
  [9, 12, 4, 8, 5, 13, 6, 7, 10, 3, 1, 14, 15, 11, 2],
  [9, 12, 5, 7, 6, 13, 2, 11, 15, 14, 1, 4, 3, 10, 8],
  [9, 14, 5, 6, 1, 12, 13, 3, 10, 8, 2, 15, 7, 4, 11],
  [9, 14, 5, 6, 11, 4, 7, 15, 2, 8, 10, 3, 13, 12, 1],
  [10, 3, 7, 2, 9, 4, 5, 6, 8, 14, 15, 11, 12, 1, 13],
  [10, 3, 13, 4, 9, 2, 11, 15, 14, 8, 6, 1, 7, 12, 5],
  [10, 3, 13, 12, 1, 6, 8, 14, 5, 9, 2, 7, 4, 11, 15],
  [10, 3, 13, 12, 1, 6, 8, 14, 15, 11, 4, 7, 2, 9, 5],
  [10, 7, 3, 4, 15, 11, 2, 9, 5, 14, 8, 6, 1, 12, 13],
  [10, 7, 6, 1, 12, 13, 4, 9, 2, 11, 15, 14, 3, 5, 8],
  [10, 9, 2, 7, 3, 4, 15, 14, 8, 6, 5, 11, 12, 1, 13],
  [10, 11, 3, 14, 5, 6, 1, 12, 13, 4, 9, 2, 7, 15, 8],
  [10, 11, 3, 14, 5, 9, 4, 13, 12, 1, 6, 8, 2, 15, 7],
  [10, 13, 4, 9, 2, 7, 6, 1, 12, 11, 15, 14, 3, 5, 8],
  [10, 13, 4, 9, 2, 11, 15, 14, 3, 5, 12, 7, 1, 6, 8],
  [10, 13, 4, 9, 2, 11, 15, 14, 8, 6, 1, 7, 12, 5, 3],
  [11, 3, 14, 5, 9, 4, 13, 12, 1, 6, 7, 10, 8, 2, 15],
  [11, 4, 7, 15, 2, 8, 10, 3, 13, 12, 1, 6, 5, 14, 9],
  [11, 15, 14, 1, 4, 12, 9, 3, 2, 8, 10, 7, 6, 13, 5],
  [11, 15, 14, 3, 2, 8, 10, 7, 6, 1, 12, 13, 4, 9, 5],
  [12, 4, 5, 9, 2, 11, 15, 14, 1, 3, 10, 7, 6, 13, 8],
  [12, 4, 5, 9, 2, 11, 15, 14, 8, 6, 1, 7, 10, 3, 13],
  [12, 4, 8, 5, 13, 6, 7, 10, 3, 1, 14, 15, 11, 2, 9],
  [12, 7, 1, 6, 8, 14, 5, 9, 2, 11, 15, 4, 3, 10, 13],
  [12, 7, 10, 3, 13, 4, 9, 2, 11, 5, 6, 1, 15, 14, 8],
  [12, 7, 10, 3, 13, 4, 9, 2, 11, 5, 6, 8, 14, 15, 1],
  [12, 7, 10, 3, 13, 4, 9, 2, 11, 15, 14, 8, 6, 1, 5],
  [12, 7, 10, 3, 13, 4, 9, 2, 11, 15, 14, 8, 6, 5, 1],
  [12, 7, 10, 8, 2, 1, 15, 14, 3, 11, 6, 5, 4, 9, 13],
  [12, 11, 1, 10, 9, 2, 7, 6, 13, 8, 5, 3, 14, 15, 4],
  [12, 11, 15, 14, 3, 2, 8, 10, 7, 1, 6, 5, 4, 9, 13],
  [12, 11, 15, 14, 3, 2, 8, 10, 7, 6, 1, 5, 4, 9, 13],
  [12, 11, 15, 14, 8, 6, 1, 5, 4, 9, 2, 7, 3, 10, 13],
  [12, 11, 15, 14, 8, 6, 1, 5, 4, 9, 13, 10, 3, 7, 2],
  [12, 13, 3, 10, 7, 1, 6, 5, 4, 9, 2, 11, 15, 14, 8],
  [12, 13, 3, 10, 7, 1, 6, 8, 14, 5, 9, 2, 11, 15, 4],
  [12, 13, 3, 10, 7, 1, 6, 8, 14, 15, 11, 2, 9, 4, 5],
  [12, 13, 3, 10, 7, 1, 6, 8, 14, 15, 11, 2, 9, 5, 4],
  [12, 13, 3, 10, 7, 6, 1, 5, 4, 9, 2, 11, 15, 14, 8],
  [12, 13, 3, 10, 8, 2, 15, 7, 4, 11, 6, 5, 14, 9, 1],
  [13, 1, 12, 11, 5, 6, 8, 14, 15, 4, 3, 7, 2, 9, 10],
  [13, 1, 12, 11, 15, 14, 8, 6, 5, 4, 9, 2, 7, 3, 10],
  [13, 3, 10, 7, 1, 6, 8, 14, 15, 11, 2, 9, 5, 4, 12],
  [13, 3, 10, 7, 12, 4, 1, 5, 6, 8, 14, 15, 11, 2, 9],
  [13, 3, 10, 7, 12, 4, 5, 1, 6, 8, 14, 15, 11, 2, 9],
  [13, 3, 10, 7, 12, 4, 5, 9, 2, 11, 15, 14, 8, 6, 1],
  [13, 4, 9, 5, 14, 3, 2, 8, 10, 7, 6, 1, 12, 11, 15],
  [13, 6, 7, 10, 3, 1, 14, 15, 11, 2, 9, 5, 4, 12, 8],
  [13, 9, 4, 5, 1, 6, 7, 10, 8, 2, 3, 14, 15, 11, 12],
  [13, 9, 4, 5, 6, 1, 7, 10, 8, 2, 3, 14, 15, 11, 12],
  [13, 9, 4, 5, 6, 1, 12, 11, 15, 14, 3, 2, 8, 10, 7],
  [13, 9, 4, 5, 6, 11, 3, 14, 15, 1, 2, 8, 10, 7, 12],
  [13, 10, 3, 4, 7, 2, 9, 5, 14, 8, 6, 1, 12, 11, 15],
  [13, 10, 3, 4, 15, 11, 2, 9, 5, 14, 8, 6, 1, 7, 12],
  [13, 10, 3, 4, 15, 11, 12, 1, 6, 7, 2, 9, 5, 14, 8],
  [13, 10, 3, 4, 15, 11, 12, 1, 6, 8, 14, 5, 9, 2, 7],
  [13, 10, 3, 7, 2, 9, 4, 5, 1, 6, 8, 14, 15, 11, 12],
  [13, 10, 3, 7, 2, 9, 4, 5, 6, 1, 12, 11, 15, 14, 8],
  [13, 10, 3, 7, 2, 9, 4, 5, 6, 8, 14, 15, 11, 12, 1],
  [13, 10, 3, 7, 2, 9, 5, 14, 8, 6, 1, 12, 11, 15, 4],
  [13, 12, 1, 6, 7, 10, 3, 4, 15, 11, 2, 9, 5, 14, 8],
  [13, 12, 1, 6, 8, 14, 5, 9, 2, 11, 15, 4, 3, 7, 10],
  [13, 12, 1, 6, 8, 14, 5, 9, 2, 11, 15, 4, 3, 10, 7],
  [14, 9, 1, 10, 11, 3, 8, 4, 12, 5, 2, 7, 6, 13, 15],
  [14, 9, 1, 10, 11, 3, 8, 4, 12, 5, 7, 6, 13, 2, 15],
  [14, 9, 1, 10, 11, 3, 8, 4, 12, 5, 7, 6, 13, 15, 2],
  [14, 11, 3, 8, 4, 12, 5, 7, 6, 13, 15, 2, 1, 10, 9],
  [15, 2, 8, 10, 7, 6, 1, 12, 13, 4, 9, 5, 14, 3, 11],
  [15, 2, 13, 6, 7, 5, 12, 4, 8, 3, 11, 10, 1, 9, 14],
  [15, 11, 4, 7, 2, 9, 5, 14, 8, 6, 1, 12, 13, 3, 10],
  [15, 11, 12, 1, 6, 7, 10, 8, 2, 3, 14, 5, 9, 4, 13],
  [15, 11, 12, 1, 6, 8, 14, 5, 9, 2, 7, 3, 10, 13, 4],
  [15, 11, 12, 1, 6, 8, 14, 5, 9, 2, 7, 4, 3, 10, 13],
  [15, 11, 12, 1, 6, 8, 14, 5, 9, 4, 13, 10, 3, 7, 2],
  [15, 11, 14, 3, 2, 8, 10, 7, 6, 1, 12, 13, 4, 9, 5],
  [15, 13, 6, 7, 2, 5, 12, 4, 8, 3, 11, 10, 1, 9, 14]]

private def test (l : List ℕ) : Bool :=
  l.length == 15 && l.toFinset == (Finset.range 15).image (· + 1) &&
    (List.finRange 13).all fun i =>
      let a : ℤ := l.getD i 0
      let b : ℤ := l.getD (i.val+1) 0
      let c : ℤ := l.getD (i.val+2) 0
      let x := b^2-4*a*c
      let y := b^2+4*a*c
      let u : ℤ := x.toNat.sqrt
      let v : ℤ := y.toNat.sqrt
      u*u == x || v*v == y

private theorem sound (l : List ℕ) (h : test l = true) : Good l := by
  simp only [test, Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at h
  refine ⟨h.1.1,h.1.2,?_⟩
  intro i
  have hi := h.2 i (List.mem_finRange i)
  dsimp at hi ⊢
  simp only [Bool.or_eq_true,beq_iff_eq] at hi
  rcases hi with hm|hp
  · exact Or.inl ⟨_,hm.symm⟩
  · exact Or.inr ⟨_,hp.symm⟩

set_option maxRecDepth 32000 in
private theorem tested : sample.all test = true := by decide +kernel

set_option maxRecDepth 32000 in
private theorem count_rows : sample.toFinset.card = 140 := by decide +kernel

/-- The 15-term discriminant test admits at least 140 distinct orderings. -/
theorem fifteen : ∃ S : Finset (List ℕ), S.card = 140 ∧ ∀ l ∈ S, Good l := by
  refine ⟨sample.toFinset,count_rows,?_⟩
  intro l hl
  exact sound l ((List.all_eq_true.mp tested) l (List.mem_toFinset.mp hl))

end QuadraticPermutations

namespace QuadraticPermutations.Bounds
open QuadraticPermutations.Reduction

private def triple (a b c : ℕ) : Bool :=
  let x : ℤ := (b:ℤ)^2 - 4*(a:ℤ)*(c:ℤ)
  let y : ℤ := (b:ℤ)^2 + 4*(a:ℤ)*(c:ℤ)
  let u : ℤ := x.toNat.sqrt
  let v : ℤ := y.toNat.sqrt
  u*u == x || v*v == y

private theorem triple_sound {a b c : ℕ} (h : triple a b c = true) :
    IsSquare ((b:ℤ)^2 - 4*(a:ℤ)*(c:ℤ)) ∨ IsSquare ((b:ℤ)^2 + 4*(a:ℤ)*(c:ℤ)) := by
  simp only [triple, Bool.or_eq_true, beq_iff_eq] at h
  rcases h with h|h
  · exact Or.inl ⟨_,h.symm⟩
  · exact Or.inr ⟨_,h.symm⟩

private def checked (n : ℕ) (r inv : ℕ → ℕ) : Bool :=
  ((List.range n).all fun i => decide (1 ≤ r i ∧ r i ≤ n ∧ inv (r i - 1) = i ∧
    inv i < n ∧ r (inv i) = i+1)) &&
  ((List.range (n-2)).all fun i => triple (r i) (r (i+1)) (r (i+2)))

private theorem toHalfPath (n : ℕ) (r inv : ℕ → ℕ) (h : checked n r inv = true) :
    HalfPath n := by
  simp only [checked, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq] at h
  let b (i : ℕ) : ℤ := r i
  refine ⟨b, ⟨?_,?_,?_⟩,?_⟩
  · intro i hi
    obtain ⟨hl,hu,_⟩ := h.1 i hi
    change 1 ≤ (r i:ℤ) ∧ (r i:ℤ) ≤ (n:ℤ)
    omega
  · intro i hi j hj eq
    have e : r i = r j := by exact_mod_cast (show (r i:ℤ) = (r j:ℤ) from eq)
    have p := (h.1 i hi).2.2.1
    have q := (h.1 j hj).2.2.1
    rwa [e,q] at p
  · intro z hz
    obtain ⟨low,high⟩ := hz
    let j := z.toNat-1
    have hj : j < n := by dsimp [j]; omega
    obtain ⟨_,_,_,hi,eq⟩ := h.1 j hj
    refine ⟨inv j,hi,?_⟩
    change (r (inv j) : ℤ) = z
    dsimp [j] at eq
    omega
  · intro i hi
    exact triple_sound (h.2 i (by omega))

private def readEntry (a : Array ℕ) (i : ℕ) : ℕ := a[i]?.getD 0

private def checkOrder (n : ℕ) (a : Array ℕ) : Bool :=
  let inverse := (List.range n).foldl
    (fun z i => z.setIfInBounds (readEntry a i - 1) i) (Array.replicate n 0)
  checked n (readEntry a) (readEntry inverse)

private theorem solve_of_check (n : ℕ) (a : Array ℕ) (h : checkOrder n a = true) :
    Arrangement n := by
  apply from_half n _ QuadraticPermutations.SignLift.main
  exact toHalfPath n _ _ h

private def block0 : Array (Array ℕ) := #[
  #[],
  #[1],
  #[1, 2],
  #[2, 1, 3],
  #[2, 1, 3, 4],
  #[4, 1, 3, 2, 5],
  #[2, 3, 1, 4, 5, 6],
  #[4, 1, 3, 2, 5, 7, 6],
  #[5, 6, 8, 2, 1, 3, 4, 7],
  #[3, 7, 2, 9, 4, 5, 1, 6, 8],
  #[8, 6, 1, 5, 4, 9, 2, 7, 3, 10]]

set_option maxRecDepth 24000 in
set_option maxHeartbeats 4000000 in
private theorem checked_block0 :
    (List.range 11).all (fun j => checkOrder (0+j) (block0[j]?.getD #[])) = true := by
  decide +kernel

/-- Every signed square-discriminant permutation instance through 10 has a solution. -/
theorem through_10 (n : ℕ) (hn : n ≤ 10) : Arrangement n := by
  have hj : n-0 < 11 := by omega
  have h := (List.all_eq_true.mp checked_block0) (n-0) (List.mem_range.mpr hj)
  rw [show 0+(n-0) = n by omega] at h
  exact solve_of_check n _ h


end QuadraticPermutations.Bounds
