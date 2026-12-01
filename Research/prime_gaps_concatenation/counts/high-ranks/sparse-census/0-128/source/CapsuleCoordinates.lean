module
public import FactorCapsule
@[expose] public section
namespace FiroozCapsule

def lowSlice (w : ℕ) (xs : List ℕ) := xs.map (fun x=>x%2^w)
def highSlice (w : ℕ) (xs : List ℕ) := xs.map (fun x=>x<<<w)

theorem low_read (w i : ℕ) (xs : List ℕ) : read (lowSlice w xs) i=if i<w then read xs i else 0 := by
  induction xs with
  | nil => simp [read,lowSlice]
  | cons p ps ih =>
    change ((p%2^w).testBit i).toNat+2*read (lowSlice w ps) i=_
    rw [ih,Nat.testBit_mod_two_pow]
    by_cases h : i<w <;> simp [h,read]

theorem high_read (w i : ℕ) (xs : List ℕ) : read (highSlice w xs) i=if w≤i then read xs (i-w) else 0 := by
  induction xs with
  | nil => simp [read,highSlice]
  | cons p ps ih =>
    change ((p<<<w).testBit i).toNat+2*read (highSlice w ps) i=_
    rw [ih,Nat.testBit_shiftLeft]
    by_cases h : w≤i <;> simp [h,read]

def nextCoords (k : ℕ) (old : List ℕ) :=
  let width:=8*k
  let upper:=add old (broadcast (2^width-1) 48 (30*k)) 0
  add (lowSlice width old) (highSlice width upper) 0

theorem shift_wheel (k i : ℕ) : wheel (8*k+i)=30*k+wheel i := by
  unfold wheel
  rw [Nat.mul_add_div (by decide : 0<8), Nat.mul_add_mod]
  omega

theorem double_coords {k : ℕ} {old next : List ℕ}
    (good : ∀ i<8*k,read old i=wheel i) (bound : 30*k<2^48)
    (test : same next (nextCoords k old)=true) (i : ℕ) (fit : i<8*(2*k)) :
    read next i=wheel i := by
  rw [same_read test i,nextCoords,read_add,low_read,high_read]
  simp only [Nat.zero_testBit,Bool.toNat_false,Nat.add_zero]
  by_cases side : i<8*k
  · rw [if_pos side,if_neg (by omega : ¬8*k≤i),Nat.add_zero,good _ side]
  · have off : i-8*k<8*k := by omega
    have active : (2^(8*k)-1).testBit (i-8*k)=true := by simp [Nat.testBit_two_pow_sub_one,off]
    rw [if_neg side,if_pos (by omega : 8*k≤i),Nat.zero_add,read_add,read_broadcast active _ _ bound,good _ off]
    simp only [Nat.zero_testBit,Bool.toNat_false,Nat.add_zero]
    conv_rhs => rw [show i=8*k+(i-8*k) by omega,shift_wheel]
    omega

end FiroozCapsule
#print axioms FiroozCapsule.double_coords
