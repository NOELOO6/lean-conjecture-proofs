module

public import Conjectures.KurkovBinaryParity

/-! # The diagonal sums modulo four -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

theorem sign_values (h j : ℕ) : signBlock h j=1 ∨ signBlock h j= -1 := by
  induction h generalizing j with
  | zero => simp [signBlock]
  | succ h ih =>
    rw [signBlock];split
    · exact ih _
    · rcases ih (j-2^h) with e|e <;> simp [e]

theorem sign_residue (x : ℚ) (s : ℤ) (j : ℕ) (hx : congr4 x (2*s)) :
    congr4 (thue j*x) (2*s) := by
  rcases sign_values (j.log2+1) j with h|h
  · rwa [thue,h,one_mul]
  · obtain ⟨a,ha⟩ := hx
    rw [thue,h,neg_one_mul];refine ⟨-a-s,?_⟩;push_cast at *;linarith

theorem congr4_sum {f : ℕ → ℚ} {g : ℕ → ℤ} (m : ℕ) (h : ∀ i<m,congr4 (f i) (g i)) :
    congr4 (∑ i∈range m,f i) (∑ i∈range m,g i) := by
  induction m with
  | zero => exact ⟨0,by simp⟩
  | succ m ih =>
    rw [sum_range_succ,sum_range_succ]
    exact congr4_add (ih (fun i hi => h i (by omega))) (h _ (by omega))

theorem array_residue (n k : ℕ) (hn : 0<n) : congr4 (array n k) (2*(k+1)*(good n:ℤ)) := by
  rw [array_ways n k hn,convolution _ _ _ Nat.lt_log2_self]
  have h (j : ℕ) : congr4 (thue j*binary (2^(n.log2+1)*(k-j)+n)) (2*(good n:ℤ)) := by
    apply sign_residue
    have h := binary_residue (2^(n.log2+1)*(k-j)+n) (by omega)
    rwa [good_shift n _ hn] at h
  have hsum := congr4_sum (k+1) (g:=fun _ => 2*(good n:ℤ)) (fun j _ => h j)
  simpa [nsmul_eq_mul,Nat.cast_add,Nat.cast_one,mul_left_comm,mul_assoc] using hsum

def diagonal (N : ℕ) := ∑ i∈range N,array (i+1) (N-1-i)

def weight (N : ℕ) : ℤ := ∑ i∈range N,((N-i:ℕ):ℤ)*good (i+1)

theorem diagonal_residue (N : ℕ) : congr4 (diagonal N) (2*weight N) := by
  rw [diagonal,weight,mul_sum]
  apply congr4_sum
  intro i hi
  have e : N-1-i+1=N-i := by omega
  have h := array_residue (i+1) (N-1-i) (by omega)
  push_cast at *
  rw [←Nat.cast_one (R:=ℤ),←Nat.cast_add,e] at h
  simpa [mul_assoc] using h

def countGood (n : ℕ) : ℤ := ∑ i∈range n,(good (i+1):ℤ)

theorem weight_succ (n : ℕ) : weight (n+1)=weight n+countGood (n+1) := by
  rw [weight,sum_range_succ,weight,countGood,sum_range_succ]
  simp only [Nat.add_sub_cancel_left,Nat.cast_one,one_mul]
  rw [←add_assoc,←sum_add_distrib]
  congr 1
  apply sum_congr rfl;intro i hi
  have e : n+1-i=(n-i)+1 := by have := mem_range.mp hi;omega
  rw [e,Nat.cast_add,Nat.cast_one,add_mul,one_mul]

theorem weight_pair (n : ℕ) : (weight (n+2))%2=(weight n+(good (n+2):ℤ))%2 := by
  rw [weight_succ,weight_succ]
  have h : countGood (n+2)=countGood (n+1)+good (n+2) := sum_range_succ ..
  rw [h];omega

theorem weight_odd (n : ℕ) : (weight (2*n+1))%2=((n:ℤ)+1)%2 := by
  induction n with
  | zero => decide +kernel
  | succ n ih =>
    rw [show 2*(n+1)+1=2*n+1+2 by omega,weight_pair,
      show 2*n+1+2=2*(n+1)+1 by omega,good_odd]
    push_cast;omega

theorem weight_even (n : ℕ) : (weight (2*n))%2=((n:ℤ)-countGood n)%2 := by
  induction n with
  | zero => decide +kernel
  | succ n ih =>
    rw [show 2*(n+1)=2*n+2 by omega,weight_pair,show 2*n+2=2*(n+1) by omega]
    have h := good_double (n+1) (by omega)
    have e : countGood (n+1)=countGood n+good (n+1) := sum_range_succ ..
    rw [e];push_cast;omega

theorem count_double (n : ℕ) : countGood (2*n)=2*(n:ℤ)-countGood n := by
  induction n with
  | zero => decide +kernel
  | succ n ih =>
    have step (k : ℕ) : countGood (k+1)=countGood k+good (k+1) := sum_range_succ ..
    rw [show 2*(n+1)=2*n+1+1 by omega,step,step,step n,ih,good_odd,
      show 2*n+1+1=2*(n+1) by omega]
    have h := good_double (n+1) (by omega)
    push_cast;omega

/-- Binary digit sum modulo two, A010060. -/
def morseBit (n : ℕ) : ℕ := if n=0 then 0 else (morseBit (n/2)+n%2)%2
termination_by n

theorem count_bit (n : ℕ) : (countGood n)%2=(morseBit n:ℤ) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n=0
    · subst n;decide +kernel
    · have hi := ih (n/2) (Nat.div_lt_self (by omega) (by decide))
      rw [morseBit,if_neg hn]
      have step (k : ℕ) : countGood (k+1)=countGood k+good (k+1) := sum_range_succ ..
      by_cases he : n%2=0
      · have eqn : n=2*(n/2) := by omega
        nth_rw 1 [eqn]
        rw [count_double,he];push_cast;omega
      · have eqn : n=2*(n/2)+1 := by omega
        nth_rw 1 [eqn]
        rw [step,good_odd,count_double,show n%2=1 by omega];push_cast;omega

theorem diagonal_claims (n : ℕ) :
    congr4 (diagonal (4*n+1)) 2 ∧
    (morseBit n=1 → congr4 (diagonal (4*n)) 2 ∧ congr4 (diagonal (4*n+2)) 2) := by
  constructor
  · apply congr4_change (diagonal_residue _)
    have h := weight_odd (2*n)
    rw [show 2*(2*n)+1=4*n+1 by omega] at h
    push_cast at h;omega
  · intro bit
    have h := count_bit n
    rw [bit] at h
    have even := weight_even (2*n)
    have odd := weight_even (2*n+1)
    have e : countGood (2*n+1)=countGood (2*n)+good (2*n+1) := sum_range_succ ..
    rw [count_double,show 2*(2*n)=4*n by omega] at even
    rw [e,count_double,good_odd,show 2*(2*n+1)=4*n+2 by omega] at odd
    constructor <;> apply congr4_change (diagonal_residue _) <;> push_cast at * <;> omega

end Conjectures.KurkovPartitions
