module

public import Conjectures.KimberlingPartitionRanks

/-! # Blocks of constant defect in the partition list

For n > 2r, partitions whose greatest part is n−r form a copy of the
partitions of r. Their starting rank is the sum of the partition counts
at smaller defects. Within a block, sorting compares just the tails.
-/

@[expose] public section
namespace Conjectures.KimberlingParts
open Finset
noncomputable section
open Classical

def greaterHead (n r : ℕ) := univ.filter fun q : Part n => n-r < q.parts.sup

theorem head_bound {n : ℕ} (q : Part n) : q.parts.sup ≤ n :=
  Multiset.sup_le.mpr fun _ h => Nat.Partition.le_of_mem_parts h

theorem disjoint_block {n r : ℕ} (hr : 2*r < n) (s : Finset (Part r)) :
    Disjoint (greaterHead n r) (s.image (attach hr)) := by
  apply Finset.disjoint_left.mpr
  intro q hq he
  obtain ⟨p,_,rfl⟩:=mem_image.mp he
  simpa [greaterHead,attach_sup] using hq

theorem step_block {n r : ℕ} (hr : 2*(r+1) < n) :
    greaterHead n (r+1)=greaterHead n r ∪ univ.image (attach (n:=n) (r:=r) (by omega)) := by
  ext q
  simp only [greaterHead,mem_filter,mem_univ,true_and,mem_union,mem_image]
  constructor
  · intro h
    by_cases b : n-r < q.parts.sup
    · exact Or.inl b
    · obtain ⟨p,hp⟩:=represented (n:=n) (r:=r) (by omega) q (by omega)
      exact Or.inr ⟨p,hp⟩
  · rintro (h|⟨p,rfl⟩)
    · omega
    · rw [attach_sup];omega

theorem greater_card {n r : ℕ} (hr : 2*r < n) : (greaterHead n r).card=before r := by
  induction r with
  | zero =>
    have h : greaterHead n 0=∅ := by
      ext q
      simp [greaterHead,not_lt_of_ge (head_bound q)]
    simp [h,before]
  | succ r ih =>
    rw [step_block hr,card_union_of_disjoint (disjoint_block ..),card_image_of_injective _ (attach_inj _),
      ih (by omega)]
    simp [before,count,sum_range_succ]

theorem higher_block {n r : ℕ} (hr : 2*r < n) (p : Part r) :
    higher (attach hr p)=greaterHead n r ∪ (higher p).image (attach hr) := by
  ext q
  rw [mem_higher,mem_union,mem_image]

  have head : q∈greaterHead n r ↔ n-r < q.parts.sup := by simp [greaterHead]
  rw [head]
  obtain ⟨t,ht⟩:=key_head (by omega) q
  constructor
  · intro h
    rw [attach_key,ht,List.cons_lt_cons_iff] at h
    rcases h with h|⟨h,hh⟩
    · exact Or.inl h
    · obtain ⟨v,hv⟩:=represented hr q h.symm
      refine Or.inr ⟨v,?_,hv⟩
      apply (mem_higher ..).mpr
      have he : key (attach hr p) < key q := by
        rw [attach_key,ht,List.cons_lt_cons_iff]
        exact Or.inr ⟨h,hh⟩
      rwa [←hv,attach_key,attach_key,List.cons_lt_cons_self] at he
  · rintro (h|⟨v,hv,rfl⟩)
    · rw [attach_key,ht,List.cons_lt_cons_iff]
      exact Or.inl h
    · rw [attach_key,attach_key,List.cons_lt_cons_self]
      exact (mem_higher ..).mp hv

theorem attach_rank {n r : ℕ} (hr : 2*r < n) (p : Part r) :
    rank (attach hr p)=before r+rank p := by
  change (higher (attach hr p)).card=_
  rw [higher_block,card_union_of_disjoint (disjoint_block ..),greater_card hr,
    card_image_of_injective _ (attach_inj _)]
  rfl

end
end Conjectures.KimberlingParts
