module

public import Conjectures.EulerPairs

/-! # Inverting the even Euler coefficient triangle

Compress p by adding its coefficients in positions 2k and 2k+1.
For an even Euler polynomial this retains the odd coefficients below
its leading term, exactly the row of A060083. Multiplication by x(x−1)
makes the compressed coefficients telescope. The resulting inverse
is the entire even-row, even-column submatrix of the Curtz inverse.
-/

@[expose] public section
namespace Conjectures.EulerTriangle
open Polynomial Finset Matrix
noncomputable section

def compressed (p : Poly) (k : ℕ) := p.coeff (2*k)+p.coeff (2*k+1)
def step (j : ℕ) : Poly := X*(X-1)*euler (2*j)
def delta (j : ℕ) : Poly := X^(2*j+2)+X^(2*j+1)-X*euler (2*j)
def H (n : ℕ) : Poly := 1+∑ j∈range n,step j
def D (n : ℕ) : Poly := 1+∑ j∈range n,delta j

theorem twice_step (j : ℕ) : twice (step j)=2*delta j := by
  have h := euler_eq (2*j)
  unfold twice at h
  simp only [twice,step,mul_comp,X_comp,sub_comp,one_comp,add_sub_cancel_right,delta,
    pow_add,pow_one]
  linear_combination (X*(X+1))*h

theorem twice_H (n : ℕ) : twice (H n)=2*D n := by
  unfold H D
  rw [twice_add,twice_sum]
  simp only [twice_step,←mul_sum]
  simp [twice,mul_add]; ring

theorem delta_odd (j k : ℕ) : (delta j).coeff (2*k+1)=0 := by
  simp only [delta,coeff_sub,coeff_add,coeff_X_pow,coeff_X_mul,coeff_parity (2*j) (2*k) (by omega)]
  split_ifs <;> first | contradiction | omega | ring

theorem delta_even (j k : ℕ) : (delta j).coeff (2*k)=
    (row (2*j+2)).coeff (2*k)-(row (2*j)).coeff (2*k) := by
  simp only [row,delta,coeff_sub,coeff_add]
  cases k with
  | zero => simp [coeff_X_pow,show 2*j+1≠0 by omega,show 2*j+2≠0 by omega]
  | succ k =>
    rw [show 2*(k+1)=2*k+1+1 by omega]
    simp only [coeff_X_mul,coeff_X_pow,coeff_parity (2*j+1) (2*k+1) (by omega)]
    split_ifs <;> first | contradiction | omega | ring

theorem D_even (n k : ℕ) : (D n).coeff (2*k)=(row (2*n)).coeff (2*k) := by
  induction n with
  | zero => simp [D,row]
  | succ n ih =>
    rw [show D (n+1)=D n+delta n by simp [D,sum_range_succ,add_assoc],coeff_add,ih,delta_even,
      show 2*(n+1)=2*n+2 by omega]
    ring

theorem D_odd (n k : ℕ) : (D n).coeff (2*k+1)=0 := by
  simp [D,coeff_add,finsetSum_coeff,delta_odd,coeff_one,show 2*k+1≠0 by omega]

theorem D_expand (n N : ℕ) (hn : n<N) :
    D n=∑ j : Fin N,C ((row (2*n)).coeff (2*j.val))*X^(2*j.val) := by
  ext i
  simp only [finsetSum_coeff,coeff_C_mul,coeff_X_pow]
  obtain ⟨k,hk⟩|⟨k,hk⟩ := Nat.even_or_odd i
  · rw [show i=2*k by omega,D_even]
    by_cases h : k<N
    · rw [Finset.sum_eq_single (⟨k,h⟩ : Fin N)]
      · simp
      · intro j _ hj
        have ne : j.val≠k := fun eq => hj (Fin.ext eq)
        rw [if_neg (by omega),mul_zero]
      · simp
    · rw [row_bound (by omega)]
      symm
      apply sum_eq_zero; intro j _
      have := j.isLt
      rw [if_neg (by omega),mul_zero]
  · rw [show i=2*k+1 by omega,D_odd]
    symm
    apply sum_eq_zero; intro j _
    rw [if_neg (by omega),mul_zero]

theorem H_expand (n N : ℕ) (hn : n<N) :
    H n=∑ j : Fin N,C ((row (2*n)).coeff (2*j.val))*euler (2*j.val) := by
  apply twice_inj
  rw [twice_H,D_expand n N hn,mul_sum,twice_sum]
  apply sum_congr rfl
  intro j _
  rw [twice_scale,euler_eq]
  ring

theorem comp_step (j k : ℕ) : compressed (step j) k=
    (if k=j+1 then 1 else 0)-(if k=j then 1 else 0) := by
  have eq : step j = X*(X*euler (2*j))-X*euler (2*j) := by unfold step; ring
  cases k with
  | zero =>
    simp only [compressed,eq,mul_zero,zero_add,coeff_sub,coeff_X_mul_zero,sub_self,coeff_X_mul]
    rw [coeff_parity (2*j) 0 (by omega)]
    split_ifs <;> first | contradiction | omega | ring
  | succ k =>
    simp only [compressed,eq,show 2*(k+1)=2*k+1+1 by omega,coeff_sub,coeff_X_mul]
    rw [coeff_parity (2*j) (2*k) (by omega),coeff_parity (2*j) (2*k+1+1) (by omega)]
    split_ifs <;> first | contradiction | omega | ring

theorem comp_H (n k : ℕ) : compressed (H n) k=if n=k then 1 else 0 := by
  induction n with
  | zero => simp [H,compressed,coeff_one]; split_ifs <;> first | contradiction | omega | ring
  | succ n ih =>
    have h : H (n+1)=H n+step n := by simp [H,sum_range_succ,add_assoc]
    rw [h,show compressed (H n+step n) k=compressed (H n) k+compressed (step n) k by
      simp only [compressed,coeff_add]; ring,ih,comp_step]
    split_ifs <;> first | contradiction | omega | ring

def eulerMatrix (N : ℕ) : Matrix (Fin N) (Fin N) ℚ := fun i k => compressed (euler (2*i.val)) k
def evenMatrix (N : ℕ) : Matrix (Fin N) (Fin N) ℚ := fun i k => (row (2*i.val)).coeff (2*k.val)

theorem compressed_inverse (N : ℕ) : (eulerMatrix N)⁻¹=evenMatrix N := by
  apply Matrix.inv_eq_left_inv
  ext i k
  have h := comp_H i.val k.val
  rw [H_expand i.val N i.isLt] at h
  simp only [compressed,finsetSum_coeff,coeff_C_mul,←sum_add_distrib,←mul_add] at h
  rw [Matrix.mul_apply,Matrix.one_apply]
  simpa only [eulerMatrix,evenMatrix,compressed,Fin.ext_iff] using h

end
end Conjectures.EulerTriangle
