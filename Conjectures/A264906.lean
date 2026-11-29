/-
Taylor coefficients of polygon loop lengths

Which Taylor coefficients describe a polygon loop length, and where do the proposed
numerator and denominator formulas fail?

For every n-gon in the next-to-nearest-neighbor construction, the proof gives all
rational coefficients of the length of one loop. The printed cubic denominator is wrong
exactly when n is congruent to 4 modulo 32, beginning at n = 36, where the correct
denominator is 162 and the table gives 324. The proposed fifth-power numerator already
fails at n = 22, where the correct value is 3. The cubic numerator at n = 132 is −2, a
counterexample also independently submitted by xor2k.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A264906.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
public import Mathlib.Data.Rat.Lemmas

/-! # The polygon-loop Taylor coefficients in OEIS A264906

One loop of the next-to-nearest-neighbor construction comprises
n/gcd(n,4) arcs. The printed cubic denominator first fails at 36.
-/

@[expose] public section
namespace Conjectures.PolygonArcLength

/-- The oriented arc joins vertices four positions apart, so the
number of separate loops is gcd(n,4). Its radius for unit side length
is 2 cos(π/n), and its central angle is π(1-4/n). Replacing π by z
gives the power-series convention used in the entry. -/
noncomputable def lengthFunction (n : Nat) (z : ℝ) : ℝ :=
  ((n:ℝ)/n.gcd 4)*(2*Real.cos (z/n))*(z-4*z/n)

def scale (n : Nat) := (n-4)/n.gcd 4

/-- Rational coefficient of z^(2k+1) in one loop. -/
def coefficient (n k : Nat) : ℚ :=
  2*(scale n:ℚ)*(-1)^k/((2*k).factorial*(n:ℚ)^(2*k))

def printedDen (n : Nat) := n^2/((n-4)/(n-4).gcd 4).gcd n

private theorem scale_mul (n : Nat) : scale n*n.gcd 4 = n-4 := by
  exact Nat.div_mul_cancel (Nat.dvd_sub (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _))

theorem length_series {n : Nat} (hn : 5 ≤ n) (z : ℝ) :
    HasSum (fun k => (coefficient n k:ℝ)*z^(2*k+1)) (lengthFunction n z) := by
  have pos : 0 < (n:ℝ) := by exact_mod_cast (show 0<n by omega)
  have gp : 0 < (n.gcd 4:ℝ) := by exact_mod_cast Nat.gcd_pos_of_pos_right n (by decide : 0 < 4)
  have sm : (scale n:ℝ)*n.gcd 4=(n:ℝ)-4 := by
    rw [← Nat.cast_mul,scale_mul,Nat.cast_sub (show 4≤n by omega)]; norm_num
  have h := (Real.hasSum_cos (z/n)).mul_left (2*(scale n:ℝ)*z)
  have term (k : Nat) : (coefficient n k:ℝ)*z^(2*k+1)=
      2*(scale n:ℝ)*z*((-1:ℝ)^k*(z/n)^(2*k)/(2*k).factorial) := by
    unfold coefficient
    push_cast
    rw [div_pow,pow_succ]
    ring
  have len : lengthFunction n z=2*(scale n:ℝ)*z*Real.cos (z/n) := by
    unfold lengthFunction
    field_simp
    nlinarith only [congrArg (fun v : ℝ => v*(z*Real.cos (z/n))) sm]
  rw [len]
  simpa only [term] using h

theorem linear_coefficient (n : Nat) : coefficient n 0=2*scale n := by
  simp [coefficient]

private theorem cubic_fraction (n : Nat) :
    coefficient n 1 = -mkRat (scale n) (n^2) := by
  rw [Rat.mkRat_eq_div]
  norm_num [coefficient,Nat.factorial]
  ring

private theorem gcd_shift (n : Nat) (hn : 5≤n) : (n-4).gcd 4=n.gcd 4 := by
  nth_rw 2 [← Nat.sub_add_cancel (show 4≤n by omega)]
  exact (Nat.gcd_add_self_left _ _).symm

private theorem shift (n : Nat) (hn : 5≤n) : n=4+scale n*n.gcd 4 := by
  rw [scale_mul]; omega

theorem cubic_denominator (n : Nat) (hn : 5≤n) :
    (coefficient n 1).den = n^2 / (16).gcd (scale n) := by
  rw [cubic_fraction,Rat.neg_den,Rat.den_mkRat,if_neg (by positivity : n^2≠0)]
  simp only [Int.natAbs_natCast]
  congr 1
  have e : n^2=16+scale n*((8+scale n*n.gcd 4)*n.gcd 4) := by
    calc n^2 = (4+scale n*n.gcd 4)^2 := congrArg (·^2) (shift n hn)
         _ = _ := by ring
  rw [e,Nat.gcd_add_mul_left_left]

theorem cubic_numerator (n : Nat) (hn : 5≤n) :
    (coefficient n 1).num.natAbs = scale n / (16).gcd (scale n) := by
  have div := cubic_fraction n
  rw [div,Rat.neg_num,Int.natAbs_neg,Rat.num_mkRat,if_neg (by positivity : n^2≠0)]
  simp only [Int.natAbs_natCast,← Int.natCast_ediv]
  congr 1
  have e : n^2=16+scale n*((8+scale n*n.gcd 4)*n.gcd 4) := by
    calc n^2 = (4+scale n*n.gcd 4)^2 := congrArg (·^2) (shift n hn)
         _ = _ := by ring
  rw [e,Nat.gcd_add_mul_left_left]

