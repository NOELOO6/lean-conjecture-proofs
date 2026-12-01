import LedgerParts
import SymmetricCount
namespace FiroozCount

/-- In a consecutive list of primes the number preceding each prime is its array index. -/
def indexedJump (pc small atPrime : ℕ→ℕ) (r : JumpReceipt) :=
  linearSum (fun i=>easyPhi pc i (r.x/atPrime i)) (small r.a) (small r.p-small r.a)

theorem indexed_jump_ok {pc small atPrime : ℕ→ℕ} {cap bound : ℕ} (r : JumpReceipt)
    (rank : ∀ t≤cap,pc t=t.primeCounting) (smallRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (order : r.a≤r.p) (top : r.p≤bound) (fit : r.x/(r.a+1)≤cap) :
    indexedJump pc small atPrime r=jumpLoss Nat.primeCounting atPrime r.x r.a r.p := by
  rw [indexedJump,jumpLoss,smallRank _ (order.trans top),smallRank _ top,linear_fin,linear_fin]
  apply Finset.sum_congr rfl
  intro j hj
  let i := r.a.primeCounting+j
  have ap : r.a.primeCounting≤r.p.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ order)
  have pb : r.p.primeCounting≤bound.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ top)
  have jlim := Finset.mem_range.mp hj
  have hi : i<bound.primeCounting := by dsimp [i];omega
  have low : ¬ i<r.a.primeCounting := by dsimp [i];omega
  have qlow : r.a+1≤Nat.nth Nat.Prime i := by
    have := mt (nth_le_primeCount i r.a).mpr low
    omega
  have same := checked_nth index hi
  have qr : r.x/Nat.nth Nat.Prime i≤r.x/(r.a+1) := Nat.div_le_div_left qlow (by omega)
  have before : ((Nat.nth Nat.Prime i)-1).primeCounting=i := by
    rw [Nat.primeCounting_sub_one];exact Nat.primeCounting'_nth_eq i
  change easyPhi pc i (r.x/atPrime i)=easyPhi Nat.primeCounting ((atPrime i)-1).primeCounting (r.x/atPrime i)
  rw [same,before]
  unfold easyPhi
  rw [rank _ (le_trans qr fit)]

def indexedTest (pc small atPrime : ℕ→ℕ) (cap bound : ℕ) (r : JumpReceipt) :=
  decide (r.a≤r.p ∧ r.p≤bound ∧ r.x/(r.a+1)≤cap ∧ r.loss=indexedJump pc small atPrime r)

theorem indexed_test_ok {pc small atPrime : ℕ→ℕ} {cap bound : ℕ} (r : JumpReceipt)
    (rank : ∀ t≤cap,pc t=t.primeCounting) (smallRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (ok : indexedTest pc small atPrime cap bound r=true) :
    r.loss=jumpLoss Nat.primeCounting atPrime r.x r.a r.p := by
  obtain ⟨le,fit,cap',v⟩:=of_decide_eq_true ok
  exact v.trans (indexed_jump_ok r rank smallRank index le fit cap')
end FiroozCount
#print axioms FiroozCount.indexed_test_ok
