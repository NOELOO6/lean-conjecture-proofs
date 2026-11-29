import Conjectures.CloitreLimit

namespace Conjectures.Cloitre
open Function Filter Topology

theorem disprove_second :
    ¬ ∀ n : ℕ, 2<n → a (n+1)-a n ∈ ({2,3,5,7,8,10}:Finset ℕ) := by
  intro h
  have gap := h 4 (by decide)
  have t4 : a 4=8 := exact_term 3
  have t5 : a 5=9 := exact_term 4
  rw [t4,t5] at gap
  norm_num at gap

theorem recurring (k : ℕ) : c 3 (6*k+5) = -3 := by
  have cy : step^[6] (1,3)=(1,3) := by decide
  unfold c
  rw [show 6*k+5-1=4+6*k by omega,iterate_add_apply,iterate_mul,iterate_fixed cy]
  decide

theorem disprove_third :
    ¬ ∀ x : ℤ, 1≤x → ¬ InSeq x → ∃ K : ℕ,
      (∀ k, K≤k → c x k = -1) ∨
      (∀ j : ℕ, c x (K+j) = [3,1,2,-1][j%4]'(Nat.mod_lt _ (by decide))) ∨
      (∀ j : ℕ, c x (K+j) = [0,-1,1,0,1,-1][j%6]'(Nat.mod_lt _ (by decide))) := by
  intro h
  have non : ¬ InSeq (3:ℤ) := fun g => (by decide : ¬ residue 3) ((seeds 3).mp g)
  obtain ⟨K,hh⟩ := h 3 (by decide) non
  have e : K+(5*K+5)=6*K+5 := by omega
  obtain neg|short|long := hh
  · have g := neg (6*K+5) (by omega)
    rw [recurring] at g
    norm_num at g
  · have g := short (5*K+5)
    rw [e,recurring] at g
    have mem := List.getElem_mem (l:=([3,1,2,-1]:List ℤ)) (i:=(5*K+5)%4) (Nat.mod_lt _ (by decide))
    rw [←g] at mem
    norm_num at mem
  · have g := long (5*K+5)
    rw [e,recurring] at g
    have mem := List.getElem_mem (l:=([0,-1,1,0,1,-1]:List ℤ)) (i:=(5*K+5)%6) (Nat.mod_lt _ (by decide))
    rw [←g] at mem
    norm_num at mem

#print axioms disprove_second
#print axioms disprove_third
end Conjectures.Cloitre
