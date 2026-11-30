import Conjectures.ShiftedExcedanceWeights

namespace Conjectures.ShiftedExcedance
open Finset BinaryRows BinaryStirling Polynomial
noncomputable section

lemma row_ratio (s i t m q : ℕ) (hi : i ≤ s) :
    rowSum s (s-i) t m q / (i.factorial:ℚ) =
      ∑ l ∈ range (s-i+1), W (l+1) (s-l) (((s-i:ℕ):ℤ)-l) * shifted m q (block l 0 t) := by
  rw [div_eq_iff (by positivity : (i.factorial:ℚ) ≠ 0),Finset.sum_mul]
  unfold rowSum coefficient
  apply Finset.sum_congr rfl
  intro j _
  rw [show s-(s-i)=i by omega,weight_agrees];ring

lemma delta_difference (s g i : ℕ) (hi : i ≤ s) : differences s g i =
    ∑ j ∈ range (i+1), ((s-j+1:ℕ):ℚ)^g*(i.choose j:ℚ)*(-1:ℚ)^j := by
  unfold differences
  apply Finset.sum_congr rfl
  intro j hj
  have hjs : j ≤ s := by have := mem_range.mp hj;omega
  push_cast [Nat.cast_sub hjs]
  rw [show (s:ℚ)+1-j=(s:ℚ)-j+1 by ring]
  ring

lemma padded_suffix (m q : ℕ) (hq : q<2^m) :
    ∃ v : List Bool,v.length=m ∧ encode v=q := by
  have hs : q.size ≤ m := Nat.size_le.mpr hq
  refine ⟨List.replicate (m-q.size) false ++ word q, by simp [word_length];omega, ?_⟩
  have hz (j : ℕ) : encode (List.replicate j false)=0 := by
    induction j with
    | zero => rfl
    | succ j ih => rw [List.replicate_succ',encode_snoc,ih];rfl
  rw [encode_append,hz,encode_word,mul_zero,zero_add]

/-- Substitution of an arbitrary m-bit suffix into the polynomial block identity of A373183. -/
theorem bounded (m q s g t : ℕ) (hq : q<2^m) :
    shifted m q (block s g t) = proposal s g t m q := by
  obtain ⟨v,hlen,hqv⟩ := padded_suffix m q hq
  let u := word t ++ v
  have hlarge : encode (List.replicate s true ++ List.replicate g false ++ u) =
      2^m*block s g t+q := by
    change encode (List.replicate s true ++ List.replicate g false ++ (word t++v)) = _
    rw [←List.append_assoc,encode_append,numeric_block,hlen,hqv];rfl
  have hsmall (l : ℕ) : encode (List.replicate l true ++ u) = 2^m*block l 0 t+q := by
    change encode (List.replicate l true++(word t++v)) = _
    rw [←List.append_assoc,encode_append,hlen,hqv,encode_append,encode_word,encode_ones,word_length]
    simp [block,Nat.add_comm,Nat.mul_comm]
  have hr (i : ℕ) (hi : i ≤ s) : (weightedRows s (s-i) u).eval 1 =
      rowSum s (s-i) t m q / (i.factorial:ℚ) := by
    by_cases hz : i=0
    · subst i
      simp only [Nat.sub_zero,weightedRows,if_true,hsmall,row_eval_one,full_row,
        Nat.factorial_zero,Nat.cast_one,div_one,shifted_count]
    · rw [weightedRows,if_neg (by omega : ¬s-i=s),Polynomial.eval_finset_sum,row_ratio _ _ _ _ _ hi]
      simp only [eval_mul,eval_C,hsmall,row_eval_one,shifted_count]
  have hh := congrArg (fun P : ℚ[X] => P.eval 1) (leading_blocks s g u)
  simp only [hlarge,row_eval_one,Polynomial.eval_finset_sum,eval_mul,eval_C] at hh
  rw [shifted_count,hh]
  unfold proposal
  apply Finset.sum_congr rfl
  intro i hi
  have his : i ≤ s := by have := mem_range.mp hi;omega
  rw [hr i his,delta_difference _ _ _ his,mul_comm]

lemma small_value (n : ℕ) : (countExcedance n:ℚ) = (row n).eval 1 := (row_eval_one n).symm

/-- With an overflowing suffix, even the first nonterminal row can fail. -/
theorem unbounded_counterexample :
    shifted 1 2 (block 1 1 0) = 7 ∧ proposal 1 1 0 1 2 = 17 := by
  have h2 : row 2 = D (X*X) := by
    rw [show (2:ℕ)=2*1 by decide,row_even,show (1:ℕ)=2*0+1 by decide,row_odd,row_zero]
  have h4 : row 4 = D (D (X*X)) := by rw [show (4:ℕ)=2*2 by decide,row_even,h2]
  have h6 : row 6 = D (X*(X*X)) := by
    rw [show (6:ℕ)=2*(2*1+1) by decide,row_even,row_odd,show (1:ℕ)=2*0+1 by decide,row_odd,row_zero]
  norm_num [block,proposal,rowSum,coefficient,weight,shifted,small_value,h2,h4,h6,D,
    Nat.size,Nat.factorial,Finset.sum_range_succ,Polynomial.mul_comp]

theorem disproof : ¬ (∀ (m q s g t : ℕ), 0<s → 0<g →
    shifted m q (block s g t) = proposal s g t m q) := by
  intro H
  have h := H 1 2 1 1 0 (by decide) (by decide)
  rw [unbounded_counterexample.1,unbounded_counterexample.2] at h
  norm_num at h

end
end Conjectures.ShiftedExcedance
