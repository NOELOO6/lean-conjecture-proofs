import PortableJumps
import DirectBases
namespace FiroozCount

structure JumpReceipt where
  origin : ℕ
  x : ℕ
  a : ℕ
  p : ℕ
  loss : ℕ

def decodeJump (v : ℕ) : JumpReceipt :=
  ⟨readField v 0 32,readField v 32 56,readField v 88 24,readField v 112 24,readField v 136 56⟩

def goodJump (pc atPrime : ℕ→ℕ) (limit bound : ℕ) (r : JumpReceipt) :=
  decide (0<r.x ∧ r.a≤r.p ∧ r.p≤limit ∧ r.p≤bound ∧ r.x/(r.a+1)≤limit ∧ r.x/(r.a+1)<(r.a+1)^2) &&
    decide (r.loss=jumpLoss pc atPrime r.x r.a r.p)

theorem good_jump_ok {pc atPrime : ℕ→ℕ} {limit bound : ℕ}
    (rank : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (r : JumpReceipt) (ok : goodJump pc atPrime limit bound r=true) :
    r.loss=jumpLoss Nat.primeCounting atPrime r.x r.a r.p := by
  simp only [goodJump,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨positive,order,inLimit,indexed,queries,square⟩,sum⟩:=ok
  exact sum.trans (jump_loss_actual rank index positive order inLimit indexed queries square)

def wheelTest (f : ℕ→ℕ) (r : PhiReceipt) :=
  match extendedWheel f r.p r.x with
  | some v => decide (r.p=17 ∨ r.p=19 ∨ r.p=23 ∨ r.p=29 ∨ r.p=31 ∨ r.p=37) && decide (v=r.val)
  | none => if r.p=13 then decide (W13.value r.x=r.val) else false

theorem wheel_out {f : ℕ→ℕ} (sound : ∀ t,f t=phi t (17:ℕ).factorial) (r : PhiReceipt)
    (ok : wheelTest f r=true) : r.val=phi r.x r.p.factorial := by
  simp only [wheelTest] at ok
  split at ok
  · rename_i v check
    obtain ⟨prs,eq⟩:=Bool.and_eq_true_iff.mp ok
    have pr:=of_decide_eq_true prs
    have prime : r.p.Prime := by
      rcases pr with h|h|h|h|h|h <;> rw [h] <;> decide
    exact (of_decide_eq_true eq).symm.trans (extended_wheel_ok sound _ _ _ prime check)
  · rename_i h
    split at ok <;> simp_all [W13.value_spec]

end FiroozCount
#print axioms FiroozCount.good_jump_ok
#print axioms FiroozCount.wheel_out
