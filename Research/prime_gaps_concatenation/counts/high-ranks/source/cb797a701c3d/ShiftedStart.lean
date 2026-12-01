import NumericLayers
import LayerTotals
import PhiDag
namespace FiroozCount

def nextRough (old : ℕ→ℕ) (p x : ℕ) := old x-old (x/p)

theorem nextRough_ok {old : ℕ→ℕ} {p q : ℕ} (sound : ∀ t,old t=phi t q.factorial)
    (prime : p.Prime) (lt : q<p) (gap : q.primeCounting=(p-1).primeCounting) (x : ℕ) :
    nextRough old p x=phi x p.factorial := by
  rw [nextRough,sound,sound,phi_prime_jump prime lt gap]

/-- Start the signed sieve after any chosen initial primes, evaluating all
their contributions together in a single squarefree sum. -/
theorem shifted_start {x y p : ℕ} {v : ℤ} (seven : 7≤p) (table : FactorLookup)
    (factors : ∀ i≤y,table.least i=i.minFac ∧ table.sign i=factorSign i)
    (field : ℕ→ℕ) (field_ok : ∀ t,field t=phi t p.factorial)
    (sum_ok : weightedBand table.least table.sign (fun m=>(field (x/m):ℤ)) p 0 y=v) :
    layers x y (p-7)=v := by
  have eq:=weightedBand_spec (cap:=y) (f:=fun m=>(field (x/m):ℤ))
    (fun m h=>(factors m h).1) (fun m h=>(factors m h).2) p 0 y (by omega)
  rw [sum_ok,Nat.zero_add] at eq
  have empty : weighted 0 p.factorial (fun m=>(field (x/m):ℤ))=0 := by simp [weighted,rough]
  rw [empty,sub_zero] at eq
  rw [layers_spec,Nat.add_sub_of_le seven]
  simpa only [field_ok] using eq.symm

theorem prefix_from_shift {x y p : ℕ} {v ord : ℤ} (start : layers x y (p-7)=v)
    (first : ordinary x y=ord) : layerSum x y 8 (p-7)=ord-v := by
  have h:=layer_prefix x y (p-7)
  rw [start,first] at h;omega

theorem finish_shift {x y p ph : ℕ} {v sums : ℤ} (lo : 7≤p) (hi : p≤y)
    (start : layers x y (p-7)=v) (tail : layerSum x y (p+1) (y-p)=sums)
    (result : v-sums=(ph:ℤ)) : phi x y.factorial=ph := by
  have part:=layer_prefix x y (p-7)
  have full:=layer_prefix x y (y-7)
  have joint:=layer_join x y 8 (p-7) (y-p) _ _ rfl
    (show layerSum x y (8+(p-7)) (y-p)=sums by rwa [show 8+(p-7)=p+1 by omega])
  rw [show p-7+(y-p)=y-7 by omega] at joint
  rw [start] at part
  rw [joint,lmo_sieve x y (by omega)] at full
  exact_mod_cast (show (phi x y.factorial:ℤ)=(ph:ℤ) by omega)

end FiroozCount
#print axioms FiroozCount.finish_shift
