import Conjectures.A392211Certificate

/-!
# The polynomial certificate for Mathar’s A392211 recurrence

Each cᵢ is the coefficient list of the ith shift as a polynomial in X d/dX.
Below degree five the differential identity has residual terms in degrees
three and four. The corresponding blocks subtract these terms explicitly.
-/

namespace A392211.RecurrenceCertificate
open A392211 A392211.Certificate Conjectures.IntegerPolynomial
noncomputable section

private def vp0 : Coeffs :=
  [1]

private theorem vp0_value : value vp0=pv^0 := by simp [vp0,value]

private def vp2 : Coeffs :=
  [1, 0, -30, 0, 233, 0, -120, 0, 16]

private theorem vp2_value : value vp2=pv^2 := by
  have h := @value_eq vp2 (mul vn vn) (by decide +kernel)
  simp only [value_mul,vv_value] at h
  rw [h]
  ring

private def vp4 : Coeffs :=
  [1, 0, -60, 0, 1366, 0, -14220, 0, 61521, 0, -56880, 0, 21856, 0, -3840, 0, 256]

private theorem vp4_value : value vp4=pv^4 := by
  have h := @value_eq vp4 (mul vp2 vp2) (by decide +kernel)
  simp only [value_mul,vp2_value,vp2_value] at h
  rw [h]
  ring

private def vp6 : Coeffs :=
  [1, 0, -90, 0, 3399, 0, -69300, 0, 813615, 0, -5380650, 0, 17790905, 0, -21522600, 0,
    13017840, 0, -4435200, 0, 870144, 0, -92160, 0, 4096]

private theorem vp6_value : value vp6=pv^6 := by
  have h := @value_eq vp6 (mul vp4 vp2) (by decide +kernel)
  simp only [value_mul,vp4_value,vp2_value] at h
  rw [h]
  ring

private def vp8 : Coeffs :=
  [1, 0, -120, 0, 6332, 0, -192360, 0, 3695398, 0, -46345320, 0, 377153084, 0, -1907683800, 0,
    5462672545, 0, -7630735200, 0, 6034449344, 0, -2966100480, 0, 946021888, 0, -196976640, 0,
    25935872, 0, -1966080, 0, 65536]

private theorem vp8_value : value vp8=pv^8 := by
  have h := @value_eq vp8 (mul vp6 vp2) (by decide +kernel)
  simp only [value_mul,vp6_value,vp2_value] at h
  rw [h]
  ring

private def p0 : Coeffs :=
  [0, 1, 1]

private theorem basis0 : basis 0=value p0 := ff_value.symm

def s0 : Coeffs :=
  [0, 1, 1, -120, -120, 6332, 6332, -192360, -192360, 3695398, 3695398, -46345320, -46345320,
    377153084, 377153084, -1907683800, -1907683800, 5462672545, 5462672545, -7630735200,
    -7630735200, 6034449344, 6034449344, -2966100480, -2966100480, 946021888, 946021888,
    -196976640, -196976640, 25935872, 25935872, -1966080, -1966080, 65536, 65536]

theorem scaled0 : scaled 0=value s0 := by
  have h := @value_eq (mul vp8 p0) s0 (by decide +kernel)
  simpa only [scaled,Nat.reduceMul,Nat.reduceSub,basis0,value_mul,vp8_value] using h

private def p1 : Coeffs :=
  [0, 1, 2, -20, -38, 83, 128, -80, -32, 16]

private theorem basis1 : basis 1=value p1 := by
  rw [show basis 1=step 0 (basis 0) by rfl,basis0,← step_value]
  exact value_eq (by decide +kernel)

def s1 : Coeffs :=
  [0, 1, 2, -110, -218, 5282, 10346, -144830, -279314, 2488948, 4698582, -27678210, -50657838,
    198532334, 346406830, -890132650, -1433858470, 2363584795, 3293311120, -3560530600,
    -3827750080, 3176517344, 2525284608, -1771405440, -1017526272, 637170688, 256815104,
    -148305920, -39796736, 21635072, 3473408, -1802240, -131072, 65536]

theorem scaled1 : scaled 1=value s1 := by
  have h := @value_eq (mul vp6 p1) s1 (by decide +kernel)
  simpa only [scaled,Nat.reduceMul,Nat.reduceSub,basis1,value_mul,vp6_value] using h

