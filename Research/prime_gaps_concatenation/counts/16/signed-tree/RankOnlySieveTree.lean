import IndexedSieveTree
import RankDeletionError

namespace FiroozCount.SignedTree
open Finset
open scoped BigOperators

def bookedError (R : Type*) [CommRing R] (nodes leaves ranks : ℕ) (kind : ℕ→ℕ)
    (pc small atPrime : ℕ→ℕ) (ds : ℕ→SieveDeletion) (i : ℕ) : R :=
  if nodes+leaves ≤ i ∧ i<nodes+leaves+ranks then
    let j:=i-(nodes+leaves)
    (rankAmount (kind j) pc small atPrime (ds j) : R)-(ds j).loss
  else 0

/-- Only the combined rank discrepancy survives after the terminal and grid
certificates are applied. This uses a domain check on each square or cubic deletion. -/
theorem terminal_rank_error {R : Type*} [CommRing R] {nodes leaves losses ranks cap bound : ℕ}
    (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode) (ds : ℕ→SieveDeletion) (kind : ℕ→ℕ)
    {pc small atPrime : ℕ→ℕ} (rank : ∀ t≤cap,pc t=t.primeCounting)
    (localRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (fit : receiptFlag+leaves≤deletionBase)
    (leaf : ∀ j<leaves,(terms j).val=phi (terms j).x (terms j).p.factorial)
    (grid : ∀ j, ranks≤j → j<losses → 0<(ds j).x ∧ (ds j).Valid)
    (domain : ∀ j<ranks,rankDomain (kind j) cap bound (ds j)=true)
    (i : Fin (vertices nodes leaves losses)) (term : i ∉ interior nodes) :
    refError R terms rows ds (code nodes leaves i.val) =
      bookedError R nodes leaves ranks kind pc small atPrime ds i.val := by
  have lower : nodes ≤ i.val := by simpa [mem_interior] using term
  have upper : i.val<nodes+leaves+losses := i.isLt
  have after : ¬ i.val<nodes := by omega
  by_cases first : i.val<nodes+leaves
  · have j : i.val-nodes<leaves := by omega
    have corr:=leaf _ j
    have range : receiptFlag+(i.val-nodes)<deletionBase := by omega
    have r : ¬receiptFlag+(i.val-nodes)<receiptFlag := by omega
    simp only [code,if_neg after,if_pos first,refError,if_neg r,if_pos range,
      Nat.add_sub_cancel_left,bookedError,if_neg (by omega : ¬(nodes+leaves ≤ i.val ∧ i.val<nodes+leaves+ranks)),corr,sub_self]
  · let j:=i.val-(nodes+leaves)
    have hj : j<losses := by dsimp [j];omega
    have left : ¬deletionBase+j<receiptFlag := by omega
    have right : ¬deletionBase+j<deletionBase := by omega
    simp only [code,if_neg after,if_neg first]
    change refError R terms rows ds (deletionBase+j)=_
    simp only [refError,if_neg left,if_neg right,Nat.add_sub_cancel_left]
    by_cases hr : j<ranks
    · have h:=rank_deletion_error (R:=R) (ds j) rank localRank index (domain j hr)
      simp only [bookedError,if_pos (by dsimp [j] at hr;omega : nodes+leaves ≤ i.val ∧ i.val<nodes+leaves+ranks)]
      exact h
    · obtain ⟨pos,ok⟩:=grid j (by omega) hj
      simp only [bookedError,if_neg (by dsimp [j] at hr;omega : ¬(nodes+leaves ≤ i.val ∧ i.val<nodes+leaves+ranks))]
      exact deletion_error_zero (ds j) pos ok

def rankVertex {nodes leaves losses ranks : ℕ} (fits : ranks≤losses) (j : Fin ranks) :
    Fin (vertices nodes leaves losses) := ⟨nodes+leaves+j.val,by unfold vertices;omega⟩

/-- Reindex the terminal sum over just the original rank-deletion indices. -/
theorem sum_rank_errors {R : Type*} [CommRing R] {nodes leaves losses ranks : ℕ}
    (fits : ranks≤losses) (kind : ℕ→ℕ) (pc small atPrime : ℕ→ℕ) (ds : ℕ→SieveDeletion)
    (w : Fin (vertices nodes leaves losses) → R) :
    ∑ i ∈ univ \ interior nodes, w i * bookedError R nodes leaves ranks kind pc small atPrime ds i.val =
      ∑ j : Fin ranks, w (rankVertex fits j) * ((rankAmount (kind j) pc small atPrime (ds j) : R) - (ds j).loss) := by
  let full : Finset (Fin (vertices nodes leaves losses)) := univ \ interior nodes
  let ran := (univ : Finset (Fin ranks)).image (rankVertex (nodes:=nodes) (leaves:=leaves) fits)
  have incl : ran ⊆ full := by
    intro i hi
    obtain ⟨j,_,rfl⟩:=mem_image.mp hi
    apply mem_sdiff.mpr
    exact ⟨mem_univ _,fun h => by have := (mem_interior _).mp h; change nodes+leaves+j.val<nodes at this;omega⟩
  let term := fun (i : Fin (vertices nodes leaves losses)) =>
    w i * bookedError R nodes leaves ranks kind pc small atPrime ds i.val
  have only : ∑ i ∈ ran, term i = ∑ i ∈ full, term i := by
    apply sum_subset incl
    intro i _ outside
    have inactive : ¬(nodes+leaves ≤ i.val ∧ i.val<nodes+leaves+ranks) := by
      intro hi
      let j : Fin ranks := ⟨i.val-(nodes+leaves),by omega⟩
      apply outside
      apply mem_image.mpr
      refine ⟨j,mem_univ _,Fin.ext ?_⟩
      change nodes+leaves+(i.val-(nodes+leaves))=i.val
      omega
    simp only [term,bookedError,if_neg inactive,mul_zero]
  change ∑ i ∈ full, term i = _
  rw [←only]
  unfold ran
  rw [sum_image]
  · apply sum_congr rfl
    intro j _
    have on : nodes+leaves ≤ nodes+leaves+j.val ∧ nodes+leaves+j.val<nodes+leaves+ranks := by omega
    simp only [term,bookedError,rankVertex,if_pos on,Nat.add_sub_cancel_left]
  · intro j _ k _ h
    apply Fin.ext
    have e:=congrArg Fin.val h
    change nodes+leaves+j.val=nodes+leaves+k.val at e
    omega

end FiroozCount.SignedTree
#print axioms FiroozCount.SignedTree.terminal_rank_error
#print axioms FiroozCount.SignedTree.sum_rank_errors
