/-
Colored Motzkin paths

Which colorings of Motzkin paths are counted by the defining binomial sum?

For all lengths and all numbers of colors, the defining binomial sum counts Motzkin paths
with each up or horizontal step colored independently. Removing the horizontal steps
leaves a Dyck word. Choosing its positions and coloring the remaining eligible steps
gives the Catalan sum, including the empty path and zero colors. Paul Barry identified
the step colors in 2005. Seiichi Manyama recorded the Catalan expression in 2019.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A107267.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Data.Fintype.Powerset

/-! # Colored Motzkin paths and OEIS A107267

Paul Barry identified the step colors in 2005. Seiichi Manyama recorded
the equivalent Catalan sum in 2019.
-/

@[expose] public section
namespace Conjectures.ColoredMotzkin

/-- The coefficient formula defining the square array in A107267. -/
def entry (colors n : Nat) : Nat :=
  ∑ i ∈ Finset.range (n+1), colors^i *
    (n.choose i * (i+1).choose (n-i+1)/(i+1))

/-- A colored Motzkin path of length n. Record the positions of its
nonhorizontal steps, their Dyck word in left-to-right order, and the
colors on horizontal and up steps in left-to-right order. A skeleton
of semilength j uses 2j positions and leaves n-j steps to color. -/
abbrev ColoredPath (colors n : Nat) :=
  Σ j : Fin (n+1), {p : Finset (Fin n) // p.card=2*j.val} ×
    {w : DyckWord // w.semilength=j.val} × (Fin (n-j.val) → Fin colors)

private theorem coefficient (n j : Nat) (hj : j ≤ n) :
    n.choose (n-j)*((n-j)+1).choose (j+1)/((n-j)+1)=n.choose (2*j)*catalan j := by
  let i := n-j
  change n.choose (n-j)*(i+1).choose (j+1)/(i+1)=_
  rw [Nat.choose_symm hj]
  have ch := Nat.choose_mul (n:=n) (k:=2*j) (s:=j) (by omega)
  rw [show 2*j-j=j by omega] at ch
  have cb : (j+1)*catalan j=(2*j).choose j := succ_mul_catalan_eq_centralBinom j
  have top := Nat.add_one_mul_choose_eq i j
  have numerator : n.choose j*(i+1).choose (j+1)=(n.choose (2*j)*catalan j)*(i+1) := by
    apply Nat.mul_right_cancel (show 0 < j+1 by omega)
    calc
      _ = n.choose j*((i+1)*i.choose j) := by rw [Nat.mul_assoc,← top]
      _ = (n.choose (2*j)*(2*j).choose j)*(i+1) := by rw [ch]; ring
      _ = _ := by rw [← cb]; ring
  rw [numerator,Nat.mul_div_cancel _ (by omega)]

theorem explicit_sum (colors n : Nat) :
    entry colors n=∑ j ∈ Finset.range (n+1), colors^(n-j)*n.choose (2*j)*catalan j := by
  unfold entry
  rw [← Finset.sum_range_reflect (fun i => colors^i *
    (n.choose i * (i+1).choose (n-i+1)/(i+1))) (n+1)]
  apply Finset.sum_congr rfl
  intro j hj
  have le : j ≤ n := by simpa using Finset.mem_range.mp hj
  simp only [Nat.add_sub_cancel,Nat.sub_sub_self le]
  rw [coefficient n j le]
  ring

/-- The OEIS array counts paths with k choices independently on every
up or horizontal step. This includes k=0 and the empty path. -/
theorem colored_motzkin (colors n : Nat) :
    Fintype.card (ColoredPath colors n)=entry colors n := by
  classical
  rw [explicit_sum]
  simp only [ColoredPath,Fintype.card_sigma,Fintype.card_prod,
    Fintype.card_finset_len,Fintype.card_fin,DyckWord.card_dyckWord_semilength_eq_catalan,
    Fintype.card_fun]
  rw [← Fin.sum_univ_eq_sum_range (fun j => colors^(n-j)*n.choose (2*j)*catalan j)]
  apply Finset.sum_congr rfl
  intro j _
  ring

end Conjectures.ColoredMotzkin
