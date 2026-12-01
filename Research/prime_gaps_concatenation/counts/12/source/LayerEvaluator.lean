import TrivialPairs
namespace FiroozCount

theorem band_values {least : ℕ→ℕ} {weight f g : ℕ→ℤ} {p lo n : ℕ}
    (values : ∀ i<n,f (lo+i+1)=g (lo+i+1)) :
    weightedBand least weight f p lo n=weightedBand least weight g p lo n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [weightedBand,weightedBand,values _ (by omega),ih (fun i hi=>values i (by omega))]

theorem plain_ordinary {x y : ℕ} (factors : FactorLookup)
    (least : ∀ m≤y,factors.least m=m.minFac) (sign : ∀ m≤y,factors.sign m=factorSign m) :
    weightedBand factors.least factors.sign (fun m=>(phi210 (x/m):ℤ)) 7 0 y=ordinary x y := by
  rw [weightedBand_spec (cap:=y) least sign _ _ _ (by omega),Nat.zero_add]
  simp [ordinary,weighted,rough]

theorem small_layer {x y p : ℕ} (factors : FactorLookup)
    (least : ∀ m≤y,factors.least m=m.minFac) (sign : ∀ m≤y,factors.sign m=factorSign m)
    (sp : ℕ→ℕ) (oracle : ∀ m, y/p<m → m≤y → sp (x/(p*m))=phi (x/(p*m)) (p-1).factorial) :
    weightedBand factors.least factors.sign (fun m=>(sp (x/(p*m)):ℤ)) p (y/p) (y-y/p)=crossed x y p := by
  have fit := Nat.div_le_self y p
  conv_lhs => rw [band_values (least:=factors.least) (weight:=factors.sign)
    (p:=p) (lo:=y/p) (n:=y-y/p) (f:=fun m=>(sp (x/(p*m)):ℤ))
    (g:=fun m=>(phi (x/(p*m)) (p-1).factorial:ℤ))
    (fun i hi=>congrArg (fun z : ℕ=>(z:ℤ)) (oracle _ (by omega) (by omega)))]
  unfold crossed
  rw [weightedBand_spec (cap:=y) least sign _ _ _ (by omega),
    weightedBand_spec (cap:=y) (fun _ _=>rfl) (fun _ _=>rfl) _ _ _ (by omega)]

theorem pair_layer {x y p : ℕ} {qs : List ℕ} {sel : ℕ→Bool} (sp : ℕ→ℕ)
    (pos : 1≤p) (within : p≤y) (square : y<p*p)
    (bits : ∀ i<y-p,sel (p+1+i)=decide (p+1+i).Prime)
    (primes : qs=desc sel (p+1) (y-p))
    (oracle : ∀ q∈qs,sp (x/(p*q))=phi (x/(p*q)) (p-1).factorial) :
    -intSum (fun q=>(sp (x/(p*q)):ℤ)) qs=crossed x y p := by
  rw [crossed_pairs x pos within square bits,←primes]
  exact congrArg Neg.neg (intSum_congr (fun q h=>congrArg (fun z : ℕ=>(z:ℤ)) (oracle q h)))

def computedLayers (select : ℕ→Bool) (field : ℕ→ℤ) (ordinaryPart : ℤ) : ℕ→ℤ
  | 0 => ordinaryPart
  | k+1 => computedLayers select field ordinaryPart k-(if select (8+k) then field (8+k) else 0)

theorem computedLayers_spec {select : ℕ→Bool} {field : ℕ→ℤ} {first : ℤ} {x y k : ℕ}
    (beginning : first=ordinary x y)
    (primes : ∀ p, 8≤p → p≤7+k → select p=fastPrime p)
    (values : ∀ p, 8≤p → p≤7+k → p.Prime → field p=crossed x y p) :
    computedLayers select field first k=layers x y k := by
  induction k with
  | zero => exact beginning
  | succ k ih =>
    rw [computedLayers,layers,ih (fun p l u=>primes p l (by omega)) (fun p l u=>values p l (by omega)),
      primes _ (by omega) (by omega)]
    by_cases h : fastPrime (8+k)=true
    · simp [h,values _ (by omega) (by omega) ((fastPrime_spec _).mp h)]
    · simp [h]

theorem finished_sieve {select : ℕ→Bool} {field : ℕ→ℤ} {first : ℤ} {x y : ℕ} (seven : 7≤y)
    (beginning : first=ordinary x y) (primes : ∀ p,8≤p → p≤y → select p=fastPrime p)
    (values : ∀ p,8≤p → p≤y → p.Prime → field p=crossed x y p) :
    computedLayers select field first (y-7)=(phi x y.factorial:ℤ) := by
  rw [computedLayers_spec beginning (fun p l u=>primes p l (by omega))
    (fun p l u=>values p l (by omega)),lmo_sieve x y seven]

end FiroozCount
#print axioms FiroozCount.finished_sieve
