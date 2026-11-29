/-
Central heptanomial coefficients

Which coefficient of the heptanomial power is largest, and which proposed recurrences
describe it?

The largest coefficient of (1+x+⋯+x⁶)ⁿ is the coefficient of x³ⁿ. We prove this by
symmetry and unimodality, then prove Mathar’s eight-term recurrence for every n ≥ 7 by an
explicit degree-36 polynomial certificate. Zeilberger described creative telescoping for
this problem in 2011. An independent order-four certificate shows that the printed
rational recurrence is strictly negative at every index. Replacing 4n+1 by 4n+11 in the
coefficient of a(n+3) makes it exactly zero. At n=0 the printed left side is −214970/121.
The registry already held a separate proof of the order-seven recurrence.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A025012.md
-/

module
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Push
public import Mathlib.Algebra.Polynomial.Derivative
/-! # Mathar’s recurrence for central heptanomial coefficients

Unimodality identifies the maximum with the central coefficient. Two explicit
polynomial telescoping identities prove the order-seven and order-four
recurrences. The latter corrects the denominator in the OEIS transcription.
Zeilberger described creative telescoping for this problem in 2011. -/

@[expose] public section
namespace Conjectures.Heptanomial


/-- A025012(n): the largest coefficient of `(1 + x + ... + x^6)^n`. -/
noncomputable def a (n : ℕ) : ℕ :=
  (Finset.range (6 * n + 1)).sup fun k =>
    ((∑ i ∈ Finset.range 7, (Polynomial.X : Polynomial ℕ) ^ i) ^ n).coeff k

open Polynomial Finset
open scoped Polynomial

noncomputable def P (R : Type*) [Semiring R] : R[X] := ∑ i ∈ range 7, X^i

private noncomputable def f (n : ℕ) : ℤ → ℕ
  | k => if 0 ≤ k then ((P ℕ)^n).coeff k.toNat else 0

