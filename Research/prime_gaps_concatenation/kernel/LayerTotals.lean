import CheckedLeaves
namespace FiroozCount

def layerSum (x y lo len : ℕ) := intSum (crossed x y) (desc fastPrime lo len)

theorem layer_join (x y lo a b : ℕ) (vl vr : ℤ)
    (left : layerSum x y lo a=vl) (right : layerSum x y (lo+a) b=vr) :
    layerSum x y lo (a+b)=vl+vr := by
  unfold layerSum at *
  rw [desc_append,intSum_append,right,left,add_comm]

theorem single_layer {x y lo len p : ℕ} {v : ℤ}
    (exactPrime : desc fastPrime lo len=[p]) (result : crossed x y p=v) :
    layerSum x y lo len=v := by simp only [layerSum,exactPrime,intSum,add_zero,result]

theorem none_layers {x y lo len : ℕ} (empty : desc fastPrime lo len=[]) :
    layerSum x y lo len=0 := by rw [layerSum,empty];rfl

theorem layer_prefix (x y k : ℕ) : layers x y k=ordinary x y-layerSum x y 8 k := by
  induction k with
  | zero => simp [layers,layerSum,desc,intSum]
  | succ k ih =>
    rw [layers,ih]
    simp only [layerSum,desc]
    cases h : fastPrime (8+k) <;> simp [h,intSum] <;> ring

theorem count_layers {x y : ℕ} {first sums : ℤ} {ph : ℕ} (seven : 7≤y)
    (ordinary_ok : ordinary x y=first) (sum_ok : layerSum x y 8 (y-7)=sums)
    (difference : first-sums=(ph:ℤ)) : phi x y.factorial=ph := by
  have e:=layer_prefix x y (y-7)
  rw [ordinary_ok,sum_ok,difference,lmo_sieve x y seven] at e
  exact_mod_cast e

theorem ordinary_add {t : FactorLookup} {x lo a b : ℕ} {vl vr : ℤ}
    (left : weightedBand t.least t.sign (fun m=>(phi210 (x/m):ℤ)) 7 lo a=vl)
    (right : weightedBand t.least t.sign (fun m=>(phi210 (x/m):ℤ)) 7 (lo+a) b=vr) :
    weightedBand t.least t.sign (fun m=>(phi210 (x/m):ℤ)) 7 lo (a+b)=vl+vr := by
  rw [weightedBand_append,left,right]

theorem band_join (lpf : ℕ→ℕ) (mu f : ℕ→ℤ) (p lo a b : ℕ) (vl vr : ℤ)
    (left : weightedBand lpf mu f p lo a=vl)
    (right : weightedBand lpf mu f p (lo+a) b=vr) :
    weightedBand lpf mu f p lo (a+b)=vl+vr := by rw [weightedBand_append,left,right]

end FiroozCount
#print axioms FiroozCount.count_layers
