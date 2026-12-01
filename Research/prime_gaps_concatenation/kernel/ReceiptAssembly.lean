import LedgerParts
namespace FiroozCount

def sameTerminal (r s : PhiReceipt) := decide (r.x=s.x ∧ r.p=s.p ∧ r.val=s.val)

def receiptCover (terms ranks wheels : ℕ→PhiReceipt) (hint : ℕ→ℕ)
    (rankSize wheelSize lastStart gridMax i : ℕ) :=
  let r:=terms i
  let j:=hint i
  if lastStart ≤ i then true
  else if r.kind=3 then decide (0<r.x ∧ r.x≤gridMax)
  else if r.kind=2 then decide (j<wheelSize) && sameTerminal r (wheels j)
  else decide (j<rankSize) && sameTerminal r (ranks j)

theorem transfer_terminal {r s : PhiReceipt} (same : sameTerminal r s=true)
    (h : s.val=phi s.x s.p.factorial) : r.val=phi r.x r.p.factorial := by
  obtain ⟨x,p,v⟩:=of_decide_eq_true same
  rw [x,p,v,h]

theorem assembled_terminal {terms ranks wheels : ℕ→PhiReceipt} {hint : ℕ→ℕ}
    {rankSize wheelSize lastStart gridMax i : ℕ}
    (check : receiptCover terms ranks wheels hint rankSize wheelSize lastStart gridMax i=true)
    (rank : ∀ j < rankSize,(ranks j).val=phi (ranks j).x (ranks j).p.factorial)
    (wheel : ∀ j < wheelSize,(wheels j).val=phi (wheels j).x (wheels j).p.factorial)
    (grid : (terms i).kind=3 → 0<(terms i).x → (terms i).x≤gridMax → (terms i).val=phi (terms i).x (terms i).p.factorial)
    (last : lastStart ≤ i → (terms i).val=phi (terms i).x (terms i).p.factorial) :
    (terms i).val=phi (terms i).x (terms i).p.factorial := by
  simp only [receiptCover] at check
  split at check
  · exact last ‹_›
  split at check
  · have c:=of_decide_eq_true check
    exact grid ‹_› c.1 c.2
  split at check
  · obtain ⟨size,same⟩:=Bool.and_eq_true_iff.mp check
    exact transfer_terminal same (wheel _ (of_decide_eq_true size))
  · obtain ⟨size,same⟩:=Bool.and_eq_true_iff.mp check
    exact transfer_terminal same (rank _ (of_decide_eq_true size))

def matchJump (n : PhiNode) (i left : ℕ) (r : JumpReceipt) :=
  decide (r.origin=i ∧ n.x=r.x ∧ n.prev=r.a ∧ n.p=r.p ∧ n.val+r.loss=left)

def coveredJump (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode) (small big : ℕ→JumpReceipt)
    (hint pc : ℕ→ℕ) (bound termSize smallSize bigSize i : ℕ) :=
  let n:=rows i
  if n.right=cubeFlag then
    let k:=hint i
    let l:=(revealedRead terms rows termSize i n.x n.prev n.left).getD 0
    if k<smallSize then matchJump n i l (small k)
    else decide (k-smallSize<bigSize) && matchJump n i l (big (k-smallSize))
  else if n.right=squareFlag then
    let l:=(revealedRead terms rows termSize i n.x n.prev n.left).getD 0
    decide (n.prev≤bound ∧ n.p≤bound ∧ n.val+(pc n.p-pc n.prev)=l)
  else true

theorem match_jump_value {n : PhiNode} {i left : ℕ} {r : JumpReceipt} {index : ℕ→ℕ}
    (match_ : matchJump n i left r=true) (loss : r.loss=jumpLoss Nat.primeCounting index r.x r.a r.p) :
    n.val+jumpLoss Nat.primeCounting index n.x n.prev n.p=left := by
  obtain ⟨_,x,a,p,v⟩:=of_decide_eq_true match_
  rw [x,a,p,←loss,v]

theorem assembled_jump {terms : ℕ→PhiReceipt} {rows : ℕ→PhiNode} {small big : ℕ→JumpReceipt}
    {hint index pc : ℕ→ℕ} {bound termSize smallSize bigSize i : ℕ}
    (check : coveredJump terms rows small big hint pc bound termSize smallSize bigSize i=true)
    (rank : ∀ t≤bound,pc t=t.primeCounting)
    (low : ∀ j < smallSize,(small j).loss=jumpLoss Nat.primeCounting index (small j).x (small j).a (small j).p)
    (high : ∀ j < bigSize,(big j).loss=jumpLoss Nat.primeCounting index (big j).x (big j).a (big j).p) :
    revealedJump Nat.primeCounting index terms rows termSize i=true := by
  unfold coveredJump at check
  by_cases cube : (rows i).right=cubeFlag
  · simp only [cube,if_true] at check ⊢
    simp only [revealedJump,cube,if_true,decide_eq_true_eq]
    split at check
    · exact match_jump_value check (low _ ‹_›)
    · obtain ⟨lim,same⟩:=Bool.and_eq_true_iff.mp check
      exact match_jump_value same (high _ (of_decide_eq_true lim))
  · simp only [cube,if_false] at check
    by_cases square : (rows i).right=squareFlag
    · simp only [square,if_true,decide_eq_true_eq] at check
      simp only [revealedJump,cube,square,show squareFlag≠cubeFlag by decide,if_false,if_true,decide_eq_true_eq]
      simpa only [rank _ check.1,rank _ check.2.1] using check.2.2
    · simp only [revealedJump,cube,square,if_false]

end FiroozCount
#print axioms FiroozCount.assembled_terminal
#print axioms FiroozCount.assembled_jump
