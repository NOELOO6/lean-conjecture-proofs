module
public import PrimeBatchCensus
@[expose] public section
namespace FiroozCount.PrimeBatch

theorem prime_of_gcd {n product divisor : ℕ} (dv : n∣product) (lo : 2≤n)
    (hi : n<215880^2) (trial : divisor=trialProduct) (unit : divisor.gcd product=1) : n.Prime := by
  by_contra hn
  let p:=n.minFac
  have pp : p.Prime := Nat.minFac_prime (by omega)
  have square := Nat.minFac_sq_le_self (by omega : 0<n) hn
  have small : p ≤ 215879 := by
    by_contra! h
    exact hi.not_ge ((Nat.pow_le_pow_left (by omega : 215880≤p) 2).trans square)
  have left : p∣divisor := trial ▸ covered pp small
  have right : p∣product := (Nat.minFac_dvd n).trans dv
  exact pp.not_dvd_one (unit ▸ Nat.dvd_gcd left right)

def lowerCheck (divisor lo hi size : ℕ) (s : Segment) : Bool :=
  s.ordered && decide (lo≤s.lo ∧ s.hi≤hi ∧ s.amount=size ∧ divisor.gcd s.product=1)

theorem lower_of_gcd {b : Batch} {lo hi n divisor : ℕ} (two : 2≤lo) (limit : hi≤215880^2)
    (trial : divisor=trialProduct) (check : lowerCheck divisor lo hi n b.eval=true) :
    Nat.count Nat.Prime lo+n≤Nat.count Nat.Prime hi := by
  obtain ⟨order,fields⟩:=Bool.and_eq_true_iff.mp check
  obtain ⟨left,right,amount,unit⟩:=of_decide_eq_true fields
  have count:=(b.sound order).2 (fun p low high dvd=>prime_of_gcd dvd (two.trans (left.trans low))
    (high.trans_le (right.trans limit)) trial unit)
  rw [←amount]
  exact ((Nat.add_le_add_right ((Nat.count_monotone _) left) _).trans count).trans ((Nat.count_monotone _) right)

end FiroozCount.PrimeBatch
#print axioms FiroozCount.PrimeBatch.lower_of_gcd
