import FactorOracle
import GroupedPairs
namespace FiroozCount

theorem weightedBand_append (lpf : ℕ→ℕ) (mu f : ℕ→ℤ) (p lo n k : ℕ) :
    weightedBand lpf mu f p lo (n+k)=weightedBand lpf mu f p lo n+
      weightedBand lpf mu f p (lo+n) k := by
  induction k with
  | zero => simp [weightedBand]
  | succ k ih =>
    rw [Nat.add_succ,weightedBand,weightedBand,ih,←Nat.add_assoc lo n k]
    split <;> ring

theorem sign_prime {p : ℕ} (prime : p.Prime) : factorSign p= -1 := by
  have large := prime.two_le
  rw [factorSign,dif_neg (by omega),prime.minFac_eq,Nat.div_self prime.pos]
  have no : ¬p∣1 := by intro d; have := Nat.le_of_dvd Nat.zero_lt_one d;omega
  rw [if_neg no];conv_lhs => rw [factorSign]
  simp

theorem rough_prime {m p : ℕ} (big : 1<m) (bound : m<(p+1)^2) :
    p<m.minFac ↔ p<m ∧ m.Prime := by
  constructor
  · intro h
    refine ⟨h.trans_le (Nat.minFac_le (by omega)),?_⟩
    by_contra hp
    have low:=Nat.pow_le_pow_left (show p+1≤m.minFac by omega) 2
    exact bound.not_ge (low.trans (Nat.minFac_sq_le_self (by omega) hp))
  · rintro ⟨h,prime⟩;simpa only [prime.minFac_eq] using h

theorem low_band_zero (f : ℕ→ℤ) {lo k p : ℕ} (pos : 1≤lo) (cap : lo+k≤p) :
    weightedBand Nat.minFac factorSign f p lo k=0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [weightedBand,ih (by omega),if_neg]
    have bound := Nat.minFac_le (by omega : 0<lo+k+1)
    omega

theorem high_band_primes (f : ℕ→ℤ) {p lo k : ℕ} {sel : ℕ→Bool} (pos : 1≤p) (start : p≤lo)
    (bound : lo+k<(p+1)^2) (bits : ∀ i<k,sel (lo+1+i)=decide (lo+1+i).Prime) :
    weightedBand Nat.minFac factorSign f p lo k= -intSum f (desc sel (lo+1) k) := by
  induction k with
  | zero => simp [weightedBand,desc,intSum]
  | succ k ih =>
    rw [weightedBand,ih (by omega) (fun i hi=>bits i (by omega)),desc,bits k (by omega),
      show lo+1+k=lo+k+1 by omega]
    have rough:=rough_prime (p:=p) (by omega : 1<lo+k+1) (by omega)
    simp only [show lo+k+1≠1 by omega,false_or,rough,show p<lo+k+1 by omega,true_and]
    by_cases h : (lo+k+1).Prime
    · simp [h,sign_prime h,intSum]
    · simp [h]

theorem crossed_pairs (x : ℕ) {y p : ℕ} {sel : ℕ→Bool} (pos : 1≤p) (within : p≤y)
    (square : y<p*p) (bits : ∀ i<y-p,sel (p+1+i)=decide (p+1+i).Prime) :
    crossed x y p= -intSum (fun q=>(phi (x/(p*q)) (p-1).factorial:ℤ)) (desc sel (p+1) (y-p)) := by
  have low : y/p<p := (Nat.div_lt_iff_lt_mul pos).mpr square
  have nonzero : 1≤y/p:= (Nat.le_div_iff_mul_le pos).mpr (by simpa only [Nat.one_mul] using within)
  unfold crossed
  rw [show y-y/p=(p-y/p)+(y-p) by omega,weightedBand_append,low_band_zero _ nonzero (by omega),
    zero_add,Nat.add_sub_of_le low.le]
  exact high_band_primes _ pos le_rfl (by nlinarith [Nat.add_sub_of_le within]) bits

end FiroozCount
#print axioms FiroozCount.crossed_pairs
