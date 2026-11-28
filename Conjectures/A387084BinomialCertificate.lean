import Conjectures.A387084Certificate

/-! # A polynomial certificate for the binomial recurrence

The operators are written in ascending powers of 8X d/dX. The listed
polynomials are integer coefficient lists in ascending degree. Lean checks
each derivative and each cancellation using exact coefficient arithmetic.
-/

namespace A387084.BinomialCertificate
open A387084 A387084.Certificate Conjectures.IntegerPolynomial
noncomputable section

private def d0 : Coeffs :=
  [-1, 0, 5]

private theorem basis0 : basis 0 0=value d0 := seed_value.symm

private def d1 : Coeffs :=
  [0, 0, 10, 0, -60, 0, 50]

private theorem basis1 : basis 0 1=value d1 := by
  rw [show basis 0 1=step 0 (basis 0 0) by rfl,basis0,← step_value]
  exact value_eq (by decide +kernel)

private def d2 : Coeffs :=
  [0, 0, 20, 0, -360, 0, 1840, 0, -3000, 0, 1500]

private theorem basis2 : basis 0 2=value d2 := by
  rw [show basis 0 2=step 0 (basis 0 1) by rfl,basis1,← step_value]
  exact value_eq (by decide +kernel)

private def d3 : Coeffs :=
  [0, 0, 40, 0, -1680, 0, 19880, 0, -97440, 0, 214200, 0, -210000, 0, 75000]

private theorem basis3 : basis 0 3=value d3 := by
  rw [show basis 0 3=step 0 (basis 0 2) by rfl,basis2,← step_value]
  exact value_eq (by decide +kernel)

private def d4 : Coeffs :=
  [0, 0, 80, 0, -7200, 0, 160000, 0, -1528800, 0, 7415520, 0, -19269600, 0, 26880000, 0,
    -18900000, 0, 5250000]

private theorem basis4 : basis 0 4=value d4 := by
  rw [show basis 0 4=step 0 (basis 0 3) by rfl,basis3,← step_value]
  exact value_eq (by decide +kernel)

def c0 : List ℤ :=
  [0, -12288, 11264, -3072, 256]

def c1 : List ℤ :=
  [-491520, -640000, -280000, -50000, -3125]

private def v0 : Coeffs :=
  [0, 0, 0, 0, 0, 0, 0, 0, -125829120, 0, 1257246720, 0, -4287897600, 0, 6650880000, 0,
    -4838400000, 0, 1344000000]

private theorem block0 : combine (basis 0) 0 c0=value v0 := by
  have h := @value_eq (add (scale (0) d0) (add (scale (-12288) d1) (add (scale (11264) d2) (add (scale (-3072) d3) (add (scale (256) d4) ([])))))) v0 (by decide +kernel)
  simp only [value_add,value_scale,show value []=0 by rfl] at h
  simpa only [c0,combine,Nat.reduceAdd,basis0,basis1,basis2,basis3,basis4] using h

private def v1 : Coeffs :=
  [491520, 0, -16707600, 0, 245700000, 0, -2041200000, 0, 10489500000, 0, -34303500000, 0,
    70717500000, 0, -87750000000, 0, 59062500000, 0, -16406250000]

private theorem block1 : combine (basis 0) 0 c1=value v1 := by
  have h := @value_eq (add (scale (-491520) d0) (add (scale (-640000) d1) (add (scale (-280000) d2) (add (scale (-50000) d3) (add (scale (-3125) d4) ([])))))) v1 (by decide +kernel)
  simp only [value_add,value_scale,show value []=0 by rfl] at h
  simpa only [c1,combine,Nat.reduceAdd,basis0,basis1,basis2,basis3,basis4] using h

private def carry0 : Coeffs :=
  [491520, 0, -4419600, 0, 12330000, 0, -13650000, 0, 5250000]

private theorem cancel0 : value v0 = numerator*value carry0 := by
  have h := @value_eq v0 (add (mul num carry0) (scale (-1) ([]))) (by decide +kernel)
  simpa [value_add,value_mul,value_scale,num_value,den_value,sub_eq_add_neg,show value [] = 0 by rfl] using h

private theorem cancel1 : value v1 = 0 - denominator*value carry0 := by
  have h := @value_eq v1 (add ([]) (scale (-1) (mul den carry0))) (by decide +kernel)
  simpa [value_add,value_mul,value_scale,num_value,den_value,sub_eq_add_neg,show value [] = 0 by rfl] using h

theorem certificate :
    numerator^0*denominator^1*combine (basis 0) 0 c0 +
    numerator^1*denominator^0*combine (basis 0) 0 c1 = 0 := by
  rw [block0,block1,cancel0,cancel1]
  ring

end
end A387084.BinomialCertificate
