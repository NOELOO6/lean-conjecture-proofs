import Conjectures.SelfSchurBeta
import Mathlib.LinearAlgebra.Matrix.Block

/-! The reciprocal-factorial minor counts standard tableaux by removal of an outside corner. -/
namespace Conjectures.SelfSchur
open Finset Matrix
noncomputable section

def factEntry (r j : ℕ) : ℚ := if j≤r then ((r-j).factorial : ℚ)⁻¹ else 0

def factMatrix {n : ℕ} (e : Fin n → ℕ) : Matrix (Fin n) (Fin n) ℚ :=
  Matrix.of fun j i => factEntry (e i) j.val

def aitken {n : ℕ} (e : Fin n → ℕ) := (factMatrix e).det
def lower {n : ℕ} (e : Fin n → ℕ) (i : Fin n) := Function.update e i (e i-1)
def available {n : ℕ} (e : Fin n → ℕ) (i : Fin n) : Prop := 0<e i ∧ StrictMono (lower e i)

noncomputable instance {n : ℕ} (e : Fin n → ℕ) (i : Fin n) : Decidable (available e i) := Classical.propDecidable _

def standard {n : ℕ} : ℕ → (Fin n → ℕ) → ℕ
  | 0,e => if e=Fin.val then 1 else 0
  | d+1,e => by classical exact ∑ i, if available e i then standard d (lower e i) else 0

lemma fact_step (r j : ℕ) :
    (if 0<r then factEntry (r-1) j else 0) = ((r:ℚ)-j)*factEntry r j := by
  cases r with
  | zero =>
    cases j <;> simp [factEntry]
  | succ r =>
    by_cases hj : j≤r
    · have h := Nat.le_succ_of_le hj
      simp [factEntry,hj,h,show r+1-j = (r-j)+1 by omega,Nat.factorial_succ]
      have hne : ((r:ℚ)-j+1) ≠ 0 := by
        have hq : (j:ℚ) ≤ r := by exact_mod_cast hj
        linarith
      field_simp [hne]
      ring
    · by_cases he : j=r+1
      · subst j; simp [factEntry]
      · have h : ¬j≤r+1 := by omega
        simp [factEntry,hj,h]

def markedMatrix {n : ℕ} (e : Fin n → ℕ) (i : Fin n) : Matrix (Fin n) (Fin n) ℚ :=
  Matrix.of fun j t => (if t=i then (e t : ℚ)-j.val else 1) * factEntry (e t) j.val

lemma marked_sum {n : ℕ} (e : Fin n → ℕ) :
    ∑ i : Fin n, (markedMatrix e i).det =
      ((∑ i, (e i : ℚ)) - ∑ i : Fin n, (i.val : ℚ)) * aitken e := by
  classical
  simp only [aitken,Matrix.det_apply',markedMatrix,Matrix.of_apply,Finset.prod_mul_distrib,
    Finset.prod_ite_eq',Finset.mem_univ,if_true,factMatrix]
  rw [Finset.sum_comm,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro σ _
  simp_rw [show ∀ i : Fin n, ((Equiv.Perm.sign σ : ℤ):ℚ) *
      (((e i : ℚ)-(σ i).val) * ∏ t, factEntry (e t) (σ t).val) =
      ((e i:ℚ)-(σ i).val) * (((Equiv.Perm.sign σ : ℤ):ℚ) * ∏ t, factEntry (e t) (σ t).val) by intro i; ring]
  rw [← Finset.sum_mul,Finset.sum_sub_distrib,Equiv.sum_comp σ (fun i => (i.val : ℚ))]

lemma lower_mono {n : ℕ} (e : Fin n → ℕ) (he : StrictMono e) (i : Fin n) : Monotone (lower e i) := by
  intro j l hjl
  rcases eq_or_lt_of_le hjl with hjl|hjl
  · subst l; rfl
  · have h := he hjl
    by_cases hj : j=i
    · subst j
      have hl : l≠i := ne_of_gt hjl
      simp [lower,hl]
      omega
    · by_cases hl : l=i
      · subst l
        simp [lower,hj]
        omega
      · simpa [lower,hj,hl] using h.le

lemma marked_value {n : ℕ} (e : Fin n → ℕ) (he : StrictMono e) (i : Fin n) :
    (markedMatrix e i).det = if available e i then aitken (lower e i) else 0 := by
  classical
  by_cases hi : 0<e i
  · have hm : markedMatrix e i = factMatrix (lower e i) := by
      ext j t
      by_cases ht : t=i
      · subst t
        simpa [markedMatrix,factMatrix,lower,hi] using (fact_step (e i) j.val).symm
      · simp [markedMatrix,factMatrix,lower,Function.update_apply,ht]
    rw [hm]
    by_cases h : StrictMono (lower e i)
    · simp [available,h,hi,aitken]
    · rw [if_neg (by simp [available,h])]
      have hinj : ¬Function.Injective (lower e i) := fun h' => h ((lower_mono e he i).strictMono_of_injective h')
      obtain ⟨a,b,hab,hne⟩ := Function.not_injective_iff.mp hinj
      apply Matrix.det_zero_of_column_eq hne
      intro j
      simp [factMatrix,hab]
  · rw [if_neg (by simp [available,hi])]
    apply Matrix.det_eq_zero_of_column_eq_zero i
    intro j
    simpa [markedMatrix,hi] using (fact_step (e i) j.val).symm

end
end Conjectures.SelfSchur
