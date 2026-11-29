/-
Least square roots with Fibonacci convergent denominators

Which square roots first exhibit a prescribed Fibonacci prefix among their continued-
fraction denominators?

Dresden’s A309666 asks for the least nonsquare m whose square root has the first n
Fibonacci numbers as its convergent denominators. Write Fᵣ for the rth Fibonacci number.
Choose r=n when Fₙ is odd and r=n+1 otherwise. The minimum is **((Fᵣ+1)/2)² + Fᵣ₋₁ + 1**
for every n ≥ 1. Lean also proves both of Barker’s 2019 predictions, the full order-16
recurrence and the rational ordinary generating function.

Let a be the integer part of the square root. The required continued fraction begins with
a run of ones following a. Cassini’s identity turns the resulting open interval for the
fractional part into a closed interval for the rational (m−a²−1)/(2a−1). The endpoint
fractions have determinant one, so every admissible numerator-denominator pair is a
nonnegative integer combination of the two endpoints. This gives the minimum, including
the parity constraint on the odd denominator.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A309666.md
-/

module

public import Conjectures.FibonacciRootRecurrence
public import Mathlib.RingTheory.PowerSeries.Basic

/-! # A309666. The least square roots with Fibonacci convergent denominators

Dresden defines the sequence using nonsquares and regular continued fractions.
Barker conjectured the recurrence and the rational generating function in 2019.
The earlier square-root period formula in A071296 concerns a related
periodic condition. Here the all-prefix minimum follows directly from the
Farey determinant for the two ends of a continued-fraction cylinder.
-/

@[expose] public section
namespace Conjectures.FibonacciCF
open PowerSeries
open scoped PowerSeries

theorem sequence_zero : sequence 0=0 := by simp [sequence]

theorem recurrence (n : ℕ) (hn : 16 < n) :
    (sequence n:ℤ)=(sequence (n-1):ℤ)+21*sequence (n-3)-21*sequence (n-4)-50*sequence (n-6)+50*sequence (n-7)-86*sequence (n-9)+86*sequence (n-10)-13*sequence (n-12)+13*sequence (n-13)+sequence (n-15)-sequence (n-16) := by
  obtain ⟨t,rfl⟩:=Nat.exists_eq_add_of_le (by omega : 17 ≤ n)
  have h:=recurrence_forward t
  unfold difference at h
  simp only [Nat.add_assoc,Nat.reduceAdd,Nat.add_zero] at h
  rw [show 17+t-1=t+16 by omega]
  rw [show 17+t-3=t+14 by omega]
  rw [show 17+t-4=t+13 by omega]
  rw [show 17+t-6=t+11 by omega]
  rw [show 17+t-7=t+10 by omega]
  rw [show 17+t-9=t+8 by omega]
  rw [show 17+t-10=t+7 by omega]
  rw [show 17+t-12=t+5 by omega]
  rw [show 17+t-13=t+4 by omega]
  rw [show 17+t-15=t+2 by omega]
  rw [show 17+t-16=t+1 by omega]
  rw [Nat.add_comm 17 t]
  linarith

theorem generating_function :
    (1-X)*(1+X)*(1-3*X+X^2)*(1-X+X^2)*(1-X-X^2)*(1+X+2*X^2-X^3+X^4)*(1+3*X+8*X^2+3*X^3+X^4)*PowerSeries.mk (fun n => (sequence n:ℤ))=
    (X*(2+X+4*X^2-42*X^3-15*X^4-39*X^5+100*X^6+X^7-61*X^8+172*X^9+31*X^10-17*X^11+26*X^12-2*X^13+X^14-2*X^15) : ℤ⟦X⟧) := by
  let F : ℤ⟦X⟧:=PowerSeries.mk fun n => (sequence n:ℤ)
  let P : ℤ⟦X⟧:=C 2*X^1+X^2+C 4*X^3-C 42*X^4-C 15*X^5-C 39*X^6+C 100*X^7+X^8-C 61*X^9+C 172*X^10+C 31*X^11-C 17*X^12+C 26*X^13-C 2*X^14+X^15-C 2*X^16
  have h : F-(X^1*F)-C 21*(X^3*F)+C 21*(X^4*F)+C 50*(X^6*F)-C 50*(X^7*F)+C 86*(X^9*F)-C 86*(X^10*F)+C 13*(X^12*F)-C 13*(X^13*F)-(X^15*F)+(X^16*F)=P := by
    ext n
    by_cases small : n < 17
    · interval_cases n <;>
        simp only [map_sub,map_add,coeff_C_mul,coeff_X_pow_mul',P,coeff_X_pow,F,coeff_mk] <;>
        norm_num [minimum,sequence_zero,candidate,selected,radicand,Nat.fib_add_two]
    · obtain ⟨t,rfl⟩:=Nat.exists_eq_add_of_le (by omega : 17 ≤ n)
      rw [Nat.add_comm 17 t]
      have shiftAt (i j : ℕ) (eq : t+17=j+i) : coeff (t+17) (X^i*F)=coeff j F :=
        eq ▸ coeff_X_pow_mul F i j
      simp only [map_sub,map_add,coeff_C_mul,shiftAt 1 (t+16) rfl,shiftAt 3 (t+14) rfl,shiftAt 4 (t+13) rfl,shiftAt 6 (t+11) rfl,shiftAt 7 (t+10) rfl,shiftAt 9 (t+8) rfl,shiftAt 10 (t+7) rfl,shiftAt 12 (t+5) rfl,shiftAt 13 (t+4) rfl,shiftAt 15 (t+2) rfl,shiftAt 16 (t+1) rfl,F,coeff_mk,P,coeff_X_pow]
      simp (disch := omega) only [if_neg,add_zero,mul_zero,sub_zero]
      have hr:=recurrence_forward t
      simp only [difference,Nat.add_assoc,Nat.reduceAdd,Nat.add_zero] at hr
      linarith
  change (1-X)*(1+X)*(1-3*X+X^2)*(1-X+X^2)*(1-X-X^2)*(1+X+2*X^2-X^3+X^4)*(1+3*X+8*X^2+3*X^3+X^4)*F=X*(2+X+4*X^2-42*X^3-15*X^4-39*X^5+100*X^6+X^7-61*X^8+172*X^9+31*X^10-17*X^11+26*X^12-2*X^13+X^14-2*X^15)
  simp only [P,map_ofNat] at h
  linear_combination h

end Conjectures.FibonacciCF
