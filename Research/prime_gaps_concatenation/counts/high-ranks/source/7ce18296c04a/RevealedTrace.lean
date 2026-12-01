import CubicJump
namespace FiroozCount

structure PhiReceipt where
  x : ℕ
  p : ℕ
  val : ℕ
  kind : ℕ

def packedItem (pages : ℕ→ℕ) (width per i : ℕ) :=
  readField (pages (i/per)) (width*(i%per)) width

def decodeReceipt (z : ℕ) : PhiReceipt :=
  ⟨readField z 0 56,readField z 56 24,readField z 80 56,readField z 136 8⟩

def replaceLinks (old : ℕ→PhiNode) (pages : ℕ→ℕ) (i : ℕ) : PhiNode :=
  let n:=old i
  let z:=packedItem pages 64 64 i
  {n with left:=readField z 0 32,right:=readField z 32 32}

def receiptFlag : ℕ := 2147483648
def cubeFlag : ℕ := 4294967294
def squareFlag : ℕ := 4294967295

/-- A terminal reference and an interior reference both carry their queried coordinates.
Interior references must point strictly backwards in the acyclic computation. -/
def revealedRead (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode) (num i x p ref : ℕ) :=
  if ref<receiptFlag then
    let r:=rows ref
    if ref < i ∧ r.x=x ∧ r.p=p then some r.val else none
  else
    let k:=ref-receiptFlag
    let t:=terms k
    if k<num ∧ t.x=x ∧ t.p=p then some t.val else none

theorem revealed_read_ok {terms : ℕ→PhiReceipt} {rows : ℕ→PhiNode} {num i x p ref v : ℕ}
    (known : ∀ j<num,(terms j).val=phi (terms j).x (terms j).p.factorial)
    (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (h : revealedRead terms rows num i x p ref=some v) : v=phi x p.factorial := by
  simp only [revealedRead] at h
  split at h
  · split at h
    · rename_i g
      have t:=past ref g.1
      rw [g.2.1,g.2.2] at t
      exact (Option.some.inj h).symm.trans t
    · contradiction
  · split at h
    · rename_i g
      have t:=known (ref-receiptFlag) g.1
      rw [g.2.1,g.2.2] at t
      exact (Option.some.inj h).symm.trans t
    · contradiction

/-- Check the complete internal arithmetic before importing the large terminal sieve tables. -/
def revealedStep (gap : ℕ→ℕ→Bool) (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode)
    (limit bound num i : ℕ) : Bool :=
  let n:=rows i
  match revealedRead terms rows num i n.x n.prev n.left with
  | none => false
  | some l =>
    if n.right=cubeFlag then
      decide (n.prev≤n.p ∧ n.p≤limit ∧ n.p≤bound ∧ n.x/(n.prev+1)≤limit ∧
        n.x/(n.prev+1)<(n.prev+1)^2 ∧ n.val≤l)
    else if n.right=squareFlag then
      decide (n.prev≤n.p ∧ n.p≤limit ∧ n.p<n.x ∧ n.x<(n.prev+1)^2 ∧ n.val≤l)
    else
      match revealedRead terms rows num i (n.x/n.p) n.prev n.right with
      | none => false
      | some r => gap n.p n.prev && decide (n.val+r=l)

/-- The only large rank computations used by a jump are its numerical loss.
These can be checked in separate jobs from both the ordinary rows and the terminal sieve. -/
def revealedJump (pc atPrime : ℕ→ℕ) (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode) (num i : ℕ) :=
  let n:=rows i
  let l:=(revealedRead terms rows num i n.x n.prev n.left).getD 0
  if n.right=cubeFlag then decide (n.val+jumpLoss pc atPrime n.x n.prev n.p=l)
  else if n.right=squareFlag then decide (n.val+(pc n.p-pc n.prev)=l) else true

theorem revealed_sound {pc atPrime : ℕ→ℕ} {gap : ℕ→ℕ→Bool}
    {terms : ℕ→PhiReceipt} {rows : ℕ→PhiNode} {cap num limit bound : ℕ}
    (known : ∀ j<num,(terms j).val=phi (terms j).x (terms j).p.factorial)
    (gaps : GapSound gap) (ranks : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (steps : ∀ i<cap,revealedStep gap terms rows limit bound num i=true)
    (jumps : ∀ i<cap,revealedJump pc atPrime terms rows num i=true)
    (i : ℕ) (hi : i<cap) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have past (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    have hs:=steps i hi
    have hj:=jumps i hi
    simp only [revealedStep] at hs
    split at hs
    · contradiction
    · rename_i l readL
      have left:=revealed_read_ok known past readL
      split at hs
      · rename_i cub
        have g:=of_decide_eq_true hs
        have sum : (rows i).val+jumpLoss pc atPrime (rows i).x (rows i).prev (rows i).p=l := by
          simpa only [revealedJump,cub,if_true,readL,Option.getD_some,decide_eq_true_eq] using hj
        have eq:=jump_loss_ok ranks index g.1 g.2.1 g.2.2.1 g.2.2.2.1 g.2.2.2.2.1
        rw [eq,←left,←sum];omega
      · rename_i ncub
        split at hs
        · rename_i sq
          have g:=of_decide_eq_true hs
          have sum : (rows i).val+(pc (rows i).p-pc (rows i).prev)=l := by
            simpa only [revealedJump,ncub,if_false,sq,show squareFlag≠cubeFlag by decide,if_true,readL,Option.getD_some,decide_eq_true_eq] using hj
          rw [ranks _ g.2.1,ranks _ (g.1.trans g.2.1)] at sum
          rw [square_skip g.1 g.2.2.1 g.2.2.2.1,←left,←sum];omega
        · split at hs
          · contradiction
          · rename_i r readR
            have right:=revealed_read_ok known past readR
            obtain ⟨on,amount⟩:=Bool.and_eq_true_iff.mp hs
            obtain ⟨prime,lt,same⟩:=gaps _ _ on
            have sum:=of_decide_eq_true amount
            rw [phi_prime_jump prime lt same,←left,←right,←sum];omega

theorem receipt_ok {quick : ℕ→ℕ→Option ℕ} (sound : ∀ x p v,quick x p=some v → v=phi x p.factorial)
    (r : PhiReceipt) (h : quick r.x r.p=some r.val) : r.val=phi r.x r.p.factorial :=
  sound _ _ _ h
end FiroozCount
#print axioms FiroozCount.revealed_sound
