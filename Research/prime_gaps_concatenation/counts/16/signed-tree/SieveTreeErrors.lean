import LinkedLossReceipts
import Bands
import SingleParentSieve

namespace FiroozCount
variable {R : Type*} [CommRing R]

/-- Difference between the mathematical value of a referenced vertex and its recorded value.
A deletion's true value is the difference of the two partial sieve counts at its endpoints. -/
def refError (R : Type*) [CommRing R] (terms : ℕ→PhiReceipt) (rows : ℕ→PhiNode)
    (losses : ℕ→SieveDeletion) (ref : ℕ) : R :=
  if ref<receiptFlag then
    let r:=rows ref
    (phi r.x r.p.factorial : R) - r.val
  else if ref<deletionBase then
    let t:=terms (ref-receiptFlag)
    (phi t.x t.p.factorial : R) - t.val
  else
    let d:=losses (ref-deletionBase)
    (phi d.x d.lo.factorial : R) - (phi d.x d.hi.factorial : R) - d.loss

private theorem read_error {terms : ℕ→PhiReceipt} {rows : ℕ→PhiNode} (losses : ℕ→SieveDeletion)
    {num i x p ref v : ℕ} (fit : receiptFlag+num≤deletionBase)
    (read : revealedRead terms rows num i x p ref = some v) :
    refError R terms rows losses ref = (phi x p.factorial : R) - v := by
  simp only [revealedRead] at read
  split at read
  · rename_i node
    split at read
    · rename_i h
      simp only [refError,if_pos node,h.2.1,h.2.2,Option.some.inj read]
    · contradiction
  · rename_i term
    split at read
    · rename_i h
      have inside : ref<deletionBase := by omega
      simp only [refError,if_neg term,if_pos inside,h.2.1,h.2.2,Option.some.inj read]
    · contradiction

/-- Each already checked arithmetic node propagates the signed errors of its children.
The statement leaves the recorded values of the deletion terminals arbitrary. -/
theorem linked_step_error {gap : ℕ→ℕ→Bool} {terms : ℕ→PhiReceipt} {rows : ℕ→PhiNode}
    {losses : ℕ→SieveDeletion} {num jumps i : ℕ} (gaps : GapSound gap)
    (fit : receiptFlag+num≤deletionBase) (step : linkedLossStep gap terms losses rows num jumps i=true) :
    (phi (rows i).x (rows i).p.factorial : R) - (rows i).val =
      refError R terms rows losses (rows i).left - refError R terms rows losses (rows i).right := by
  simp only [linkedLossStep] at step
  split at step
  · contradiction
  · rename_i l readL
    rw [read_error losses fit readL]
    split at step
    · rename_i isLoss
      obtain ⟨_,hx,hl,hh,amt⟩:=of_decide_eq_true step
      have afterFlag : ¬(rows i).right<receiptFlag := by omega
      have afterBase : ¬(rows i).right<deletionBase := by omega
      simp only [refError,if_neg afterFlag,if_neg afterBase,hx,hl,hh,←amt,Nat.cast_add]
      ring
    · split at step
      · contradiction
      · rename_i r readR
        obtain ⟨g,sum⟩:=Bool.and_eq_true_iff.mp step
        obtain ⟨hp,lt,same⟩:=gaps _ _ g
        have math:=phi_prime_jump hp lt same (rows i).x
        have le:=phi_monotone (rows i).prev.factorial (Nat.div_le_self (rows i).x (rows i).p)
        rw [read_error losses fit readR,math,Nat.cast_sub le,←of_decide_eq_true sum,Nat.cast_add]
        ring

/-- A correct deletion on a positive endpoint makes zero contribution to the error. -/
theorem deletion_error_zero (d : SieveDeletion) (positive : 0<d.x) (valid : d.Valid) :
    (phi d.x d.lo.factorial : R) - (phi d.x d.hi.factorial : R) - d.loss = 0 := by
  have pos : 0<phi d.x d.hi.factorial := Finset.card_pos.mpr
    ⟨1,mem_rough.mpr ⟨by decide,positive,by simp⟩⟩
  unfold SieveDeletion.Valid at valid
  have eq : phi d.x d.hi.factorial+d.loss=phi d.x d.lo.factorial := by omega
  rw [←eq,Nat.cast_add]
  ring

end FiroozCount
#print axioms FiroozCount.linked_step_error
#print axioms FiroozCount.deletion_error_zero
