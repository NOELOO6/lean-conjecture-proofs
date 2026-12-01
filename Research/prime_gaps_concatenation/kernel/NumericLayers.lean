import PrimeSlices
namespace FiroozCount

def sliceValues (atPrime : ℕ→ℕ) (f : ℕ→ℤ) (lo len : ℕ) :=
  intSum f (primeSlice atPrime lo len)

theorem sliceValues_join (atPrime : ℕ→ℕ) (f : ℕ→ℤ) (lo a b : ℕ) (vl vr : ℤ)
    (left : sliceValues atPrime f lo a=vl) (right : sliceValues atPrime f (lo+a) b=vr) :
    sliceValues atPrime f lo (a+b)=vl+vr := by
  unfold sliceValues at *;rw [primeSlice_append,intSum_append,right,left,add_comm]

theorem numerical_pair_row {pc : ℕ→ℕ} {sel : ℕ→Bool} {atPrime : ℕ→ℕ}
    {x y p limit base endRank : ℕ} {v : ℤ} (field : ℕ→ℕ)
    (oracle : ∀ t≤limit,pc t=t.primeCounting) (pos : 1≤p) (within : p≤y)
    (safe : y≤limit) (square : y<p*p) (r0 : pc p=base) (r1 : pc y=endRank)
    (bits : ∀ n≤y,sel n=decide n.Prime) (index : ∀ n≤y,n.Prime → atPrime (pc n-1)=n)
    (sound : ∀ t,field t=phi t (p-1).factorial)
    (total : sliceValues atPrime (fun q=>(field (x/(p*q)):ℤ)) base (endRank-base)=v) :
    crossed x y p= -v := by
  rw [slicePair (sel:=sel) (atPrime:=atPrime) x pos within square
    (fun i hi=>bits _ (by omega)) (fun n _ h hp=>by rw [←oracle n (h.trans safe)];exact index _ h hp),
    ←oracle p (within.trans safe),←oracle y safe,r0,r1,←total]
  exact congrArg Neg.neg (intSum_congr (fun q _=>congrArg (fun z : ℕ=>(z:ℤ)) (sound _).symm))

theorem numerical_mu_row {x y p : ℕ} {v : ℤ} (factors : FactorLookup)
    (good : ∀ m≤y,factors.least m=m.minFac ∧ factors.sign m=factorSign m)
    (field : ℕ→ℕ) (sound : ∀ t,field t=phi t (p-1).factorial)
    (total : weightedBand factors.least factors.sign (fun m=>(field (x/(p*m)):ℤ))
      p (y/p) (y-y/p)=v) : crossed x y p=v :=
  (small_layer factors (fun m h=>(good m h).1) (fun m h=>(good m h).2) field (fun _ _ _=>sound _)).symm.trans total

theorem computed_ordinary {x y : ℕ} {v : ℤ} (factors : FactorLookup)
    (good : ∀ m≤y,factors.least m=m.minFac ∧ factors.sign m=factorSign m)
    (total : weightedBand factors.least factors.sign (fun m=>(phi210 (x/m):ℤ)) 7 0 y=v) :
    ordinary x y=v :=
  (plain_ordinary factors (fun m h=>(good m h).1) (fun m h=>(good m h).2)).symm.trans total

end FiroozCount
#print axioms FiroozCount.numerical_pair_row
