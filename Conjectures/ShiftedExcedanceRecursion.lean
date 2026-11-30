import Conjectures.ShiftedExcedanceBlocks

namespace Conjectures.ShiftedExcedance
open Finset BinaryRows BinaryStirling

lemma leading_split (w : List Bool) : (∃ s,w=List.replicate s true) ∨
    (∃ s v,w=List.replicate s true ++ false::v) := by
  induction w with
  | nil => exact Or.inl ⟨0,rfl⟩
  | cons b w ih =>
    cases b
    · exact Or.inr ⟨0,w,rfl⟩
    · rcases ih with ⟨s,rfl⟩|⟨s,v,rfl⟩
      · exact Or.inl ⟨s+1,by rw [List.replicate_succ]⟩
      · exact Or.inr ⟨s+1,v,by rw [List.replicate_succ,List.cons_append]⟩

/-- Every index is an all-ones initial value or has an actual leading one and zero run. -/
lemma split_index (n : ℕ) : (∃ s,n=2^s-1) ∨
    (∃ s g t,0<s ∧ 0<g ∧ n=block s g t) := by
  rcases leading_split (word n) with ⟨s,hs⟩|⟨s,v,hv⟩
  · left;exact ⟨s,by rw [←encode_word n,hs,encode_ones]⟩
  · let t := encode v
    obtain ⟨z,hz⟩ := standard_word v
    change v=List.replicate z false ++ word t at hz
    have hw : word n= List.replicate s true++List.replicate (z+1) false++word t := by
      rw [hv,hz,List.replicate_succ,List.append_assoc,List.cons_append]
    have hval : n=block s (z+1) t := by rw [←encode_word n,hw,numeric_block];rfl
    have hp : 0<s := by
      by_contra! h
      have hs0 : s=0 := by omega
      have hn : n=t := by simpa [hs0,block] using hval
      have hl := congrArg List.length hw
      simp only [List.length_append,List.length_replicate,word_length] at hl
      rw [hn] at hl;omega
    exact Or.inr ⟨s,z+1,t,hp,by omega,hval⟩

lemma smaller_block (s g t l : ℕ) (hs : 0<s) (hg : 0<g) (hl : l ≤ s) :
    block l 0 t < block s g t := by
  have hpow : 2^l ≤ 2^s := Nat.pow_le_pow_right (by decide) hl
  have hp : 1<2^s := Nat.one_lt_two_pow (by omega)
  have hq : 1<2^g := Nat.one_lt_two_pow (by omega)
  have hprod : 0<(2^s-1)*2^t.size := Nat.mul_pos (by omega) (Nat.two_pow_pos _)
  have hk : (2^l-1)*2^t.size ≤ (2^s-1)*2^t.size := Nat.mul_le_mul_right _ (by omega)
  unfold block
  simp only [pow_zero,mul_one]
  exact Nat.add_lt_add_left (lt_of_le_of_lt hk (by nlinarith)) t

def recursiveStep (b : ℕ → ℚ) (s g t : ℕ) : ℚ :=
  ∑ i ∈ range (s+1), (∑ l ∈ range (s-i+1), b (block l 0 t)*coefficient s (s-i) l) /
    (i.factorial:ℚ) * ∑ j ∈ range (i+1), ((s-j+1:ℕ):ℚ)^g*(i.choose j:ℚ)*(-1:ℚ)^j

/-- The all-ones initial values and the displayed recursive step determine every entry uniquely. -/
theorem recursive_values (m q : ℕ) (hq : q<2^m) (b : ℕ → ℚ)
    (base : ∀ k,b (2^k-1)=shifted m q (2^k-1))
    (step : ∀ s g t,0<s → 0<g → b (block s g t)=recursiveStep b s g t)
    (n : ℕ) : b n=shifted m q n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rcases split_index n with ⟨k,rfl⟩|⟨s,g,t,hs,hg,rfl⟩
    · exact base k
    · rw [step s g t hs hg,bounded _ _ _ _ _ hq]
      unfold recursiveStep proposal rowSum
      apply Finset.sum_congr rfl
      intro i hi
      congr 2
      apply Finset.sum_congr rfl
      intro l hl
      rw [ih _ (smaller_block s g t l hs hg (by have := mem_range.mp hl;omega))]

end Conjectures.ShiftedExcedance
