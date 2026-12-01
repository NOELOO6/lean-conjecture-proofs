import RevealedTrace
import IndexedGridCubes

namespace FiroozCount

/-- The deletion between two factorial cutoffs at the same argument. -/
structure SieveDeletion where
  x : ℕ
  lo : ℕ
  hi : ℕ
  loss : ℕ

/-- A deletion can be checked separately from the graph which uses it. -/
def SieveDeletion.Valid (d : SieveDeletion) :=
  phi d.x d.hi.factorial = phi d.x d.lo.factorial - d.loss

/-- Ordinary right children use the original node/terminal references. The upper quarter of
    the 32-bit reference range indexes independently certified deletion intervals. -/
def deletionBase : ℕ := 3221225472

def linkedLossStep (gap : ℕ→ℕ→Bool) (terms : ℕ→PhiReceipt) (deletions : ℕ→SieveDeletion)
    (rows : ℕ→PhiNode) (num jumps i : ℕ) : Bool :=
  let n:=rows i
  match revealedRead terms rows num i n.x n.prev n.left with
  | none => false
  | some l =>
    if n.right≥deletionBase then
      let j:=n.right-deletionBase
      let d:=deletions j
      decide (j<jumps ∧ d.x=n.x ∧ d.lo=n.prev ∧ d.hi=n.p ∧ n.val+d.loss=l)
    else
      match revealedRead terms rows num i (n.x/n.p) n.prev n.right with
      | none => false
      | some r => gap n.p n.prev && decide (n.val+r=l)

