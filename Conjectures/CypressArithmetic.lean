import Conjectures.CypressEncoding
import Conjectures.CypressDuality

namespace Conjectures.KurkovCypress

lemma read_no_one (w : List Bool) (hw : true ∉ w) : readLow w = 0 := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp_all [readLow]

/-- Erasing the least significant one subtracts precisely the corresponding power of two. -/
lemma first_one_value (w : List Bool) (hw : true ∈ w) :
    ∃ j k : ℕ, readLow w = 2^j*(2*k+1) ∧ readLow (clearFirst w) = 2^j*(2*k) := by
  induction w with
  | nil => simp at hw
  | cons b w ih =>
    cases b
    · obtain ⟨j,k,h,h'⟩ := ih (by simpa using hw)
      exact ⟨j+1,k,by simp [readLow,h,pow_succ];ring,by simp [readLow,clearFirst,h',pow_succ];ring⟩
    · exact ⟨0,readLow w,by simp [readLow,Nat.add_comm],by simp [readLow,clearFirst]⟩

/-- The bit recurrence evaluates the original integer sequence on every binary representation. -/
theorem integer_sequence (a : ℕ → ℕ) (h0 : a 0 = 1) (ho : ∀ k, a (2*k+1)=a k)
    (he : ∀ j k : ℕ, a (2*(2^j*(2*k+1))) = a (2^j*(2*k+1)) + a (2^j*(2*k)))
    (d : ℕ) (w : List Bool) (hw : w.length ≤ d) : a (readLow w) = aBits d w := by
  induction d generalizing w with
  | zero =>
    have : w = [] := List.length_eq_zero_iff.mp (by omega)
    subst w; exact h0
  | succ d ih =>
    cases w with
    | nil => exact h0
    | cons b w =>
      have hlen : w.length ≤ d := by simpa using hw
      cases b
      · by_cases h : true ∈ w
        · obtain ⟨j,k,hv,hc⟩ := first_one_value w h
          simp only [readLow,Bool.toNat_false,Nat.zero_add,aBits,if_pos h]
          rw [←ih w hlen,←ih (clearFirst w) (by simpa [clear_length] using hlen),hv,hc,he]
        · simp only [readLow,Bool.toNat_false,Nat.zero_add,aBits,if_neg h,Nat.add_zero]
          rw [←ih w hlen,read_no_one w h,Nat.mul_zero]
      · change a (1+2*readLow w) = aBits d w
        rw [Nat.add_comm,ho,ih w hlen]

end Conjectures.KurkovCypress
