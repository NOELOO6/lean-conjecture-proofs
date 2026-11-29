/-
Cosine power sums and closed walks on a path

How does Jeffery’s truncated cosine sum compare with the exact number of closed walks on
a path?

L. Edson Jeffery asked whether the truncated cosine power sum A232441 equals half the
number of length-2k closed walks on the path with n−1 vertices, rounded down. The proof
counts actual graph walks. It diagonalizes the adjacency matrix with sine eigenvectors,
then pairs opposite eigenvalues. At k = 0 the count is simply n−1. At positive k it is
even, as transposing the matrix exchanges the two possible directions of a distinguished
edge.

Wolfdieter Lang gave the closed-walk spectral interpretation in A198632. Stefano
Barbero’s 2014 paper establishes the even-vertex case. This formalization covers both
parities and length zero.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A232441.md
-/

module

public import Conjectures.PathSpectralTrace

/-! # Jeffery's half-trace formula

The path on n−1 vertices has eigenvalues 2 cos(jπ/n), 1 ≤ j < n.
They occur in opposite pairs, with a zero central eigenvalue when n
is even. At walk length zero that central term contributes one before
integer division.
-/

@[expose] public section
namespace Conjectures.PathCosines
open Finset Real
noncomputable section

def waveTerm (d k i : ℕ) : ℝ := (2*cos (((i:ℝ)+1)*π/(d+1)))^(2*k)

theorem full_sum (d k : ℕ) : (closedWalks d (2*k):ℝ)=∑ i∈range d,waveTerm d k i := by
  rw [spectral_trace,← Fin.sum_univ_eq_sum_range]
  rfl

theorem reflect_wave {d i : ℕ} (h : i<d) (k : ℕ) :
    waveTerm d k (d-1-i)=waveTerm d k i := by
  unfold waveTerm
  have th : (((d-1-i:ℕ):ℝ)+1)*π/(d+1)=π-((i:ℝ)+1)*π/(d+1) := by
    have hd : 1≤d := by omega
    have hi : i≤d-1 := by omega
    rw [Nat.cast_sub hi,Nat.cast_sub hd,Nat.cast_one]
    field_simp; ring
  rw [th,Real.cos_pi_sub]
  rw [show 2*(-cos (((i:ℝ)+1)*π/(d+1)))= -(2*cos (((i:ℝ)+1)*π/(d+1))) by ring,
    Even.neg_pow (even_two_mul k)]

theorem centre_wave (h k : ℕ) (hk : 0<k) : waveTerm (2*h+1) k h=0 := by
  unfold waveTerm
  have th : ((h:ℝ)+1)*π/(((2*h+1:ℕ):ℝ)+1)=π/2 := by
    push_cast; field_simp;ring
  rw [th,Real.cos_pi_div_two,mul_zero,zero_pow (by omega)]

theorem paired_sum (d k : ℕ) (hk : 0<k) :
    (closedWalks d (2*k):ℝ)=2*∑ i∈range (d/2),waveTerm d k i := by
  rw [full_sum]
  let h:=d/2
  let f:=waveTerm d k
  have reflect (off : ℕ) (e : off+h=d) :
      (∑ i∈range h,f (off+i))=∑ i∈range h,f i := by
    rw [← sum_range_reflect f h]
    apply sum_congr rfl
    intro i hi
    have hlt:=mem_range.mp hi
    have q:=reflect_wave (d:=d) (i:=off+i) (by omega) k
    have eq : d-1-(off+i)=h-1-i := by omega
    exact (eq ▸ q).symm
  change (∑ i∈range d,f i)=2*∑ i∈range h,f i
  have hs : d=2*h ∨ d=2*h+1 := by dsimp [h]; omega
  rcases hs with he|ho
  · nth_rw 1 [show d=h+h by omega]
    rw [sum_range_add,reflect h (by omega),two_mul]
  · nth_rw 1 [show d=(h+1)+h by omega]
    rw [sum_range_add,reflect (h+1) (by omega),sum_range_succ]
    have z : f h=0 := by dsimp [f]; nth_rw 1 [ho]; exact centre_wave h k hk
    rw [z,add_zero,two_mul]

def halfCosines (n k : ℕ) : ℝ := 2^(2*k)*
  ∑ i∈range (n-n/2-1),(cos (((i:ℝ)+1)*π/n))^(2*k)

theorem jeffery (n k : ℕ) (hn : 3≤n) :
    halfCosines n k=((closedWalks (n-1) (2*k)/2:ℕ):ℝ) := by
  obtain ⟨d,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  simp only [Nat.succ_sub_one]
  have len : d+1-(d+1)/2-1=d/2 := by omega
  unfold halfCosines
  rw [len,mul_sum]
  have H : (∑ i∈range (d/2),2^(2*k)*(cos (((i:ℝ)+1)*π/(d+1:ℕ)))^(2*k))=
      ∑ i∈range (d/2),waveTerm d k i := by
    apply sum_congr rfl; intro i _; simp [waveTerm,mul_pow]
  rw [H]
  by_cases hz : k=0
  · subst k
    simp only [mul_zero,waveTerm,pow_zero,sum_const,card_range,nsmul_eq_mul,mul_one]
    have eq:=full_sum d 0
    simp only [mul_zero,waveTerm,pow_zero,sum_const,card_range,nsmul_eq_mul,mul_one] at eq
    rw [show closedWalks d 0=d by exact_mod_cast eq]
  · obtain ⟨q,hq⟩:=walks_even d (2*k-1)
    have e : 2*k-1+1=2*k := by omega
    rw [e] at hq
    have twice:=paired_sum d k (by omega)
    rw [hq] at twice ⊢
    rw [Nat.mul_div_cancel_left _ (by decide : 0<2)]
    push_cast at twice;linarith

end
end Conjectures.PathCosines