private def p2 : Coeffs :=
  [0, 1, 4, -20, -108, 206, 1132, -2660, -7236, 12521, 18336, -17840, -7552, 5216, 4608, -1280,
    -1024, 256]

private theorem basis2 : basis 2=value p2 := by
  rw [show basis 2=step 2 (basis 1) by rfl,basis1,← step_value]
  exact value_eq (by decide +kernel)

def s2 : Coeffs :=
  [0, 1, 4, -80, -348, 2772, 13076, -56560, -279564, 799438, 3780652, -8619280, -33960916,
    69837284, 204272860, -378536400, -783261380, 1187071545, 1678534880, -1944597600,
    -1737007360, 1638110144, 1156435456, -817745920, -562419712, 274267648, 192651264,
    -67133440, -42008576, 11845632, 5111808, -1310720, -262144, 65536]

theorem scaled2 : scaled 2=value s2 := by
  have h := @value_eq (mul vp4 p2) s2 (by decide +kernel)
  simpa only [scaled,Nat.reduceMul,Nat.reduceSub,basis2,value_mul,vp4_value] using h

private def p3 : Coeffs :=
  [0, 1, 8, 40, -104, -591, 640, -8200, -25600, 106515, 265400, -599360, -1208408, 1988555,
    2427008, -2836640, -1781120, 1041840, 2437120, -1331200, 112640, 125184, -65536, 40960,
    -32768, 4096]

private theorem basis3 : basis 3=value p3 := by
  rw [show basis 3=step 4 (basis 2) by rfl,basis2,← step_value]
  exact value_eq (by decide +kernel)

def s3 : Coeffs :=
  [0, 1, 8, 10, -344, -1558, 5624, 18730, -69992, 210028, 1195128, -5633850, -15213672,
    45761894, 103599688, -215057170, -388408024, 623101795, 770618944, -941739880, -798577408,
    655023584, 816970752, -484291200, -292773888, 204356608, 11190272, -26900480, 2031616,
    -1957888, 2883584, 163840, -524288, 65536]

theorem scaled3 : scaled 3=value s3 := by
  have h := @value_eq (mul vp2 p3) s3 (by decide +kernel)
  simpa only [scaled,Nat.reduceMul,Nat.reduceSub,basis3,value_mul,vp2_value] using h

private def p4 : Coeffs :=
  [0, 1, 16, 280, 720, 1452, -11248, -128440, -120240, 736438, 1615024, -2364280, -9149584,
    18919244, 45328816, -108301320, -166613648, 300982545, 366063488, -393648480, -569721856,
    354689984, 590239744, -598750720, 503422976, -284682752, 339640320, -76226560, -37486592,
    34455552, -23592960, 4587520, -1048576, 65536]

private theorem basis4 : basis 4=value p4 := by
  rw [show basis 4=step 6 (basis 3) by rfl,basis3,← step_value]
  exact value_eq (by decide +kernel)

def s4 : Coeffs :=
  [0, 1, 16, 280, 720, 1452, -11248, -128440, -120240, 736438, 1615024, -2364280, -9149584,
    18919244, 45328816, -108301320, -166613648, 300982545, 366063488, -393648480, -569721856,
    354689984, 590239744, -598750720, 503422976, -284682752, 339640320, -76226560, -37486592,
    34455552, -23592960, 4587520, -1048576, 65536]

theorem scaled4 : scaled 4=value s4 := by
  have h := @value_eq (mul vp0 p4) s4 (by decide +kernel)
  simpa only [scaled,Nat.reduceMul,Nat.reduceSub,basis4,value_mul,vp0_value] using h

def weight : Coeffs :=
  [1, 0, -119, 0, 6212, 0, -186028, 0, 3503038, 0, -42649922, 0, 330807764, 0, -1530530716, 0,
    3554988745, 0, -2168062655, 0, -1596285856, 0, 3068348864, 0, -2020078592, 0, 749045248, 0,
    -171040768, 0, 23969792, 0, -1900544, 0, 65536]

theorem weight_value : value weight=pd*pv^8 := by
  have h := @value_eq weight (mul dn vp8) (by decide +kernel)
  simpa only [value_mul,dd_value,vp8_value] using h

end
end A392211.RecurrenceCertificate
