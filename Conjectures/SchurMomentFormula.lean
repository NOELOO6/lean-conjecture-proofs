import Conjectures.SchurMomentDerivative

/-! Ordinary Schur polynomials on arbitrary alphabets from the full tableau branching rule. -/
namespace Conjectures.SchurMoment
open Finset
noncomputable section

def tableauSchur {K : Type*} [CommSemiring K] :
    (n : ℕ) → (Fin n → K) → (Fin n → ℕ) → K
  | 0,_,_ => 1
  | n+1,x,p => ∑ c : Extensions p,
      tableauSchur n (fun i => x i.castSucc) (child p c) *
        x (Fin.last n) ^ ((∑ i, p i) - ∑ i, child p c i)

def letters {K : Type*} [One K] (x y : K) : (r : ℕ) → Fin (r+2) → K
  | 0 => ![x,y]
  | r+1 => Fin.snoc (letters x y r) 1

lemma one_letter {K : Type*} [CommSemiring K] (x : Fin 1 → K) (p : Fin 1 → ℕ) :
    tableauSchur 1 x p = x 0 ^ p 0 := by
  simp [tableauSchur,Fin.sum_univ_one,Fin.last_zero]

lemma two_letter {K : Type*} [CommSemiring K] (x y : K) (p : Fin 2 → ℕ) (hp : Antitone p) :
    tableauSchur 2 ![x,y] p = character x y 0 p := by
  classical
  rw [tableauSchur,character]
  let e : Extensions p ≃ Fin (p 0-p 1+1) := Equiv.piUnique _
  rw [← Fin.sum_univ_eq_sum_range (fun j => x^(p 1+j) * y^(p 0-j))]
  apply Fintype.sum_equiv e
  intro c
  rw [one_letter,Fin.sum_univ_two,Fin.sum_univ_one]
  have hc := (c 0).isLt
  have h : p 1 ≤ p 0 := hp (by decide)
  change x ^ (p 1 + (c 0).val) * y ^ (p 0 + p 1 - (p 1 + (c 0).val)) =
    x ^ (p 1 + (c 0).val) * y ^ (p 0 - (c 0).val)
  congr 2 <;> omega

lemma specialize {K : Type*} [CommSemiring K] (x y : K) (r : ℕ) (p : Fin (r+2) → ℕ)
    (hp : Antitone p) : tableauSchur (r+2) (letters x y r) p = character x y r p := by
  induction r with
  | zero => exact two_letter x y p hp
  | succ r ih =>
    rw [tableauSchur,character]
    apply Finset.sum_congr rfl
    intro c _
    simpa only [letters,Fin.snoc_castSucc,Fin.snoc_last,one_pow,mul_one] using
      ih (child p c) (antitone_child hp c)

theorem schur_derivative (r : ℕ) (p : Fin (r+2) → ℕ) (hp : Antitone p) :
    euler (euler (fun x : ℝ => tableauSchur (r+2) (letters x x⁻¹ r) p)) 1 / 2 =
      (evaluation r p : ℝ) := by
  simp only [specialize _ _ _ _ hp]
  exact evaluate_derivative r p hp

end
end Conjectures.SchurMoment
