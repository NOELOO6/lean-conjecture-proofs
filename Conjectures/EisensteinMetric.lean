module

public import Mathlib.Combinatorics.SimpleGraph.Metric
public import Mathlib.Tactic

/-! # The quotient of the triangular grid by n times its lattice

In the Eisenstein basis 1,ω the six unit displacements are
±(1,0), ±(0,1), ±(1,1). Sort the two coordinate residues as a≤b.
The gaps around the cyclically ordered residues 0,a,b have lengths
a, b−a, n−b. The graph distance from the origin is n minus the
largest gap.
-/

@[expose] public section
namespace Conjectures.Eisenstein
abbrev Vertex (m : ℕ) := Fin (m+1) × Fin (m+1)
def up (a : Fin (m+1)) : Fin (m+1) := ⟨if a.val=m then 0 else a.val+1,by split <;> omega⟩
def down (a : Fin (m+1)) : Fin (m+1) := ⟨if a.val=0 then m else a.val-1,by split <;> omega⟩
@[simp] theorem up_down (a : Fin (m+1)) : up (down a)=a := by
  apply Fin.ext
  simp only [up,down]
  split_ifs <;> omega

def forward (p q : Vertex m) : Prop :=
  q=(up p.1,p.2) ∨ q=(p.1,up p.2) ∨ q=(up p.1,up p.2)
def graph (m : ℕ) : SimpleGraph (Vertex m) where
  Adj p q := p≠q ∧ (forward p q ∨ forward q p)
  symm := by constructor; rintro p q ⟨h,s⟩; exact ⟨h.symm,s.symm⟩
  loopless := by constructor; simp

def sortedRad (n a b : ℕ) := n-max a (max (b-a) (n-b))
def rad (m : ℕ) (p : Vertex m) := sortedRad (m+1) (min p.1.val p.2.val) (max p.1.val p.2.val)
theorem rad_swap (p : Vertex m) : rad m p.swap=rad m p := by simp [rad,min_comm,max_comm]
theorem rad_sorted {a b : Fin (m+1)} (h : a.val≤b.val) :
    rad m (a,b)=sortedRad (m+1) a.val b.val := by simp [rad,h]
theorem rad_reversed {a b : Fin (m+1)} (h : b.val≤a.val) :
    rad m (a,b)=sortedRad (m+1) b.val a.val := by simp [rad,min_eq_right h,max_eq_left h]

def gaps (n a b c : ℕ) := n-max a (max b c)

private theorem close_max {a b c x y z : ℕ} (h₁ : a≤x+1) (h₂ : b≤y+1) (h₃ : c≤z+1) :
    max a (max b c)≤max x (max y z)+1 := by
  rw [←max_add_add_right,←max_add_add_right]
  exact max_le_max h₁ (max_le_max h₂ h₃)

private theorem close_gaps {n a b c x y z : ℕ} (h₁ : a≤x+1 ∧ x≤a+1)
    (h₂ : b≤y+1 ∧ y≤b+1) (h₃ : c≤z+1 ∧ z≤c+1) :
    gaps n a b c≤gaps n x y z+1 ∧ gaps n x y z≤gaps n a b c+1 := by
  have u := close_max h₁.1 h₂.1 h₃.1
  have v := close_max h₁.2 h₂.2 h₃.2
  unfold gaps
  omega

private theorem rotate (n a b c : ℕ) : gaps n a b c=gaps n b c a := by simp [gaps,max_left_comm,max_comm]

private theorem change_one (a b : Fin (m+1)) :
    rad m (a,b)≤rad m (up a,b)+1 ∧ rad m (up a,b)≤rad m (a,b)+1 := by
  have ha := a.isLt
  have hb := b.isLt
  by_cases w : a.val=m
  · have z : (up a).val=0 := by simp [up,w]
    rw [rad_reversed (show b.val≤a.val by omega),rad_sorted (show (up a).val≤b.val by omega)]
    change gaps _ _ _ _≤gaps _ _ _ _+1 ∧ gaps _ _ _ _≤gaps _ _ _ _+1
    rw [rotate (m+1) (up a).val]
    apply close_gaps <;> omega
  · have z : (up a).val=a.val+1 := by simp [up,w]
    rcases Nat.lt_or_ge a.val b.val with h|h
    · rw [rad_sorted h.le,rad_sorted (show (up a).val≤b.val by omega)]
      apply close_gaps <;> omega
    · rw [rad_reversed h,rad_reversed (show b.val≤(up a).val by omega)]
      apply close_gaps <;> omega

private theorem change_pair_sorted (a b : Fin (m+1)) (h : a.val≤b.val) :
    rad m (a,b)≤rad m (up a,up b)+1 ∧ rad m (up a,up b)≤rad m (a,b)+1 := by
  have ha := a.isLt
  have hb := b.isLt
  rw [rad_sorted h]
  by_cases w : b.val=m
  · have v : (up b).val=0 := by simp [up,w]
    rw [rad_reversed (show (up b).val≤(up a).val by omega)]
    by_cases u : a.val=m
    · have z : (up a).val=0 := by simp [up,u]
      simp only [sortedRad,u,w,z,Nat.sub_zero,Nat.sub_self,Nat.zero_max]
      omega
    · have z : (up a).val=a.val+1 := by simp [up,u]
      change gaps _ _ _ _≤gaps _ _ _ _+1 ∧ gaps _ _ _ _≤gaps _ _ _ _+1
      rw [rotate (m+1) (up b).val]
      apply close_gaps <;> omega
  · have v : (up b).val=b.val+1 := by simp [up,w]
    have z : (up a).val=a.val+1 := by simp [up,show a.val≠m by omega]
    rw [rad_sorted (show (up a).val≤(up b).val by omega)]
    apply close_gaps <;> omega

private theorem change_both (a b : Fin (m+1)) :
    rad m (a,b)≤rad m (up a,up b)+1 ∧ rad m (up a,up b)≤rad m (a,b)+1 := by
  rcases le_total a.val b.val with h|h
  · exact change_pair_sorted a b h
  · rw [←rad_swap (a,b),←rad_swap (up a,up b)]
    exact change_pair_sorted b a h

private theorem changed {p q : Vertex m} (h : forward p q) :
    rad m p≤rad m q+1 ∧ rad m q≤rad m p+1 := by
  rcases p with ⟨a,b⟩
  rcases h with rfl|rfl|rfl
  · exact change_one a b
  · rw [←rad_swap (a,b),←rad_swap (a,up b)]
    exact change_one b a
  · exact change_both a b

theorem lipschitz {p q : Vertex m} (h : (graph m).Adj p q) : rad m p≤rad m q+1 := by
  rcases h.2 with h|h
  · exact (changed h).1
  · exact (changed h).2

end Conjectures.Eisenstein
