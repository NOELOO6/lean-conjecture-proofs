import RoughWheel
import RoughRanges

namespace FiroozCount.Wheel30

def emptyGap (a p : ℕ) :=
  (List.range (p-1-a)).all (fun i => !(fastPrime (a+1+i)))

theorem emptyGap_spec {a p : ℕ} (h : emptyGap a p=true) {q : ℕ} (lo : a<q) (hi : q<p) : ¬q.Prime := by
  simp only [emptyGap,List.all_eq_true,List.mem_range,Bool.not_eq_true'] at h
  have t:=h (q-a-1) (by omega)
  rw [show a+1+(q-a-1)=q by omega] at t
  intro prime
  rw [(fastPrime_spec _).mpr prime] at t;contradiction

theorem factorial_test (m a : ℕ) :
    m.Coprime a.factorial ↔ ∀ q : ℕ,q.Prime → q≤a → ¬q∣m := by
  constructor
  · intro cop q prime le d
    exact prime.coprime_iff_not_dvd.mp (cop.coprime_dvd_left d) (prime.dvd_factorial.mpr le)
  · intro good
    apply Nat.coprime_of_dvd
    intro q prime qm qa
    exact good q prime (prime.dvd_factorial.mp qa) qm

theorem factorial_start (base width : ℕ) :
    RoughTile (2^width-1) base width (5:ℕ).factorial := by
  intro i hi
  simp only [Nat.testBit_two_pow_sub_one,hi,decide_true,true_iff]
  exact ((value_coprime _).pow_right 3).coprime_dvd_right (by decide : (5:ℕ).factorial∣30^3)

theorem strike_prime {bits width base a p : ℕ} (previous : RoughTile bits base width a.factorial)
    (prime : p.Prime) (big : 5<p) (lt : a<p) (gap : emptyGap a p=true) :
    RoughTile (strike bits width base (sweepRow width p)) base width p.factorial := by
  intro i hi
  rw [strike_ok previous prime (large_coprime prime big) i hi,Nat.coprime_mul_iff_right,
    (show (value (base+i)).Coprime p ↔ p.Coprime (value (base+i)) from Nat.coprime_comm),prime.coprime_iff_not_dvd,factorial_test,factorial_test]
  constructor
  · rintro ⟨avoid,old⟩ q hp le d
    by_cases eq : q=p
    · exact avoid (eq ▸ d)
    · by_cases before : q≤a
      · exact old q hp before d
      · exact emptyGap_spec gap (by omega : a<q) (by omega : q<p) hp
  · intro all
    exact ⟨all p prime le_rfl,fun q hp h=>all q hp (by omega)⟩


def roughWheelSlice {a lo hi base n bits pref before after : ℕ}
    (cut : 5≤a) (bounded : 16*n<65536)
    (left : slot (lo+1)=base) (right : slot (hi+1)=base+16*n)
    (tile : RoughTile bits base (16*n) a.factorial) (tab : pref=compactWords bits n)
    (last : before+rank128 bits pref (16*n)=after) : RoughRange a lo hi before after := by
  have covered : 30∣a.factorial := dvd_trans (by decide : 30∣(5:ℕ).factorial) (Nat.factorial_dvd_factorial cut)
  have first : phi lo a.factorial=Nat.count (fun i=>(value i).Coprime a.factorial) base := by
    rw [phi_wheel covered,left]
  refine ⟨fun x=>before+rank128 bits pref (slot (x+1)-base),?_,?_⟩
  · intro start x l h
    have low : slot (lo+1)≤slot (x+1) := slot_mono (by omega)
    have high : slot (x+1)≤slot (hi+1) := slot_mono (by omega)
    rw [left] at low
    rw [right] at high
    rw [prefix_at covered tile rfl bounded (show slot (x+1)=base+(slot (x+1)-base) by omega)
      (by omega) tab,←first,start]
  · intro start
    rw [prefix_at covered tile rfl bounded right le_rfl tab,←first,start,last]

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.roughWheelSlice
