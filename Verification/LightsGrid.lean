import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Two
import Mathlib.Data.Nat.Dist
import Mathlib.Tactic

namespace LightsGrid
open Finset
abbrev F := ZMod 2
abbrev Row (n : ℕ) := Fin n → F
abbrev Cell (n : ℕ) := Fin n × Fin n
abbrev Board (n : ℕ) := Cell n → F

/-- One-based indexing with zero boundary values. -/
def sample {n : ℕ} (a : Row n) (k : ℕ) : F := ∑ i, if i.val+1=k then a i else 0

@[simp] theorem sample_in {n : ℕ} (a : Row n) (j : Fin n) : sample a (j.val+1)=a j := by
  classical
  simp [sample,Fin.val_inj]

@[simp] theorem sample_zero {n : ℕ} (a : Row n) : sample a 0=0 := by simp [sample]
@[simp] theorem sample_end {n : ℕ} (a : Row n) : sample a (n+1)=0 := by
  apply sum_eq_zero
  intro i _
  rw [if_neg (by have := i.isLt; omega)]

theorem sample_add {n : ℕ} (a b : Row n) (k : ℕ) :
    sample (a+b) k = sample a k + sample b k := by
  simp only [sample,←sum_add_distrib,Pi.add_apply]
  apply sum_congr rfl
  intro i _
  split <;> simp

theorem sample_smul {n : ℕ} (c : F) (a : Row n) (k : ℕ) :
    sample (c • a) k=c*sample a k := by
  simp only [sample,mul_sum,Pi.smul_apply,smul_eq_mul]
  apply sum_congr rfl
  intro i _
  split <;> simp

/-- Horizontal adjacency with zero values outside the row. -/
def path (n : ℕ) : Row n →ₗ[F] Row n where
  toFun v i := sample v i.val+sample v (i.val+2)
  map_add' a b := by ext i; simp [sample_add]; abel
  map_smul' c a := by ext i; simp [sample_smul,mul_add]

def row {n : ℕ} (a : Board n) (k : ℕ) : Row n := fun i => sample (fun j => a (i,j)) k

def toggleMatrix (n : ℕ) : Matrix (Cell n) (Cell n) F :=
  fun x y => if Nat.dist x.1.val y.1.val + Nat.dist x.2.val y.2.val ≤ 1 then 1 else 0

private theorem local_weight {n : ℕ} (i j x y : Fin n) (a : F) :
    (if Nat.dist i.val x.val+Nat.dist j.val y.val ≤ 1 then (1:F) else 0)*a =
      (if x=i ∧ y=j then a else 0) +
      (if x.val+1=i.val ∧ y=j then a else 0) +
      (if x.val+1=i.val+2 ∧ y=j then a else 0) +
      (if x=i ∧ y.val+1=j.val then a else 0) +
      (if x=i ∧ y.val+1=j.val+2 then a else 0) := by
  split_ifs <;> simp only [one_mul,zero_mul,add_zero,zero_add]
    <;> (exfalso; simp only [←Fin.val_inj,Nat.dist] at *; omega)

private theorem sum_xy {n : ℕ} (a : Board n) (p q : Fin n → Prop)
    [DecidablePred p] [DecidablePred q] :
    (∑ xy : Cell n, if p xy.1 ∧ q xy.2 then a xy else 0) =
    ∑ x, if p x then ∑ y, if q y then a (x,y) else 0 else 0 := by
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro x _
  by_cases hx : p x <;> simp [hx]

