import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
namespace FiroozArithmetic

def powerLoop : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ
  | 0,_,_,m,r => r%m
  | k+1,a,n,m,r => if n=0 then r%m else
    powerLoop k (a*a%m) (n/2) m (if n%2=1 then r*a%m else r)

theorem powerLoop_lt {k a n m r : ℕ} (hm : 0 < m) : powerLoop k a n m r < m := by
  induction k generalizing a n r with
  | zero => exact Nat.mod_lt _ hm
  | succ k ih => rw [powerLoop]; split <;> first | exact Nat.mod_lt _ hm | apply ih

theorem powerLoop_cast {k a n m r : ℕ} (hn : n < 2^k) :
    (powerLoop k a n m r : ZMod m) = (r : ZMod m) * (a : ZMod m)^n := by
  induction k generalizing a n r with
  | zero =>
    have z : n=0 := by simpa using hn
    subst n
    simp [powerLoop,ZMod.natCast_mod]
  | succ k ih =>
    rw [powerLoop]
    split
    · rename_i h; simp [h,ZMod.natCast_mod]
    · have hlt : n/2 < 2^k := by rw [pow_succ] at hn; omega
      rw [ih hlt,ZMod.natCast_mod,Nat.cast_mul,←pow_two,←pow_mul]
      by_cases odd : n%2=1
      · rw [if_pos odd,ZMod.natCast_mod,Nat.cast_mul]
        calc
          _ = (r:ZMod m) * (a:ZMod m)^(2*(n/2)+1) := by rw [pow_succ]; ring
          _ = _ := by rw [show 2*(n/2)+1 = n by omega]
      · rw [if_neg odd, show 2*(n/2)=n by omega]
end FiroozArithmetic
#print axioms FiroozArithmetic.powerLoop_cast
