import Conjectures.SymplecticWalkDet
import Mathlib.Data.Fin.Tuple.Basic

/-! Noncolliding vertical-strip paths and the discrete averaging identity. -/
namespace Conjectures.SymplecticWalk
open Finset
noncomputable section

abbrev Step (n : ℕ) := Fin n → Bool
abbrev Path (n k : ℕ) := Fin k → Step n

def advance {n : ℕ} (u : Fin n → ℕ) (b : Step n) : Fin n → ℕ := fun i => u i + (b i).toNat

def endpoint {n : ℕ} : (k : ℕ) → (Fin n → ℕ) → Path n k → (Fin n → ℕ)
  | 0,u,_ => u
  | k+1,u,p => endpoint k (advance u (p 0)) (Fin.tail p)

def legal {n : ℕ} : (k : ℕ) → (Fin n → ℕ) → Path n k → Prop
  | 0,u,_ => StrictMono u
  | k+1,u,p => StrictMono u ∧ legal k (advance u (p 0)) (Fin.tail p)

def walkSum {n : ℕ} (k : ℕ) (u : Fin n → ℕ) : ℚ := by
  classical
  exact ∑ p : Path n k, if legal k u p then oddDet (fun i => (endpoint k u p i : ℚ)) else 0

lemma start_legal {n k : ℕ} {u : Fin n → ℕ} {p : Path n k} (h : legal k u p) : StrictMono u := by
  cases k with
  | zero => exact h
  | succ k => exact h.1

lemma end_legal {n k : ℕ} {u : Fin n → ℕ} {p : Path n k} (h : legal k u p) :
    StrictMono (endpoint k u p) := by
  induction k generalizing u with
  | zero => exact h
  | succ k ih => exact ih h.2

lemma sum_succ {n : ℕ} (k : ℕ) (u : Fin n → ℕ) (hu : StrictMono u) :
    walkSum (k+1) u = ∑ b : Step n, walkSum k (advance u b) := by
  classical
  unfold walkSum
  rw [← (Fin.consEquiv (fun _ : Fin (k+1) => Step n)).sum_comp, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro b _
  apply Finset.sum_congr rfl
  intro p _
  simp [legal,endpoint,hu,Fin.consEquiv]

lemma advance_mono {n : ℕ} (u : Fin n → ℕ) (hu : StrictMono u) (b : Step n) :
    Monotone (advance u b) := by
  intro i j hij
  rcases eq_or_lt_of_le hij with e|h
  · subst j; rfl
  · have hlt := hu h
    unfold advance
    cases b i <;> cases b j <;> simp_all <;> omega

def shift {n : ℕ} (u : Fin n → ℕ) (s : ℚ) : Fin n → ℚ := fun i => u i + s

lemma killed {n : ℕ} (u : Fin n → ℕ) (hu : Monotone u) (h : ¬ StrictMono u) (s : ℚ) :
    oddDet (shift u s) = 0 := by
  apply repeated_odd
  intro hinj
  apply h
  apply hu.strictMono_of_injective
  intro i j e
  apply hinj
  simp [shift,e]

lemma walk_formula {n : ℕ} (k : ℕ) (u : Fin n → ℕ) (hu : StrictMono u) :
    walkSum k u = (2:ℚ)^(n*k) * oddDet (shift u (k/2)) := by
  classical
  induction k generalizing u with
  | zero =>
    simp [walkSum,endpoint,legal,hu]
    congr 1
    funext i
    simp [shift]
  | succ k ih =>
    rw [sum_succ k u hu]
    have all (b : Step n) : walkSum k (advance u b) =
        (2:ℚ)^(n*k) * oddDet (shift (advance u b) (k/2)) := by
      by_cases hb : StrictMono (advance u b)
      · exact ih _ hb
      · have hl (p : Path n k) : ¬ legal k (advance u b) p := fun h => hb (start_legal h)
        simp [walkSum,hl,killed _ (advance_mono u hu b) hb]
    simp_rw [all]
    rw [← Finset.mul_sum]
    let v := shift u (((k:ℚ)+1)/2)
    have eq (b : Step n) : shift (advance u b) (k/2) = fun i => v i + half (b i) := by
      funext i
      simp only [v,shift,advance,Nat.cast_add]
      cases b i <;> simp [half] <;> ring
    simp_rw [eq]
    rw [average, Nat.mul_succ, pow_add]
    simp [v,mul_assoc]

end
end Conjectures.SymplecticWalk
