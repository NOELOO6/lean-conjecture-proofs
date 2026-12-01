module
public import PackedCoordinates
@[expose] public section
namespace FiroozCapsule.Packed

def badBits (n a : ℕ) :=
  (((a &&& ((2^18-1)*unit64 n)) + (2^63-2)*unit64 n) &&& ((2^63)*unit64 n)) >>> 63

private theorem scale_next (n c : ℕ) : c*unit64 (n+1)=c+2^64*(c*unit64 n) := by
  rw [unit64_succ]
  ring

private theorem lowBit (v : ℕ) (size : v<2^18) :
    (v+(2^63-2)) &&& 2^63 = (if v<2 then 0 else 1)*2^63 := by
  rw [Nat.and_two_pow,Nat.testBit_eq_decide_div_mod_eq]
  by_cases h : v<2
  · have m : (v+(2^63-2))/2^63=0 := by omega
    rw [if_pos h,m]; rfl
  · have m : (v+(2^63-2))/2^63=1 := by omega
    rw [if_neg h,m]; rfl

theorem bad_next (n a : ℕ) :
    badBits (n+1) a = (if a%2^18<2 then 0 else 1)+2^64*badBits n (a>>>64) := by
  unfold badBits
  rw [scale_next n (2^18-1),splitMask _ _ _ (by decide),Nat.and_two_pow_sub_one_eq_mod,
    Nat.mod_mod_of_dvd _ (by decide : 2^18 ∣ 2^64),scale_next n (2^63-2),scale_next n (2^63)]
  let upper:=((a>>>64) &&& ((2^18-1)*unit64 n))+(2^63-2)*unit64 n
  have regroup (l x c y : ℕ) : l+2^64*x+(c+2^64*y) = (l+c)+2^64*(x+y) := by ring
  rw [regroup,splitMask _ _ _ (by decide)]
  have high : (a%2^18+(2^63-2)+2^64*upper)>>>64=upper := by
    rw [Nat.shiftRight_eq_div_pow];omega
  rw [high,Nat.add_mul_mod_self_left,show (a%2^18+(2^63-2))%2^64=a%2^18+(2^63-2) by omega,lowBit _ (Nat.mod_lt _ (by decide))]
  change (((if a%2^18<2 then 0 else 1)*2^63 + 2^64*(upper &&& (2^63*unit64 n)))>>>63)=_
  have hi : ∃ t,upper &&& (2^63*unit64 n)=t*2^63 := by
    refine ⟨(upper &&& (2^63*unit64 n))/2^63,?_⟩
    rw [Nat.div_mul_cancel]
    apply Nat.dvd_of_mod_eq_zero
    rw [Nat.and_mod_two_pow,Nat.mul_mod_right,Nat.and_zero]
  obtain ⟨t,ht⟩:=hi
  change _ = _ + 2^64*((upper &&& (2^63*unit64 n))>>>63)
  rw [ht,Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,Nat.mul_div_cancel _ (by decide)]
  omega

theorem bad_as_encoding (n a : ℕ) : badBits n a =
    encode n (fun i=>if field a i%2^18<2 then 0 else 1) := by
  induction n generalizing a with
  | zero => simp [badBits,unit64_zero,encode]
  | succ n ih =>
    rw [bad_next,encode,ih]
    simp only [field_succ]
    have low : field a 0%2^18=a%2^18 := by
      simp only [field,Nat.mul_zero,Nat.shiftRight_zero,Nat.mod_mod_of_dvd _ (by decide : 2^18 ∣ 2^64)]
    rw [low]

end FiroozCapsule.Packed
#print axioms FiroozCapsule.Packed.bad_as_encoding
