import PrimeSegment
namespace FiroozCount
open Finset

def flags : List ℕ → ℕ
  | [] => 0
  | p::ps => (1 <<< p) ||| flags ps

theorem flags_spec (ps : List ℕ) (j : ℕ) : (flags ps).testBit j ↔ j∈ps := by
  induction ps with
  | nil => simp [flags]
  | cons p ps ih =>
    rw [flags,Nat.testBit_or,Bool.or_eq_true,ih,List.mem_cons]
    have eq : ((1 <<< p : ℕ).testBit j) ↔ j=p := by
      rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_two_pow]; simp [eq_comm]
    rw [eq]

/-- Bit i encodes primality of base+i as long as it lies below the sieve square. -/
def primeBits (width base : ℕ) (rows : List (ℕ×ℕ)) (small : ℕ) :=
  let bad := mark base rows ||| (3 >>> base)
  ((2^width-1) ^^^ (bad%2^width)) ||| ((small >>> base)%2^width)

theorem bits_spec {base width y i : ℕ} (seven : 7≤y) (ix : i<width) (cap : base+i<(y+1)^2) :
    (primeBits width base (rowsOf width y) (flags (listPrimes y))).testBit i ↔ (base+i).Prime := by
  have twoBits (j : ℕ) : (3:ℕ).testBit j ↔ j<2 := by
    have e : (3:ℕ)=2^2-1 := by decide
    rw [e,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
  have mask := mark_spec (base:=base) (width:=width) (i:=i) ix (listPrimes y)
    (fun p h => ((mem_listPrimes seven).mp h).1.pos)
  change (mark base (rowsOf width y)).testBit i ↔ _ at mask
  have low : (flags (listPrimes y)).testBit (base+i) ↔ (base+i).Prime ∧ base+i≤y :=
    (flags_spec _ _).trans (mem_listPrimes seven)
  have cond : ¬((mark base (rowsOf width y)).testBit i = true ∨ (3:ℕ).testBit (base+i) = true) ∨
      (flags (listPrimes y)).testBit (base+i) = true ↔ (base+i).Prime := by
    rw [low,twoBits,mask]
    constructor
    · rintro (good | ⟨hp,_⟩)
      · by_contra hn
        have hl : 2≤base+i := by by_contra! h; exact good (Or.inr h)
        have hp := Nat.minFac_prime (by omega : base+i≠1)
        have sq := Nat.minFac_sq_le_self (by omega : 0<base+i) hn
        have le : (base+i).minFac ≤ y := by
          by_contra! h
          exact cap.not_ge ((Nat.pow_le_pow_left h 2).trans sq)
        exact good (Or.inl ⟨_,(mem_listPrimes seven).mpr ⟨hp,le⟩,Nat.minFac_dvd _⟩)
      · exact hp
    · intro hp
      by_cases h : base+i≤y
      · exact Or.inr ⟨hp,h⟩
      left
      rintro (⟨p,hp',d⟩ | lt)
      · obtain ⟨prime,le⟩ := (mem_listPrimes seven).mp hp'
        exact h ((Nat.prime_dvd_prime_iff_eq prime hp).mp d ▸ le)
      · exact hp.two_le.not_gt lt
  simpa only [primeBits,Nat.testBit_or,Nat.testBit_xor,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,
    Nat.testBit_two_pow_sub_one,ix,decide_true,Bool.true_and,Bool.true_xor,Bool.or_eq_true,
    Bool.not_eq_true',Bool.or_eq_false_iff,Bool.not_eq_true,not_or,Bool.not_eq_true'] using cond

end FiroozCount
#print axioms FiroozCount.bits_spec