/-- Multiplying by the registered toggle matrix reads the five adjacent cells. -/
theorem toggle_eq {n : ℕ} (a : Board n) (i j : Fin n) :
    (toggleMatrix n).mulVec a (i,j) =
      row a (j.val+1) i + path n (row a (j.val+1)) i + row a j.val i + row a (j.val+2) i := by
  classical
  change (∑ xy : Cell n, (if Nat.dist i.val xy.1.val+Nat.dist j.val xy.2.val ≤ 1
    then (1:F) else 0)*a xy) = _
  simp_rw [local_weight]
  simp only [sum_add_distrib]
  rw [sum_xy a (·=i) (·=j), sum_xy a (fun x => x.val+1=i.val) (·=j),
    sum_xy a (fun x => x.val+1=i.val+2) (·=j),sum_xy a (·=i) (fun y => y.val+1=j.val),
    sum_xy a (·=i) (fun y => y.val+1=j.val+2)]
  simp only [sum_ite_eq',mem_univ,if_true,row,sample_in]
  have erow : row a (j.val+1) = fun x => a (x,j) := by funext x; exact sample_in _ j
  rw [erow]
  change _ = a (i,j) + (sample (fun x => a (x,j)) i.val +
    sample (fun x => a (x,j)) (i.val+2)) + sample (fun y => a (i,y)) j.val +
    sample (fun y => a (i,y)) (j.val+2)
  unfold sample
  abel

/-- A row determines the remaining rows of a null pattern. -/
def chase {n : ℕ} (first : Row n) : ℕ → Row n
  | 0 => 0
  | 1 => first
  | k+2 => (1+path n) (chase first (k+1))+chase first k

theorem two_zero (x : F) : x+x=0 := by exact CharTwo.add_self_eq_zero x

theorem row_recurrence {n : ℕ} (a : Board n) (silent : (toggleMatrix n).mulVec a=0)
    (j : Fin n) : row a (j.val+2) = (1+path n) (row a (j.val+1)) + row a j.val := by
  ext i
  have eqn := congrFun silent (i,j)
  rw [toggle_eq] at eqn
  change _ = (0:F) at eqn
  change _ = (row a (j.val+1) i + path n (row a (j.val+1)) i)+row a j.val i
  generalize (row a (j.val+1) i + path n (row a (j.val+1)) i + row a j.val i) = t at *
  calc
    _ = 0 + row a (j.val+2) i := by simp
    _ = (t+t)+row a (j.val+2) i := by rw [two_zero]
    _ = t := by rw [add_assoc,eqn,add_zero]

theorem chase_silent {n : ℕ} (a : Board n) (h : (toggleMatrix n).mulVec a=0)
    (k : ℕ) (hk : k≤n+1) : row a k = chase (row a 1) k := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    match k with
    | 0 => ext i; simp [row,chase]
    | 1 => rfl
    | j+2 =>
      have hj : j<n := by omega
      rw [row_recurrence a h ⟨j,hj⟩,ih (j+1) (by omega) (by omega),ih j (by omega) (by omega)]
      rfl

def fromFirst {n : ℕ} (v : Row n) : Board n := fun xy => chase v (xy.2.val+1) xy.1

theorem row_fromFirst {n : ℕ} (v : Row n) (terminal : chase v (n+1)=0)
    (k : ℕ) (hk : k≤n+1) : row (fromFirst v) k=chase v k := by
  by_cases hz : k=0
  · subst k; ext i; simp [row,chase]
  by_cases he : k=n+1
  · subst k; rw [terminal]; ext i; simp [row]
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hz
  have hj : j<n := by omega
  ext i
  exact sample_in _ (⟨j,hj⟩ : Fin n)

theorem fromFirst_silent {n : ℕ} (v : Row n) (terminal : chase v (n+1)=0) :
    (toggleMatrix n).mulVec (fromFirst v)=0 := by
  funext xy
  obtain ⟨i,j⟩ := xy
  rw [toggle_eq,row_fromFirst v terminal _ (by have := j.isLt; omega),
    row_fromFirst v terminal _ (by have := j.isLt; omega),row_fromFirst v terminal _ (by have := j.isLt; omega)]
  change (chase v (j.val+1) i + path n (chase v (j.val+1)) i + chase v j.val i) +
    (chase v (j.val+1) i + path n (chase v (j.val+1)) i + chase v j.val i)=0
  exact two_zero _

/-- First-row chasing bijects silent toggle patterns with rows satisfying the far boundary. -/
def kernelEquiv (n : ℕ) :
    {a : Board n // (toggleMatrix n).mulVec a=0} ≃ {v : Row n // chase v (n+1)=0} where
  toFun a := ⟨row a.1 1, by rw [←chase_silent a.1 a.2 _ (by omega)]; ext i; simp [row]⟩
  invFun v := ⟨fromFirst v.1,fromFirst_silent v.1 v.2⟩
  left_inv a := by
    apply Subtype.ext
    funext xy
    obtain ⟨i,j⟩ := xy
    change chase (row a.1 1) (j.val+1) i = a.1 (i,j)
    rw [←chase_silent a.1 a.2 _ (by have := j.isLt; omega)]
    exact sample_in _ j
  right_inv v := by
    apply Subtype.ext
    exact row_fromFirst v.1 v.2 1 (by omega)

#print axioms kernelEquiv
#print axioms toggle_eq
#print axioms row_recurrence
end LightsGrid
