import SymmetricCount
namespace FiroozCount

noncomputable def primeHeight (x a i : ℕ) := (x/(Nat.nth Nat.Prime (a+i))).primeCounting-a

private theorem height_entry (x a i j : ℕ) :
    j<primeHeight x a i ↔ (Nat.nth Nat.Prime (a+j))*(Nat.nth Nat.Prime (a+i))≤x := by
  let q:=Nat.nth Nat.Prime (a+i)
  have shift : j<(x/q).primeCounting-a ↔ a+j<(x/q).primeCounting := by omega
  rw [primeHeight,shift,nth_le_primeCount,Nat.le_div_iff_mul_le (Nat.prime_nth_prime (a+i)).pos]

theorem prime_hyperbola {x a y : ℕ} (covered : x/(Nat.nth Nat.Prime a)≤y)
    (starts : a≤x.sqrt.primeCounting) (ends : x.sqrt≤y) :
    linearSum (primeHeight x a) 0 (y.primeCounting-a)+(x.sqrt.primeCounting-a)^2=
      2*linearSum (primeHeight x a) 0 (x.sqrt.primeCounting-a) := by
  let k:=x.sqrt.primeCounting-a
  let n:=y.primeCounting-a
  have sm : x.sqrt.primeCounting≤y.primeCounting:=Nat.count_monotone _ (Nat.succ_le_succ ends)
  have atMost (i : ℕ) : x/(Nat.nth Nat.Prime (a+i))≤y := by
    exact (Nat.div_le_div_left ((Nat.nth_le_nth Nat.infinite_setOfPred_prime).mpr (by omega))
      (Nat.prime_nth_prime a).pos).trans covered
  have early {i : ℕ} (h : i<k) : Nat.nth Nat.Prime (a+i)≤x.sqrt :=
    (nth_le_primeCount _ _).mp (by dsimp [k] at h;omega)
  have late {i : ℕ} (h : k ≤ i) : x.sqrt+1≤Nat.nth Nat.Prime (a+i) := by
    have neg : ¬ (a+i < x.sqrt.primeCounting) := by dsimp [k] at h;omega
    rw [nth_le_primeCount] at neg;omega
  rw [pow_two]
  apply symmetric_heights (primeHeight x a) (by omega)
  · intro i hi
    have h : (x/(Nat.nth Nat.Prime (a+i))).primeCounting≤y.primeCounting :=
      Nat.count_monotone _ (Nat.succ_le_succ (atMost i))
    unfold primeHeight;omega
  · intro i hi j hj;rw [height_entry,height_entry,Nat.mul_comm]
  · intro i hi j hj
    rw [height_entry];exact (Nat.mul_le_mul (early hj) (early hi)).trans (Nat.sqrt_le _)
  · intro i hi _ j hj _
    rw [height_entry];exact Nat.not_le.mpr ((Nat.lt_succ_sqrt _).trans_le (Nat.mul_le_mul (late hj) (late hi)))

end FiroozCount
#print axioms FiroozCount.prime_hyperbola
