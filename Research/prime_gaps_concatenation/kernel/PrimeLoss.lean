import PrimeStart
import JumpTrace
import SymmetricCount
namespace FiroozCount

def primeLoss (x p q : ℕ) := phi (x/q) (min p (q-1)).factorial

theorem indexed_start {x y a p : ℕ} (seven : 7≤p) (low : a≤p) (high : p≤y) (square : y<(p+1)^2)
    {atPrime : ℕ→ℕ} (index : ∀ t≤y,t.Prime → atPrime (t.primeCounting-1)=t) :
    layers x y (p-7)=(phi x a.factorial:ℤ)-
      (linearSum (fun i=>primeLoss x p (atPrime i)) a.primeCounting (y.primeCounting-a.primeCounting):ℤ) := by
  let f (q : ℕ) : ℤ := primeLoss x p q
  have lower : intSum (fun q=>(phi (x/q) (q-1).factorial:ℤ)) (desc fastPrime (a+1) (p-a))=
      intSum f (desc fastPrime (a+1) (p-a)) := by
    apply intSum_congr
    intro q h
    have r:=list_range fastPrime (a+1) (p-a) h
    simp [f,primeLoss,Nat.min_eq_right (by omega : q-1≤p)]
  have upper : intSum (fun q=>(phi (x/q) p.factorial:ℤ)) (desc fastPrime (p+1) (y-p))=
      intSum f (desc fastPrime (p+1) (y-p)) := by
    apply intSum_congr
    intro q h
    have r:=list_range fastPrime (p+1) (y-p) h
    simp [f,primeLoss,Nat.min_eq_left (by omega : p≤q-1)]
  have joint:=desc_append fastPrime (a+1) (p-a) (y-p)
  rw [show p-a+(y-p)=y-a by omega,show a+1+(p-a)=p+1 by omega] at joint
  have ranks:=(primeSlice_desc (p:=a) (k:=y-a) (sel:=fastPrime) (atPrime:=atPrime)
    (fun i _=>Bool.eq_iff_iff.mpr (by simp [fastPrime_spec]))
    (fun t _ b h=>index t (by omega) h))
  rw [Nat.add_sub_of_le (low.trans high)] at ranks
  have allv:=linear_slice atPrime (primeLoss x p) a.primeCounting (y.primeCounting-a.primeCounting)
  unfold sliceValues at allv
  rw [←ranks,joint,intSum_append] at allv
  rw [prime_start_from seven low high square,lower,upper]
  dsimp only [f] at *
  omega

/-- An index into any proven trace can certify one prime's loss. The proposed previous
prime only needs equal rank to the actual factorial cutoff. -/
def lossLookup (quick : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (rows : ℕ→PhiNode)
    (limit cap x p q prev ref : ℕ) :=
  let b:=min p (q-1)
  if prev≤b ∧ b≤limit ∧ pc prev=pc b then readPhi quick rows cap (x/q) prev ref else none

theorem loss_lookup_ok {quick : ℕ→ℕ→Option ℕ} {pc : ℕ→ℕ} {rows : ℕ→PhiNode}
    {limit cap x p q prev ref v : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (rank : ∀ t≤limit,pc t=t.primeCounting)
    (sound : ∀ i<cap,(rows i).val=phi (rows i).x (rows i).p.factorial)
    (hit : lossLookup quick pc rows limit cap x p q prev ref=some v) : v=primeLoss x p q := by
  unfold lossLookup at hit
  dsimp only at hit
  split at hit
  · rename_i h
    have flat:=h.2.2
    rw [rank _ (h.1.trans h.2.1),rank _ h.2.1] at flat
    exact (readPhi_sound leaf sound hit).trans (phi_flat h.1 flat _)
  · contradiction

def optionalSum (f : ℕ→Option ℕ) (lo : ℕ) : ℕ→Option ℕ
  | 0 => some 0
  | k+1 => do
    let l ← optionalSum f lo k
    let r ← f (lo+k)
    return l+r

theorem optional_sum_ok {f : ℕ→Option ℕ} {g : ℕ→ℕ} (sound : ∀ i v,f i=some v → v=g i)
    {lo k total : ℕ} (hit : optionalSum f lo k=some total) : linearSum g lo k=total := by
  induction k generalizing total with
  | zero => simpa [optionalSum,linearSum] using hit
  | succ k ih =>
    cases l : optionalSum f lo k with
    | none => simp [optionalSum,l] at hit
    | some a =>
      cases r : f (lo+k) with
      | none => simp [optionalSum,l,r] at hit
      | some b =>
        rw [linearSum,ih l,←sound _ _ r]
        simpa [optionalSum,l,r] using hit

end FiroozCount
#print axioms FiroozCount.indexed_start
#print axioms FiroozCount.loss_lookup_ok
#print axioms FiroozCount.optional_sum_ok
