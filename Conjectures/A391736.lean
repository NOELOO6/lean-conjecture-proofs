/-
A carryless quotient missed by a cubic search

Is the search through multipliers at most the cube of the row number sufficient to find
every smaller quotient?

Antti Karttunen conjectured that searching multipliers up to n³ finds every quotient
below n that occurs in row n of A391736. Row **239** has an extra quotient. Multiplying
239 by **302775165** in binary without carries gives **65096660475**, which is **215 ×
302775165** in ordinary arithmetic. No positive multiplier up to **239³ = 13651919**
realizes 215.

Lean checks the witness and the exclusion. Reading one multiplier bit at a time gives a
pair of carries. Different output bits rule out the whole branch. The proof also shows
every quotient counted in the bounded search occurs in the unrestricted row and that the
row has finitely many distinct values.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A391736.md
-/

module

public import Conjectures.CarrylessSearch
public import Mathlib.Data.Set.Card
public import Mathlib.Order.Interval.Finset.Nat

/-! # A391736: a quotient missed by the cubic search cutoff

The odd multiplier 302775165 realizes quotient 215 in row 239. The binary
carry test rules out that quotient through 239³. Quotient 239 itself and
every quotient counted by A115861 also occur in the row.
-/

@[expose] public section
namespace Conjectures.Carryless
open Set

/-- All distinct ordinary quotients of the carryless product by an odd multiplier. -/
def row (n : ℕ) : Set ℕ := {m | ∃ i, i%2=1 ∧ product n i=m*i}

/-- The set counted by A115861, including its finite search limit. -/
def bounded (n : ℕ) : Set ℕ :=
  {m | 0 < m ∧ m < n ∧ ∃ i, 0 < i ∧ i≤n^3 ∧ product n i=m*i}

private theorem xor_le_sum (x y : ℕ) : x ^^^ y ≤ x+y := by
  induction h : x+y using Nat.strong_induction_on generalizing x y with
  | h s ih =>
    by_cases hs : s=0
    · have hx : x=0 := by omega
      simp [hx];omega
    · have small : x/2+y/2<s := by omega
      have hh := ih _ small (x/2) (y/2) rfl
      have hd := Nat.xor_div_two (a:=x) (b:=y)
      have hm := Nat.xor_mod_two_eq (m:=x) (n:=y)
      omega

theorem product_le (n i : ℕ) : product n i ≤ n*i := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases h0 : i=0
    · simp [h0]
    have hh := ih (i/2) (by omega)
    by_cases even : i%2=0
    · have he : i=2*(i/2) := by omega
      conv_lhs => rw [he,product_even]
      calc
        2 * product n (i/2) ≤ 2*(n*(i/2)) := by omega
        _ = n*i := by conv_rhs => rw [he,Nat.mul_left_comm]
    · have he : i=2*(i/2)+1 := by omega
      conv_lhs => rw [he,product_odd]
      calc
        _ ≤ n+2*product n (i/2) := xor_le_sum _ _
        _ ≤ n+2*(n*(i/2)) := by omega
        _ = n*i := by
          conv_rhs => rw [he,Nat.mul_add,Nat.mul_one,Nat.mul_left_comm]
          omega

theorem finite_row (n : ℕ) : (row n).Finite := by
  apply (finite_Iic n).subset
  rintro m ⟨i,hi,he⟩
  have hp := product_le n i
  rw [he] at hp
  exact Nat.le_of_mul_le_mul_right hp (by omega)

theorem bounded_subset (n : ℕ) : bounded n ⊆ row n := by
  rintro m ⟨_,_,i,hi,_,he⟩
  obtain ⟨j,_,ho,eq⟩ := odd_representative n m i hi he
  exact ⟨j,ho,eq⟩

theorem counterexample : 1+(bounded 239).ncard < (row 239).ncard := by
  have fs := finite_row 239
  have fb := fs.subset (bounded_subset 239)
  have h239 : 239 ∈ row 239 := ⟨1,by decide,by decide⟩
  have h215 : 215 ∈ row 239 := ⟨302775165,by decide,witness⟩
  have n239 : 239 ∉ bounded 239 := fun h => (lt_irrefl _) h.2.1
  have n215 : 215 ∉ bounded 239 := by
    rintro ⟨_,_,i,hi,hb,h⟩
    exact no_short_215 i hi hb h
  have more : insert 215 (insert 239 (bounded 239)) ⊆ row 239 :=
    insert_subset h215 (insert_subset h239 (bounded_subset 239))
  have count := Set.ncard_le_ncard more fs
  have fresh : 215 ∉ insert 239 (bounded 239) := by simpa using n215
  rw [Set.ncard_insert_of_notMem fresh (fb.insert 239),Set.ncard_insert_of_notMem n239 fb] at count
  omega

theorem disproof : ¬ (∀ n : ℕ, 0 < n → (row n).ncard=1+(bounded n).ncard) := by
  intro h; have := h 239 (by decide); have := counterexample;omega

end Conjectures.Carryless
