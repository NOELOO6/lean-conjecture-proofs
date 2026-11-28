module

public import Conjectures.HannaTernary

/-! # Ternary descent for Hanna's normalized Catalan coefficient -/

@[expose] public section

namespace Conjectures.Hanna.Ternary
open PowerSeries
open scoped PowerSeries
noncomputable section

theorem triple_pow (g : R) (k : ℕ) : g^(3*k)=E (g^k) := by
  rw [mul_comm,pow_mul,cube]

private theorem take_digit {g g₀ g₁ g₂ : R} (hg : g=digits g₀ g₁ g₂)
    (p : R) (k i : ℕ) (hi : i<3) :
    coeff (3*k+i) (g*E p)=
      if i=0 then coeff k (g₀*p) else if i=1 then coeff k (g₁*p) else coeff k (g₂*p) := by
  rw [hg,digits_mul,extract _ _ _ _ _ hi]

/-- If the multiplier is divisible by three, each positive index eventually
has a nonzero ternary digit while the corresponding power has only multiples
of three as exponents. -/
theorem sparse (g : R) {L : ℕ} (hL : 3 ∣ L) (k : ℕ) (hk : 0<k) :
    coeff k (g^(k*L))=0 := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases h : 3 ∣ k
    · obtain ⟨s,rfl⟩ := h
      rw [Nat.mul_assoc,triple_pow,coeff_expand_mul]
      exact ih s (by omega) (by omega)
    · obtain ⟨t,ht⟩ := hL
      rw [show k*L=3*(k*t) by rw [ht]; ac_rfl,triple_pow]
      exact coeff_expand_of_not_dvd _ _ _ h

/-- For multipliers ending in ternary digit one, a zero digit reduces
the index. Digits one and two pick a vanishing section of A or A F. -/
theorem a_descent (c : R) {L : ℕ} (hL : L%3=1) (k : ℕ) (hk : 0<k) :
    coeff k (a c*(f c)^(k*L-1))=0 := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    let s := k/3
    have hs : k%3 + 3*s = k := Nat.mod_add_div k 3
    have ht : k*L%3=k%3 := by rw [Nat.mul_mod,hL,mul_one,Nat.mod_mod]
    have hpos : 0<L := by omega
    rcases (show k%3=0 ∨ k%3=1 ∨ k%3=2 by omega) with h|h|h
    · have hks : k=3*s := by omega
      have hp : 0<s*L := Nat.mul_pos (by omega) hpos
      have he : k*L-1=2+3*(s*L-1) := by rw [hks,Nat.mul_assoc]; omega
      rw [he,pow_add,← mul_assoc,triple_pow,hks]
      simpa only [Nat.add_zero,↓reduceIte] using
        (take_digit (af_sq_digits c) ((f c)^(s*L-1)) s 0 (by decide)).trans
          (by simpa using ih s (by omega) (by omega))
    · let t := (k*L)/3
      have ht' : k*L%3+3*t=k*L := Nat.mod_add_div _ _
      have he : k*L-1=3*t := by omega
      rw [he,triple_pow,show k=3*s+1 by omega]
      simpa using take_digit (a_digits c) ((f c)^t) s 1 (by decide)
    · let t := (k*L)/3
      have ht' : k*L%3+3*t=k*L := Nat.mod_add_div _ _
      have he : k*L-1=1+3*t := by omega
      rw [he,pow_add,pow_one,← mul_assoc,triple_pow,show k=3*s+2 by omega]
      simpa using take_digit (af_digits c) ((f c)^t) s 2 (by decide)

/-- When n+1 is divisible by three, the original (undifferentiated)
coefficient vanishes in the residue field. -/
theorem raw_vanish (c : R) (n : ℕ) (hn : n%3=2) :
    coeff (n+1) ((f c)^expnt n)=0 := by
  let k := (n+1)/3
  let L := 2*n-1
  have hk : n+1=3*k := by dsimp [k]; omega
  have hL : 3∣L := by dsimp [L]; omega
  have hD : expnt n=1+(n+1)*L := by
    have h : 2*n-1+1=2*n := by omega
    dsimp [expnt,L]
    have h' := congrArg (fun y : ℕ => n*y) h
    nlinarith only [h,h']
  rw [hD,pow_add,pow_one,hk,Nat.mul_assoc,triple_pow]
  have h := take_digit (f_digits c) ((f c)^(k*L)) k 0 (by decide)
  simpa using h.trans (by simpa using sparse (f c) hL k (by omega))

/-- In the other two classes, the derivative coefficient vanishes. -/
theorem differentiated_vanish (c : R) (hc : c=1+X*c^2) (n : ℕ)
    (hn : 0<n) (hr : n%3≠2) :
    coeff n ((f c)^(expnt n-1)*derivative (ZMod 3) (f c))=0 := by
  rw [deriv_f,mul_comm]
  let k := n/3
  have hk : n%3+3*k=n := Nat.mod_add_div n 3
  let L := 2*n+1
  have hD : expnt n=n*L := rfl
  rcases (show n%3=0 ∨ n%3=1 by omega) with r|r
  · have hn' : n=3*k := by omega
    have hL : L%3=1 := by dsimp [L]; omega
    have hp : 0<k*L := Nat.mul_pos (by omega) (by dsimp [L]; omega)
    have he : expnt n-1=2+3*(k*L-1) := by rw [hD,hn',Nat.mul_assoc]; omega
    rw [he,pow_add,← mul_assoc,triple_pow,hn']
    have h := take_digit (bf_sq_digits c hc) ((f c)^(k*L-1)) k 0 (by decide)
    simpa using h.trans (by simpa using a_descent c hL k (by omega))
  · have hd : expnt n%3=0 := by rw [hD,Nat.mul_mod,r]; dsimp [L]; omega
    let t := expnt n/3
    have ht : expnt n%3+3*t=expnt n := Nat.mod_add_div _ _
    have hp : 0<expnt n := Nat.mul_pos hn (by omega)
    have he : expnt n-1=2+3*(t-1) := by omega
    rw [he,pow_add,← mul_assoc,triple_pow,show n=3*k+1 by omega]
    simpa using take_digit (bf_sq_digits c hc) ((f c)^(t-1)) k 1 (by decide)

end
end Conjectures.Hanna.Ternary