private theorem printed_reduce (n : Nat) (hn : 5≤n) : printedDen n=n^2/(4).gcd (scale n) := by
  unfold printedDen
  rw [gcd_shift n hn]
  change n^2/(scale n).gcd n=n^2/(4).gcd (scale n)
  rw [Nat.gcd_comm (scale n) n]
  conv_lhs => enter [2,1]; rw [shift n hn]
  rw [Nat.gcd_add_mul_left_left]

private theorem gcd_16_4 (b : Nat) : (16).gcd b=(4).gcd b ↔ ¬8 ∣ b := by
  rw [Nat.gcd_rec 16 b,Nat.gcd_rec 4 b]
  have eq : b%4=(b%16)%4 := by omega
  rw [eq]
  have eq8 : 8 ∣ b ↔ 8 ∣ b%16 := by omega
  rw [eq8]
  have bound : b%16<16 := Nat.mod_lt _ (by decide)
  interval_cases h : b%16 <;> decide

theorem denominator_fails_exactly (n : Nat) (hn : 5≤n) :
    (coefficient n 1).den ≠ printedDen n ↔ n%32=4 := by
  rw [cubic_denominator n hn,printed_reduce n hn]
  have e := shift n hn
  have d16 : (16).gcd (scale n) ∣ n^2 := by
    have a : n^2=16+scale n*((8+scale n*n.gcd 4)*n.gcd 4) := by
      calc n^2 = (4+scale n*n.gcd 4)^2 := congrArg (·^2) e
           _ = _ := by ring
    rw [a]
    exact dvd_add (Nat.gcd_dvd_left _ _) (dvd_mul_of_dvd_left (Nat.gcd_dvd_right _ _) _)
  have d4 : (4).gcd (scale n) ∣ n^2 := by
    apply dvd_trans _ (dvd_pow_self n (by decide : 2≠0))
    conv_rhs => rw [e]
    exact dvd_add (Nat.gcd_dvd_left _ _) (dvd_mul_of_dvd_left (Nat.gcd_dvd_right _ _) _)
  have same : n^2/(16).gcd (scale n) = n^2/(4).gcd (scale n) ↔
      (16).gcd (scale n)=(4).gcd (scale n) := by
    constructor
    · intro h
      have pos : 0 < n^2/(16).gcd (scale n) := Nat.div_pos
        (Nat.le_of_dvd (by positivity) d16) (Nat.gcd_pos_of_pos_left _ (by decide))
      apply Nat.eq_of_mul_eq_mul_left pos
      rw [Nat.div_mul_cancel d16,h,Nat.div_mul_cancel d4]
    · rintro eq; rw [eq]
  rw [ne_eq,same,gcd_16_4,not_not]
  constructor
  · rintro ⟨a,ha⟩
    have div : 4 ∣ n := ⟨1+2*a*n.gcd 4,by rw [ha] at e; nlinarith only [e]⟩
    rw [Nat.gcd_eq_right div,ha] at e
    omega
  · intro rem
    have div : 4 ∣ n := by omega
    rw [Nat.gcd_eq_right div] at e
    omega

theorem at_36 : (coefficient 36 1).den=162 ∧ printedDen 36=324 := by decide +kernel

theorem at_132 : (coefficient 132 1).num = -2 := by decide +kernel

theorem fifth_at_22 : (coefficient 22 2).num = 3 := by decide +kernel

/-- The fifth coefficient is b /(12 n⁴). Its reduced numerator
can be computed using gcd(b,3072), since n is 4 modulo b. -/
theorem fifth_numerator (n : Nat) (hn : 5≤n) :
    (coefficient n 2).num.natAbs=scale n/(3072).gcd (scale n) := by
  have frac : coefficient n 2=mkRat (scale n) (12*n^4) := by
    rw [Rat.mkRat_eq_div]
    norm_num [coefficient,Nat.factorial]
    ring
  rw [frac,Rat.num_mkRat,if_neg (by positivity : 12*n^4≠0)]
  simp only [Int.natAbs_natCast,← Int.natCast_ediv]
  congr 1
  have e : 12*n^4=3072+scale n*(n.gcd 4*(12*(n^3+4*n^2+16*n+64))) := by
    have d := congrArg (fun u : Nat => u*(n^3+4*n^2+16*n+64)) (shift n hn)
    nlinarith only [d]
  rw [e,Nat.gcd_add_mul_left_left]

/-- In A093411 each step divides by the largest factorial divisor.
At an even positive input the divisor is at least two, so the input
itself bounds the number of steps. A109375 takes the even indices. -/
def strip : Nat → Nat → Nat
  | 0,v => v
  | r+1,v => if v=0 ∨ v%2=1 then v else
      strip r (v / (Nat.findGreatest (fun j => j.factorial ∣ v) v).factorial)

theorem fifth_prediction_fails :
    (coefficient 22 2).num=3 ∧ strip 36 36=1 := by decide +kernel

end Conjectures.PolygonArcLength
