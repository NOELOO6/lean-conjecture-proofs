import Conjectures.A387084Certificate

/-! # A polynomial certificate for the Mathar recurrence

The operators are written in ascending powers of 8X d/dX. The listed
polynomials are integer coefficient lists in ascending degree. Lean checks
each derivative and each cancellation using exact coefficient arithmetic.
-/

namespace A387084.RecurrenceCertificate
open A387084 A387084.Certificate Conjectures.IntegerPolynomial
noncomputable section

private def d0 : Coeffs :=
  [-1, 0, 5]

private theorem basis0 : basis 1 0=value d0 := seed_value.symm

private def d1 : Coeffs :=
  [1, 0, -1, 0, -25, 0, 25]

private theorem basis1 : basis 1 1=value d1 := by
  rw [show basis 1 1=step 1 (basis 1 0) by rfl,basis0,← step_value]
  exact value_eq (by decide +kernel)

private def d2 : Coeffs :=
  [-1, 0, 5, 0, -74, 0, 570, 0, -1125, 0, 625]

private theorem basis2 : basis 1 2=value d2 := by
  rw [show basis 1 2=step 1 (basis 1 1) by rfl,basis1,← step_value]
  exact value_eq (by decide +kernel)

private def d3 : Coeffs :=
  [1, 0, -1, 0, -247, 0, 4207, 0, -26085, 0, 67125, 0, -73125, 0, 28125]

private theorem basis3 : basis 1 3=value d3 := by
  rw [show basis 1 3=step 1 (basis 1 2) by rfl,basis2,← step_value]
  exact value_eq (by decide +kernel)

private def d4 : Coeffs :=
  [-1, 0, 5, 0, -740, 0, 25476, 0, -312510, 0, 1804870, 0, -5342100, 0, 8212500, 0, -6215625, 0,
    1828125]

private theorem basis4 : basis 1 4=value d4 := by
  rw [show basis 1 4=step 1 (basis 1 3) by rfl,basis3,← step_value]
  exact value_eq (by decide +kernel)

private def d5 : Coeffs :=
  [1, 0, -1, 0, -2245, 0, 140725, 0, -2962950, 0, 30006150, 0, -167163930, 0, 540560250, 0,
    -1027624875, 0, 1124296875, 0, -652640625, 0, 155390625]

private theorem basis5 : basis 1 5=value d5 := by
  rw [show basis 1 5=step 1 (basis 1 4) by rfl,basis4,← step_value]
  exact value_eq (by decide +kernel)

def c0 : List ℤ :=
  [0, -239767388160, 127875940352, 223782895616, -127875940352, 15984492544]

def c1 : List ℤ :=
  [-362528290897920, -426550726164480, -199343882240000, -78454353920000, 3596288000000,
    -1005260800000]

def c2 : List ℤ :=
  [10236862464000000, 16355720192000000, 9217640000000000, 1686493000000000, 230755000000000,
    16756875000000]

def c3 : List ℤ :=
  [-283776000000000000, -375485600000000000, -170325000000000000, -33222265625000000,
    -2932617187500000, -76019287109375]

def c4 : List ℤ :=
  [-120000000000000000, -171250000000000000, -87890625000000000, -20751953125000000,
    -2288818359375000, -95367431640625]

private def v0 : Coeffs :=
  [0, 0, 0, 0, 0, 0, 0, 0, -13379979328880640, 0, 263934981816975360, 0, -2005268655998238720, 0,
    7596694019506176000, 0, -15631233260716032000, 0, 17737541812224000000, 0,
    -10432129204224000000, 0, 2483840286720000000]

private theorem block0 : combine (basis 1) 0 c0=value v0 := by
  have h := @value_eq (add (scale (0) d0) (add (scale (-239767388160) d1) (add (scale (127875940352) d2) (add (scale (223782895616) d3) (add (scale (-127875940352) d4) (add (scale (15984492544) d5) ([]))))))) v0 (by decide +kernel)
  simp only [value_add,value_scale,show value []=0 by rfl] at h
  simpa only [c0,combine,Nat.reduceAdd,basis0,basis1,basis2,basis3,basis4,basis5] using h

private def v1 : Coeffs :=
  [52265544253440, 0, -2285369084805120, 0, 44388998234112000, 0, -504193540964352000, 0,
    4125405214003200000, 0, -29064012464640000000, 0, 154568590508544000000, 0,
    -516076042867200000000, 0, 1010677826342400000000, 0, -1123637112000000000000, 0,
    656074036800000000000, 0, -156208104000000000000]

private theorem block1 : combine (basis 1) 0 c1=value v1 := by
  have h := @value_eq (add (scale (-362528290897920) d0) (add (scale (-426550726164480) d1) (add (scale (-199343882240000) d2) (add (scale (-78454353920000) d3) (add (scale (3596288000000) d4) (add (scale (-1005260800000) d5) ([]))))))) v1 (by decide +kernel)
  simp only [value_add,value_scale,show value []=0 by rfl] at h
  simpa only [c1,combine,Nat.reduceAdd,basis0,basis1,basis2,basis3,basis4,basis5] using h

private def v2 : Coeffs :=
  [-1626287397000000, 0, 80367317253000000, 0, -1715940020175000000, 0, 20994849470175000000, 0,
    -176125042736250000000, 0, 1038258949256250000000, 0, -4157186165643750000000, 0,
    11000608592343750000000, 0, -18654068124140625000000, 0, 19261551181640625000000, 0,
    -10936217373046875000000, 0, 2603861279296875000000]

