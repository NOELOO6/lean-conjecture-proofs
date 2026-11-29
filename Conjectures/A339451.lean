/-
The greedy bit walk and skew-binary counting

Which bit is toggled at each step when the walk always takes the lowest still-unused
departure from its current integer?

From the current integer, toggle the lowest bit never used on an earlier departure from
that same integer. Allan Wechsler conjectured that the toggled positions are A215020 and
that the absolute changes are Knuth’s mergesort sequence A182105.

To increment an ordinary binary number to j, clear its trailing ones one at a time, then
set its first zero. Immediately before toggling bit k, the displayed integer is x = j−2ᵏ.
The only row that can toggle bit b from x is j′ = x+2ᵇ. Every b below k does occur, and
its row precedes j. This proves that the prescribed toggle is exactly the greedy choice
at every step.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A339451.md
-/

module

public import Conjectures.SkewBinaryGreedy

/-! # Wechsler's least-unused-bit conjecture

The second coordinate of Knuth's mergesort counter is A182105; its
base-two logarithm is A215020. These sequences are indexed from one
in OEIS, so counter time n describes the move from a(n) to a(n+1).
The final conjunction identifies the highest changed skew-binary digit.
-/

@[expose] public section
namespace Conjectures.GreedyGray
open Finset
noncomputable section

/-- Knuth's row counter. Its stop value is the largest power of two
dividing the positive row number. -/
def merge : ℕ → ℕ×ℕ
  | 0 => (1,1)
  | n+1 => let p:=merge n
           if p.2=2^level p.1 then (p.1+1,1) else (p.1,2*p.2)

theorem merge_eq (n : ℕ) : merge n=(row n+1,2^button n) := by
  induction n with
  | zero => simp [merge,at_zero.1,at_zero.2.1]
  | succ n ih =>
    rw [merge,ih]
    by_cases h : button n<level (row n+1)
    · obtain ⟨a,b⟩:=next_inside h
      have ne : 2^button n≠2^level (row n+1) :=
        (Nat.pow_lt_pow_right (by decide) h).ne
      simp [ne,a,b,pow_succ,Nat.mul_comm]
    · obtain ⟨a,b⟩:=next_last h
      have e : button n=level (row n+1) := by have :=button_le n;omega
      simp [e,a,b]

theorem knuth_size (n : ℕ) : (merge n).2=2^button n := by rw [merge_eq]

def canonical (d : ℕ → ℕ → ℕ) := (∀ i,d 0 i=0) ∧
  (∀ n i,d n i≤2) ∧ (∀ n i j,d n i=2 → j < i → d n j=0) ∧
  (∀ n i j,d n i=2 → d n j=2 → i=j) ∧
  ∀ n N,n≤N → ∑ i∈range N,d n i*(2^(i+1)-1)=n

theorem digit_canonical : canonical digit :=
  ⟨digit_init,digit_bound,fun _ _ _ a b => low_digits a b,
    fun n i j a b => by have h:=(digit_two n i).mp a;have k:=(digit_two n j).mp b;omega,
    represents⟩

theorem wechsler : (∃ a b,Greedy a b) ∧ ∀ a b,Greedy a b →
    (∀ n,b n=(merge n).2.log2 ∧ ((a (n+1):ℤ)-(a n:ℤ)).natAbs=(merge n).2) ∧
    ∃ d : ℕ → ℕ → ℕ,canonical d ∧ ∀ n,
      d (n+1) (b n)=d n (b n)+1 ∧
      (∀ i,b n < i → d (n+1) i=d n i) ∧
      (∀ i,d n i=2 ↔ i+1=b n) ∧
      ∀ i,d (n+1) i=updateDigit (d n) (b n) i := by
  refine ⟨⟨vertex,button,is_greedy⟩,?_⟩
  intro a b g
  have ab:=greedy_unique g
  have eq₁ : a=vertex := funext fun n => (ab n).1
  have eq₂ : b=button := funext fun n => (ab n).2
  subst a;subst b
  refine ⟨fun n => ⟨by rw [knuth_size,Nat.log2_two_pow],by rw [difference,knuth_size]⟩,
    digit,digit_canonical,fun n => ⟨(highest_change n).1,(highest_change n).2,digit_two n,digit_next n⟩⟩

end
end Conjectures.GreedyGray
