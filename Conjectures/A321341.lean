/-
Four-term Padovan windows

Does the four-term window rule force an unbounded sequence to satisfy the Padovan
recurrence eventually?

David Nacin constructed two unbounded sequences in which the largest of any four
successive terms equals the sum of the two smallest. One returns to 1 infinitely often,
and the other consists entirely of Fibonacci numbers. The Lean proof verifies the four-
term rule at every index and proves that neither sequence satisfies the Padovan
recurrence on any tail.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A321341.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Fib.Basic

/-! # Two unbounded counterexamples to the Padovan merging conjecture

David Nacin constructed A321341 and A327035 and analyzed four-term
windows in J. Integer Sequences 26 (2023), Article 23.1.2.
-/

@[expose] public section
namespace Conjectures.PadovanWindows

/-- The minimum over the six sums uses different positions, so ties
are counted with their multiplicities. -/
def window (a b c d : Nat) : Prop :=
  max (max a b) (max c d) =
    min (min (a+b) (a+c)) (min (a+d) (min (b+c) (min (b+d) (c+d))))

def fourTerm (s : Nat → Nat) : Prop :=
  ∀ n, window (s n) (s (n+1)) (s (n+2)) (s (n+3))

/-- Every tail of a shifted multiple of the Padovan sequence
satisfies this recursion. -/
def padovanTail (s : Nat → Nat) : Prop :=
  ∃ N, ∀ n ≥ N, s (n+3)=s n+s (n+1)

def linearAt (k r : Nat) : Nat :=
  match r with
  | 0 | 2 => 3*k+1
  | 1 | 5 => 1
  | 3 | 4 => 3*k+2
  | _ => 3*k+3

def linear (n : Nat) := linearAt (n/8) (n%8)

def fibonacci (n : Nat) : Nat :=
  if n%3=2 then Nat.fib (n/3) else Nat.fib (n/3+1)

private theorem linear_block (k r : Nat) : linear (8*k+r) =
    linearAt (k+r/8) (r%8) := by
  simp only [linear,Nat.mul_add_mod_self_left,Nat.mul_add_div (by decide : 0 < 8)]

private theorem fibonacci_block (k r : Nat) : fibonacci (3*k+r) =
    if r%3=2 then Nat.fib (k+r/3) else Nat.fib (k+r/3+1) := by
  simp only [fibonacci,Nat.mul_add_mod_self_left,Nat.mul_add_div (by decide : 0 < 3)]

theorem linear_windows : fourTerm linear := by
  intro n
  obtain ⟨k,r,h,hr⟩ : ∃ k r : Nat, n=8*k+r ∧ r<8 := ⟨n/8,n%8,by omega,by omega⟩
  subst n
  interval_cases r <;> simp only [Nat.add_assoc] <;> simp only [linear_block]
  · change window (3*(k+0)+1) 1 (3*(k+0)+1) (3*(k+0)+2)
    simp (disch := omega) [window]
  · change window 1 (3*(k+0)+1) (3*(k+0)+2) (3*(k+0)+2)
    simp (disch := omega) [window]
    omega
  · change window (3*(k+0)+1) (3*(k+0)+2) (3*(k+0)+2) 1
    simp (disch := omega) [window]
  · change window (3*(k+0)+2) (3*(k+0)+2) 1 (3*(k+0)+3)
    simp (disch := omega) [window]
  · change window (3*(k+0)+2) 1 (3*(k+0)+3) (3*(k+0)+3)
    simp (disch := omega) [window]
  · change window 1 (3*(k+0)+3) (3*(k+0)+3) (3*(k+1)+1)
    simp (disch := omega) [window]
    omega
  · change window (3*(k+0)+3) (3*(k+0)+3) (3*(k+1)+1) 1
    simp (disch := omega) [window]
    omega
  · change window (3*(k+0)+3) (3*(k+1)+1) 1 (3*(k+1)+1)
    simp (disch := omega) [window]
    omega

theorem linear_grows (B : Nat) : ∃ n, B < linear n := by
  refine ⟨8*B+0,?_⟩
  rw [linear_block]
  change B < 3*(B+0)+1
  omega

