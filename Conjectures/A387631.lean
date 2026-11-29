/-
Sombor energy on a triangular honeycomb board

Does the proposed cubic give the graph quantity at all the side lengths claimed?

The cubic proposed for A387631 is strictly smaller than the graph quantity defined in the
entry at every claimed order. At side length five it predicts 135; the certified lower
bound already gives 160.

Each vertex has degree 2(n−1). Let P average a function over the row containing its
argument. The matrix 2P−I is an orthogonal reflection. Its trace against the Sombor
matrix counts contributions of the row cliques and is bounded above by the sum of the
absolute eigenvalues. Dividing by √2 gives a lower bound of 2n(n−1)². This exceeds the
conjectured polynomial by n(n+5)(n−4)/2 for every n > 4.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A387631.md
-/

module

public import Conjectures.HoneycombReflection
public import Mathlib.Tactic.FieldSimp

/-! # A387631. A row-clique lower bound refutes the proposed energy formula

The normalized Sombor energy of the graph exceeds the proposed cubic at
every stated index. Reflection across the subspace of row-constant vectors
gives the lower bound using only horizontal adjacencies.
-/

@[expose] public section
namespace Conjectures.Honeycomb
open Matrix BigOperators
noncomputable section

def sombor (n : ℕ) : Matrix (Vertex n) (Vertex n) ℝ :=
  fun p q => if adjacent p q then Real.sqrt (degree p^2+degree q^2) else 0

theorem sombor_sym (n : ℕ) : (sombor n).IsHermitian := by
  ext p q
  change sombor n q p=sombor n p q
  simp [sombor,adjacent,eq_comm,add_comm]

def normalized (n : ℕ) : ℝ := energy (sombor_sym n)/Real.sqrt 2

def weight (n : ℕ) : ℝ := Real.sqrt 2 * (2*((n:ℝ)-1))

theorem sombor_apply (n : ℕ) (u v : Vertex n) :
    sombor n u v = if adjacent u v then weight n else 0 := by
  unfold sombor
  rw [degree_eq,degree_eq]
  split_ifs
  · have h : 0 ≤ 2*((n:ℝ)-1) := by
      have q : (u.1.val:ℝ)<n := by exact_mod_cast u.1.isLt
      have q' : (1:ℝ)≤n := by exact_mod_cast Nat.zero_lt_of_lt u.1.isLt
      linarith
    rw [show (2*((n:ℝ)-1))^2+(2*((n:ℝ)-1))^2=2*(2*((n:ℝ)-1))^2 by ring,
      Real.sqrt_mul (by norm_num),Real.sqrt_sq h]
    rfl
  · rfl

theorem own_row (n : ℕ) (p : Vertex n) :
    (∑ j, sombor n ⟨p.1,j⟩ p)=(((n-p.1.val:ℕ):ℝ)-1)*weight n := by
  obtain ⟨i,b⟩:=p
  have term (j : Fin (n-i.val)) :
      sombor n ⟨i,j⟩ ⟨i,b⟩=weight n-(if j=b then weight n else 0) := by
    rw [sombor_apply]
    by_cases e : j=b <;> simp [adjacent,x,e]
  simp_rw [term]
  rw [Finset.sum_sub_distrib]
  simp;ring

theorem trace_row (n : ℕ) : ((rowReflect n : Matrix _ _ ℝ)*sombor n).trace =
    weight n * ((n:ℝ)*(n-1)) := by
  have diag (p : Vertex n) : sombor n p p=0 := by simp [sombor,adjacent]
  have zeroTrace : (sombor n).trace=0 := by simp [Matrix.trace,diag]
  have pt : (rowMean n*sombor n).trace =
      (∑ i : Fin n, (((n-i.val:ℕ):ℝ)-1))*weight n := by
    rw [Matrix.trace,Fintype.sum_sigma,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    have hrow (j : Fin (n-i.val)) :
        (rowMean n*sombor n) ⟨i,j⟩ ⟨i,j⟩ =
        (((n-i.val:ℕ):ℝ))⁻¹ * ((((n-i.val:ℕ):ℝ)-1)*weight n) := by
      rw [mean_left]
      exact congrArg (fun t : ℝ => (((n-i.val:ℕ):ℝ))⁻¹*t) (own_row n ⟨i,j⟩)
    simp only [Matrix.diag_apply,hrow,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    have pos : (0:ℝ)<((n-i.val:ℕ):ℝ) := by exact_mod_cast Nat.sub_pos_of_lt i.isLt
    field_simp [pos.ne']
  change ((rowMean n+rowMean n-1)*sombor n).trace=_
  rw [sub_mul,add_mul,one_mul,Matrix.trace_sub,Matrix.trace_add,zeroTrace,pt,sub_zero,
    ← sum_row_lengths n]
  ring

theorem lower_bound (n : ℕ) : 2*n*((n:ℝ)-1)^2 ≤ normalized n := by
  have tr:=trace_le_energy (sombor_sym n) (rowReflect n)
  rw [trace_row] at tr
  unfold normalized
  apply (le_div_iff₀ (Real.sqrt_pos.2 (by norm_num))).2
  calc
    _ = weight n * ((n:ℝ)*(n-1)) := by unfold weight;ring
    _ ≤ _ := tr

theorem refutation (n : ℕ) (hn : 4<n) :
    (3*(n:ℝ)^3-9*(n:ℝ)^2+24*n)/2 < normalized n := by
  have h : (4:ℝ)<n := by exact_mod_cast hn
  apply lt_of_lt_of_le _ (lower_bound n)
  nlinarith [mul_pos (mul_pos (show (0:ℝ)<n by linarith) (show (0:ℝ)<n+5 by linarith))
    (show (0:ℝ)<n-4 by linarith)]

end
end Conjectures.Honeycomb
