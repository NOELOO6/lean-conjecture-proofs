import HintRoot
import PrimeLoss
namespace FiroozCount

/-- Count a consecutive set of least prime factors with a rank lookup per factor.
The argument to the rank oracle is at most x/(a+1), even when x itself exceeds
the oracle's range. -/
def jumpLoss (pc atPrime : ℕ→ℕ) (x a p : ℕ) :=
  linearSum (fun i=>let r:=atPrime i; easyPhi pc (pc (r-1)) (x/r)) (pc a) (pc p-pc a)

theorem jump_loss_ok {pc atPrime : ℕ→ℕ} {x a p limit bound : ℕ}
    (oracle : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (order : a≤p) (ranked : p≤limit) (indexed : p≤bound)
    (queries : x/(a+1)≤limit) (square : x/(a+1)<(a+1)^2) :
    phi x p.factorial=phi x a.factorial-jumpLoss pc atPrime x a p := by
  let f (r : ℕ) := easyPhi pc (pc (r-1)) (x/r)
  have changeLoss : intSum (fun r=>(phi (x/r) (r-1).factorial:ℤ)) (desc fastPrime (a+1) (p-a))=
      intSum (fun r=>(f r:ℤ)) (desc fastPrime (a+1) (p-a)) := by
    apply intSum_congr
    intro r hr
    have rr:=list_range fastPrime (a+1) (p-a) hr
    have qr : x/r≤x/(a+1) := Nat.div_le_div_left rr.1 (by omega)
    have fit : x/r<(r-1+1)^2 := by
      rw [Nat.sub_add_cancel (by omega : 1≤r)]
      exact qr.trans_lt (square.trans_le (Nat.pow_le_pow_left rr.1 2))
    unfold f
    rw [oracle (r-1) (by omega)]
    exact congrArg (fun z : ℕ => (z:ℤ)) (easyPhi_spec oracle (qr.trans queries) fit).symm
  have slice:=primeSlice_desc (p:=a) (k:=p-a) (sel:=fastPrime) (atPrime:=atPrime)
    (fun i _=>Bool.eq_iff_iff.mpr (by simp [fastPrime_spec])) (fun t _ b h=>index t (by omega) h)
  rw [Nat.add_sub_of_le order] at slice
  have totals:=linear_slice atPrime f a.primeCounting (p.primeCounting-a.primeCounting)
  unfold sliceValues at totals
  rw [←slice,←changeLoss] at totals
  have loss:=first_factor_losses x a (p-a)
  rw [Nat.add_sub_of_le order,totals] at loss
  unfold jumpLoss
  rw [oracle a (order.trans ranked),oracle p ranked]
  change phi x p.factorial=phi x a.factorial-linearSum (fun i=>f (atPrime i)) a.primeCounting (p.primeCounting-a.primeCounting)
  omega

def cubicJumpTest (quick : ℕ→ℕ→Option ℕ) (pc atPrime : ℕ→ℕ) (limit bound : ℕ)
    (rows : ℕ→PhiNode) (i : ℕ) : Bool :=
  let n:=rows i
  let t:=n.x/(n.prev+1)
  if n.prev≤n.p ∧ n.p≤limit ∧ n.p≤bound ∧ t≤limit ∧ t<(n.prev+1)^2 then
    match hintedRead quick rows i n.x n.prev n.left with
    | some v => decide (n.val=v-jumpLoss pc atPrime n.x n.prev n.p)
    | none => false
  else false

theorem cubic_jump_test_ok {quick : ℕ→ℕ→Option ℕ} {pc atPrime : ℕ→ℕ}
    {limit bound i : ℕ} {rows : ℕ→PhiNode}
    (leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (ranks : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (ok : cubicJumpTest quick pc atPrime limit bound rows i=true) :
    (rows i).val=phi (rows i).x (rows i).p.factorial := by
  simp only [cubicJumpTest] at ok
  split at ok
  · rename_i h
    split at ok
    · rename_i v found
      have result:=of_decide_eq_true ok
      rw [hinted_read_ok leaves past found] at result
      exact result.trans (jump_loss_ok ranks index h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2).symm
    · contradiction
  · contradiction

def compressedNode (quick : ℕ→ℕ→Option ℕ) (adjacent : ℕ→ℕ→Bool) (pc atPrime : ℕ→ℕ)
    (limit bound : ℕ) (rows : ℕ→PhiNode) (i : ℕ) :=
  if (rows i).right=4294967294 then cubicJumpTest quick pc atPrime limit bound rows i
  else hintNode quick adjacent pc limit rows i

theorem compressed_sound {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool}
    {pc atPrime : ℕ→ℕ} {limit bound cap : ℕ} {rows : ℕ→PhiNode}
    (leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (ranks : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (all : ∀ i<cap,compressedNode quick adjacent pc atPrime limit bound rows i=true)
    (i : ℕ) (hi : i<cap) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have past (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    have ok:=all i hi
    unfold compressedNode at ok
    split at ok
    · exact cubic_jump_test_ok leaves ranks index past ok
    · unfold hintNode at ok
      split at ok
      · exact square_hint_ok leaves ranks past ok
      · exact ordinary_hint_ok leaves gaps past ok

end FiroozCount
#print axioms FiroozCount.jump_loss_ok
#print axioms FiroozCount.compressed_sound
