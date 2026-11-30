import Conjectures.LightsReflection
import Mathlib.Algebra.BigOperators.Intervals

/-! Every interior base coordinate occurs once per reflected tile. -/
namespace LightsReflection
open LightsGrid Finset

theorem folded_sum {m n k : ℕ} (size : n+1=(m+1)*k) (g : ℕ → ℕ)
    (zero : g 0=0) (last : g (m+1)=0) :
    (∑ i : Fin n, g (fold (m+1) (i.val+1)))=k*∑ i : Fin m, g (i.val+1) := by
  let L:=m+1
  have pos : 0<L := by dsimp [L];omega
  have reflect_sum : (∑ r ∈ range L,g (L-r))=∑ r ∈ range L,g r := by
    have s:=sum_range_reflect g (L+1)
    simp only [Nat.add_sub_cancel] at s
    rw [sum_range_succ,sum_range_succ (f:=g)] at s
    simpa [zero,last,L] using s
  have tile (q : ℕ) : (∑ r ∈ range L,g (fold L (L*q+r)))=∑ r ∈ range L,g r := by
    rcases Nat.even_or_odd q with e|o
    · apply sum_congr rfl
      intro r hr
      rcases fold_tile q (Nat.le_of_lt (mem_range.mp hr)) pos with ⟨_,f⟩|⟨no,_⟩
      · rw [f]
      · obtain ⟨x,ex⟩:=e;obtain ⟨y,ey⟩:=no;omega
    · rw [←reflect_sum]
      apply sum_congr rfl
      intro r hr
      rcases fold_tile q (Nat.le_of_lt (mem_range.mp hr)) pos with ⟨no,_⟩|⟨_,f⟩
      · obtain ⟨x,ex⟩:=no;obtain ⟨y,ey⟩:=o;omega
      · rw [f]
  have tiles (q : ℕ) : (∑ r ∈ range (L*q),g (fold L r))=q*∑ r ∈ range L,g r := by
    induction q with
    | zero => simp
    | succ q ih => rw [Nat.mul_succ,sum_range_add,ih,tile,Nat.succ_mul]
  have small : (∑ r ∈ range L,g r)=∑ i : Fin m,g (i.val+1) := by
    rw [Fin.sum_univ_eq_sum_range (fun i => g (i+1))]
    simp [L,sum_range_succ',zero]
  rw [←small,←tiles,←size,Fin.sum_univ_eq_sum_range (fun i => g (fold (m+1) (i+1)))]
  simp [sum_range_succ',fold,zero,L]

theorem folded_board_sum {m n k : ℕ} (size : n+1=(m+1)*k) (g : ℕ → ℕ → ℕ)
    (wx : ∀ x y, (x=0 ∨ x=m+1) → g x y=0)
    (wy : ∀ x y, (y=0 ∨ y=m+1) → g x y=0) :
    (∑ ij : Cell n,g (fold (m+1) (ij.1.val+1)) (fold (m+1) (ij.2.val+1))) =
      k^2*∑ ij : Cell m,g (ij.1.val+1) (ij.2.val+1) := by
  rw [Fintype.sum_prod_type,Fintype.sum_prod_type]
  simp only [folded_sum size (g _) (wy _ _ (Or.inl rfl)) (wy _ _ (Or.inr rfl))]
  rw [←mul_sum]
  have h:=folded_sum size (fun x => ∑ j : Fin m,g x (j.val+1))
    (by simp [wx 0 _ (Or.inl rfl)]) (by simp [wx (m+1) _ (Or.inr rfl)])
  rw [h,pow_two,mul_assoc]

#print axioms folded_board_sum
end LightsReflection