private lemma convolution (n : ℕ) (k : ℤ) :
    f (n+1) k = ∑ j ∈ range 7, f n (k-j) := by
  by_cases hk : 0 ≤ k
  · rw [f,if_pos hk,pow_succ,P,Finset.mul_sum,finsetSum_coeff]
    apply sum_congr rfl
    intro j _
    rw [coeff_mul_X_pow',f]
    split_ifs <;> first | rfl | omega | congr 1 <;> omega
  · rw [f,if_neg hk,Finset.sum_eq_zero]
    intro j _
    rw [f,if_neg (by omega)]

private lemma reflection (n : ℕ) (k : ℤ) : f n (6*n-k)=f n k := by
  induction n generalizing k with
  | zero =>
    simp only [f,pow_zero,Nat.cast_zero,mul_zero,zero_sub,coeff_one]
    split_ifs <;> omega
  | succ n ih =>
    rw [convolution,convolution,←Finset.sum_range_reflect (fun j : ℕ => f n (k-j)) 7]
    apply sum_congr rfl
    intro j hj
    have h := mem_range.mp hj
    rw [←ih (k-((7-1-j:ℕ):ℤ))]
    congr 1
    omega

private lemma rising (n : ℕ) : ∀ k : ℤ, k < 3*n → f n k ≤ f n (k+1) := by
  induction n with
  | zero =>
    intro k hk
    simp only [Nat.cast_zero,mul_zero] at hk
    simp [f,not_le.mpr hk]
  | succ n ih =>
    intro k hk
    have interval (a b : ℤ) (hab : a≤b) (hbc : b≤3*n) : f n a ≤ f n b := by
      obtain ⟨t,ht⟩ : ∃ t : ℕ, b=a+t := ⟨(b-a).toNat,by omega⟩
      subst b
      induction t with
      | zero => simp
      | succ t iht =>
        have h1 : a+t < 3*n := by omega
        simpa [Nat.cast_succ,add_assoc] using (iht (by omega) (by omega)).trans (ih (a+t) h1)
    have hp : f n (k-6) ≤ f n (k+1) := by
      by_cases h : k+1≤3*n
      · exact interval _ _ (by omega) h
      · rw [←reflection n (k+1)]
        apply interval <;> omega
    rw [convolution,convolution]
    simp only [show 7=6+1 by rfl,Finset.sum_range_succ (fun j : ℕ => f n (k-j)) 6,
      Finset.sum_range_succ' (fun j : ℕ => f n (k+1-j)) 6,Nat.cast_succ,Nat.cast_zero,sub_zero]
    simpa [show ∀ j : ℕ, k+1-(↑j+1)=k-j by intro;ring] using
      add_le_add_left hp (∑ j ∈ range 6, f n (k-j))

private lemma peak (n : ℕ) (k : ℤ) : f n k ≤ f n (3*n) := by
  have left (i : ℤ) (h : i ≤ 3*n) : f n i ≤ f n (3*n) := by
    obtain ⟨t,ht⟩ : ∃ t : ℕ, 3*(n:ℤ)=i+t := ⟨(3*n-i).toNat,by omega⟩
    rw [ht]
    have step (j : ℕ) (hj : j≤t) : f n i ≤ f n (i+j) := by
      induction j with
      | zero => simp
      | succ j ih =>
        simpa [Nat.cast_succ,add_assoc] using (ih (by omega)).trans (rising n (i+j) (by omega))
    exact step t le_rfl
  by_cases h : k≤3*n
  · exact left k h
  · rw [←reflection n k]; exact left _ (by omega)

/-- The maximum in the OEIS definition is the central coefficient. -/
theorem central (n : ℕ) : a n=((P ℕ)^n).coeff (3*n) := by
  apply le_antisymm
  · apply Finset.sup_le
    intro k hk
    have h := peak n k
    simpa [f,P,show (3*(n:ℤ)).toNat=3*n by omega] using h
  · exact Finset.le_sup (f:=fun k => ((P ℕ)^n).coeff k) (mem_range.mpr (by omega : 3*n < 6*n+1))

private lemma centralZ (n : ℕ) : (a n:ℤ)=((P ℤ)^n).coeff (3*n) := by
  rw [central]
  have hmap : (P ℕ).map (Nat.castRingHom ℤ)=P ℤ := by simp [P,Polynomial.map_sum]
  rw [←hmap,←Polynomial.map_pow,coeff_map];rfl

private def c0 (n : ℤ) := 3*n*(3*n-1)*(3*n-2)
private def c1 (n : ℤ) := 41*n^3-723*n^2+1132*n-456
private def c2 (n : ℤ) := 7*(-383*n^3+2607*n^2-5992*n+4608)
private def c3 (n : ℤ) := 49*(-83*n^3+1317*n^2-6706*n+10512)
private def c4 (n : ℤ) := 343*(199*n^3-2487*n^2+10394*n-14496)
private def c5 (n : ℤ) := 2401*(n-4)*(43*n^2-437*n+1116)
private def c6 (n : ℤ) := -16807*(n-4)*(n-5)*(5*n-24)
private def c7 (n : ℤ) := -117649*(n-5)*(n-6)*(n-4)

private noncomputable def B (t : ℤ) : ℤ[X] :=
  C ((-9)*t^2+(-117)*t+(-380))*X^0 +
  C ((-57)*t^2+(-742)*t+(-2413))*X^1 +
  C ((-211)*t^2+(-2752)*t+(-8967))*X^2 +
  C ((-610)*t^2+(-7762)*t+(-24708))*X^3 +
  C ((-1498)*t^2+(-18508)*t+(-57204))*X^4 +
  C ((-3268)*t^2+(-39376)*t+(-118512))*X^5 +
  C ((-5627)*t^2+(-68921)*t+(-208390))*X^6 +
  C ((-8195)*t^2+(-105246)*t+(-326467))*X^7 +
  C ((-10403)*t^2+(-144825)*t+(-468838))*X^8 +
  C ((-9992)*t^2+(-179196)*t+(-621068))*X^9 +
  C ((-4966)*t^2+(-194891)*t+(-758269))*X^10 +
  C ((7798)*t^2+(-168098)*t+(-832272))*X^11 +
  C ((10321)*t^2+(-183487)*t+(-927884))*X^12 +
  C ((19267)*t^2+(-150112)*t+(-916811))*X^13 +
  C ((34137)*t^2+(-69883)*t+(-794434))*X^14 +
  C ((19586)*t^2+(-113714)*t+(-750872))*X^15 +
  C ((23843)*t^2+(-37085)*t+(-495166))*X^16 +
  C ((12629)*t^2+(-20210)*t+(-263419))*X^17 +
  C ((0)*t^2+(0)*t+(0))*X^18 +
  C ((-12629)*t^2+(20210)*t+(263419))*X^19 +
  C ((-23843)*t^2+(37085)*t+(495166))*X^20 +
  C ((-19586)*t^2+(113714)*t+(750872))*X^21 +
  C ((-34137)*t^2+(69883)*t+(794434))*X^22 +
  C ((-19267)*t^2+(150112)*t+(916811))*X^23 +
  C ((-10321)*t^2+(183487)*t+(927884))*X^24 +
  C ((-7798)*t^2+(168098)*t+(832272))*X^25 +
  C ((4966)*t^2+(194891)*t+(758269))*X^26 +
  C ((9992)*t^2+(179196)*t+(621068))*X^27 +
  C ((10403)*t^2+(144825)*t+(468838))*X^28 +
  C ((8195)*t^2+(105246)*t+(326467))*X^29 +
  C ((5627)*t^2+(68921)*t+(208390))*X^30 +
  C ((3268)*t^2+(39376)*t+(118512))*X^31 +
  C ((1498)*t^2+(18508)*t+(57204))*X^32 +
  C ((610)*t^2+(7762)*t+(24708))*X^33 +
  C ((211)*t^2+(2752)*t+(8967))*X^34 +
  C ((57)*t^2+(742)*t+(2413))*X^35 +
  C ((9)*t^2+(117)*t+(380))*X^36

private noncomputable def S (n : ℤ) : ℤ[X] :=
  C (c0 n)*(P ℤ)^7*X^0 +
  C (c1 n)*(P ℤ)^6*X^3 +
  C (c2 n)*(P ℤ)^5*X^6 +
  C (c3 n)*(P ℤ)^4*X^9 +
  C (c4 n)*(P ℤ)^3*X^12 +
  C (c5 n)*(P ℤ)^2*X^15 +
  C (c6 n)*(P ℤ)^1*X^18 +
  C (c7 n)*(P ℤ)^0*X^21

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 8000 in
private lemma certificate (t : ℤ) : S (t+7)=
    X*(P ℤ)*(B t).derivative+C (t+1)*X*(P ℤ).derivative*B t-C (3*(t+7))*(P ℤ)*B t := by
  unfold S B P
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, derivative_add,
    derivative_C_mul_X_pow, derivative_X_pow, derivative_zero]
  simp only [c0, c1, c2, c3, c4, c5, c6, c7, map_add, map_sub, map_mul, map_pow, map_neg, map_one,
    Polynomial.C_ofNat, Polynomial.C_0, Polynomial.C_1, Nat.reduceSub, Nat.cast_ofNat, Nat.cast_zero, Nat.cast_one, pow_zero, pow_one]
  ring

private lemma lift_certificate (t : ℕ) : (P ℤ)^t*S ((t:ℤ)+7)=
    X*(((P ℤ)^(t+1)*B t).derivative)-C (3*((t:ℤ)+7))*((P ℤ)^(t+1)*B t) := by
  rw [certificate,derivative_mul,derivative_pow_succ,pow_succ]
  ring

private lemma euler_coeff (Q : ℤ[X]) (m : ℕ) :
    (X*Q.derivative-C (m:ℤ)*Q).coeff m=0 := by
  cases m with
  | zero => simp
  | succ m => rw [coeff_sub,coeff_X_mul,coeff_derivative,coeff_C_mul];push_cast;ring

private lemma summand (t j r : ℕ) (h : r+j=7) (z : ℤ) :
    ((P ℤ)^t*(C z*(P ℤ)^r*X^(3*j))).coeff (3*(t+7))=z*a (t+r) := by
  rw [show (P ℤ)^t*(C z*(P ℤ)^r*X^(3*j))=C z*((P ℤ)^(t+r)*X^(3*j)) by rw [pow_add];ring,
    coeff_C_mul,show 3*(t+7)=3*(t+r)+3*j by omega,coeff_mul_X_pow,centralZ]

/-- Mathar's order-seven recurrence for the largest coefficient, for every n≥7. -/
theorem recurrence : ∀ n : ℕ, 7 ≤ n →
    3 * (n : ℤ) * (3 * n - 1) * (3 * n - 2) * a n
      + (41 * (n : ℤ) ^ 3 - 723 * n ^ 2 + 1132 * n - 456) * a (n - 1)
      + 7 * (-383 * (n : ℤ) ^ 3 + 2607 * n ^ 2 - 5992 * n + 4608) * a (n - 2)
      + 49 * (-83 * (n : ℤ) ^ 3 + 1317 * n ^ 2 - 6706 * n + 10512) * a (n - 3)
      + 343 * (199 * (n : ℤ) ^ 3 - 2487 * n ^ 2 + 10394 * n - 14496) * a (n - 4)
      + 2401 * ((n : ℤ) - 4) * (43 * n ^ 2 - 437 * n + 1116) * a (n - 5)
      - 16807 * ((n : ℤ) - 4) * (n - 5) * (5 * n - 24) * a (n - 6)
      - 117649 * ((n : ℤ) - 5) * (n - 6) * (n - 4) * a (n - 7) = 0 := by
  intro n hn
  obtain ⟨t,rfl⟩ : ∃ t, n=t+7 := ⟨n-7,by omega⟩
  let m := 3*(t+7)
  have h := congrArg (fun p : ℤ[X] => p.coeff m) (lift_certificate t)
  change ((P ℤ)^t*S ((t:ℤ)+7)).coeff m=_ at h
  have he := euler_coeff ((P ℤ)^(t+1)*B t) m
  have hc : (m:ℤ)=3*((t:ℤ)+7) := by dsimp [m]
  rw [hc] at he
  rw [he] at h
  dsimp only [m] at h
  unfold S at h
  conv at h => lhs; arg 1; simp only [mul_add]
  simp only [coeff_add] at h
  rw [summand t 0 7 (by decide),
      summand t 1 6 (by decide),
      summand t 2 5 (by decide),
      summand t 3 4 (by decide),
      summand t 4 3 (by decide),
      summand t 5 2 (by decide),
      summand t 6 1 (by decide),
      summand t 7 0 (by decide)] at h
  simp only [c0, c1, c2, c3, c4, c5, c6, c7, Nat.add_zero] at h
  rw [show t+7-1=t+6 by omega]
  rw [show t+7-2=t+5 by omega]
  rw [show t+7-3=t+4 by omega]
  rw [show t+7-4=t+3 by omega]
  rw [show t+7-5=t+2 by omega]
  rw [show t+7-6=t+1 by omega]
  rw [show t+7-7=t by omega]
  push_cast
  linear_combination h


/-! A corrected order-four recurrence, with denominators cleared. -/
def a0 (t : ℤ) := (1*t+1)*(1*t+2)*(1*t+3)*(3*t+10)*(4*t+11)*(4*t+15)*((343)*t^0)
def a1 (t : ℤ) := (1*t+2)*(1*t+3)*(2*t+7)*(3*t+7)*(4*t+7)*(4*t+15)*((98)*t^0)
def a2 (t : ℤ) := (1*t+3)*(3*t+10)*(4*t+11)*((-19208)*t^0+(-24458)*t^1+(-9982)*t^2+(-1288)*t^3)
def a3 (t : ℤ) := (2*t+7)*(3*t+7)*(4*t+7)*(4*t+15)*((-664)*t^0+(-444)*t^1+(-74)*t^2)
def a4 (t : ℤ) := (1*t+4)*(3*t+7)*(3*t+10)*(3*t+11)*(4*t+7)*(4*t+11)*((3)*t^0)
private noncomputable def B4 (t : ℤ) : ℤ[X] :=
  C ((-59290)*t^0+(-114807)*t^1+(-87236)*t^2+(-32559)*t^3+(-5976)*t^4+(-432)*t^5)*X^0 +
  C ((-199430)*t^0+(-385679)*t^1+(-292615)*t^2+(-109018)*t^3+(-19968)*t^4+(-1440)*t^5)*X^1 +
  C ((-452760)*t^0+(-873425)*t^1+(-660758)*t^2+(-245365)*t^3+(-44776)*t^4+(-3216)*t^5)*X^2 +
  C ((-490000)*t^0+(-953687)*t^1+(-728335)*t^2+(-273100)*t^3+(-50320)*t^4+(-3648)*t^5)*X^3 +
  C ((-630140)*t^0+(-1224559)*t^1+(-933714)*t^2+(-349559)*t^3+(-64312)*t^4+(-4656)*t^5)*X^4 +
  C ((-931980)*t^0+(-1784461)*t^1+(-1340689)*t^2+(-494930)*t^3+(-89888)*t^4+(-6432)*t^5)*X^5 +
  C ((-446880)*t^0+(-928921)*t^1+(-744996)*t^2+(-289963)*t^3+(-55000)*t^4+(-4080)*t^5)*X^6 +
  C ((-570850)*t^0+(-1109752)*t^1+(-846478)*t^2+(-317000)*t^3+(-58336)*t^4+(-4224)*t^5)*X^7 +
  C ((-290570)*t^0+(-568008)*t^1+(-435720)*t^2+(-164082)*t^3+(-30352)*t^4+(-2208)*t^5)*X^8 +
  C ((290570)*t^0+(568008)*t^1+(435720)*t^2+(164082)*t^3+(30352)*t^4+(2208)*t^5)*X^10 +
  C ((570850)*t^0+(1109752)*t^1+(846478)*t^2+(317000)*t^3+(58336)*t^4+(4224)*t^5)*X^11 +
  C ((446880)*t^0+(928921)*t^1+(744996)*t^2+(289963)*t^3+(55000)*t^4+(4080)*t^5)*X^12 +
  C ((931980)*t^0+(1784461)*t^1+(1340689)*t^2+(494930)*t^3+(89888)*t^4+(6432)*t^5)*X^13 +
  C ((630140)*t^0+(1224559)*t^1+(933714)*t^2+(349559)*t^3+(64312)*t^4+(4656)*t^5)*X^14 +
  C ((490000)*t^0+(953687)*t^1+(728335)*t^2+(273100)*t^3+(50320)*t^4+(3648)*t^5)*X^15 +
  C ((452760)*t^0+(873425)*t^1+(660758)*t^2+(245365)*t^3+(44776)*t^4+(3216)*t^5)*X^16 +
  C ((199430)*t^0+(385679)*t^1+(292615)*t^2+(109018)*t^3+(19968)*t^4+(1440)*t^5)*X^17 +
  C ((59290)*t^0+(114807)*t^1+(87236)*t^2+(32559)*t^3+(5976)*t^4+(432)*t^5)*X^18
private noncomputable def S4 (t : ℤ) : ℤ[X] :=
  C (a0 t)*(P ℤ)^0*X^12 +
  C (a1 t)*(P ℤ)^1*X^9 +
  C (a2 t)*(P ℤ)^2*X^6 +
  C (a3 t)*(P ℤ)^3*X^3 +
  C (a4 t)*(P ℤ)^4*X^0
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 8000 in
private lemma certificate4 (t : ℤ) : S4 t=
    X*(P ℤ)*(B4 t).derivative+C (t+1)*X*(P ℤ).derivative*B4 t-C (3*(t+4))*(P ℤ)*B4 t := by
  unfold S4 B4 P
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, derivative_add,
    derivative_C_mul_X_pow, derivative_X_pow, derivative_zero]
  simp only [a0, a1, a2, a3, a4, map_add, map_sub, map_mul, map_pow, map_neg, map_one,
    Polynomial.C_ofNat, Polynomial.C_0, Polynomial.C_1, Nat.reduceSub, Nat.cast_ofNat, Nat.cast_zero, Nat.cast_one, pow_zero, pow_one]
  ring

