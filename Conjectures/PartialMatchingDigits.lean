import Conjectures.PartialMatchingSource
import Conjectures.A358631

namespace Conjectures.PartialMatchingBinary
open ExcedanceTable FirstKind

lemma size_half (n : ℕ) (hn : n≠0) : n.size=(n/2).size+1 := by
  induction n using Nat.binaryRec with
  | zero => contradiction
  | bit b n ih =>
    have he : (Nat.bit b n)/2=n := by cases b <;> simp [Nat.bit_val] <;> omega
    rw [Nat.size_bit hn,he]

lemma log_half (n : ℕ) (hn : 2≤n) : n.log2=(n/2).log2+1 := by
  have h := size_half n (by omega)
  rw [ExcedanceTable.size_of_pos _ (by omega),ExcedanceTable.size_of_pos _ (by omega)] at h
  omega

lemma tail_half (n : ℕ) (hn : 2≤n) : tail (n/2)=tail n/2 := by
  have hb := (Nat.le_log2 (by omega : n/2≠0)).mp (le_refl (n/2).log2)
  simp only [tail,log_half n hn,pow_succ]
  omega

lemma exact_gap (n : ℕ) : g n=gap n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [g]
    by_cases hz : n=0
    · subst n; decide
    rw [dif_neg hz,←Nat.log2_eq_log_two]
    by_cases hp : n=2^n.log2
    · rw [if_pos hp,gap,tail,show n-2^n.log2=0 by omega]; simp
    rw [if_neg hp,ih (n/2) (by omega)]
    have hn : 2≤n := by
      by_contra h
      have he : n=1 := by omega
      exact hp (by subst n; decide)
    have le := (Nat.le_log2 hz).mp (le_refl n.log2)
    have ht : tail n≠0 := by unfold tail;omega
    rw [gap,gap,tail_half n hn,size_half _ ht,log_half n hn]
    omega

def missing (n : ℕ) := 2^n.size-1-n

lemma missing_half (n : ℕ) (hn : n≠0) : missing (n/2)=missing n/2 := by
  have hb := Nat.lt_size_self (n/2)
  simp only [missing,size_half n hn,pow_succ]
  omega

lemma exact_height (n : ℕ) : h n=(missing n).size := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [PartialMatchingBinary.h]
    by_cases hz : n=0
    · subst n; decide
    rw [dif_neg hz]
    by_cases hp : n=2^n.size-1
    · rw [if_pos hp,show missing n=0 by unfold missing;omega];simp
    rw [if_neg hp,ih (n/2) (by omega),missing_half n hz]
    have hb := Nat.lt_size_self n
    have he : missing n≠0 := by unfold missing;omega
    exact (size_half _ he).symm

lemma exact_fill (n : ℕ) : s n=raised n := by
  rw [s,exact_height,raised_arithmetic]
  by_cases hn : n=0
  · subst n;decide
  rw [if_neg hn]
  change n+(if 0<(missing n).size then 2^((missing n).size-1) else 0)=
      n+(if missing n=0 then 0 else 2^(missing n).log2)
  by_cases hc : missing n=0
  · simp [hc]
  · simp [hc,ExcedanceTable.size_of_pos _ (Nat.pos_of_ne_zero hc)]

lemma exact_tail (n : ℕ) : f n=tail n := by simp [f,ell,tail,Nat.log2_eq_log_two]

lemma exact_weight (n : ℕ) : wt n=BinaryStirling.wt n := FirstKind.wt_digits n

end Conjectures.PartialMatchingBinary
