/-
Nine conjectures on Kurkov's binary polynomial triangle

A zero bit takes the weighted forward difference of a row polynomial and a
one bit multiplies it by X. In the rising-factorial basis the first operation
is diagonal. The two operations also give a signed expansion that counts
permutations by their exact excedance sets. Together they prove eight of the
nine formulas. The fifth fails for the empty prefix and for an overflowing
suffix. Its bounded-suffix version holds for every positive prefix.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A373183.md
-/

module
public import Conjectures.A357990
public import Mathlib.RingTheory.Polynomial.Pochhammer
public import Mathlib.Combinatorics.Enumerative.Stirling
public import Mathlib.Tactic

/-! # Kurkov's binary polynomial triangle -/
@[expose] public section
namespace Conjectures.BinaryRows
open Polynomial BinaryStirling ExcedanceTable Finset

/-- The weighted forward difference in Kurkov's even-row recurrence. -/
noncomputable def D (P : ℚ[X]) := X * (P.comp (X + 1) - P)

/-- Process the binary prefix from left to right, starting at a polynomial P. -/
noncomputable def act : List Bool → ℚ[X] → ℚ[X]
  | [], P => P
  | false :: w, P => act w (D P)
  | true :: w, P => act w (X * P)

/-- The row polynomial defined by the A373183 PARI program. -/
noncomputable def row (n : ℕ) : ℚ[X] := act (word n) X

lemma act_append (a b : List Bool) (P : ℚ[X]) : act (a++b) P = act b (act a P) := by
  induction a generalizing P with
  | nil => rfl
  | cons t a ih => cases t <;> simp [act, ih]

private lemma D_add (P Q : ℚ[X]) : D (P+Q) = D P+D Q := by simp [D, add_comp];ring
private lemma D_sub (P Q : ℚ[X]) : D (P-Q) = D P-D Q := by simp [D, sub_comp];ring
private lemma D_scale (c : ℚ) (P : ℚ[X]) : D (C c*P) = C c*D P := by
  simp [D, mul_comp];ring
private lemma DX : D X = X := by simp [D]
private lemma D_X_mul (P : ℚ[X]) : D (X*P) = X*P+(X+1)*D P := by simp [D, mul_comp];ring

lemma act_add (w : List Bool) (P Q : ℚ[X]) : act w (P+Q) = act w P+act w Q := by
  induction w generalizing P Q with
  | nil => rfl
  | cons b w ih => cases b <;> simp [act, D_add, mul_add, ih]
lemma act_sub (w : List Bool) (P Q : ℚ[X]) : act w (P-Q) = act w P-act w Q := by
  induction w generalizing P Q with
  | nil => rfl
  | cons b w ih => cases b <;> simp [act, D_sub, mul_sub, ih]
lemma act_scale (w : List Bool) (c : ℚ) (P : ℚ[X]) :
    act w (C c*P) = C c*act w P := by
  induction w generalizing P with
  | nil => rfl
  | cons b w ih =>
    cases b
    · simp [act, D_scale, ih]
    · rw [act, show X*(C c*P) = C c*(X*P) by ring, ih];rfl

lemma row_zero : row 0 = X := by simp [row, word, act]
lemma row_odd (n : ℕ) : row (2*n+1) = X*row n := by
  have hw : word (2*n+1) = word n++[true] := by
    simpa [Nat.bit_val] using wordNatBit true n (by simp [Nat.bit_val])
  simp [row, hw, act_append, act]
lemma row_even (n : ℕ) : row (2*n) = D (row n) := by
  by_cases hn : n = 0
  · simp [hn, row_zero, DX]
  have hw : word (2*n) = word n++[false] := by
    simpa [Nat.bit_val] using wordNatBit false n (by simp [Nat.bit_val, hn])
  simp [row, hw, act_append, act]

private lemma val_odd (n : ℕ) : padicValNat 2 (2*n+1) = 0 :=
  padicValNat.eq_zero_of_not_dvd (by omega)