private lemma lift_four (t : ℕ) : (P ℤ)^t*S4 t=
    X*(((P ℤ)^(t+1)*B4 t).derivative)-C (3*((t:ℤ)+4))*((P ℤ)^(t+1)*B4 t) := by
  rw [certificate4,derivative_mul,derivative_pow_succ,pow_succ]
  ring

/-- The corrected order-four recurrence for all nonnegative arguments. -/
theorem order_four (t : ℕ) :
    a0 t*(a (t+0):ℤ) + a1 t*(a (t+1):ℤ) + a2 t*(a (t+2):ℤ) + a3 t*(a (t+3):ℤ) + a4 t*(a (t+4):ℤ)=0 := by
  let m := 3*(t+4)
  have h := congrArg (fun p : ℤ[X] => p.coeff m) (lift_four t)
  change ((P ℤ)^t*S4 t).coeff m=_ at h
  have he := euler_coeff ((P ℤ)^(t+1)*B4 t) m
  have hc : (m:ℤ)=3*((t:ℤ)+4) := by dsimp [m]
  rw [hc] at he
  rw [he] at h
  dsimp only [m] at h
  unfold S4 at h
  conv at h => lhs; arg 1; simp only [mul_add]
  simp only [coeff_add] at h
  have term (j r : ℕ) (hr : r+j=4) (z : ℤ) :
      ((P ℤ)^t*(C z*(P ℤ)^r*X^(3*j))).coeff (3*(t+4))=z*a (t+r) := by
    rw [show (P ℤ)^t*(C z*(P ℤ)^r*X^(3*j))=C z*((P ℤ)^(t+r)*X^(3*j)) by rw [pow_add];ring,
      coeff_C_mul,show 3*(t+4)=3*(t+r)+3*j by omega,coeff_mul_X_pow,centralZ]
  rw [term 4 0 (by decide), term 3 1 (by decide), term 2 2 (by decide), term 1 3 (by decide), term 0 4 (by decide)] at h
  exact h

