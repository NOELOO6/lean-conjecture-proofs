import RevealedTrace
namespace FiroozCount

private theorem rough_positive {x : ℕ} (h : 0<x) (w : ℕ) : 0<phi x w := by
  apply Finset.card_pos.mpr
  exact ⟨1,by simp [rough,show 1≤x by omega]⟩

/-- The survivor 1 makes the deletion count unique even in the truncated natural subtraction formula. -/
theorem jump_loss_actual {pc atPrime : ℕ→ℕ} {x a p limit bound : ℕ}
    (rank : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (nonzero : 0<x) (ordered : a≤p) (ranked : p≤limit) (indexed : p≤bound)
    (queries : x/(a+1)≤limit) (sq : x/(a+1)<(a+1)^2) :
    jumpLoss pc atPrime x a p=jumpLoss Nat.primeCounting atPrime x a p := by
  have l:=jump_loss_ok rank index ordered ranked indexed queries sq
  have r:=jump_loss_ok (pc:=Nat.primeCounting) (limit:=limit) (fun _ _=>rfl) index ordered ranked indexed queries sq
  have pos:=rough_positive nonzero p.factorial
  omega

def jumpNeed (n : PhiNode) :=
  if n.right=cubeFlag then max (max n.p n.prev) (n.x/(n.prev+1))
  else if n.right=squareFlag then max n.p n.prev else 0

def portableJump (pc atPrime : ℕ→ℕ) (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode)
    (num limit bound i : ℕ) :=
  let n:=rows i
  if n.right=cubeFlag then
    decide (0<n.x ∧ n.prev≤n.p ∧ n.p≤bound ∧ jumpNeed n≤limit ∧ n.x/(n.prev+1)<(n.prev+1)^2) &&
      revealedJump pc atPrime terms rows num i
  else if n.right=squareFlag then
    decide (jumpNeed n≤limit) && revealedJump pc atPrime terms rows num i
  else true

theorem portable_actual {pc atPrime : ℕ→ℕ} {terms : ℕ→PhiReceipt} {rows : ℕ→PhiNode}
    {num limit bound i : ℕ} (rank : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (ok : portableJump pc atPrime terms rows num limit bound i=true) :
    revealedJump Nat.primeCounting atPrime terms rows num i=true := by
  by_cases cube : (rows i).right=cubeFlag
  · simp only [portableJump,cube,if_true,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨positive,order,indexed,cap,sq⟩,sum⟩:=ok
    simp only [jumpNeed,cube,if_true,max_le_iff] at cap
    have eq:=jump_loss_actual rank index positive order cap.1.1 indexed cap.2 sq
    simpa only [revealedJump,cube,if_true,eq] using sum
  · by_cases square : (rows i).right=squareFlag
    · have diff : squareFlag≠cubeFlag := by decide
      simp only [portableJump,cube,square,diff,if_false,if_true,Bool.and_eq_true,decide_eq_true_eq] at ok
      have cap:=ok.1
      simp only [jumpNeed,cube,square,diff,if_false,if_true,max_le_iff] at cap
      simpa only [revealedJump,cube,square,diff,if_false,if_true,rank _ cap.1,rank _ cap.2] using ok.2
    · simp only [revealedJump,cube,square,if_false]

/-- Above the cube root each direct loss needs a single prime rank. -/
theorem upper_direct_loss {pc : ℕ→ℕ} {x y q cap : ℕ} (rank : ∀ t≤cap,pc t=t.primeCounting)
    (qpos : 0<q) (inRange : q≤y) (fit : x/q≤cap) (small : q-1≤cap) (cube : x<q^3) :
    primeLoss x y q=easyPhi pc (pc (q-1)) (x/q) := by
  have sq : x/q<(q-1+1)^2 := by
    rw [Nat.sub_add_cancel qpos,Nat.div_lt_iff_lt_mul qpos]
    simpa only [pow_succ] using cube
  rw [primeLoss,Nat.min_eq_right (by omega : q-1≤y),rank _ small,easyPhi_spec rank fit sq]

end FiroozCount
#print axioms FiroozCount.portable_actual
#print axioms FiroozCount.upper_direct_loss
