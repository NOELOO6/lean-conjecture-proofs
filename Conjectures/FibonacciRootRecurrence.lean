module

public import Conjectures.FibonacciRootMinimum

/-! # Barker's recurrence of order sixteen

After multiplication by four, each term is a quadratic polynomial in
two consecutive Fibonacci numbers. The choice of polynomial is made by
the parity of the denominator. Fibonacci addition reduces every offset
to a linear form in the same two initial values.
-/

@[expose] public section
namespace Conjectures.FibonacciCF

def fourValue (p q : ℕ) : ℤ :=
  if q%2=1 then ((q:ℤ)+1)^2+4*p+4 else ((p:ℤ)+q+1)^2+4*q+4

theorem four_term (k : ℕ) :
    4*(sequence (k+1):ℤ)=fourValue (Nat.fib k) (Nat.fib (k+1)) := by
  let p:=Nat.fib k
  let q:=Nat.fib (k+1)
  let z:=selected p q
  have hp : z.2%2=1 := selected_parity k
  have h : 2*((z.2+1)/2)=z.2+1 := by omega
  have hz : 2*(((z.2+1)/2:ℕ):ℤ)=(z.2:ℤ)+1 := by exact_mod_cast h
  rw [minimum]
  change 4*(radicand z.1 z.2:ℤ)=fourValue p q
  have eq : 4*(radicand z.1 z.2:ℤ)=((z.2:ℤ)+1)^2+4*z.1+4 := by
    unfold radicand;simp only [Nat.cast_add,Nat.cast_pow,Nat.cast_one]
    nlinarith only [congrArg (fun v : ℤ => v^2) hz]
  rw [eq]
  dsimp [z,selected,fourValue]
  split <;> simp

def lin (p q : ℕ) : ℕ → ℕ
  | 0 => p
  | i+1 => Nat.fib i*p+Nat.fib (i+1)*q

theorem offset (t i : ℕ) : Nat.fib (t+i)=lin (Nat.fib t) (Nat.fib (t+1)) i := by
  cases i with
  | zero => rfl
  | succ i =>
    change Nat.fib (t+i+1)=_
    rw [Nat.fib_add]
    simp [lin,mul_comm]

def difference (f : ℕ → ℤ) : ℤ :=
  f 16-f 15-21*f 13+21*f 12+50*f 10-50*f 9+86*f 7-86*f 6+13*f 4-13*f 3-f 1+f 0

theorem polynomial_identity (p q : ℕ) :
    difference (fun i => fourValue (lin p q i) (lin p q (i+1)))=0 := by
  norm_num [difference,lin,Nat.fib_add_two]
  rcases Nat.mod_two_eq_zero_or_one p with hp|hp <;> rcases Nat.mod_two_eq_zero_or_one q with hq|hq
  all_goals simp (disch := omega) only [fourValue,if_pos,if_neg]
  all_goals push_cast <;> ring

theorem recurrence_forward (t : ℕ) :
    difference (fun i => (sequence (t+i+1):ℤ))=0 := by
  have scaled (i : ℕ) : 4*(sequence (t+i+1):ℤ)=
      fourValue (lin (Nat.fib t) (Nat.fib (t+1)) i) (lin (Nat.fib t) (Nat.fib (t+1)) (i+1)) := by
    rw [four_term]
    exact congrArg₂ fourValue (offset t i) (by simpa only [Nat.add_assoc] using offset t (i+1))
  have poly:=polynomial_identity (Nat.fib t) (Nat.fib (t+1))
  have four_diff (f : ℕ → ℤ) : difference (fun i => 4*f i)=4*difference f := by unfold difference;ring
  have eq:=congrArg difference (funext scaled)
  rw [four_diff,poly] at eq
  omega

end Conjectures.FibonacciCF
