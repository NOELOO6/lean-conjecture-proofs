/-
Kurkov’s first-column conjecture for exact excedance sets

The full table has a counting interpretation. An entry counts permutations with
a free prefix and a prescribed binary excedance word, divided by the factorial
of the column index. Deleting the first forced position explains both powers
in the recurrence. Column one has no free prefix and gives A329369 directly.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A357990.md
-/
module
public import Conjectures.A358612
public import Mathlib.Tactic

@[expose] public section
namespace Conjectures.ExcedanceTable
open BinaryStirling

/-- Delete the leading one in the binary expansion. -/
def tail (n : ℕ) := n - 2 ^ n.log2

/-- Zeros between the leading one and the start of the residual binary word. -/
def gap (n : ℕ) := n.log2 - (tail n).size

/-- The integer-valued A357990 array from the defining recurrence. -/
def table (n k : ℕ) : ℤ :=
  if _hn : 0 < n then
    table (tail n) (k + 1) * (k + 1 : ℤ) ^ (gap n + 1) -
      table (tail n) k * (k : ℤ) ^ (gap n + 1)
  else 1
termination_by n
decreasing_by all_goals exact Nat.sub_lt _hn (Nat.two_pow_pos _)

lemma size_of_pos (n : ℕ) (hn : 0 < n) : n.size = n.log2 + 1 := by
  have hu := Nat.size_le.mpr (Nat.lt_log2_self (n:=n))
  have hl := Nat.lt_size.mpr ((Nat.le_log2 hn.ne').mp (le_refl n.log2))
  omega

private lemma word_value (n j : ℕ) (hj : j < n.size) :
    (word n)[j]? = some (n.testBit (n.size - 1 - j)) := by
  have hlen : j < (word n).length := by rwa [word_length]
  have hd := word_digit n j hlen
  rw [word_length] at hd
  rw [List.getElem?_eq_getElem hlen] at hd ⊢
  exact congrArg some hd

/-- The leading one, its following zero run, and the remaining binary digits. -/
theorem word_prefix (r h : ℕ) (hh : h < 2^r) :
    word (2^r+h) = true :: (List.replicate (r-h.size) false ++ word h) := by
  let n := 2^r+h
  have hp : 0 < n := by dsimp [n];positivity
  have hlog : n.log2 = r := by
    have hl := (Nat.le_log2 hp.ne').mpr (show 2^r ≤ n by dsimp [n];omega)
    have hu := (Nat.log2_lt hp.ne').mpr (show n < 2^(r+1) by dsimp [n];rw [pow_succ];omega)
    omega
  have hs : n.size = r+1 := (size_of_pos n hp).trans (by rw [hlog])
  have hh' : h.size ≤ r := Nat.size_le.mpr hh
  change word n=_
  apply List.ext_getElem?
  intro j
  by_cases hj : j < n.size
  · rw [word_value n j hj,hs]
    cases j with
    | zero =>
      simp only [Nat.add_sub_cancel,Nat.sub_zero,List.getElem?_cons_zero]
      rw [←hlog,Nat.testBit_log2 hp.ne']
    | succ j =>
      rw [List.getElem?_cons_succ,show r+1-1-(j+1)=r-(j+1) by omega,
        show n.testBit (r-(j+1))=h.testBit (r-(j+1)) from
          Nat.testBit_two_pow_add_gt (by omega) h]
      by_cases hz : j < r-h.size
      · rw [List.getElem?_append_left (by simpa using hz),List.getElem?_replicate_of_lt hz,
          Nat.testBit_lt_two_pow (Nat.size_le.mp (by omega))]
      · rw [List.getElem?_append_right (by simp;omega),List.length_replicate,
          word_value h _ (by omega)]
        congr 2;omega
  · rw [List.getElem?_eq_none (by rw [word_length];omega),
      List.getElem?_eq_none (by simp [word_length];omega)]

lemma word_tail (n : ℕ) (hn : 0 < n) :
    word n = true :: (List.replicate (gap n) false ++ word (tail n)) := by
  have hl := (Nat.le_log2 hn.ne').mp (le_refl n.log2)
  have hu := Nat.lt_log2_self (n:=n)
  rw [pow_succ] at hu
  have he : 2^n.log2 + tail n=n := by unfold tail;omega
  simpa only [he,gap] using word_prefix n.log2 (tail n) (by unfold tail;omega)

private lemma zeros_before (p g : ℕ) (w : List Bool) :
    F p (List.replicate g false ++ w)=(p+1:ℚ)^g*F p w := by
  induction g with
  | zero => simp
  | succ g ih => rw [List.replicate_succ,List.cons_append,Ffalse,ih,pow_succ];ring

/-- Every column counts permutations after normalizing by its factorial. -/
theorem normalized (n p : ℕ) : F p (word n)=(p+1).factorial*(table n (p+1):ℚ) := by
  induction n using Nat.strong_induction_on generalizing p with
  | h n ih =>
    by_cases h0 : n=0
    · subst n;rw [table];simp [word,Fnil]
    have hn := Nat.pos_of_ne_zero h0
    have ht : tail n<n := Nat.sub_lt hn (Nat.two_pow_pos _)
    conv_rhs => rw [table, dif_pos hn]
    rw [word_tail n hn,Ftrue,zeros_before,zeros_before,ih _ ht,ih _ ht]
    push_cast
    rw [Nat.factorial_succ (p+1),Nat.cast_mul]
    push_cast;ring

/-- Kurkov's conjecture. -/
theorem first_column (n : ℕ) : table n 1=(A329369 n:ℤ) := by
  have hc := normalized n 0
  rw [←count_word] at hc
  norm_num at hc
  exact_mod_cast hc.symm

end Conjectures.ExcedanceTable
