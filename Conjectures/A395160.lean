/-
Odd divisors in the symmetric representation of sigma

Which odd divisors contribute to each component of the symmetric representation of the
divisor sum?

Split the sorted divisors of n wherever the next divisor is more than twice the preceding
one. Average the odd-divisor sum of each block with that of the block at the opposite
end. Omar Pol conjectured that multiplication by 2^(v₂(n)+1)−1 recovers the corresponding
region area.

Every odd divisor d brings all of d, 2d, …, 2^v₂(n)d into its own block. Their sum gives
the factor in Pol’s conjecture. Complementation reverses the block order and pairs the
odd divisors, so the averages are integers. Lean proves both ratio formulas and the
independent row-length formula. It also computes the diagonal widths of the original
nested paths and shows that their bands separate precisely at the divisor gaps.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A395160.md
-/

module

public import Conjectures.DenseDivisorConnectivity

/-! # The odd-divisor symmetric averages in OEIS A395160 -/
@[expose] public section
namespace Conjectures.DenseDivisors
open Finset

/-- A237271's independent adjacent-divisor algorithm counts odd right
endpoints whose ratio to the preceding divisor is at least two. -/
def regionCount (n : ℕ) := 1+(((n.divisors ×ˢ n.divisors).filter fun p =>
  p.1<p.2 ∧ 2*p.1≤p.2 ∧ ¬2∣p.2 ∧ ∀ e∈n.divisors, e≤p.1 ∨ p.2≤e).card)

theorem count_regions (n : ℕ) : blocks n=regionCount n := by
  unfold blocks regionCount cuts;congr 2;ext p
  simp only [mem_filter]
  constructor
  · rintro ⟨hm,hg,adj⟩
    have hb := (Nat.mem_divisors.mp (mem_product.mp hm).2)
    refine ⟨hm,by omega,by omega,?_,adj⟩
    rintro ⟨t,ht⟩
    have hd : t∣n := (show t∣p.2 from ⟨2,by omega⟩).trans hb.1
    have := adj t (Nat.mem_divisors.mpr ⟨hd,hb.2⟩);omega
  · rintro ⟨hm,_,hg,odd,adj⟩;exact ⟨hm,by omega,adj⟩

theorem part_cells (n k : ℕ) (hk : k≤blocks n) :
    ∑ d∈(oddDiv n).filter (fun d => rank n d=k),((cells n d).card:ℚ)=symmetricPart n k := by
  by_cases hz : n=0
  · subst n;simp [symmetricPart,allWeight,oddDiv]
  have tr := odd_block_transfer n k hk (fun d => d)
  unfold symmetricPart
  rw [weight_eq n k hz,weight_eq n _ hz,oddWeight,oddWeight,tr]
  rw [sum_filter]
  have iden (d : ℕ) (hd : d∈oddDiv n) : (if rank n d=k then ((cells n d).card:ℚ) else 0)=
      (scale n:ℚ)/2*((if rank n d=k then (d:ℚ) else 0)+(if rank n d=k then ((oddPart n/d:ℕ):ℚ) else 0)) := by
    by_cases h : rank n d=k
    · simp only [h,if_true]
      have he : 2*((cells n d).card:ℚ)=(scale n:ℚ)*((d:ℚ)+(oddPart n/d:ℕ)) := by exact_mod_cast cells_size hd
      linarith
    · simp [h]
  rw [sum_congr rfl iden,←mul_sum,sum_add_distrib]
  push_cast;ring

theorem main : ∀ n : ℕ, 0<n →
    blocks n=regionCount n ∧ ∀ k : ℕ, 1≤k → k≤blocks n →
    (∃ z : ℕ,row n k=(z:ℚ)) ∧
    row n k=((oddWeight n k:ℚ)+oddWeight n (regionCount n+1-k))/2 ∧
    row n k=symmetricPart n k/(scale n:ℚ) ∧
    row n k=symmetricPart n k*(∑ d∈oddDiv n,(d:ℚ))/(∑ d∈n.divisors,(d:ℚ)) ∧
    symmetricPart n k=∑ d∈(oddDiv n).filter (fun d => rank n d=k),((cells n d).card:ℚ) := by
  intro n hn
  refine ⟨count_regions n,fun k _ hk => ⟨row_integral n k hk,by rw [←count_regions];rfl,?_,?_,(part_cells n k hk).symm⟩⟩
  · have pos : 0<scale n := by
      unfold scale;rw [pow_succ];have hp := Nat.two_pow_pos (n.factorization 2);omega
    have h : (scale n:ℚ)≠0 := by exact_mod_cast pos.ne'
    rw [row,symmetricPart,weight_eq n k hn.ne',weight_eq n _ hn.ne']
    push_cast;field_simp <;> ring
  · have sigma : 0<∑ d∈n.divisors,d := sum_pos' (fun _ _ => Nat.zero_le _) ⟨1,Nat.one_mem_divisors.mpr hn.ne',by decide⟩
    have sig' : (0:ℚ)<∑ d∈n.divisors,(d:ℚ) := by rw [←Nat.cast_sum];exact_mod_cast sigma
    have e : (∑ d∈n.divisors,(d:ℚ))=scale n*∑ d∈oddDiv n,(d:ℚ) := by
      simpa only [Nat.cast_sum,Nat.cast_mul] using congrArg (fun z : ℕ => (z:ℚ)) (sigma_eq n hn.ne')
    rw [eq_div_iff sig'.ne',e,row,symmetricPart,weight_eq n k hn.ne',weight_eq n _ hn.ne']
    push_cast;ring

end Conjectures.DenseDivisors
#print axioms Conjectures.DenseDivisors.main
