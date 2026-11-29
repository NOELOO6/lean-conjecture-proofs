module

public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Tactic

/-! # Complementary corner minors of triangular inverse matrices

Augment the chosen columns by identity columns. Expanding along those
columns gives both corner minors, with the sign of the block interchange.
-/

@[expose] public section
namespace Conjectures.StirlingMinors
open Finset Matrix
noncomputable section
variable {R : Type*} [CommRing R]

def square (k : ℕ) (u : ℕ → ℕ → R) : Matrix (Fin k) (Fin k) R := of fun i j => u i j

private def leftBorder (L m : ℕ) (u : ℕ → ℕ → R) : Matrix (Fin L) (Fin L) R :=
  of fun i j => if j.val<m then (if i.val=j.val then 1 else 0) else u i.val (j.val-m)

private def rightBorder (L m : ℕ) (u : ℕ → ℕ → R) : Matrix (Fin L) (Fin L) R :=
  of fun i j => if j.val<m then u i.val j.val else if i.val+m=j.val then 1 else 0

private theorem left_border_det (k m : ℕ) (u : ℕ → ℕ → R) :
    (leftBorder (k+m) m u).det=(square k (fun i j => u (m+i) j)).det := by
  induction m generalizing u with
  | zero => congr 1;ext i j;simp [leftBorder,square]
  | succ m ih =>
    change (leftBorder ((k+m)+1) (m+1) u).det=_
    rw [det_succ_column_zero, sum_eq_single (0:Fin ((k+m)+1))]
    · simp only [Fin.val_zero,pow_zero,one_mul]
      have e : (leftBorder ((k+m)+1) (m+1) u).submatrix (0:Fin ((k+m)+1)).succAbove Fin.succ =
          leftBorder (k+m) m (fun i j => u (i+1) j) := by
        ext i j
        simp only [leftBorder,submatrix_apply,of_apply,Fin.zero_succAbove,Fin.val_succ,Nat.add_lt_add_iff_right,
          Nat.add_right_cancel_iff,Nat.add_sub_add_right]
      rw [e,ih]
      simp only [leftBorder,of_apply,Fin.val_zero,Nat.zero_lt_succ,if_true,one_mul]
      congr 1;ext i j;simp [square,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    · intro i _ h
      have nz : i.val ≠ 0 := fun h' => h (Fin.ext h')
      simp [leftBorder,nz]
    · simp

private theorem right_border_det (m k : ℕ) (u : ℕ → ℕ → R) :
    (rightBorder (m+k) m u).det=(-1:R)^(m*k)*(square m (fun i j => u (k+i) j)).det := by
  induction k generalizing u with
  | zero =>
    simp only [Nat.mul_zero,pow_zero,one_mul,Nat.zero_add]
    congr 1;ext i j;simp [rightBorder,square,j.isLt]
  | succ k ih =>
    change (rightBorder ((m+k)+1) m u).det=_
    let col : Fin (m+k+1) := ⟨m,by omega⟩
    rw [det_succ_column _ col,sum_eq_single (0:Fin (m+k+1))]
    · have e : (rightBorder ((m+k)+1) m u).submatrix (0:Fin ((m+k)+1)).succAbove col.succAbove =
          rightBorder (m+k) m (fun i j => u (i+1) j) := by
        ext i j
        by_cases hj : j.val<m
        · have hh : j.castSucc<col := hj
          simp [rightBorder,Fin.succAbove_of_castSucc_lt _ _ hh,hj]
        · have hh : col≤j.castSucc := by exact le_of_not_gt hj
          have nh : ¬j.val+1<m := by omega
          simp [rightBorder,Fin.succAbove_of_le_castSucc _ _ hh,hj,nh,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
          split_ifs <;> first | rfl | omega
      rw [e,ih]
      have ee : square m (fun i j => u (k+i+1) j)=square m (fun i j => u (k+1+i) j) := by
        congr 1;funext i j;congr 1;omega
      rw [ee]
      simp only [rightBorder,of_apply,col,Fin.val_zero,Nat.zero_add,lt_irrefl,if_false,if_true,mul_one,Nat.mul_succ,pow_add]
      ring
    · intro i _ h
      have nz : i.val ≠ 0 := fun h' => h (Fin.ext h')
      have ne : i.val+m ≠ m := by omega
      simp [rightBorder,col,ne,h,nz]
    · simp

theorem complementary_corners (m k : ℕ) (T U : ℕ → ℕ → R)
    (hT : (square (m+k) T).det=1) (inv : square (m+k) T * square (m+k) U=1) :
    (square k (fun i j => T (m+i) j)).det=
      (-1:R)^(m*k)*(square m (fun i j => U (k+i) j)).det := by
  let L:=m+k
  have h : square L T * rightBorder L m U=leftBorder L m T := by
    ext i j
    by_cases hj : j.val<m
    · have e := congrFun (congrFun inv i) j
      simpa only [Matrix.mul_apply,square,rightBorder,leftBorder,of_apply,hj,if_true,
        Matrix.one_apply,Fin.ext_iff] using e
    · let c : Fin L := ⟨j.val-m,by have:=j.isLt;omega⟩
      have hiff (x : Fin L) : x.val+m=j.val ↔ x=c := by
        rw [Fin.ext_iff];dsimp [c];omega
      simp [mul_apply,rightBorder,leftBorder,square,hj,hiff,c]
  have l : (leftBorder L m T).det=(square k (fun i j => T (m+i) j)).det := by
    have aux (a : ℕ) (ha : a=k+m) : (leftBorder a m T).det=(square k (fun i j => T (m+i) j)).det := by
      subst a;exact left_border_det k m T
    exact aux L (Nat.add_comm m k)
  rw [←l,←h,det_mul,hT,one_mul]
  exact right_border_det m k U

end
end Conjectures.StirlingMinors
