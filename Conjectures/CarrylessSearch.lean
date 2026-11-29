module

public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Tactic

/-! # Comparing ordinary and binary carryless products

A low binary digit determines the next carry in each multiplication.
If the two output digits differ, completing the multiplier cannot make
the products equal. The remaining comparison has the same form.
-/

@[expose] public section
namespace Conjectures.Carryless

/-- Polynomial multiplication over the two-element field on binary digits. -/
def product (n i : ℕ) : ℕ :=
  Nat.binaryRec (motive := fun _ => ℕ) 0
    (fun b _ v => (if b then n else 0) ^^^ (2*v)) i

theorem product_bit (n i : ℕ) (b : Bool) :
    product n (Nat.bit b i)=(if b then n else 0) ^^^ (2*product n i) :=
  Nat.binaryRec_eq b i (Or.inl (by simp))

@[simp] theorem product_even (n i : ℕ) : product n (2*i)=2*product n i := by
  simpa only [Nat.bit_false_apply, Bool.false_eq_true,if_false,Nat.zero_xor] using product_bit n i false

@[simp] theorem product_odd (n i : ℕ) : product n (2*i+1)=n ^^^ (2*product n i) := by
  simpa only [Nat.bit_true_apply,if_true] using product_bit n i true

@[simp] theorem product_zero (n : ℕ) : product n 0=0 := rfl

theorem odd_representative (n m i : ℕ) (hi : 0 < i) (h : product n i=m*i) :
    ∃ j, j ≤ i ∧ j%2=1 ∧ product n j=m*j := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases odd : i%2=1
    · exact ⟨i,le_rfl,odd,h⟩
    · have e : i=2*(i/2) := by omega
      have eq : product n (i/2)=m*(i/2) := by
        conv at h => lhs; rw [e,product_even]
        calc
          product n (i/2) = (m*i)/2 := by omega
          _ = m*(i/2) := by conv_lhs => rw [e,Nat.mul_left_comm, Nat.mul_div_cancel_left _ (by decide : 0 < 2)]
      obtain ⟨j,hj,ho,he⟩ := ih (i/2) (by omega) (by omega) eq
      exact ⟨j,by omega,ho,he⟩

/-- Search all remaining suffixes of at most the specified number of bits. -/
def possible (n m : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0,x,y => x==y
  | t+1,x,y =>
      ((x%2==y%2) && possible n m t (x/2) (y/2)) ||
      (((x ^^^ n)%2==(y+m)%2) && possible n m t ((x ^^^ n)/2) ((y+m)/2))

private theorem split_carry (x a y b : ℕ) (h : x ^^^ (2*a)=y+2*b) :
    x%2=y%2 ∧ x/2 ^^^ a=y/2+b := by
  constructor
  · have h' := congrArg (·%2) h
    simpa [Nat.xor_mod_two_eq,Nat.add_mod] using h'
  · have h' := congrArg (·/2) h
    simpa [Nat.xor_div_two,Nat.add_mul_div_left] using h'

theorem possible_of_suffix (n m t x y i : ℕ) (bound : i<2^t)
    (eq : x ^^^ product n i = y+m*i) : possible n m t x y=true := by
  induction t generalizing x y i with
  | zero =>
    have : i=0 := by simpa using bound
    subst i; simpa [possible] using eq
  | succ t ih =>
    have small : i/2 < 2^t := by rw [pow_succ] at bound;omega
    by_cases eo : i%2=0
    · have e : i=2*(i/2) := by omega
      rw [e,product_even,Nat.mul_left_comm m 2] at eq
      obtain ⟨a,b⟩ := split_carry _ _ _ _ eq
      simp [possible,a,ih _ _ _ small b]
    · have e : i=2*(i/2)+1 := by omega
      rw [e,product_odd,←Nat.xor_assoc,Nat.mul_add,Nat.mul_one,Nat.mul_left_comm m 2] at eq
      rw [show y+ (2*(m*(i/2))+m) = y+m+2*(m*(i/2)) by omega] at eq
      obtain ⟨a,b⟩ := split_carry _ _ _ _ eq
      simp [possible,a,ih _ _ _ small b]

theorem no_short_215 (i : ℕ) (hi : 0 < i) (hb : i≤239^3) : product 239 i≠215*i := by
  intro h
  obtain ⟨j,hj,ho,he⟩ := odd_representative 239 215 i hi h
  have e : j=2*(j/2)+1 := by omega
  have q : 239 ^^^ (2*product 239 (j/2))=215+2*(215*(j/2)) := by
    conv at he => lhs;rw [e,product_odd]
    omega
  have res := (split_carry _ _ _ _ q).2
  have no : possible 239 215 23 119 107=false := by decide
  have yes := possible_of_suffix 239 215 23 119 107 (j/2) (by norm_num at hb ⊢;omega) res
  rw [no] at yes
  contradiction

theorem witness : product 239 302775165=215*302775165 := by decide

end Conjectures.Carryless
