import Conjectures.DottedECount
import Conjectures.DottedEStatement
import Conjectures.DottedEBoundary
import Conjectures.DottedPermutationTriangle

namespace Conjectures.DottedEmbedding
open Finset
noncomputable section
open Classical

theorem actualTriangle : Conjectures.DottedPermutation.HannaRules (fun m k => triangle (m+k) k) := by
  constructor
  · simp [triangle]
  · intro n
    calc
      _ = ∑ j ∈ range (n+2), triangle (n+1) j := by
        apply sum_congr rfl
        intro j hj
        congr 1
        have := mem_range.mp hj
        omega
      _ = 0 := by
        rw [sum_range_succ' _ (n+1),triangle]
        rw [Fin.sum_univ_eq_sum_range (fun j => triangle (n+1) (j+1))]
        ring
  · intro m k
    change triangle ((m+k)+1) (k+1) = _
    rw [triangle,if_pos (by omega),show m+k-k=m by omega]
    rw [Fin.sum_univ_eq_sum_range (fun j => triangle m j * triangle (j+k) k)]
    apply sum_congr rfl
    intro j hj
    rw [Nat.sub_add_cancel (by have := mem_range.mp hj; omega)]

theorem perm_valid {n : ℕ} (p : Equiv.Perm (Fin n)) : Valid p.toEmbedding ↔ Avoiding p := by
  constructor
  · intro h a b hx hy
    rcases h a b hx hy with ⟨x,hg,_,_⟩|w|w
    · exact False.elim (hg (p.surjective x))
    · exact Or.inl w
    · exact Or.inr w
  · intro h a b hx hy
    exact Or.inr (h a b hx hy)

theorem original_count (n : ℕ) : count n 0 = Nat.card {p : Equiv.Perm (Fin n) // Avoiding p} := by
  rw [Nat.card_eq_fintype_card]
  apply Fintype.card_congr
  let e (p : Fin n ↪ Fin n) := Equiv.ofBijective p ⟨p.injective,Finite.surjective_of_injective p.injective⟩
  have back (p : Fin n ↪ Fin n) : (e p).toEmbedding=p := by ext i; rfl
  exact {
    toFun := fun p => ⟨e p.val,(perm_valid _).mp (by simpa only [back] using p.property)⟩
    invFun := fun p => ⟨p.val.toEmbedding,(perm_valid _).mpr p.property⟩
    left_inv := fun p => by apply Subtype.ext; exact back _
    right_inv := fun p => by apply Subtype.ext; ext; rfl }

theorem start_count : count 0 0 = 1 := by
  classical
  let p : Fin 0 ↪ Fin 0 := Function.Embedding.refl _
  have vp : Valid p := fun a => Fin.elim0 a
  unfold count total
  rw [Fintype.card_eq_one_iff]
  refine ⟨⟨p,vp⟩,?_⟩
  intro q
  apply Subtype.ext
  apply DFunLike.ext
  intro a
  exact Fin.elim0 a

theorem hanna_dotted (n : ℕ) :
    (triangle n 0).natAbs = Nat.card {p : Equiv.Perm (Fin n) // Avoiding p} := by
  have h := Conjectures.DottedPermutation.hanna_from_counts
    (P:=fun m k => (count m k:ℤ)) (T:=fun m k => triangle (m+k) k) actualTriangle
    (by exact_mod_cast start_count) boundary
    (by intro m k; exact_mod_cast convolution m k) n 0
  change triangle n 0 = _ at h
  rw [h,Int.natAbs_mul,Int.natAbs_pow]
  simpa using original_count n

#print axioms hanna_dotted
end
end Conjectures.DottedEmbedding