private lemma positive_entry (n : ℕ) : 0 < a n := by
  have h := Finset.le_sup (f:=fun k => ((P ℕ)^n).coeff k)
    (show 0∈range (6*n+1) by simp)
  have hz : ((P ℕ)^n).coeff 0=1 := by
    simp [coeff_zero_eq_eval_zero,P,Finset.sum_range_succ]
  rw [hz] at h
  exact h

/-- The left side of the fourth-order formula in the OEIS comment.
The printed parameter is 1 in the coefficient of a(n+3). -/
noncomputable def shortFormula (n : ℕ) (b : ℚ) : ℚ :=
  let x : ℚ := n
  343*(4*x+15)*(x+3)*(x+2)*(x+1)/(3*(3*x+7)*(4*x+7)*(3*x+11)*(x+4))*a n
    +98*(4*x+15)*(x+3)*(x+2)*(2*x+7)/(3*(3*x+11)*(3*x+10)*(4*x+11)*(x+4))*a (n+1)
    -14*(x+3)*(92*x^3+713*x^2+1747*x+1372)/(3*(3*x+7)*(4*x+7)*(3*x+11)*(x+4))*a (n+2)
    -2*(4*x+15)*(2*x+7)*(37*x^2+222*x+332)/(3*(3*x+11)*(3*x+10)*(4*x+b)*(x+4))*a (n+3)
    +a (n+4)

