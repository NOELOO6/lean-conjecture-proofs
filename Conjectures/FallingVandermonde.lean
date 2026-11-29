module

public import Conjectures.StirlingChangeOfBasis
public import Mathlib.LinearAlgebra.Vandermonde
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.Data.Fin.Rev

/-! A Vandermonde determinant with falling instead of ordinary powers,
written in descending column order. The change of basis is triangular
with unit diagonal. -/

@[expose] public section
namespace Conjectures.StirlingMinors
open Matrix Finset
noncomputable section

def delta {m : ℕ} (v : Fin m → ℚ) : ℚ := ∏ i : Fin m,∏ j∈Ioi i,(v j-v i)

def fallingMatrix {m : ℕ} (t : Fin m → ℕ) : Matrix (Fin m) (Fin m) ℚ :=
  of fun i j => ((t i).descFactorial j.rev.val:ℚ)

theorem falling_determinant {m : ℕ} (t : Fin m → ℕ) :
    (fallingMatrix t).det=∏ i : Fin m,∏ j∈Ioi i,((t i:ℚ)-(t j:ℚ)) := by
  let P := projVandermonde (fun _ : Fin m => (1:ℚ)) (fun i => (t i:ℚ))
  let V : Matrix (Fin m) (Fin m) ℚ := of fun i j => signedFirst j.rev.val i.rev.val
  have eq : P*V=fallingMatrix t := by
    ext i j
    rw [mul_apply]
    simp only [P,V,projVandermonde,rectVandermonde,of_apply,one_pow,one_mul,fallingMatrix]
    have rr := Equiv.sum_comp (Fin.revPerm (n:=m)) (fun x : Fin m => signedFirst j.rev.val x.val*(t i:ℚ)^x.val)
    simp only [Fin.revPerm_apply] at rr
    simp_rw [mul_comm ((t i:ℚ)^_)]
    rw [rr,Fin.sum_univ_eq_sum_range (fun v => signedFirst j.rev.val v*(t i:ℚ)^v) m,evaluate_first_range j.rev.isLt]
  have hv : V.det=1 := by
    rw [det_of_isLowerTriangular]
    · simp [V,first_diag]
    · intro i j hij
      exact first_zero (show j.rev.val < i.rev.val from Fin.rev_lt_rev.mpr hij)
  rw [←eq,det_mul,hv,mul_one,det_projVandermonde]
  simp

theorem complement_falling_det {m L : ℕ} (s : Fin m → ℕ) (hs : ∀ i,s i≤L) :
    (fallingMatrix (fun i => L-s i)).det=delta (fun i => (s i:ℚ)) := by
  rw [falling_determinant,delta]
  apply prod_congr rfl;intro i _
  apply prod_congr rfl;intro j _
  rw [Nat.cast_sub (hs i),Nat.cast_sub (hs j)];ring

end
end Conjectures.StirlingMinors
