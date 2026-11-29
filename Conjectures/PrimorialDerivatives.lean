module

public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic

/-! # Arithmetic differentiation of primorial-base encodings

The digits of n have radices 2, 3, 5, … . Interpret each digit as the
exponent of its corresponding prime. The two coordinates below evaluate
this product and its arithmetic derivative by the ordinary product rule.
-/
@[expose] public section
namespace Conjectures.PrimorialDerivative
noncomputable section

def primeAt (i : ℕ) : ℕ := Nat.nth Nat.Prime i

theorem isPrime (i : ℕ) : (primeAt i).Prime :=
  Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime _

def prepend (p e : ℕ) (v : ℕ×ℕ) : ℕ×ℕ :=
  (p^e*v.1, e*p^(e-1)*v.1 + p^e*v.2)

def jet (i n : ℕ) : ℕ×ℕ :=
  if h : n=0 then (1,0) else
    prepend (primeAt i) (n % primeAt i) (jet (i+1) (n / primeAt i))
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (isPrime i).one_lt

def score (i n : ℕ) : ZMod 3 :=
  if h : n=0 then 0 else
    (primeAt i:ZMod 3)*(n % primeAt i:ℕ) + score (i+1) (n / primeAt i)
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (isPrime i).one_lt

theorem jet_step (i n : ℕ) : jet i n =
    prepend (primeAt i) (n % primeAt i) (jet (i+1) (n / primeAt i)) := by
  rw [jet]
  split
  · subst n;simp [jet,prepend]
  · rfl

theorem score_step (i n : ℕ) : score i n =
    (primeAt i:ZMod 3)*(n % primeAt i:ℕ) + score (i+1) (n / primeAt i) := by
  rw [score]
  split
  · subst n;simp [score]
  · rfl

theorem prime_unit {i : ℕ} (hi : 2 ≤ i) : (primeAt i:ZMod 3)≠0 := by
  have hm := (Nat.nth_strictMono Nat.infinite_setOfPred_prime) (show 1 < i by omega)
  have hp : 3 < primeAt i := by simpa [primeAt,Nat.nth_prime_one_eq_three] using hm
  rw [Ne, ZMod.natCast_eq_zero_iff]
  intro h
  rcases (Nat.dvd_prime (isPrime i)).mp h with h|h <;> omega

private theorem sq_one (a : ZMod 3) (h : a≠0) : a*a=1 := by
  exact (show ∀ a : ZMod 3, a≠0 → a*a=1 by decide) a h

theorem jet_mod {i n : ℕ} (hi : 2 ≤ i) :
    ((jet i n).1:ZMod 3)≠0 ∧ ((jet i n).2:ZMod 3)=(jet i n).1*score i n := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    by_cases hn : n=0
    · subst n;simp [jet,score]
    have hp := prime_unit hi
    have hs := sq_one _ hp
    obtain ⟨h0,h1⟩ := ih (n/primeAt i) (Nat.div_lt_self (by omega) (isPrime i).one_lt)
      (i:=i+1) (by omega)
    rw [jet_step,score_step]
    dsimp [prepend]
    push_cast
    refine ⟨mul_ne_zero (pow_ne_zero _ hp) h0,?_⟩
    rw [h1]
    generalize n % primeAt i=e
    cases e with
    | zero => simp
    | succ e =>
      simp only [Nat.add_one_sub_one,Nat.cast_succ,pow_succ]
      linear_combination -((e:ZMod 3)+1)*(primeAt i:ZMod 3)^e*((jet (i+1) (n/primeAt i)).1:ZMod 3)*hs

def characteristic (n : ℕ) : ℝ := if 3 ∣ (jet 0 n).2 then 1 else 0

def hit (a b : ZMod 3) : ℝ := if a=b then 1 else 0

theorem six (t : ℕ) (r : Fin 6) :
    characteristic (6*t+r.val) =
      if r.val=0 then hit (score 2 t) 0 else if r.val=1 then hit (score 2 t) 1
      else if 4 ≤ r.val then 1 else 0 := by
  have ⟨h0,h1⟩ := jet_mod (i:=2) (n:=t) (by decide)
  unfold characteristic hit
  simp only [←ZMod.natCast_eq_zero_iff]
  have h2 : (2:ZMod 3)=-1 := by decide
  have h3 : (3:ZMod 3)=0 := by decide
  have h6 : (6:ZMod 3)=0 := by decide
  have h9 : (9:ZMod 3)=0 := by decide
  have ee (v z : ZMod 3) (hv : v≠0) : v+2*(v*z)=0 ↔ z=1 := by
    rw [show v+2*(v*z)=v*(1-z) by rw [h2];ring]
    simp [hv,sub_eq_zero] <;> exact eq_comm
  fin_cases r <;> rw [jet_step 0,jet_step 1] <;>
    simp [primeAt,Nat.nth_prime_zero_eq_two,Nat.nth_prime_one_eq_three,prepend,
      show 6*t = 2*(3*t) by omega,Nat.mul_add_div,Nat.mul_add_mod] <;>
    push_cast <;> simp [h1,h0,h3,h6,h9,ee,show (2:ZMod 3)≠0 by decide]

end
end Conjectures.PrimorialDerivative
