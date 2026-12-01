import ShiftedStart
namespace FiroozCount

private theorem weighted_first (f : ℕ→ℤ) (p : ℕ) :
    weightedBand Nat.minFac factorSign f p 0 1=f 1 := by
  simp [weightedBand,factorSign]

theorem prime_start {x y p : ℕ} (above : 7≤p) (within : p≤y) (square : y<(p+1)^2) :
    layers x y (p-7)=linearSieve x p (desc fastPrime (p+1) (y-p)) := by
  let f (m : ℕ) : ℤ := phi (x/m) p.factorial
  have asBand:=weightedBand_spec (cap:=y) (least:=Nat.minFac) (weight:=factorSign) (f:=f)
    (fun _ _=>rfl) (fun _ _=>rfl) p 0 y (by omega)
  simp only [Nat.zero_add] at asBand
  have empty : weighted 0 p.factorial f=0 := by simp [weighted,rough]
  rw [empty,sub_zero] at asBand
  rw [layers_spec,Nat.add_sub_of_le above]
  change weighted y p.factorial f=_
  have cut:=weightedBand_append Nat.minFac factorSign f p 0 p (y-p)
  rw [Nat.add_sub_of_le within,Nat.zero_add] at cut
  have first:=weightedBand_append Nat.minFac factorSign f p 0 1 (p-1)
  rw [Nat.add_sub_of_le (by omega : 1≤p),Nat.zero_add,weighted_first,
      low_band_zero f (lo:=1) (k:=p-1) (p:=p) (by decide) (by omega),add_zero] at first
  have tail:=high_band_primes f (p:=p) (lo:=p) (k:=y-p) (sel:=fastPrime) (by omega) (by omega)
    (by omega) (fun i _=>Bool.eq_iff_iff.mpr (by simp [fastPrime_spec]))
  rw [←asBand,cut,first,tail,linearSieve]
  simp [f,sub_eq_add_neg]

/-- The primes removed between two cutoffs partition the loss by least prime factor. -/
theorem first_factor_losses (x a k : ℕ) :
    (phi x (a+k).factorial:ℤ)=(phi x a.factorial:ℤ)-
    intSum (fun q=>(phi (x/q) (q-1).factorial:ℤ)) (desc fastPrime (a+1) k) := by
  induction k with
  | zero => simp [desc,intSum]
  | succ k ih =>
    rw [Nat.add_succ,desc,show a+1+k=a+k+1 by omega]
    by_cases h : (a+k+1).Prime
    · rw [if_pos ((fastPrime_spec _).mpr h),intSum,phi_diff h,ih]
      simp only [Nat.add_sub_cancel]
      ring
    · have off : fastPrime (a+k+1)=false := by
        cases e : fastPrime (a+k+1)
        · rfl
        · exact (h ((fastPrime_spec _).mp e)).elim
      rw [off,if_neg (by decide : ¬ false=true),phi_composite h x (by omega)]
      simpa only [Nat.add_sub_cancel] using ih

/-- A square-root cutoff turns the entire initial signed sum into one partial-sieve
query per prime. All of these queries are independent once their sieve tables are known. -/
theorem prime_start_from {x y a p : ℕ} (seven : 7≤p) (low : a≤p) (high : p≤y) (square : y<(p+1)^2) :
    layers x y (p-7)=(phi x a.factorial:ℤ)-
      intSum (fun q=>(phi (x/q) (q-1).factorial:ℤ)) (desc fastPrime (a+1) (p-a))-
      intSum (fun q=>(phi (x/q) p.factorial:ℤ)) (desc fastPrime (p+1) (y-p)) := by
  rw [prime_start seven high square,linearSieve]
  have h:=first_factor_losses x a (p-a)
  rw [Nat.add_sub_of_le low] at h
  rw [h]

end FiroozCount
#print axioms FiroozCount.prime_start_from
