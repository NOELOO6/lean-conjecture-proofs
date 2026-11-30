import Conjectures.SymplecticWalkPaths
import Mathlib.Data.Finset.Sort
import Mathlib.Order.Fin.Basic

/-! Encoding a semistandard transpose tableau by the entries in its columns. -/
namespace Conjectures.SymplecticWalk
open Finset
noncomputable section

def start (n : ℕ) (i : Fin n) := i.val+1

lemma start_strict (n : ℕ) : StrictMono (start n) := by
  intro i j hij
  exact Nat.add_lt_add_right hij 1

/-- Number of entries strictly below t in column i, with the columns indexed from right to left. -/
def countAt {n k : ℕ} (p : Path n k) (t : ℕ) (i : Fin n) : ℕ :=
  ∑ q : Fin k, if q.val < t then (p q i).toNat else 0

lemma countAt_zero {n k : ℕ} (p : Path n k) (i : Fin n) : countAt p 0 i = 0 := by simp [countAt]

lemma countAt_tail {n k : ℕ} (p : Path n (k+1)) (t : ℕ) (i : Fin n) :
    countAt p (t+1) i = (p 0 i).toNat + countAt (Fin.tail p) t i := by
  rw [countAt,Fin.sum_univ_succ]
  simp [countAt,Fin.tail]

lemma endpoint_eq {n k : ℕ} (u : Fin n → ℕ) (p : Path n k) (i : Fin n) :
    endpoint k u p i = u i + countAt p k i := by
  induction k generalizing u with
  | zero => simp [endpoint,countAt_zero]
  | succ k ih =>
    rw [endpoint,ih,countAt_tail]
    simp [advance,Nat.add_assoc]

lemma strict_prefix {n k : ℕ} (u : Fin n → ℕ) (p : Path n k) :
    legal k u p ↔ ∀ t ≤ k, StrictMono (fun i => u i + countAt p t i) := by
  induction k generalizing u with
  | zero => simp [legal,countAt]
  | succ k ih =>
    rw [legal,ih]
    constructor
    · rintro ⟨h0,h⟩ (t|t) ht
      · simpa only [countAt_zero,Nat.add_zero] using h0
      · simpa only [advance,countAt_tail,Nat.add_assoc] using h t (by omega)
    · intro h
      refine ⟨?_,?_⟩
      · simpa only [countAt_zero,Nat.add_zero] using h 0 (by omega)
      · intro t ht
        simpa only [countAt_tail,advance,Nat.add_assoc] using h (t+1) (by omega)

lemma start_iff {n : ℕ} (v : Fin n → ℕ) :
    StrictMono (fun i => start n i + v i) ↔ Monotone v := by
  cases n with
  | zero => simp [StrictMono,Monotone]
  | succ n =>
    rw [Fin.strictMono_iff_lt_succ, Fin.monotone_iff_le_succ]
    simp only [start,Fin.val_castSucc,Fin.val_succ]
    constructor <;> intro h i <;> specialize h i <;> omega

/-- A column is encoded by its strictly increasing set of entries.
The prefix counts say that boxes with entries below t form a Young diagram. -/
def tableau {n k : ℕ} (p : Path n k) : Prop := ∀ t ≤ k, Monotone (countAt p t)

lemma tableau_legal {n k : ℕ} (p : Path n k) : tableau p ↔ legal k (start n) p := by
  simp only [tableau,strict_prefix,start_iff]

def columns {n k : ℕ} (p : Path n k) (i : Fin n) : Finset (Fin k) :=
  univ.filter (fun q => p q i = true)

lemma column_count {n k : ℕ} (p : Path n k) (t : ℕ) (i : Fin n) :
    countAt p t i = ((columns p i).filter fun a => a.val<t).card := by
  classical
  rw [Finset.card_filter]
  unfold countAt columns
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro q _
  cases p q i <;> simp

end
end Conjectures.SymplecticWalk
