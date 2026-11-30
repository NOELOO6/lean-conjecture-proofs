import OMAStatements.S_oeis_a327035
import Mathlib

namespace FibonacciWindows
open OMA.S_oeis_a327035

private theorem block : ∀ k, a (3*k) = Nat.fib (k+1) ∧
    a (3*k+1) = Nat.fib (k+1) ∧ a (3*k+2) = Nat.fib k
  | 0 => by decide +kernel
  | 1 => by decide +kernel
  | k+2 => by
    obtain ⟨a0,a1,a2⟩ := block k
    obtain ⟨b0,b1,b2⟩ := block (k+1)
    have next (r : ℕ) : a (3*(k+2)+r) = a (3*(k+1)+r)+a (3*k+r) := by
      rw [show 3*(k+2)+r = (3*k+r)+6 by omega, a,
        show 3*k+r+3 = 3*(k+1)+r by omega]
    have n0 := next 0
    simp only [Nat.add_zero] at n0
    rw [n0, next 1, next 2, a0,a1,a2,b0,b1,b2,Nat.fib_add_two (n:=k+1),
      Nat.fib_add_two (n:=k)]
    omega

private theorem values (n : ℕ) : ∃ k, a n = Nat.fib k := by
  obtain ⟨k,r,rfl,hr⟩ : ∃ k r, n = 3*k+r ∧ r<3 := ⟨n/3,n%3,by omega,by omega⟩
  obtain ⟨h0,h1,h2⟩ := block k
  interval_cases r <;> first | exact ⟨_,h0⟩ | exact ⟨_,h1⟩ | exact ⟨_,h2⟩

private theorem unbounded (B : ℕ) : ∃ n, B < a n := by
  refine ⟨3*(B+5)+2,?_⟩
  rw [(block _).2.2]
  have := Nat.le_fib_self (show 5 ≤ B+5 by omega)
  omega

private theorem sorted (n : ℕ) : MaxIsSumOfTwoMin (a n) (a (n+1)) (a (n+2)) (a (n+3)) := by
  obtain ⟨k,r,rfl,hr⟩ : ∃ k r, n = 3*k+r ∧ r<3 := ⟨n/3,n%3,by omega,by omega⟩
  obtain ⟨h0,h1,h2⟩ := block k
  obtain ⟨h3,h4,h5⟩ := block (k+1)
  rw [show 3*(k+1)=3*k+3 by omega] at h3 h4 h5
  simp only [Nat.add_assoc] at h4 h5
  have ord := Nat.fib_le_fib_succ (n:=k)
  interval_cases r <;> simp only [Nat.add_zero, Nat.add_assoc] <;>
    simp only [h0,h1,h2,h3,h4,h5,Nat.fib_add_two (n:=k)] <;>
    simp (disch := omega) [MaxIsSumOfTwoMin,List.insertionSort,List.orderedInsert] <;> omega
end FibonacciWindows

theorem OMA.solution : type_of% @OMA.S_oeis_a327035.main :=
  ⟨FibonacciWindows.values, FibonacciWindows.unbounded, FibonacciWindows.sorted⟩