set_option maxHeartbeats 1500000 in
/-- Replacing 4n+1 by 4n+11 in the printed third-offset denominator
makes the rational recurrence hold at every index. -/
theorem corrected_rational (n : ℕ) : shortFormula n 11=0 := by
  have h := order_four n
  have hr := congrArg (fun z : ℤ => (z:ℚ)) h
  simp only [a0,a1,a2,a3,a4] at hr
  push_cast at hr
  dsimp [shortFormula]
  field_simp
  linear_combination hr

/-- The literal printed left side is strictly negative for every n. -/
theorem printed_negative (n : ℕ) : shortFormula n 1 < 0 := by
  rw [←corrected_rational n]
  simp only [shortFormula]
  have hp : 0 < (a (n+3):ℚ) := by exact_mod_cast positive_entry (n+3)
  have hh : (2*(4*(n:ℚ)+15)*(2*n+7)*(37*(n:ℚ)^2+222*n+332))/
      (3*(3*n+11)*(3*n+10)*(4*n+11)*(n+4)) <
      (2*(4*(n:ℚ)+15)*(2*n+7)*(37*(n:ℚ)^2+222*n+332))/
      (3*(3*n+11)*(3*n+10)*(4*n+1)*(n+4)) := by
    apply div_lt_div_of_pos_left (by positivity) (by positivity)
    gcongr <;> linarith
  linarith [mul_lt_mul_of_pos_right hh hp]

end Conjectures.Heptanomial