theorem linked_loss_sound {gap : ℕ→ℕ→Bool} {terms : ℕ→PhiReceipt} {deletions : ℕ→SieveDeletion}
    {rows : ℕ→PhiNode} {cap num jumps : ℕ} (gaps : GapSound gap)
    (leaves : ∀ j<num,(terms j).val=phi (terms j).x (terms j).p.factorial)
    (certs : ∀ j<jumps,(deletions j).Valid)
    (steps : ∀ i<cap,linkedLossStep gap terms deletions rows num jumps i=true)
    (i : ℕ) (hi : i<cap) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have past (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    have ok := steps i hi
    simp only [linkedLossStep] at ok
    split at ok
    · contradiction
    · rename_i l readL
      have left:=revealed_read_ok leaves past readL
      split at ok
      · obtain ⟨hb,hx,hl,hh,amount⟩:=of_decide_eq_true ok
        have jump:=certs _ hb
        unfold SieveDeletion.Valid at jump
        rw [hx,hl,hh,←left,←amount] at jump
        omega
      · split at ok
        · contradiction
        · rename_i r readR
          have right:=revealed_read_ok leaves past readR
          obtain ⟨g,sum⟩:=Bool.and_eq_true_iff.mp ok
          obtain ⟨prime,lt,same⟩:=gaps _ _ g
          rw [phi_prime_jump prime lt same,←left,←right,←of_decide_eq_true sum]
          omega

theorem deletion_cube {pc small atPrime : ℕ→ℕ} {cap bound : ℕ} (d : SieveDeletion)
    (rank : ∀ t≤cap,pc t=t.primeCounting) (localRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (order : d.lo≤d.hi) (inRank : d.hi≤cap) (fits : d.hi≤bound)
    (query : d.x/(d.lo+1)≤cap) (square : d.x/(d.lo+1)<(d.lo+1)^2)
    (v : d.loss=indexedJump pc small atPrime ⟨0,d.x,d.lo,d.hi,d.loss⟩) : d.Valid := by
  let r : JumpReceipt := ⟨0,d.x,d.lo,d.hi,d.loss⟩
  have exactSum:=indexed_jump_ok r rank localRank index order fits query
  have calcLoss:=jump_loss_ok (pc:=Nat.primeCounting) (limit:=cap) (fun _ _=>rfl) index order inRank fits query square
  exact calcLoss.trans (congrArg (fun z=>phi d.x d.lo.factorial-z) (v.trans exactSum).symm)

theorem deletion_grid {cache : ℕ→ℕ→Option ℕ} {pc atPrime : ℕ→ℕ} {cap bound : ℕ} (d : SieveDeletion)
    (cached : CacheSound cache) (rank : ∀ t≤cap,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (order : d.lo≤d.hi) (inRank : d.hi≤cap) (fits : d.hi≤bound) (pos : 0<pc d.lo)
    (hit : optionalSum (gridTerms cache atPrime d.x) (pc d.lo) (pc d.hi-pc d.lo)=some d.loss) : d.Valid :=
  grid_range_loss cached rank index order inRank fits pos hit

theorem deletion_square {pc : ℕ→ℕ} {cap : ℕ} (d : SieveDeletion)
    (rank : ∀ t≤cap,pc t=t.primeCounting) (order : d.lo≤d.hi) (fits : d.hi≤cap)
    (pos : d.hi<d.x) (square : d.x<(d.lo+1)^2) (val : d.loss=pc d.hi-pc d.lo) : d.Valid := by
  rw [rank _ fits,rank _ (order.trans fits)] at val
  exact (square_skip order pos square).trans (congrArg (fun z=>phi d.x d.lo.factorial-z) val.symm)

def unpackDeletion (v : ℕ) : SieveDeletion :=
  ⟨readField v 0 56, readField v 56 24, readField v 80 24, readField v 104 56⟩

def deletionCheck (cache : ℕ→ℕ→Option ℕ) (pc small atPrime : ℕ→ℕ) (cap bound kind : ℕ)
    (d : SieveDeletion) :=
  if kind=0 then decide (d.lo≤d.hi ∧ d.hi≤cap ∧ d.hi<d.x ∧ d.x<(d.lo+1)^2 ∧
    d.loss=pc d.hi-pc d.lo)
  else if kind=1 then decide (d.lo≤d.hi ∧ d.hi≤cap ∧ d.hi≤bound ∧ d.x/(d.lo+1)≤cap ∧
    d.x/(d.lo+1)<(d.lo+1)^2 ∧ d.loss=indexedJump pc small atPrime ⟨0,d.x,d.lo,d.hi,d.loss⟩)
  else decide (kind=2 ∧ d.lo≤d.hi ∧ d.hi≤bound ∧ 0<small d.lo ∧
    optionalSum (gridTerms cache atPrime d.x) (small d.lo) (small d.hi-small d.lo)=some d.loss)

theorem deletion_check_ok {cache : ℕ→ℕ→Option ℕ} {pc small atPrime : ℕ→ℕ} {cap bound kind : ℕ}
    (d : SieveDeletion) (cached : CacheSound cache) (rank : ∀ t≤cap,pc t=t.primeCounting)
    (localRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (h : deletionCheck cache pc small atPrime cap bound kind d=true) : d.Valid := by
  unfold deletionCheck at h
  split at h
  · obtain ⟨lo,cap',pos,sq,val⟩:=of_decide_eq_true h
    exact deletion_square d rank lo cap' pos sq val
  · split at h
    · obtain ⟨lo,cap',b,q,sq,val⟩:=of_decide_eq_true h
      exact deletion_cube d rank localRank index lo cap' b q sq val
    · obtain ⟨_,lo,b,pos,val⟩:=of_decide_eq_true h
      exact deletion_grid d cached localRank index lo b b pos val

theorem deletion_rank_check_ok {pc small atPrime : ℕ→ℕ} {cap bound kind : ℕ}
    (d : SieveDeletion) (rank : ∀ t≤cap,pc t=t.primeCounting)
    (localRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (h : deletionCheck (fun _ _=>none) pc small atPrime cap bound kind d=true) : d.Valid :=
  deletion_check_ok d (fun _ _ _ _ h=>by contradiction) rank localRank index h

theorem deletion_atlas_check_ok {cache : ℕ→ℕ→Option ℕ} {small atPrime : ℕ→ℕ} {bound : ℕ}
    (d : SieveDeletion) (cached : CacheSound cache)
    (localRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (h : deletionCheck cache small small atPrime bound bound 2 d=true) : d.Valid :=
  deletion_check_ok d cached localRank localRank index h

end FiroozCount
#print axioms FiroozCount.linked_loss_sound
#print axioms FiroozCount.deletion_cube
#print axioms FiroozCount.deletion_grid
#print axioms FiroozCount.deletion_square