theorem linear_returns_one (N : Nat) : ∃ n ≥ N, linear n=1 := by
  exact ⟨8*N+1,by omega,by rw [linear_block]; rfl⟩

theorem linear_no_tail : ¬ padovanTail linear := by
  rintro ⟨N,h⟩
  have bad := h (8*N+2) (by omega)
  simp only [Nat.add_assoc] at bad
  simp only [linear_block] at bad
  change 1=3*(N+0)+1+(3*(N+0)+2) at bad
  omega

theorem linear_recursion (n : Nat) :
    linear (n+12)+linear n=linear (n+8)+linear (n+4) := by
  obtain ⟨k,r,h,hr⟩ : ∃ k r : Nat, n=8*k+r ∧ r<8 := ⟨n/8,n%8,by omega,by omega⟩
  subst n
  interval_cases r
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    change (3*(k+1)+2)+(3*(k+0)+1)=(3*(k+1)+1)+(3*(k+0)+2)
    omega
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    rfl
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    change (3*(k+1)+3)+(3*(k+0)+1)=(3*(k+1)+1)+(3*(k+0)+3)
    omega
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    change (3*(k+1)+3)+(3*(k+0)+2)=(3*(k+1)+2)+(3*(k+0)+3)
    omega
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    change (3*(k+2)+1)+(3*(k+0)+2)=(3*(k+1)+2)+(3*(k+1)+1)
    omega
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    rfl
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    change (3*(k+2)+1)+(3*(k+0)+3)=(3*(k+1)+3)+(3*(k+1)+1)
    omega
  · simp only [Nat.add_assoc]
    simp only [linear_block]
    change (3*(k+2)+2)+(3*(k+0)+3)=(3*(k+1)+3)+(3*(k+1)+2)
    omega

theorem fibonacci_windows : fourTerm fibonacci := by
  intro n
  obtain ⟨k,r,h,hr⟩ : ∃ k r : Nat, n=3*k+r ∧ r<3 := ⟨n/3,n%3,by omega,by omega⟩
  subst n
  have ord := @Nat.fib_le_fib_succ k
  interval_cases r <;> simp only [Nat.add_assoc] <;> simp only [fibonacci_block]
  · change window (Nat.fib (k+1)) (Nat.fib (k+1)) ((Nat.fib k)) (Nat.fib (k+2))
    rw [Nat.fib_add_two (n := k)]
    simp (disch := omega) [window]
    omega
  · change window (Nat.fib (k+1)) ((Nat.fib k)) (Nat.fib (k+2)) (Nat.fib (k+2))
    rw [Nat.fib_add_two (n := k)]
    simp (disch := omega) [window]
    omega
  · change window ((Nat.fib k)) (Nat.fib (k+2)) (Nat.fib (k+2)) (Nat.fib (k+1))
    rw [Nat.fib_add_two (n := k)]
    simp (disch := omega) [window]

theorem fibonacci_values (n : Nat) : ∃ j, fibonacci n=Nat.fib j := by
  unfold fibonacci
  split <;> exact ⟨_,rfl⟩

theorem fibonacci_grows (B : Nat) : ∃ n, B < fibonacci n := by
  refine ⟨3*(B+5)+2,?_⟩
  rw [fibonacci_block]
  change B < Nat.fib (B+5)
  have := Nat.le_fib_self (show 5 ≤ B+5 by omega)
  omega

theorem fibonacci_no_tail : ¬ padovanTail fibonacci := by
  rintro ⟨N,h⟩
  let k := N+5
  have bad := h (3*k+2) (by dsimp [k]; omega)
  simp only [Nat.add_assoc,fibonacci_block] at bad
  change Nat.fib (k+1)=Nat.fib k+Nat.fib (k+2) at bad
  rw [Nat.fib_add_two (n := k)] at bad
  have := Nat.le_fib_self (show 5 ≤ k by dsimp [k]; omega)
  omega

end Conjectures.PadovanWindows
