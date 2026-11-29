/-
Mathar’s recurrence for Manyama’s quartic series

Do the coefficients of Manyama’s quartic series satisfy Mathar’s six-term recurrence at
every claimed index?

R. J. Mathar conjectured a six-term recurrence for this series in February 2026. The
proof constructs the unique solution with zero constant coefficient of Manyama’s quartic,
verifies the square root relating A(x) and A(−x), and proves the recurrence for every n ≥
5, including the initial case with a(0) = 0.

An odd parameter t gives x = t(1−4t²)/(1+t²)² and A = (t+t²)/(1+t²). In this variable the
differential equation reduces to integer polynomial identities. Its low-degree residual
is 171245697000x³ − 151822515600x⁴, which contributes zero to every coefficient in the
stated recurrence.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A392211.md
-/

import Conjectures.A392211RecurrenceCertificate

/-! # Mathar’s five-shift recurrence for Manyama’s A392211 -/

namespace A392211
open PowerSeries RecurrenceCertificate
open scoped PowerSeries
noncomputable section

/-- The six coefficients printed in OEIS A392211. -/
def p0 (n : ℚ) := 3840*n*(7977321*n-32086520)*(n-1)*(n-2)
def p1 (n : ℚ) := -64*(n-1)*(n-2)*(953294144*n^2-8954569952*n+20118837885)
def p2 (n : ℚ) := -15*(n-2)*(75138386499*n^3-602776477876*n^2
  +1515217257713*n-1239100034728)
def p3 (n : ℚ) := 8*(280596173198*n^4-4319298738497*n^3+24426073694308*n^2
  -60489429217342*n+55587559491135)
def p4 (n : ℚ) := 24000*(2*n-9)*(15954642*n^3-135968929*n^2+388189337*n-380277463)
def p5 (n : ℚ) := -12800*(29790442*n-101087659)*(n-5)*(2*n-9)*(2*n-11)

def recurrenceAt (S : ℚ⟦X⟧) (n : ℕ) : Prop :=
  p0 n*coeff n S + p1 n*coeff (n-1) S + p2 n*coeff (n-2) S + p3 n*coeff (n-3) S
    + p4 n*coeff (n-4) S + p5 n*coeff (n-5) S=0

private theorem differential :
    combine (iter F) 0 c0 + X*combine (iter F) 0 c1 + X^2*combine (iter F) 0 c2 +
      X^3*(combine (iter F) 0 c3-171245697000) +
      X^4*(combine (iter F) 0 c4+151822515600) + X^5*combine (iter F) 0 c5=0 := by
  have h := congrArg ev certificate
  simp only [map_add,map_zero] at h
  rw [← clear_corrected 0 5 c0 0 (by decide),← clear_corrected 1 4 c1 0 (by decide),
    ← clear_corrected 2 3 c2 0 (by decide),← clear_corrected 3 2 c3 171245697000 (by decide),
    ← clear_corrected 4 1 c4 (-151822515600) (by decide),← clear_corrected 5 0 c5 0 (by decide)] at h
  apply mul_left_cancel₀ (a := (d^2)^5*(d*v^8))
    (mul_ne_zero (pow_ne_zero _ (pow_ne_zero _ d_ne)) (mul_ne_zero d_ne (pow_ne_zero _ v_ne)))
  rw [mul_zero]
  simpa only [Nat.reduceAdd,pow_zero,pow_one,one_mul,mul_add,mul_assoc,Int.cast_zero,
    Int.cast_neg,Int.cast_ofNat,sub_zero,sub_neg_eq_add] using h

/-- The claimed recurrence holds from n=5, with a(0)=0 as in the generating function. -/
theorem recurrence (m : ℕ) (hm : 5 ≤ m) : recurrenceAt F m := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hm
  rw [Nat.add_comm 5 n]
  change p0 _ * _ + _ + _ + _ + _ + _ = _
  rw [show n+5-1=n+4 by omega,show n+5-2=n+3 by omega,show n+5-3=n+2 by omega,
    show n+5-4=n+1 by omega,show n+5-5=n by omega]
  have shift (k l : ℕ) (S : ℚ⟦X⟧) (hk : n+5=l+k) :
      coeff (n+5) (X^k*S)=coeff l S := hk ▸ coeff_X_pow_mul S k l
  have shift₁ (S : ℚ⟦X⟧) : coeff (n+5) (X*S)=coeff (n+4) S := by
    simpa only [pow_one] using shift 1 (n+4) S rfl
  have h := congrArg (coeff (n+5)) differential
  simp only [map_add,map_zero,shift₁,shift 2 (n+3) _ rfl,shift 3 (n+2) _ rfl,
    shift 4 (n+1) _ rfl,shift 5 n _ rfl,map_sub,combine_coeff] at h
  rw [← map_ofNat (C (R := ℚ)) 171245697000, ← map_ofNat (C (R := ℚ)) 151822515600,
    coeff_C,coeff_C] at h
  simp only [Nat.add_eq_zero_iff,Nat.reduceEqDiff, and_false,↓reduceIte,
    c0,c1,c2,c3,c4,c5,combine,Nat.reduceAdd,Int.cast_ofNat,Int.cast_neg,
    Nat.cast_add,Nat.cast_ofNat,Nat.cast_one] at h
  simp only [p0,p1,p2,p3,p4,p5,Nat.cast_add,Nat.cast_ofNat]
  linear_combination h

theorem recurrence_of_quartic {S : ℚ⟦X⟧} (hc : constantCoeff S=0) (hs : quartic S=0)
    (n : ℕ) (hn : 5 ≤ n) : recurrenceAt S n := unique_quartic hc hs ▸ recurrence n hn

#print axioms recurrence
#print axioms recurrence_of_quartic
end
end A392211
