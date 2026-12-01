import PrimeLoss
namespace FiroozCount

/-- Beyond the square root of the sieve cutoff, each signed prime row has only
prime partners. The same checked prime-loss queries used for the initial term
also compute these pair contributions. -/
theorem prime_row_loss {x y r : ℕ} (pos : 1≤r) (low : r≤y) (square : y<r*r)
    {atPrime : ℕ→ℕ} (index : ∀ t≤y,t.Prime → atPrime (t.primeCounting-1)=t) :
    crossed x y r= -(linearSum (fun i=>primeLoss (x/r) (r-1) (atPrime i))
      r.primeCounting (y.primeCounting-r.primeCounting):ℤ) := by
  let f (q : ℕ) := primeLoss (x/r) (r-1) q
  have act:=crossed_pairs (sel:=fastPrime) x pos low square
    (fun i _=>Bool.eq_iff_iff.mpr (by simp [fastPrime_spec]))
  have same : intSum (fun q=>(phi (x/(r*q)) (r-1).factorial:ℤ)) (desc fastPrime (r+1) (y-r))=
      intSum (fun q=>(f q:ℤ)) (desc fastPrime (r+1) (y-r)) := by
    apply intSum_congr
    intro q h
    have H:=list_range fastPrime (r+1) (y-r) h
    simp [f,primeLoss,Nat.min_eq_left (by omega : r-1≤q-1),Nat.div_div_eq_div_mul]
  have list:=primeSlice_desc (p:=r) (k:=y-r) (sel:=fastPrime) (atPrime:=atPrime)
    (fun i _=>Bool.eq_iff_iff.mpr (by simp [fastPrime_spec])) (fun t _ b h=>index t (by omega) h)
  rw [Nat.add_sub_of_le low] at list
  rw [act,same,list]
  exact congrArg Neg.neg (linear_slice atPrime f _ _)

end FiroozCount
#print axioms FiroozCount.prime_row_loss