/-- Conjecture 1 for every positive row. -/
theorem lowest_one (n : ℕ) (hn : 0 < n) :
    let l := 2^padicValNat 2 n
    row (2*n) = row n+row (n-l)+row (2*n-l) := by
  dsimp only
  induction n using Nat.strong_induction_on with
  | h n ih =>
    let a := n/2
    by_cases he : n%2 = 0
    · have ha : 0 < a := by dsimp [a];omega
      have ha' : a < n := by dsimp [a];omega
      have heq : n = 2*a := by dsimp [a];omega
      have hv : padicValNat 2 n = padicValNat 2 a+1 := by
        rw [heq, padicValNat.mul (by decide) ha.ne', padicValNat.self (by decide), Nat.add_comm]
      have hl : 2^(padicValNat 2 n) = 2*2^(padicValNat 2 a) := by rw [hv, pow_succ, Nat.mul_comm]
      rw [hl, heq, show 2*a-2*2^padicValNat 2 a = 2*(a-2^padicValNat 2 a) by omega,
        show 2*(2*a)-2*2^padicValNat 2 a = 2*(2*a-2^padicValNat 2 a) by omega]
      conv_lhs => rw [row_even (2*a), ih a ha' ha, D_add, D_add]
      rw [row_even a, row_even (a-_), row_even (2*a-_)]
    · have heq : n = 2*a+1 := by dsimp [a];omega
      rw [heq, val_odd, pow_zero, show 2*a+1-1 = 2*a by omega,
        show 2*(2*a+1)-1 = 2*(2*a)+1 by omega, row_even (2*a+1), row_odd,
        row_odd (2*a), row_even a, D_X_mul];ring

noncomputable abbrev U (i : ℕ) := ascPochhammer ℚ i

lemma D_rising (i : ℕ) : D (U i) = C (i:ℚ)*U i := by
  unfold D U
  rw [mul_sub, ←ascPochhammer_succ_left, ascPochhammer_succ_right, Polynomial.C_eq_natCast];ring

lemma X_rising (i : ℕ) : X*U i = U (i+1)-C (i:ℚ)*U i := by
  simp only [U, ascPochhammer_succ_right, Polynomial.C_eq_natCast];ring

lemma zero_run (g i : ℕ) : act (List.replicate g false) (U i) = C ((i:ℚ)^g)*U i := by
  induction g with
  | zero => simp [act]
  | succ g ih =>
    rw [List.replicate_succ, act, D_rising, act_scale, ih, pow_succ, map_mul];ring

private lemma rising_eval (i : ℕ) : (U i).eval 1 = i.factorial := by
  induction i with
  | zero => simp [U]
  | succ i ih =>
    rw [U, ascPochhammer_succ_eval, Nat.factorial_succ, Nat.cast_mul]
    change (U i).eval 1*(1+i) = _
    rw [ih];push_cast;ring

/-- The same bit operators evaluate the permutation-counting functional. -/
theorem eval_exact (w : List Bool) (p : ℕ) :
    (act w (U (p+1))).eval 1 = F p w := by
  induction w generalizing p with
  | nil => simp [act, rising_eval, Fnil]
  | cons b w ih =>
    cases b
    · rw [act, D_rising, act_scale, eval_mul, eval_C, ih, Ffalse];push_cast;rfl
    · rw [act, X_rising, act_sub, act_scale, eval_sub, eval_mul, eval_C, ih, ih, Ftrue];push_cast;rfl

theorem row_eval_one (n : ℕ) : (row n).eval 1 = (A329369 n:ℚ) := by
  rw [count_word, ←eval_exact];simp [row, U]

/-- The polynomial from the generalized initial row of Conjecture 6. -/
noncomputable def extended (n m : ℕ) := act (word n) (U m)

lemma weight_bits (n : ℕ) : (word n).count true = wt n := by
  induction n using Nat.binaryRec' with
  | zero => simp [word, wt]
  | bit b n h ih =>
    have hn := Nat.bit_ne_zero_iff.mpr h
    rw [wordNatBit b n hn, List.count_append, ih]
    unfold wt
    rw [Nat.digits_eq_cons_digits_div (by decide : 1 < 2) hn]
    cases b <;> simp [Nat.bit_val, List.count_cons, show (2*n+1)/2 = n by omega]

private lemma wt_tail (n : ℕ) (hn : 0 < n) : wt n = wt (tail n)+1 := by
  rw [←weight_bits n, word_tail n hn]
  simp [List.count_replicate, weight_bits]

private lemma act_deg (w : List Bool) (m : ℕ) :
    (act w (U m)).natDegree ≤ m+w.count true := by
  induction w generalizing m with
  | nil => simp [act, U, ascPochhammer_natDegree]
  | cons b w ih =>
    cases b
    · rw [act, D_rising, act_scale]
      exact (natDegree_C_mul_le _ _).trans (by simpa [List.count_cons] using ih m)
    · rw [act, X_rising, act_sub, act_scale]
      apply (natDegree_sub_le _ _).trans;apply max_le
      · simpa [List.count_cons, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using ih (m+1)
      · apply (natDegree_C_mul_le _ _).trans
        have := ih m;simp [List.count_cons];omega

private lemma extended_step (n m : ℕ) (hn : 0 < n) :
    extended n m = C ((m+1:ℚ)^(gap n))*extended (tail n) (m+1)-
      C ((m:ℚ)^(gap n+1))*extended (tail n) m := by
  rw [extended, word_tail n hn, act, X_rising, act_append, act_sub, act_scale,
    zero_run, zero_run, act_sub, act_scale]
  simp only [←mul_assoc, ←map_mul, act_scale]
  change _ = C _*act _ _-C _*act _ _
  push_cast;rw [pow_succ];ring_nf

/-- Reversed coefficient array given by Kurkov's independent leftmost-one recursion.
Here j is one-based, and k = 0 is the zero column. -/
noncomputable def d (n m j : ℕ) : ℚ :=
  if j = 0 then 0 else
  if hn : n = 0 then
    if j ≤ m then (Nat.stirlingFirst m (m-j+1):ℚ) else 0
  else
    (m+1:ℚ)^gap n * d (tail n) (m+1) j -
      (m:ℚ)^(gap n+1) * d (tail n) m (j-1)
termination_by n
decreasing_by all_goals exact Nat.sub_lt (Nat.pos_of_ne_zero hn) (Nat.two_pow_pos _)

private lemma rising_coeff (m k : ℕ) : (U m).coeff k = (Nat.stirlingFirst m k:ℚ) := by
  induction m generalizing k with
  | zero => cases k <;> simp [U, coeff_one]
  | succ m ih =>
    cases k with
    | zero => simp [U, ascPochhammer_succ_left]
    | succ k =>
      rw [U, ascPochhammer_succ_right, mul_add, coeff_add, coeff_mul_X, Nat.stirlingFirst_succ_succ,
        ←Polynomial.C_eq_natCast, coeff_mul_C]
      change (U m).coeff k+(U m).coeff (k+1)*_ = _
      rw [ih, ih];push_cast;ring

private lemma coeff_zero_extended (n m : ℕ) (hm : 0 < m) : (extended n m).coeff 0 = 0 := by
  unfold extended
  suffices ∀ (w : List Bool) (P : ℚ[X]), P.coeff 0 = 0 → (act w P).coeff 0 = 0 from
    this _ _ (by rw [rising_coeff];cases m <;> simp_all)
  intro w;induction w with
  | nil => intro P h;exact h
  | cons b w ih =>
    intro P _;cases b <;> apply ih <;> simp [D]

/-- Generalized row coefficients, proving Conjecture 6 for every positive initial order. -/
theorem d_coefficient (n m j : ℕ) (hm : 0 < m) (hj : 0 < j) (hmax : j ≤ wt n+m+1) :
    d n m j = (extended n m).coeff (wt n+m+1-j) := by
  induction n using Nat.strong_induction_on generalizing m j with
  | h n ih =>
    by_cases hn : n = 0
    · subst n
      rw [d, if_neg hj.ne', dif_pos rfl]
      simp only [extended, word, act, wt, Nat.digits_zero, List.count_nil, Nat.zero_add, rising_coeff] at *
      by_cases hle : j ≤ m
      · rw [if_pos hle, show m-j+1 = m+1-j by omega]
      · have hzero : m+1-j = 0 := by omega
        rw [if_neg hle, hzero];cases m <;> simp_all
    · have ht : tail n < n := Nat.sub_lt (Nat.pos_of_ne_zero hn) (Nat.two_pow_pos _)
      have hw := wt_tail n (Nat.pos_of_ne_zero hn)
      rw [d, if_neg hj.ne', dif_neg hn, extended_step n m (Nat.pos_of_ne_zero hn), coeff_sub, coeff_C_mul, coeff_C_mul]
      rw [ih _ ht (m+1) j (by omega) hj (by omega)]
      rw [show wt (tail n)+(m+1)+1-j = wt n+m+1-j by omega]
      by_cases h1 : j = 1
      · subst j;rw [show 1-1 = 0 by decide, d, if_pos rfl,
          coeff_eq_zero_of_natDegree_lt (p:=extended (tail n) m) (by
            have he := act_deg (word (tail n)) m
            rw [weight_bits] at he;change (act (word (tail n)) (U m)).natDegree < _;omega)]
      · rw [ih _ ht m (j-1) hm (by omega) (by omega),
          show wt (tail n)+m+1-(j-1) = wt n+m+1-j by omega]

/-- Conjecture 4 identifies the original triangle with the m = 1 row of d. -/
theorem d_original (n k : ℕ) (hk : 0 < k) (hmax : k ≤ wt n+1) :
    (row n).coeff k = d n 1 (wt n+2-k) := by
  rw [d_coefficient _ _ _ (by decide) (by omega) (by omega)]
  simp [extended, U, row, show wt n+1+1-(wt n+2-k) = k by omega]

private lemma act_zero (w : List Bool) : act w 0 = 0 := by
  have h := act_scale w 0 (1:ℚ[X]);simpa using h
private lemma act_sum {α : Type*} (w : List Bool) (s : Finset α) (f : α → ℚ[X]) :
    act w (∑ i∈s, f i) = ∑ i∈s, act w (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [act_zero]
  | insert a s ha ih => simp [ha, act_add, ih]

private lemma ones_act (r : ℕ) (P : ℚ[X]) : act (List.replicate r true) P = X^r*P := by
  induction r generalizing P with
  | zero => simp [act]
  | succ r ih => rw [List.replicate_succ, act, ih, pow_succ];ring

/-- Any prescribed suffix acts linearly on the monomials of a row polynomial. -/
theorem suffix_expansion (w v : List Bool) (m : ℕ) (hm : 0 < m) :
    (act (w++v) (U m)).eval 1 =
      ∑ j∈range (w.count true+m),
        (act w (U m)).coeff (j+1) *
          (act (List.replicate j true ++ v) X).eval 1 := by
  let P := act w (U m)
  have hdeg : P.natDegree < w.count true+m+1 := by have := act_deg w m;dsimp [P];omega
  have hzero : P.coeff 0 = 0 := by
    suffices ∀ (a : List Bool) (Q : ℚ[X]), Q.coeff 0 = 0 → (act a Q).coeff 0 = 0 from
      this _ _ (by rw [rising_coeff];cases m <;> simp_all)
    intro a;induction a with
    | nil => intro Q h;exact h
    | cons b a ih => intro Q _;cases b <;> apply ih <;> simp [D]
  rw [act_append]
  change (act v P).eval 1 = _
  conv_lhs => rw [P.as_sum_range_C_mul_X_pow' hdeg, act_sum, eval_finsetSum, Finset.sum_range_succ']
  simp only [hzero, map_zero, zero_mul, act_zero, eval_zero, add_zero]
  apply Finset.sum_congr rfl
  intro j hj
  rw [act_scale, eval_mul, eval_C, act_append, ones_act, pow_succ]

/-- The binary encoding of a word; initial zero bits have no effect. -/
def encode (w : List Bool) := w.foldl (fun n b => 2*n+b.toNat) 0

lemma encode_snoc (w : List Bool) (b : Bool) : encode (w++[b]) = 2*encode w+b.toNat := by
  simp [encode, List.foldl_append]

lemma standard_word (w : List Bool) :
    ∃ z, w = List.replicate z false ++ word (encode w) := by
  induction w using List.reverseRecOn with
  | nil => exact ⟨0, by simp [word, encode]⟩
  | append_singleton w b ih =>
    obtain ⟨z, hz⟩ := ih
    by_cases hzero : Nat.bit b (encode w) = 0
    · have h : encode w = 0 ∧ b = false := by cases b <;> simpa [Nat.bit_val] using hzero
      rw [h.1] at hz
      simp only [word, List.append_nil] at hz
      exact ⟨z+1, by rw [encode_snoc, h.1, h.2];simp [word, List.replicate_succ', hz]⟩
    · refine ⟨z, ?_⟩
      rw [encode_snoc, show 2*encode w+b.toNat = Nat.bit b (encode w) from (Nat.bit_val ..).symm,
        wordNatBit _ _ hzero, ←List.append_assoc, ←hz]

lemma encode_word (n : ℕ) : encode (word n) = n := by
  induction n using Nat.binaryRec' with
  | zero => simp [word, encode]
  | bit b n h ih =>
    rw [wordNatBit b n (Nat.bit_ne_zero_iff.mpr h), encode_snoc, ih, Nat.bit_val]

lemma encode_append (w v : List Bool) :
    encode (w++v) = 2^v.length*encode w+encode v := by
  induction v using List.reverseRecOn with
  | nil => simp [encode]
  | append_singleton v b ih =>
    rw [←List.append_assoc, encode_snoc, ih, encode_snoc]
    simp [pow_succ];ring

lemma encode_ones (j : ℕ) : encode (List.replicate j true) = 2^j-1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [List.replicate_succ', encode_snoc, ih, pow_succ];simp;have := Nat.two_pow_pos j;omega

private lemma initial_zeros (z : ℕ) : act (List.replicate z false) X = X := by
  induction z with
  | zero => rfl
  | succ z ih => rw [List.replicate_succ, act, DX, ih]

private lemma encoded_row (w : List Bool) : act w X = row (encode w) := by
  obtain ⟨z, hz⟩ := standard_word w
  conv_lhs => rw [hz, act_append, initial_zeros]
  rfl

private lemma suffix_value (v : List Bool) (j : ℕ) :
    (act (List.replicate j true++v) X).eval 1 =
      (A329369 (2^v.length*(2^j-1)+encode v):ℚ) := by
  rw [encoded_row, row_eval_one, encode_append, encode_ones]

private lemma pad_word (m q : ℕ) (hq : q < 2^m) :
    ∃ v : List Bool, v.length = m ∧ encode v = q := by
  have hsize : q.size ≤ m := Nat.size_le.mpr hq
  refine ⟨List.replicate (m-q.size) false ++ word q, by simp [word_length];omega, ?_⟩
  have hz (r : ℕ) : encode (List.replicate r false) = 0 := by
    induction r with
    | zero => rfl
    | succ r ih => rw [List.replicate_succ', encode_snoc, ih];rfl
  rw [encode_append, hz, encode_word, mul_zero, zero_add]

lemma positive_word_append (n : ℕ) (hn : 0 < n) (v : List Bool) :
    word n++v = word (2^v.length*n+encode v) := by
  obtain ⟨z, hz⟩ := standard_word (word n++v)
  rw [encode_append, encode_word] at hz
  cases z with
  | zero => simpa using hz
  | succ z =>
    rw [word_tail n hn, List.replicate_succ, List.cons_append, List.cons_append] at hz
    simp at hz

private lemma extended_odd (n m : ℕ) : extended (2*n+1) m = X*extended n m := by
  have h := wordNatBit true n (by simp [Nat.bit_val])
  rw [show Nat.bit true n = 2*n+1 by simp [Nat.bit_val]] at h
  simp [extended, h, act_append, act]

private lemma low_zero (n m i : ℕ) (hm : 0 < m) (hi : i < padicValNat 2 (n+1)+1) :
    (extended n m).coeff i = 0 := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    cases i with
    | zero => exact coeff_zero_extended _ _ hm
    | succ i =>
      by_cases he : n%2 = 0
      · have hv : padicValNat 2 (n+1) = 0 := padicValNat.eq_zero_of_not_dvd (by omega)
        omega
      · let a := n/2
        have ha : n = 2*a+1 := by dsimp [a];omega
        have hv : padicValNat 2 (n+1) = padicValNat 2 (a+1)+1 := by
          rw [show n+1 = 2*(a+1) by omega, padicValNat.mul (by decide) (by omega),
            padicValNat.self (by decide), Nat.add_comm]
        rw [ha, extended_odd, coeff_X_mul]
        exact ih a (by omega) i (by omega)

private lemma index_sum (b l : ℕ) (f : ℕ → ℚ) (hl : 0 < l) (hz : ∀ i, i < l → f i = 0) :
    ∑ i∈Icc l b, f i = ∑ j∈range b, f (j+1) := by
  have he : ∑ i∈Icc l b, f i = ∑ i∈Icc 1 b, f i := by
    apply Finset.sum_subset_zero_on_sdiff (fun i hi => by
      simp only [Finset.mem_Icc] at hi ⊢;omega)
      (fun i hi => by simp only [Finset.mem_sdiff, Finset.mem_Icc] at hi;apply hz;omega)
      (by intros;rfl)
  rw [he, ←Finset.Ico_add_one_right_eq_Icc, Finset.sum_Ico_eq_sum_range]
  simp [Nat.add_comm]

/-- Conjecture 2 with Lecras's corrected range for the suffix q. -/
theorem prefix_count (n m q : ℕ) (hq : q < 2^m) :
    (A329369 (2^m*n+q):ℚ) =
      ∑ i ∈ Icc (padicValNat 2 (n+1)+1) (wt n+1),
        (row n).coeff i*(A329369 (2^m*(2^(i-1)-1)+q):ℚ) := by
  obtain ⟨v, hv, hqv⟩ := pad_word m q hq
  rw [index_sum (wt n+1) (padicValNat 2 (n+1)+1)
    (fun i => (row n).coeff i*(A329369 (2^m*(2^(i-1)-1)+q):ℚ)) (by omega) (fun i hi => by
    have h := low_zero n 1 i (by decide) hi
    simpa [extended, U, row] using congrArg (· * (A329369 (2^m*(2^(i-1)-1)+q):ℚ)) h)]
  have h := suffix_expansion (word n) v 1 (by decide)
  simp only [U, ascPochhammer_one, encoded_row, row_eval_one, encode_append,
    encode_word, hv, hqv, weight_bits, encode_ones] at h
  simpa [Nat.add_sub_cancel, row, hv, hqv] using h

private lemma prefix_sum (n k : ℕ) (v : List Bool) (hk : 0 < k) :
    (act (word n++v) (U k)).eval 1 =
      ∑ i∈Icc (padicValNat 2 (n+1)+1) (wt n+k),
        d n k (wt n+k+1-i)*(A329369 (2^v.length*(2^(i-1)-1)+encode v):ℚ) := by
  rw [suffix_expansion _ _ _ hk, weight_bits]
  have hto : ∑ i∈Icc (padicValNat 2 (n+1)+1) (wt n+(k)),
      (extended n (k)).coeff i*(A329369 (2^v.length*(2^(i-1)-1)+encode v):ℚ) = _ :=
    index_sum _ _ _ (by omega) (fun i hi => by rw [low_zero n (k) i hk hi, zero_mul])
  calc
    _ = ∑ i∈Icc (padicValNat 2 (n+1)+1) (wt n+(k)),
        (extended n (k)).coeff i*(A329369 (2^v.length*(2^(i-1)-1)+encode v):ℚ) := by
      rw [hto];simp [extended, suffix_value]
    _ = _ := by
      apply Finset.sum_congr rfl;intro i hi
      simp only [Finset.mem_Icc] at hi
      rw [d_coefficient n (k) _ (by omega) (by omega) (by omega),
        show wt n+(k)+1-(wt n+(k)+1-i) = i by omega]

/-- Corrected Conjecture 5 for a nonempty binary prefix and a suffix of at most m bits. -/
theorem shifted_prefix (n k m q : ℕ) (hn : 0 < n) (hk : 0 < k) (hq : q < 2^m) :
    ∑ i ∈ Icc (padicValNat 2 (n+1)+1) (wt n+k),
      d n k (wt n+k+1-i)*(A329369 (2^m*(2^(i-1)-1)+q):ℚ) =
      k.factorial*(table (2^m*n+q) k:ℚ) := by
  obtain ⟨v, hv, hqv⟩ := pad_word m q hq
  obtain ⟨p, rfl⟩ : ∃ p, k = p+1 := ⟨k-1, by omega⟩
  have h := prefix_sum n (p+1) v hk
  rw [positive_word_append n hn v, hv, hqv, eval_exact, normalized] at h
  exact h.symm

/-- For the empty prefix each leading zero of the padded suffix contributes a factor k. -/
theorem empty_prefix (k m q : ℕ) (hk : 0 < k) (hq : q < 2^m) :
    ∑ i∈Icc 1 k, d 0 k (k+1-i)*(A329369 (2^m*(2^(i-1)-1)+q):ℚ) =
      (k:ℚ)^(m-q.size)*(k.factorial*(table q k:ℚ)) := by
  obtain ⟨v, hv, he⟩ := pad_word m q hq
  obtain ⟨z, hz⟩ := standard_word v
  rw [he] at hz
  have hlen := congrArg List.length hz
  simp only [hv, List.length_append, List.length_replicate, word_length] at hlen
  obtain ⟨p, rfl⟩ : ∃ p, k = p+1 := ⟨k-1, by omega⟩
  have h := prefix_sum 0 (p+1) v hk
  simp only [word, List.nil_append, hv, he, wt, Nat.digits_zero, List.count_nil, Nat.zero_add,
    padicValNat.one, Nat.reduceAdd] at h
  rw [←h, hz, act_append, zero_run, act_scale, eval_mul, eval_C, eval_exact, normalized]
  congr 2;omega

private lemma values_small : A329369 0 = 1 ∧ A329369 1 = 1 ∧ A329369 2 = 3 ∧ A329369 3 = 1 := by
  have one (n : ℕ) := first_column n
  have e (n k : ℕ) (hn : 0 < n) : table n k =
      table (tail n) (k+1)*(k+1:ℤ)^(gap n+1)-table (tail n) k*(k:ℤ)^(gap n+1) := by
    conv_lhs => rw [table, dif_pos hn]
  have u0 : ∀ j, table 0 j = 1 := by intro j;rw [table];norm_num
  have u1 (j : ℕ) : table 1 j = 1 := by rw [e _ _ (by decide)];norm_num [show tail 1 = 0 by decide, show gap 1 = 0 by decide, u0]
  have t0 := one 0;have t1 := one 1;have t2 := one 2;have t3 := one 3
  rw [u0] at t0;rw [u1] at t1
  rw [e _ _ (by decide)] at t2 t3
  norm_num [show tail 2 = 0 by decide, show gap 2 = 1 by decide, show tail 3 = 1 by decide, show gap 3 = 0 by decide, u0, u1] at t0 t1 t2 t3
  omega

/-- Even with q below 2^m, Conjecture 5 as printed fails at n = 0, k = 2, m = 1, q = 0. -/
theorem fifth_counterexample :
    ∑ i ∈ Icc (padicValNat 2 (0+1)+1) (wt 0+2),
      d 0 2 (wt 0+2+1-i)*(A329369 (2^1*(2^(i-1)-1)+0):ℚ) ≠
      (2:ℕ).factorial*(table (2^1*0+0) 2:ℚ) := by
  obtain ⟨h0, _, h2, _⟩ := values_small
  have hI : Finset.Icc 1 2 = ({1, 2}:Finset ℕ) := by decide
  have hD (j : ℕ) (hj : 0 < j) : d 0 2 j = if j ≤ 2 then (Nat.stirlingFirst 2 (2-j+1):ℚ) else 0 := by
    rw [d, if_neg hj.ne', dif_pos rfl]
  have ht : table 0 2 = 1 := by rw [table];norm_num
  norm_num [wt, hI, hD, h0, h2, ht, Nat.stirlingFirst]

/-- Without the suffix bound the fifth conjecture fails even with n positive.
For n = 2, k = 1, m = 0, q = 1 the two sides are 7 and 1. -/
theorem fifth_unbounded_suffix :
    ∑ i ∈ Icc (padicValNat 2 (2+1)+1) (wt 2+1),
      d 2 1 (wt 2+1+1-i)*(A329369 (2^0*(2^(i-1)-1)+1):ℚ) ≠
      (1:ℕ).factorial*(table (2^0*2+1) 1:ℚ) := by
  obtain ⟨_, h1, h2, h3⟩ := values_small
  have hv : padicValNat 2 (2+1) = 0 := padicValNat.eq_zero_of_not_dvd (by decide)
  have hw : wt 2 = 1 := by decide
  have hi : Finset.Icc 1 2 = ({1, 2}:Finset ℕ) := by decide
  have hh : table 3 1 = 1 := by rw [first_column, h3];rfl
  have base (m j : ℕ) : d 0 m j = if j = 0 then 0 else
      if j ≤ m then (Nat.stirlingFirst m (m-j+1):ℚ) else 0 := by rw [d]; simp
  have hd1 : d 2 1 1 = 2 := by
    rw [d]; simp only [show gap 2 = 1 by decide, show tail 2 = 0 by decide]
    norm_num [base, Nat.stirlingFirst]
  have hd2 : d 2 1 2 = 1 := by
    rw [d]; simp only [show gap 2 = 1 by decide, show tail 2 = 0 by decide]
    norm_num [base, Nat.stirlingFirst]
  norm_num [hv, hw, hi, hh, hd1, hd2, h1, h2, Nat.factorial]

/-- The leading r coefficients of B, shifted to positive powers 1 through r. -/
private noncomputable def block (a : ℕ) (B : ℚ[X]) : ℕ → ℚ[X]
  | 0 => 0
  | r+1 => X*block a B r + (if r ≤ a then C (B.coeff (a+1-r))*X else 0)

private lemma block_zero (a r : ℕ) (B : ℚ[X]) : (block a B r).coeff 0 = 0 := by
  cases r with
  | zero => simp [block]
  | succ r => simp [block];split <;> simp

private lemma block_coeff (a r j : ℕ) (B : ℚ[X]) :
    (block a B r).coeff (j+1) =
      if j < r ∧ r-(j+1) ≤ a then B.coeff (a+1-(r-(j+1))) else 0 := by
  induction r generalizing j with
  | zero => simp [block]
  | succ r ih =>
    rw [block, coeff_add, coeff_X_mul]
    cases j with
    | zero => rw [block_zero];by_cases h : r ≤ a <;> simp [h]
    | succ j =>
      rw [ih]
      have hz : (if r ≤ a then C (B.coeff (a+1-r))*X else 0).coeff (j+1+1) = 0 := by
        split <;> simp [coeff_mul_X]
      rw [hz, add_zero];simp only [Nat.succ_lt_succ_iff, Nat.succ_sub_succ_eq_sub]

private lemma D_block (a r : ℕ) (B : ℚ[X]) :
    D (block a B (r+1)) = (X+1)*D (block a B r)+block a B (r+1) := by
  rw [block, D_add, D_X_mul];split_ifs
  · rw [D_scale, DX];ring
  · simp [D];ring

/-- Kurkov's triangular sweep, with row zero initialized to zero.
At row one its only nonzero candidate is the leading coefficient of row 2k. -/
noncomputable def e (k : ℕ) : ℕ → ℕ → ℚ
  | 0, _ => 0
  | r+1, 0 => 0
  | r+1, j+1 =>
    e k r (j+1)+e k r j+
      (if j < r+1 ∧ r+1-(j+1) ≤ wt k then
        (row (2*k)).coeff (wt k+1-(r+1-(j+1))) else 0)

private lemma e_block (k r j : ℕ) : e k r j = (D (block (wt k) (row (2*k)) r)).coeff j := by
  induction r generalizing j with
  | zero => simp [e, D, block]
  | succ r ih =>
    cases j with
    | zero => simp [e, D]
    | succ j =>
      rw [e, D_block, add_mul, coeff_add, coeff_add, one_mul, coeff_X_mul, block_coeff, ih, ih]
      ring

theorem e_first (k : ℕ) : e k 1 1 = (row (2*k)).coeff (wt k+1) := by simp [e]

private lemma block_full (a : ℕ) (B : ℚ[X]) (hz : B.coeff 0 = 0) (hd : B.natDegree ≤ a+1) :
    block a B (a+1) = B := by
  ext j
  cases j with
  | zero => rw [block_zero, hz]
  | succ j =>
    rw [block_coeff];split_ifs with h
    · congr 1;omega
    · rw [coeff_eq_zero_of_natDegree_lt (p:=B) (by omega)]

private lemma block_extra (a m : ℕ) (B : ℚ[X]) (hz : B.coeff 0 = 0) (hd : B.natDegree ≤ a+1) :
    block a B (a+1+m) = X^m*B := by
  induction m with
  | zero => simp [block_full a B hz hd]
  | succ m ih =>
    rw [show a+1+(m+1) = a+1+m+1 by omega, block, if_neg (by omega), add_zero, ih, pow_succ];ring

private lemma row_degree (n : ℕ) : (row n).natDegree ≤ wt n+1 := by
  simpa [row, U, weight_bits, Nat.add_comm] using act_deg (word n) 1

private lemma wt_even (k : ℕ) : wt (2*k) = wt k := by
  by_cases hk : k = 0
  · simp [hk]
  have h := wordNatBit false k (by simp [Nat.bit_val, hk])
  rw [show Nat.bit false k = 2*k by simp [Nat.bit_val]] at h
  rw [←weight_bits, h, List.count_append, weight_bits];simp

private lemma binary_run (m k : ℕ) :
    row (2^(m+1)*(2*k+1)-2) = D (X^m*row (2*k)) := by
  let w := (word (2*k)++List.replicate m true)++[false]
  have he : encode w = 2^(m+1)*(2*k+1)-2 := by
    dsimp only [w];rw [encode_snoc]
    simp only [encode_append, encode_word, encode_ones, List.length_replicate,
      Bool.toNat_false, Nat.add_zero, pow_succ, Nat.mul_add, Nat.mul_one]
    have := Nat.two_pow_pos m
    have hc : 2^m*2*(2*k) = 2*(2^m*(2*k)) := by ring
    omega
  rw [←he, ←encoded_row, show act w X = _ from act_append _ _ _, act_append, ones_act]
  rfl

/-- Conjecture 9 follows by applying the forward difference to the moving coefficient block. -/
theorem ninth (m k q : ℕ) :
    (row (2^(m+1)*(2*k+1)-2)).coeff q = e k (m+wt k+1) q := by
  have hz : (row (2*k)).coeff 0 = 0 := by
    simpa [row, extended, U] using coeff_zero_extended (2*k) 1 (by decide)
  have hd := row_degree (2*k)
  rw [wt_even] at hd
  rw [e_block, show m+wt k+1 = wt k+1+m by omega, block_extra _ _ _ hz hd, binary_run]

theorem e_outside (k r j : ℕ) (hj : r < j ∨ j = 0) : e k r j = 0 := by
  induction r generalizing j with
  | zero => simp [e]
  | succ r ih =>
    cases j with
    | zero => rfl
    | succ j =>
      have h : r < j := by omega
      rw [e, ih _ (Or.inl (by omega)), ih _ (Or.inl h), if_neg (by omega)];ring

def sign (n : ℕ) : ℚ := (-1)^n
private lemma sign_succ (n : ℕ) : sign (n+1) = - sign n := by simp [sign, pow_succ]
private lemma sign_pair (n : ℕ) : sign n * sign n = 1 := by
  induction n with
  | zero => simp [sign]
  | succ n ih => rw [sign_succ];simpa using ih

private lemma coefficient_step (w : List Bool) (b : Bool) (j : ℕ) :
    coefficients (w++[b]) (j+1) = (j+1:ℚ)*coefficients w (j+1)+
      if b then coefficients w j else 0 := by simp [coefficients, List.foldl_append]

private lemma coeff_zero (w : List Bool) : coefficients w 0 = 0 := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w b ih => simp [coefficients, List.foldl_append]

private lemma coefficient_above (w : List Bool) (j : ℕ) (hj : w.count true+1 < j) :
    coefficients w j = 0 := by
  induction w using List.reverseRecOn generalizing j with
  | nil => simp at hj;simp [coefficients, show j ≠ 1 by omega]
  | append_singleton w b ih =>
    cases j with
    | zero => omega
    | succ j =>
      rw [coefficient_step];cases b
      · simp at hj;simp [ih (j+1) (by omega)]
      · simp at hj;simp [ih j (by omega), ih (j+1) (by omega)]

private lemma basis_false (w : List Bool) (i : ℕ) :
    act (false::w) (U i) = C (i:ℚ)*act w (U i) := by rw [act, D_rising, act_scale]
private lemma basis_true (w : List Bool) (i : ℕ) :
    act (true::w) (U i) = act w (U (i+1))-C (i:ℚ)*act w (U i) := by
  rw [act, X_rising, act_sub, act_scale]

/-- Signed rising-factorial expansion for an arbitrary binary prefix and suffix. -/
theorem basis_expansion (w v : List Bool) :
    act (w++v) X = C (sign (w.count true))*
      ∑ j∈range (w.count true+1), C (sign j*coefficients w (j+1))*act v (U (j+1)) := by
  induction w using List.reverseRecOn generalizing v with
  | nil => simp [coefficients, sign, U]
  | append_singleton w b ih =>
    let d := w.count true
    have hz : coefficients w (d+1+1) = 0 := coefficient_above _ _ (by dsimp [d];omega)
    cases b
    · rw [List.append_assoc, ih]
      simp only [List.singleton_append, List.count_append, List.count_singleton, Bool.false_eq_true,
        coefficient_step, if_false, add_zero, basis_false, map_mul, Nat.cast_add, Nat.cast_one]
      congr 1;apply Finset.sum_congr rfl;intros;ring
    · rw [List.append_assoc, ih]
      simp only [List.singleton_append, List.count_append, List.count_singleton_self, coefficient_step,
        if_true, basis_true, Nat.cast_add, Nat.cast_one]
      let A (j : ℕ) := C (sign j*(j+1:ℚ)*coefficients w (j+1))*act v (U (j+1))
      let B (j : ℕ) := C (sign j*coefficients w (j+1))*act v (U (j+1+1))
      let E (j : ℕ) := C (sign j*coefficients w j)*act v (U (j+1))
      have hA : ∑ j∈range (d+1+1), A j = ∑ j∈range (d+1), A j := by
        rw [Finset.sum_range_succ];simp [A, hz]
      have hE : ∑ j∈range (d+1+1), E j = -(∑ j∈range (d+1), B j) := by
        rw [Finset.sum_range_succ'];simp only [E, coeff_zero, mul_zero, map_zero, zero_mul, add_zero,
          sign_succ, neg_mul, map_neg, Finset.sum_neg_distrib, B]
      have hR : (∑ j∈range (d+1+1), C (sign j*((j+1:ℚ)*coefficients w (j+1)+coefficients w j))*act v (U (j+1)))
           = ∑ j∈range (d+1+1), A j + ∑ j∈range (d+1+1), E j := by
        rw [←Finset.sum_add_distrib];apply Finset.sum_congr rfl;intros;simp [A, E, map_mul, mul_add];ring
      have hL : (∑ j∈range (d+1), C (sign j*coefficients w (j+1))*
          (act v (U (j+1+1))-C (j+1:ℚ)*act v (U (j+1))))
           = ∑ j∈range (d+1), B j - ∑ j∈range (d+1), A j := by
        rw [←Finset.sum_sub_distrib];apply Finset.sum_congr rfl;intros;simp [A, B, map_mul];ring
      change C (sign d)*_ = C (sign (d+1))*_
      rw [hR, hL, hE, hA, sign_succ, map_neg];ring

/-- Signed Stirling numbers of the first kind; Mathlib's stirlingFirst is unsigned. -/
def signedFirst (i q : ℕ) : ℚ := sign (i-q)*(Nat.stirlingFirst i q:ℚ)

private lemma sign_sub (a b : ℕ) (h : b ≤ a) : sign (a-b) = sign a*sign b := by
  have he : sign a = sign (a-b)*sign b := by simp only [sign, ←pow_add, Nat.sub_add_cancel h]
  rw [he, mul_assoc, sign_pair, mul_one]

/-- Parity sign for a difference of integers, valid in both orders. -/
def diffSign (a b : ℕ) : ℚ := (-1)^(a+b)

/-- Conjecture 8. The sign depends only on parity and is valid also above the row degree. -/
theorem eighth (m k q : ℕ) (hq : 0 < q) :
    (row (2^m*(2*k+1))).coeff q = diffSign (wt k) q*
      ∑ i∈Icc q (wt k+2), signedFirst i q*T k i*(i:ℚ)^m := by
  have h := congrArg (fun P : ℚ[X] => P.coeff q)
    (basis_expansion (word k++[true]) (List.replicate m false))
  have hzero (r : ℕ) : encode (List.replicate r false) = 0 := by
    induction r with
    | zero => rfl
    | succ r ih => rw [List.replicate_succ', encode_snoc, ih];rfl
  rw [encoded_row, encode_append, encode_snoc, encode_word, hzero] at h
  simp only [List.length_replicate, Bool.toNat_true, Nat.add_zero, List.count_append,
    List.count_singleton_self, weight_bits, coeff_C_mul, finsetSum_coeff, zero_run, rising_coeff] at h
  rw [h, index_sum _ _ _ hq (fun i hi => by simp [signedFirst, Nat.stirlingFirst_eq_zero_of_lt hi])]
  rw [Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl;intro j _
  rw [transfer];by_cases hqj : q ≤ j+1
  · rw [show diffSign (wt k) q = sign (wt k)*sign q by simp [diffSign, sign, pow_add]]
    simp only [signedFirst, sign_sub _ _ hqj, sign_succ]
    have := sign_pair q
    linear_combination (sign (wt k)*sign j*coefficients (word k++[true]) (j+1)*
      (j+1:ℕ)^m*(Nat.stirlingFirst (j+1) q:ℚ))*this
  · simp [signedFirst, Nat.stirlingFirst_eq_zero_of_lt (by omega : j+1 < q)]

/-- Conjecture 7, with the equivalent increasing-index order of summation. -/
theorem seventh (n k : ℕ) (hk : 0 < k) :
    (row n).coeff k = diffSign (wt n+1) k*
      ∑ i∈Icc (k+1) (wt n+2), signedFirst i (k+1)*T n i := by
  have he := eighth 0 n (k+1) (by omega)
  simp only [pow_zero, one_mul, row_odd, coeff_X_mul, mul_one] at he
  simpa only [diffSign, show wt n+1+k = wt n+(k+1) by omega] using he

/-- Source order of the same summands: the reflected index starts at one. -/
theorem seventh_reflected (n k : ℕ) (hk : 0 < k) :
    (row n).coeff k = diffSign (wt n+1) k*
      ∑ j∈Icc 1 (wt n+2-k), signedFirst (wt n+3-j) (k+1)*T n (wt n+3-j) := by
  rw [seventh _ _ hk];congr 1
  by_cases h : k ≤ wt n+2
  · rw [←Finset.Ico_add_one_right_eq_Icc, ←Finset.Ico_add_one_right_eq_Icc]
    have he := Finset.sum_Ico_reflect (fun i => signedFirst i (k+1)*T n i) 1
      (m:=wt n+2-k+1) (n:=wt n+3) (by omega)
    rw [show wt n+3+1-(wt n+2-k+1) = k+1 by omega,
      show wt n+3+1-1 = wt n+2+1 by omega] at he
    exact he.symm
  · rw [Finset.Icc_eq_empty_of_lt (by omega : wt n+2 < k+1),
      Finset.Icc_eq_empty_of_lt (by omega : wt n+2-k < 1)];simp
/-- Kurkov's additional leading-entry identity in Conjecture 4. -/
theorem d_leading (n : ℕ) : d n 1 1 = A341392 n := by
  have h := seventh n (wt n+1) (by omega)
  simp only [show wt n+1+1 = wt n+2 by omega, Finset.Icc_self, Finset.sum_singleton,
    signedFirst, Nat.sub_self, sign, pow_zero, Nat.stirlingFirst_self, Nat.cast_one, one_mul] at h
  have hs : diffSign (wt n+1) (wt n+1) = 1 := by
    simpa [diffSign, pow_add, sign] using sign_pair (wt n+1)
  rw [hs, one_mul, leading_column] at h
  rw [d_original n (wt n+1) (by omega) (by omega), show wt n+2-(wt n+1) = 1 by omega] at h
  exact h

/-- Kurkov's printed upper endpoint adds a final zero Stirling number. -/
theorem seventh_source (n k : ℕ) (hk : 0 < k) :
    (row n).coeff k = diffSign (wt n+1) k*
      ∑ j∈Icc 1 (wt n+3-k), signedFirst (wt n+3-j) (k+1)*T n (wt n+3-j) := by
  rw [seventh_reflected _ _ hk];congr 1
  by_cases h : k ≤ wt n+2
  · rw [show wt n+3-k = (wt n+2-k)+1 by omega]
    by_cases hcap : 0 < wt n+2-k
    · rw [Finset.sum_Icc_succ_top (by omega : 1 ≤ wt n+2-k+1),
        show wt n+3-(wt n+2-k+1) = k by omega]
      simp [signedFirst, Nat.stirlingFirst_eq_zero_of_lt (Nat.lt_succ_self k)]
    · have he : k = wt n+2 := by omega
      subst k;simp [signedFirst, Nat.stirlingFirst_eq_zero_of_lt]
  · have hz : wt n+3-k = 0 := by omega
    rw [hz, show wt n+2-k = 0 by omega]

/-- The polynomial Eulerian recurrence underlying the W-triangles of Conjecture 3.
Integer indices keep both sides of the support available as zero columns. -/
noncomputable def euler : ℕ → ℤ → ℚ[X]
  | 0, t => if t = 0 then X else 0
  | s+1, t => C ((t:ℚ)+1)*euler s t+(X+C ((s:ℚ)+1-t))*euler s (t-1)

private lemma D_affine (c : ℚ) (P : ℚ[X]) :
    D ((X+C c)*P) = (X+C c+1)*D P+X*P := by
  rw [add_mul, D_add, D_X_mul, D_scale];ring

private lemma euler_neg (s : ℕ) (t : ℤ) (ht : t < 0) : euler s t = 0 := by
  induction s generalizing t with
  | zero => simp [euler, ne_of_lt ht]
  | succ s ih => rw [euler, ih _ ht, ih _ (by omega)];ring

private lemma euler_above (s : ℕ) (t : ℤ) (ht : (s:ℤ) < t) : euler s t = 0 := by
  induction s generalizing t with
  | zero => simp [euler, show t ≠ 0 by omega]
  | succ s ih => rw [euler, ih _ (by omega), ih _ (by omega)];ring

private lemma euler_diag (s : ℕ) : euler s s = X^(s+1) := by
  induction s with
  | zero => simp [euler]
  | succ s ih =>
    rw [euler, euler_above s ((s+1:ℕ):ℤ) (by omega), show ((s+1:ℕ):ℤ)-1 = s by omega, ih]
    push_cast;ring_nf;simp

private lemma D_euler (s : ℕ) (t : ℤ) :
    D (euler s t) = C ((t:ℚ)+1)*euler s t+C ((s:ℚ)-t+1)*euler s (t-1) := by
  induction s generalizing t with
  | zero =>
    by_cases h : t = 0
    · simp [h, euler, DX, D]
    by_cases h1 : t = 1
    · simp [h1, euler, D]
    simp [euler, h, show t-1 ≠ 0 by omega, D]
  | succ s ih =>
    simp only [euler, D_add, D_affine, D_scale, ih]
    push_cast;simp only [map_add, map_sub, map_one, map_natCast, map_intCast];ring

/-- Finite forward difference of the powers in Kurkov's inner sum. -/
def differences (s g i : ℕ) : ℚ :=
  ∑ j∈range (i+1), (-1:ℚ)^j * (i.choose j:ℚ)*((s+1:ℚ)-j)^g

private lemma diff_zero (s i : ℕ) : differences s 0 i = if i = 0 then 1 else 0 := by
  unfold differences
  have h := add_pow (1:ℚ) (-1) i
  rw [show (1:ℚ)+(-1) = 0 by norm_num] at h
  rw [zero_pow_eq] at h
  calc _ = ∑ j∈range (i+1), (1:ℚ)^j*(-1)^(i-j)*(i.choose j:ℚ) := by
         rw [←Finset.sum_range_reflect (fun j => (1:ℚ)^j*(-1)^(i-j)*(i.choose j:ℚ)) (i+1)]
         apply Finset.sum_congr rfl;intro j hj
         simp only [Finset.mem_range] at hj
         simp [show i+1-1-j = i-j by omega, show i-(i-j) = j by omega, Nat.choose_symm (by omega : j ≤ i)]
       _ = _ := by rw [←h]

private lemma diff_step_zero (s g : ℕ) :
    differences s (g+1) 0 = (s+1:ℚ)*differences s g 0 := by simp [differences, pow_succ];ring

private lemma diff_step_succ (s g i : ℕ) :
    differences s (g+1) (i+1) =
      ((s:ℚ)-i)*differences s g (i+1)+(i+1:ℚ)*differences s g i := by
  have choose_weight (j : ℕ) (hj : j ≤ i+1) :
      ((i+1:ℚ)-j)*((i+1).choose j:ℚ) = (i+1:ℚ)*(i.choose j:ℚ) := by
    by_cases hji : j ≤ i
    · have he := Nat.add_one_mul_choose_eq i (i-j)
      rw [Nat.choose_symm hji, show i-j+1 = i+1-j by omega, Nat.choose_symm hj] at he
      have he' := congrArg (Nat.cast (R:=ℚ)) he
      push_cast [Nat.cast_sub hj] at he';linear_combination -he'
    · have h : j = i+1 := by omega
      simp [h]
  have hz : (i.choose (i+1):ℚ) = 0 := by simp
  unfold differences
  rw [show (∑ j∈range (i+1), (-1:ℚ)^j*(i.choose j:ℚ)*((s+1:ℚ)-j)^g) =
      (∑ j∈range (i+1+1), (-1:ℚ)^j*(i.choose j:ℚ)*((s+1:ℚ)-j)^g) by rw [Finset.sum_range_succ (n:=i+1)];simp]
  rw [Finset.mul_sum, Finset.mul_sum, ←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl;intro j hj
  have hw := choose_weight j (by simp only [Finset.mem_range] at hj;omega)
  rw [pow_succ]
  linear_combination (-1:ℚ)^j*((s+1:ℚ)-j)^g*hw

private lemma D_sum {α : Type*} (u : Finset α) (f : α → ℚ[X]) :
    D (∑ i∈u, f i) = ∑ i∈u, D (f i) := by
  classical
  induction u using Finset.induction_on with
  | empty => simp [D]
  | insert a u ha ih => simp [ha, D_add, ih]

private lemma zeros_D (g : ℕ) (P : ℚ[X]) :
    act (List.replicate (g+1) false) P = D (act (List.replicate g false) P) := by
  rw [List.replicate_succ', act_append];rfl

/-- The coefficient of the i-th Eulerian polynomial after g forward differences. -/
theorem differences_expansion (s g : ℕ) :
    act (List.replicate g false) (X^(s+1)) =
      ∑ i∈range (s+1), C (differences s g i)*euler s ((s:ℤ)-i) := by
  induction g with
  | zero =>
    simp only [List.replicate_zero, act, diff_zero]
    rw [Finset.sum_eq_single 0]
    · simp [euler_diag]
    · intro j _ hj;simp [hj]
    · simp
  | succ g ih =>
    rw [zeros_D, ih, D_sum]
    let A (i : ℕ) := C (differences s g i*((s:ℚ)-i+1))*euler s ((s:ℤ)-i)
    let B (i : ℕ) := C (differences s g i*(i+1:ℚ))*euler s ((s:ℤ)-i-1)
    let E (i : ℕ) := match i with
      | 0 => (0:ℚ[X])
      | j+1 => B j
    have hb : B s = 0 := by simp [B, euler_neg s (-1) (by decide)]
    have hshift : ∑ j∈range (s+1), B j = ∑ j∈range (s+1), E j := by
      calc _ = ∑ j∈range s, B j := by rw [Finset.sum_range_succ, hb, add_zero]
           _ = _ := by rw [Finset.sum_range_succ'];simp [E]
    have ha (i : ℕ) : D (C (differences s g i)*euler s ((s:ℤ)-i)) = A i+B i := by
      rw [D_scale, D_euler]
      dsimp [A, B];push_cast;simp only [map_mul, map_add, map_sub, map_one, map_natCast, map_intCast];ring
    simp_rw [ha];rw [Finset.sum_add_distrib, hshift, ←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl;intro i _
    cases i with
    | zero => simp [A, E, diff_step_zero, map_mul, mul_comm]
    | succ i =>
      simp only [A, E, B, diff_step_succ, map_add, map_mul]
      push_cast
      rw [show (s:ℤ)-(i+1) = (s:ℤ)-i-1 by ring]
      simp only [map_add, map_sub, map_one, map_natCast];ring

/-- The independent multilevel Eulerian triangle W(n, k, m), with the level m as the
first argument. Every positive level begins with W(0, 0, m) = 1. -/
def W : ℕ → ℕ → ℤ → ℚ
  | 0, _, _ => 0
  | _+1, 0, k => if k = 0 then 1 else 0
  | m+1, n+1, k => if 0 ≤ k ∧ k < n+1 then
      ((k:ℚ)+m+1)*W (m+1) n k + ((n:ℚ)+1-k)*W (m+1) n (k-1) + W m (n+1) k
    else 0
termination_by m n _ => m+n

private lemma euler_constant (s : ℕ) (t : ℤ) : (euler s t).coeff 0 = 0 := by
  induction s generalizing t with
  | zero => rw [euler];split <;> simp
  | succ s ih => simp [euler, add_mul, coeff_C_mul, ih]

private lemma euler_coeff_hi (s : ℕ) (t : ℤ) (j : ℕ) (hj : t+1 < j) : (euler s t).coeff j = 0 := by
  induction s generalizing t j with
  | zero =>
    rw [euler];split_ifs with h
    · subst t;simp [coeff_X, show ¬1 = j by omega]
    · simp
  | succ s ih =>
    cases j with
    | zero => apply euler_constant
    | succ j =>
      rw [euler, add_mul, coeff_add, coeff_add, coeff_C_mul, coeff_C_mul, coeff_X_mul,
        ih _ _ hj, ih _ _ (by omega), ih _ _ (by omega)];ring

/-- W is the coefficient array of the Eulerian polynomials. -/
theorem W_model (m n : ℕ) (k : ℤ) :
    W (m+1) n k = (euler (n+m) (k+m)).coeff (m+1) := by
  suffices hh : ∀ u n m : ℕ, n+m = u → ∀ k : ℤ,
      W (m+1) n k = (euler (n+m) (k+m)).coeff (m+1) from hh _ _ _ rfl _
  intro u
  induction u using Nat.strong_induction_on with
  | h u ih =>
    intro n m he k
    cases n with
    | zero =>
      rw [W, Nat.zero_add];by_cases hk : k = 0
      · simp [hk, euler_diag]
      · rw [if_neg hk];rcases lt_or_gt_of_ne hk with hl|hl
        · rw [euler_coeff_hi _ _ _ (by omega)]
        · rw [euler_above _ _ (by omega)];simp
    | succ n =>
      rw [W];split_ifs with hk
      · rw [ih _ (by omega) n m rfl k, ih _ (by omega) n m rfl (k-1)]
        have hprev : W m (n+1) k = (euler (n+m) (k+m-1)).coeff m := by
          cases m with
          | zero => simp [W, euler_constant]
          | succ m =>
            rw [ih _ (by omega) (n+1) m rfl k,
              show n+1+m = n+(m+1) by omega, show k+((m+1:ℕ):ℤ)-1 = k+m by omega]
        rw [hprev, show n+1+m = n+m+1 by omega, euler, show k-1+m = k+m-1 by omega]
        simp only [add_mul, coeff_add, coeff_C_mul, coeff_X_mul]
        push_cast;ring
      · rcases lt_or_ge k 0 with hneg|hpos
        · rw [euler_coeff_hi _ _ _ (by omega)]
        · by_cases heq : k = n+1
          · subst k
            rw [show (n:ℤ)+1+m = (n+1+m:ℕ) by omega, euler_diag]
            simp [coeff_X_pow, show n+1+m+1 ≠ m+1 by omega]
          · rw [euler_above _ _ (by omega)];simp

private lemma euler_polynomial (s t : ℕ) (ht : t ≤ s) :
    euler s t = ∑ l∈range (t+1), C (W (l+1) (s-l) ((t:ℤ)-l))*X^(l+1) := by
  have hd : (euler s t).natDegree < t+2 := by
    by_contra! hb
    have hcoef := euler_coeff_hi s t (euler s t).natDegree (by omega)
    rw [coeff_natDegree, leadingCoeff_eq_zero] at hcoef
    simp [hcoef] at hb
  conv_lhs => rw [Polynomial.as_sum_range_C_mul_X_pow' _ hd, Finset.sum_range_succ']
  rw [euler_constant];simp only [map_zero, zero_mul, add_zero]
  apply Finset.sum_congr rfl;intro l hl
  simp only [Finset.mem_range] at hl
  rw [W_model, show s-l+l = s by omega, show (t:ℤ)-l+l = t by omega]

/-- Kurkov's p(n, t), expressed in terms of rows having shortened leading runs of ones. -/
noncomputable def weightedRows (s t : ℕ) (v : List Bool) : ℚ[X] :=
  if t = s then row (encode (List.replicate s true++v))
  else ∑ l∈range (t+1),
    C (W (l+1) (s-l) ((t:ℤ)-l))*row (encode (List.replicate l true++v))

private lemma weightedRows_eq (s t : ℕ) (v : List Bool) (ht : t ≤ s) :
    weightedRows s t v = act v (euler s t) := by
  rw [weightedRows];split_ifs with he
  · subst t;rw [euler_diag, ←encoded_row, act_append, ones_act, pow_succ]
  · rw [euler_polynomial _ _ ht, act_sum]
    apply Finset.sum_congr rfl;intro l _
    rw [act_scale, ←encoded_row, act_append, ones_act, pow_succ]

/-- Conjecture 3 for a leading block of s ones followed by g zeros and a suffix v.
It includes arbitrary binary words and the all-ones initial rows. -/
theorem leading_blocks (s g : ℕ) (v : List Bool) :
    row (encode (List.replicate s true++List.replicate g false++v)) =
      ∑ i∈range (s+1), C (differences s g i)*weightedRows s (s-i) v := by
  rw [←encoded_row, act_append, act_append, ones_act, ←pow_succ, differences_expansion, act_sum]
  apply Finset.sum_congr rfl;intro i hi
  simp only [Finset.mem_range] at hi
  rw [act_scale, weightedRows_eq _ _ _ (by omega), Nat.cast_sub (by omega : i ≤ s)]

theorem all_ones (s : ℕ) : row (2^s-1) = X^(s+1) := by
  rw [←encode_ones, ←encoded_row, ones_act, pow_succ]

private lemma zeros_encode (g : ℕ) : encode (List.replicate g false) = 0 := by
  induction g with
  | zero => rfl
  | succ g ih => rw [List.replicate_succ', encode_snoc, ih];rfl

lemma numeric_block (s g t : ℕ) :
    encode (List.replicate s true++List.replicate g false++word t) = t+(2^s-1)*2^t.size*2^g := by
  rw [encode_append, encode_append, encode_ones, zeros_encode, encode_word, word_length, List.length_replicate]
  ring

/-- Arithmetic form of the leading-block identity. The two powers of two are the
binary width of t and the length of the first zero run, respectively. -/
theorem third (s g t : ℕ) :
    row (t+(2^s-1)*2^t.size*2^g) =
      ∑ i∈range (s+1), C (differences s g i)*
        (if s-i = s then row (t+(2^s-1)*2^t.size) else
          ∑ l∈range (s-i+1),
            C (W (l+1) (s-l) (((s-i:ℕ):ℤ)-l))*row (t+(2^l-1)*2^t.size)) := by
  rw [←numeric_block, leading_blocks]
  have h (l : ℕ) : encode (List.replicate l true++word t) = t+(2^l-1)*2^t.size := by
    rw [encode_append, encode_word, encode_ones, word_length];ring
  simp only [weightedRows, h]

end Conjectures.BinaryRows