private theorem block2 : combine (basis 1) 0 c2=value v2 := by
  have h := @value_eq (add (scale (10236862464000000) d0) (add (scale (16355720192000000) d1) (add (scale (9217640000000000) d2) (add (scale (1686493000000000) d3) (add (scale (230755000000000) d4) (add (scale (16756875000000) d5) ([]))))))) v2 (by decide +kernel)
  simp only [value_add,value_scale,show value []=0 by rfl] at h
  simpa only [c2,combine,Nat.reduceAdd,basis0,basis1,basis2,basis3,basis4,basis5] using h

private def v3 : Coeffs :=
  [48249732275390625, 0, -1876384201025390625, 0, 32537889627685546875, 0, -331647631131591796875,
    0, 2199931967834472656250, 0, -9910536620178222656250, 0, 30803395240173339843750, 0,
    -66111499717712402343750, 0, 96347359119415283203125, 0, -90829437732696533203125, 0,
    49613275051116943359375, 0, -11812684535980224609375]

private theorem block3 : combine (basis 1) 0 c3=value v3 := by
  have h := @value_eq (add (scale (-283776000000000000) d0) (add (scale (-375485600000000000) d1) (add (scale (-170325000000000000) d2) (add (scale (-33222265625000000) d3) (add (scale (-2932617187500000) d4) (add (scale (-76019287109375) d5) ([]))))))) v3 (by decide +kernel)
  simp only [value_add,value_scale,show value []=0 by rfl] at h
  simpa only [c3,combine,Nat.reduceAdd,basis0,basis1,basis2,basis3,basis4,basis5] using h

private def v4 : Coeffs :=
  [18082122802734375, 0, -858799896240234375, 0, 17818714141845703125, 0, -213412891387939453125,
    0, 1638039207458496093750, 0, -8440535545349121093750, 0, 29686577796936035156250, 0,
    -70932412147521972656250, 0, 112228381633758544921875, 0, -111405551433563232421875, 0,
    62240660190582275390625, 0, -14819204807281494140625]

private theorem block4 : combine (basis 1) 0 c4=value v4 := by
  have h := @value_eq (add (scale (-120000000000000000) d0) (add (scale (-171250000000000000) d1) (add (scale (-87890625000000000) d2) (add (scale (-20751953125000000) d3) (add (scale (-2288818359375000) d4) (add (scale (-95367431640625) d5) ([]))))))) v4 (by decide +kernel)
  simp only [value_add,value_scale,show value []=0 by rfl] at h
  simpa only [c4,combine,Nat.reduceAdd,basis0,basis1,basis2,basis3,basis4,basis5] using h

private def carry0 : Coeffs :=
  [52265544253440, 0, -978730478469120, 0, 6854350209024000, 0, -22820235804672000, 0,
    38239269120000000, 0, -31048003584000000, 0, 9702501120000000]

private def carry1 : Coeffs :=
  [-1626287397000000, 0, 39710132328000000, 0, -316614862725000000, 0, 1119085573800000000, 0,
    -1922442721875000000, 0, 1573597350000000000, 0, -491749171875000000]

private def carry2 : Coeffs :=
  [48249732275390625, 0, -670140894140625000, 0, 3721934205322265625, 0, -10751887119140625000, 0,
    16823730926513671875, 0, -13339313964843750000, 0, 4168535614013671875]

private def carry3 : Coeffs :=
  [18082122802734375, 0, -406746826171875000, 0, 3129512786865234375, 0, -10885711669921875000, 0,
    18578052520751953125, 0, -15174865722656250000, 0, 4742145538330078125]

private theorem cancel0 : value v0 = numerator*value carry0 := by
  have h := @value_eq v0 (add (mul num carry0) (scale (-1) ([]))) (by decide +kernel)
  simpa [value_add,value_mul,value_scale,num_value,den_value,sub_eq_add_neg,show value [] = 0 by rfl] using h

private theorem cancel1 : value v1 = numerator*value carry1 - denominator*value carry0 := by
  have h := @value_eq v1 (add (mul num carry1) (scale (-1) (mul den carry0))) (by decide +kernel)
  simpa [value_add,value_mul,value_scale,num_value,den_value,sub_eq_add_neg,show value [] = 0 by rfl] using h

private theorem cancel2 : value v2 = numerator*value carry2 - denominator*value carry1 := by
  have h := @value_eq v2 (add (mul num carry2) (scale (-1) (mul den carry1))) (by decide +kernel)
  simpa [value_add,value_mul,value_scale,num_value,den_value,sub_eq_add_neg,show value [] = 0 by rfl] using h

private theorem cancel3 : value v3 = numerator*value carry3 - denominator*value carry2 := by
  have h := @value_eq v3 (add (mul num carry3) (scale (-1) (mul den carry2))) (by decide +kernel)
  simpa [value_add,value_mul,value_scale,num_value,den_value,sub_eq_add_neg,show value [] = 0 by rfl] using h

private theorem cancel4 : value v4 = 0 - denominator*value carry3 := by
  have h := @value_eq v4 (add ([]) (scale (-1) (mul den carry3))) (by decide +kernel)
  simpa [value_add,value_mul,value_scale,num_value,den_value,sub_eq_add_neg,show value [] = 0 by rfl] using h

theorem certificate :
    numerator^0*denominator^4*combine (basis 1) 0 c0 +
    numerator^1*denominator^3*combine (basis 1) 0 c1 +
    numerator^2*denominator^2*combine (basis 1) 0 c2 +
    numerator^3*denominator^1*combine (basis 1) 0 c3 +
    numerator^4*denominator^0*combine (basis 1) 0 c4 = 0 := by
  rw [block0,block1,block2,block3,block4,cancel0,cancel1,cancel2,cancel3,cancel4]
  ring

end
end A387084.RecurrenceCertificate
