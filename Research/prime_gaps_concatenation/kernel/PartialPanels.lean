import PrimePanels
import SegmentedRough

namespace FiroozCount.Wheel30

def roughStrike {width lo hi : ℕ} (panel : PrimePanel width lo hi) (bits base : ℕ) :=
  bits &&& ((2^width-1) ^^^ (panel.bad base%2^width))

theorem start_six (base width : ℕ) :
    RoughTile (2^width-1) base width (6:ℕ).factorial := by
  intro i hi
  simp only [Nat.testBit_two_pow_sub_one,hi,decide_true,true_iff]
  exact ((value_coprime _).pow_right 4).coprime_dvd_right (by decide : (6:ℕ).factorial∣30^4)

theorem roughStrike_ok {bits width base a b : ℕ} (old : RoughTile bits base width a.factorial)
    (le : a≤b) (panel : PrimePanel width (a+1) (b+1)) :
    RoughTile (roughStrike panel bits base) base width b.factorial := by
  intro i hi
  have negBad : (panel.bad base).testBit i = false ↔
      ¬∃ p,a+1≤p ∧ p<b+1 ∧ p.Prime ∧ p∣value (base+i) := by
    rw [←panel.bad_ok base i hi];cases (panel.bad base).testBit i <;> decide
  simp only [roughStrike,Nat.testBit_and,Nat.testBit_xor,Nat.testBit_mod_two_pow,
    Nat.testBit_two_pow_sub_one,hi,decide_true,Bool.true_and,Bool.true_xor,Bool.and_eq_true,
    Bool.not_eq_true',negBad,old i hi,factorial_test]
  constructor
  · rintro ⟨prior,new⟩ p hp ub d
    by_cases small : p≤a
    · exact prior p hp small d
    · exact new ⟨p,by omega,by omega,hp,d⟩
  · intro all
    exact ⟨fun p hp bound=>all p hp (bound.trans le),fun ⟨p,_,ub,hp,d⟩=>all p hp (by omega) d⟩

end FiroozCount.Wheel30
namespace FiroozCount

structure CappedPhi (a : ℕ) where
  limit : ℕ
  access : PhiAccess a limit

def extraRough (select : ∀ a,Option (CappedPhi a)) (other : ℕ→ℕ→Option ℕ) (a x : ℕ) :=
  match select a with
  | none => other a x
  | some row => if x≤row.limit then some (row.access.get x) else other a x

theorem extraRough_ok (select : ∀ a,Option (CappedPhi a)) {other : ℕ→ℕ→Option ℕ}
    (valid : CacheSound other) : CacheSound (extraRough select other) := by
  intro p x v prime h
  unfold extraRough at h
  split at h
  · exact valid _ _ _ prime h
  · rename_i row _
    split at h
    · rename_i fit;simp only [Option.some.injEq] at h;rw [←h,row.access.sound _ fit]
    · exact valid _ _ _ prime h

end FiroozCount
#print axioms FiroozCount.Wheel30.roughStrike_ok
#print axioms FiroozCount.extraRough_ok
