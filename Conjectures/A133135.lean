/-
Curtz’s inverse polynomial triangle

Which columns of Curtz’s inverse polynomial triangle have integral entries throughout?

Every even-numbered column of the inverse matrix, counting from column zero, contains
only integers. Every odd-numbered column contains a half-integer immediately below its
diagonal. Such columns can also contain nonzero integers, including 66 in row 10, column
3. The proof establishes the signed column pairs and the paired row sums. It also
identifies the entire even-row, even-column submatrix with the inverse of the compressed
Euler-polynomial matrix A060083, at every truncation.

If Qₙ is an inverse row and Eₙ is the ordinary Euler polynomial, then Qₙ₊₁ + Qₙ = x Eₙ.
Averaging (x(x−1))ᵐ at x and x+1 constructs E₂ₘ over the integers by triangular
elimination. The third column at even indices equals A102055. Fischer’s odd-index
prediction in the 2022 comment fails already at a(1) = −2 and a(0) = 1. The correct
pairing is a(2n+1) = −a(2n+2) for every n ≥ 0.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A133135.md
-/

module

public import Conjectures.EulerCompression
public import Conjectures.EulerExamples

@[expose] public section
/-!
# Curtz's inverse polynomial triangle and its Euler twin
Source: https://oeis.org/A133135 and https://oeis.org/A102055
Credit: @NOELOO6

The original matrix consists of the coefficients of the given
polynomials. The inverse is the ordinary rational matrix inverse at
every finite truncation. The auxiliary matrix is A060083, the
coefficients of the even Euler polynomials with their forced zeros
removed. Its inverse has first nonconstant column A102055.
The odd-index sign in the 2022 comment is shifted by one. Some entries
of the columns containing fractions are integers, including 66.
-/
namespace Conjectures.CurtzStatement
open Polynomial Matrix Finset
noncomputable section

def P : ℕ → ℚ[X]
  | 0 => 1
  | n+1 => C (1/2:ℚ)*(1+X)*((1+X)^n+X^n)
def M (N : ℕ) : Matrix (Fin N) (Fin N) ℚ := fun i k => (P i).coeff k
def b (n k : ℕ) : ℚ := if h : k≤n then (M (n+1))⁻¹ ⟨n,by omega⟩ ⟨k,by omega⟩ else 0
def sums (n : ℕ) := ∑ k∈range (n+1),b n k
def a (n : ℕ) := b (n+2) 2

def E (n : ℕ) : ℚ[X] :=
  X^n-C (1/2:ℚ)*∑ j : Fin n,C (n.choose j:ℚ)*E j
termination_by n

def T (N : ℕ) : Matrix (Fin N) (Fin N) ℚ := fun i k =>
  if i=k then 1 else (E (2*i.val)).coeff (2*k.val+1)
def twin (n : ℕ) := (T (n+2))⁻¹ ⟨n+1,by omega⟩ ⟨1,by omega⟩
open Conjectures.EulerTriangle Polynomial Finset Matrix
private theorem same_P (n : ℕ) : Conjectures.CurtzStatement.P n=original n := by cases n <;> rfl
private theorem same_M (N : ℕ) : Conjectures.CurtzStatement.M N=origMatrix N := by ext i j; exact congrArg (fun p : Poly => p.coeff j) (same_P i)
private theorem b_eq (n k : ℕ) : Conjectures.CurtzStatement.b n k=(row n).coeff k := by
  unfold Conjectures.CurtzStatement.b
  split
  next => rw [same_M,matrix_inverse]; rfl
  next h => exact (row_bound (by omega)).symm
private theorem same_E (n : ℕ) : Conjectures.CurtzStatement.E n=euler n := by
  induction n using Nat.strong_induction_on with
  | h n ih => rw [Conjectures.CurtzStatement.E,euler]; simp only [ih _ (Fin.isLt _)]
private theorem same_T (N : ℕ) : Conjectures.CurtzStatement.T N=eulerMatrix N := by
  ext i k
  change (if i=k then 1 else (Conjectures.CurtzStatement.E (2*i.val)).coeff (2*k.val+1))=compressed (euler (2*i.val)) k.val
  rw [same_E,compressed,coeff_parity (2*i.val) (2*k.val) (by omega)]
  by_cases e : i=k
  · subst k
    rw [if_pos rfl,if_pos rfl,euler_coeff_bound _ _ (by omega),add_zero]
  · have h : 2*k.val≠2*i.val := fun hh => e (Fin.ext (by omega))
    rw [if_neg e,if_neg h,zero_add]
private theorem sums_eq (n : ℕ) : Conjectures.CurtzStatement.sums n=(row n).eval 1 := by
  unfold Conjectures.CurtzStatement.sums
  simp only [b_eq]
  rw [←Fin.sum_univ_eq_sum_range (fun j => (row n).coeff j)]
  exact eval_row_sum (by omega)

theorem main : (∀ N, M N*(M N)⁻¹=1 ∧ ∀ i j : Fin N, (M N)⁻¹ i j=b i j) ∧
    (∀ n k, k≤n → n%2≠k%2 → b (n+1) k= -b n k) ∧
    (∀ n j, ∃ z : ℤ, (z:ℚ)=b n (2*j)) ∧
    (∀ j, ¬∃ z : ℤ, (z:ℚ)=b (2*j+2) (2*j+1)) ∧
    b 10 3=66 ∧ (∀ j, 0<j → sums (2*j+1)= -sums (2*j)) ∧
    (∀ n, (E n).comp (X+1)+E n=2*X^n) ∧
    (∀ N (i k : Fin N), (T N)⁻¹ i k=b (2*i.val) (2*k.val)) ∧
    (∀ n, a (2*n)=twin n ∧ a (2*n+1)= -a (2*n+2)) ∧
    a 1≠ -a 0 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · intro N
    rw [same_M,matrix_inverse]
    exact ⟨(both_products N).2,fun i j => (b_eq i j).symm⟩
  · intro n k h e
    simpa only [b_eq] using row_pair h e
  · intro n j
    rw [b_eq]
    exact even_column n j
  · intro j
    rw [b_eq]
    exact odd_has_fraction j
  · rw [b_eq]
    exact explicit_values.1
  · intro j h
    simpa only [sums_eq] using sum_pair j h
  · intro n
    rw [same_E]
    exact euler_eq n
  · intro N i k
    rw [same_T,compressed_inverse,b_eq]
    rfl
  · intro n
    constructor
    · unfold Conjectures.CurtzStatement.a Conjectures.CurtzStatement.twin
      rw [b_eq,same_T,compressed_inverse]
      change (Conjectures.EulerTriangle.row (2*n+2)).coeff 2=(Conjectures.EulerTriangle.row (2*(n+1))).coeff (2*1)
      rw [show 2*(n+1)=2*n+2 by omega]
    · unfold Conjectures.CurtzStatement.a
      rw [b_eq,b_eq]
      have h := row_pair (n:=2*n+1+2) (k:=2) (by omega) (by omega)
      rw [show 2*n+2+2=2*n+1+2+1 by omega,h,neg_neg]
  · change Conjectures.CurtzStatement.b 3 2≠ -Conjectures.CurtzStatement.b 2 2
    rw [b_eq,b_eq,explicit_values.2.1,explicit_values.2.2]
    norm_num

end
end Conjectures.CurtzStatement
