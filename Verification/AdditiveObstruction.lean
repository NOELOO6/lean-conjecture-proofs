import Mathlib

namespace QuadraticPermutations

/-- One of the three positive magnitudes is the sum of the other two. -/
def AdditiveTriple (a b c : ℕ) : Prop := a = b+c ∨ b = a+c ∨ c = a+b

private instance (a b c : ℕ) : Decidable (AdditiveTriple a b c) :=
  inferInstanceAs (Decidable (a = b+c ∨ b = a+c ∨ c = a+b))

private theorem noInteriorPeak (a b c d m : ℕ)
    (ha : 0 < a ∧ a ≤ m) (hb : 0 < b ∧ b ≤ m) (hc : 0 < c ∧ c ≤ m) (hd : 0 < d ∧ d ≤ m)
    (ends : a ≠ d) (one : AdditiveTriple a b c) (two : AdditiveTriple b c d) :
    b ≠ m ∧ c ≠ m := by
  rcases one with h|h|h <;> rcases two with g|g|g <;> constructor <;> omega

private def HasAdditiveOrder (n : ℕ) : Prop := ∃ f : ℕ → ℕ,
    (∀ i < n, 1 ≤ f i ∧ f i ≤ n) ∧ Set.InjOn f (Set.Iio n) ∧
      ∀ i, i+2 < n → AdditiveTriple (f i) (f (i+1)) (f (i+2))

private theorem removeLargest (n : ℕ) (hn : 3 ≤ n) (path : HasAdditiveOrder (n+1)) :
    HasAdditiveOrder n := by
  obtain ⟨f,bd,inj,step⟩ := path
  have middle (j : ℕ) (hj : j+3 < n+1) : f (j+1) ≠ n+1 ∧ f (j+2) ≠ n+1 := by
    apply noInteriorPeak (f j) (f (j+1)) (f (j+2)) (f (j+3)) (n+1)
      (bd _ (by omega)) (bd _ (by omega)) (bd _ (by omega)) (bd _ (by omega))
    · intro e
      have := inj (show j ∈ Set.Iio (n+1) from by change j < n+1; omega)
        (show j+3 ∈ Set.Iio (n+1) from hj) e
      omega
    · exact step j (by omega)
    · exact step (j+1) (by omega)
  have inside (i : ℕ) (hi : 0 < i) (ht : i < n) : f i ≠ n+1 := by
    by_cases room : i+2 ≤ n
    · have h := (middle (i-1) (by omega)).1
      simpa only [show i-1+1=i by omega] using h
    · have h := (middle (i-2) (by omega)).2
      simpa only [show i-2+2=i by omega] using h
  by_cases atZero : f 0 = n+1
  · refine ⟨fun i => f (i+1),?_,?_,?_⟩
    · intro i hi
      change 1 ≤ f (i+1) ∧ f (i+1) ≤ n
      have b := bd (i+1) (by omega)
      have ne : f (i+1) ≠ n+1 := by
        intro e
        have k := inj (show i+1 ∈ Set.Iio (n+1) from by change i+1 < n+1; omega)
          (show 0 ∈ Set.Iio (n+1) from Nat.zero_lt_succ n) (e.trans atZero.symm)
        omega
      exact ⟨b.1,by omega⟩
    · intro i hi j hj e
      change i < n at hi
      change j < n at hj
      exact Nat.succ.inj (inj (show i+1 ∈ Set.Iio (n+1) from Nat.succ_lt_succ hi)
        (show j+1 ∈ Set.Iio (n+1) from Nat.succ_lt_succ hj) e)
    · intro i hi
      exact step (i+1) (by omega)
  · refine ⟨f,?_,?_,?_⟩
    · intro i hi
      have b := bd i (by omega)
      have ne : f i ≠ n+1 := by
        by_cases h : i=0
        · simpa [h] using atZero
        · exact inside i (by omega) hi
      exact ⟨b.1,by omega⟩
    · exact inj.mono (Set.Iio_subset_Iio (Nat.le_succ n))
    · intro i hi; exact step i (by omega)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
private theorem sixTable : ∀ a b c d e f : Fin 6,
    ¬ ([a,b,c,d,e,f].Nodup ∧
      AdditiveTriple (a.val+1) (b.val+1) (c.val+1) ∧
      AdditiveTriple (b.val+1) (c.val+1) (d.val+1) ∧
      AdditiveTriple (c.val+1) (d.val+1) (e.val+1) ∧
      AdditiveTriple (d.val+1) (e.val+1) (f.val+1)) := by decide +kernel

private theorem noSix : ¬ HasAdditiveOrder 6 := by
  rintro ⟨f,bd,inj,step⟩
  let g (i : Fin 6) : Fin 6 := ⟨f i - 1, by have h := bd i i.isLt; omega⟩
  have recover (i : Fin 6) : (g i).val + 1 = f i := by
    change f i-1+1 = f i
    have h := bd i i.isLt
    omega
  have single : Function.Injective g := by
    intro i j eq
    apply Fin.ext
    exact inj i.isLt j.isLt ((recover i).symm.trans ((congrArg (fun x : Fin 6 => x.val+1) eq).trans (recover j)))
  have v0 : (0 : Fin 6).val = 0 := by decide
  have v1 : (1 : Fin 6).val = 1 := by decide
  have v2 : (2 : Fin 6).val = 2 := by decide
  have v3 : (3 : Fin 6).val = 3 := by decide
  have v4 : (4 : Fin 6).val = 4 := by decide
  have v5 : (5 : Fin 6).val = 5 := by decide
  apply sixTable (g 0) (g 1) (g 2) (g 3) (g 4) (g 5)
  refine ⟨?_,?_,?_,?_,?_⟩
  · exact (show ([0,1,2,3,4,5] : List (Fin 6)).Nodup by decide).map single
  · simpa only [recover,v0,v1,v2,v3,v4,v5] using step 0 (by decide)
  · simpa only [recover,v0,v1,v2,v3,v4,v5] using step 1 (by decide)
  · simpa only [recover,v0,v1,v2,v3,v4,v5] using step 2 (by decide)
  · simpa only [recover,v0,v1,v2,v3,v4,v5] using step 3 (by decide)

/-- At every length at least six, an ordering of the positive magnitudes must contain
a consecutive triple in which no entry equals the sum of the other two. -/
theorem nonadditive_triple (n : ℕ) (hn : 6 ≤ n) (f : ℕ → ℕ)
    (bounds : ∀ i < n, 1 ≤ f i ∧ f i ≤ n) (distinct : Set.InjOn f (Set.Iio n)) :
    ∃ i, i+2 < n ∧ ¬ AdditiveTriple (f i) (f (i+1)) (f (i+2)) := by
  have obstruction (k : ℕ) : ¬ HasAdditiveOrder (6+k) := by
    induction k with
    | zero => exact noSix
    | succ k ih => exact fun h => ih (removeLargest (6+k) (by omega) h)
  by_contra h
  push Not at h
  have path : HasAdditiveOrder n := ⟨f,bounds,distinct,h⟩
  exact obstruction (n-6) (by simpa only [show 6+(n-6)=n by omega] using path)

end QuadraticPermutations
