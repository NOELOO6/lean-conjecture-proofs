module

public import Conjectures.DenseDivisorReflection

/-! # Odd block weights and integral symmetric averages -/
@[expose] public section
namespace Conjectures.DenseDivisors
open Finset

def oddWeight (n k : ℕ) := ∑ d∈oddDiv n,if rank n d=k then d else 0

def allWeight (n k : ℕ) := ∑ d∈n.divisors,if rank n d=k then d else 0

def other (n k : ℕ) := blocks n+1-k

def row (n k : ℕ) : ℚ := ((oddWeight n k:ℚ)+oddWeight n (other n k))/2

/-- Höft's Theorem 3(b) gives this arithmetic characterization of each
area in the symmetric representation of sigma. -/
def symmetricPart (n k : ℕ) : ℚ := ((allWeight n k:ℚ)+allWeight n (other n k))/2

theorem weight_eq (n k : ℕ) (hn : n≠0) : allWeight n k=scale n*oddWeight n k :=
  block_weight n hn (·=k)

theorem sigma_eq (n : ℕ) (hn : n≠0) : (∑ d∈n.divisors,d)=scale n*∑ d∈oddDiv n,d := by
  simpa using block_weight n hn (fun _ => True)

def oddPart (n : ℕ) := n/2^(n.factorization 2)

theorem odd_partner_mem {n d : ℕ} (hd : d∈oddDiv n) : oddPart n/d∈oddDiv n := by
  have h := mem_filter.mp hd
  have hm := Nat.mem_divisors.mp h.1
  have div := Nat.dvd_ordCompl_of_dvd_not_dvd hm.1 h.2
  have qd := Nat.div_dvd_of_dvd div
  have odd := Nat.not_dvd_ordCompl Nat.prime_two hm.2
  exact mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨qd.trans (Nat.ordCompl_dvd n 2),hm.2⟩,
    fun he => odd (he.trans qd)⟩

theorem odd_invol {n d : ℕ} (hd : d∈oddDiv n) : oddPart n/(oddPart n/d)=d := by
  obtain ⟨h,ho⟩ := mem_filter.mp hd
  have hm := Nat.mem_divisors.mp h
  exact Nat.div_div_self (Nat.dvd_ordCompl_of_dvd_not_dvd hm.1 ho) (Nat.ordCompl_pos 2 hm.2).ne'

theorem odd_rank {n d : ℕ} (hd : d∈oddDiv n) : rank n (oddPart n/d)+rank n d=blocks n+1 := by
  obtain ⟨hm,ho⟩ := mem_filter.mp hd
  have h := rank_partner hm
  have div := Nat.dvd_ordCompl_of_dvd_not_dvd (Nat.mem_divisors.mp hm).1 ho
  have eqn : n/d=2^(n.factorization 2)*(oddPart n/d) := by
    unfold oddPart;rw [←Nat.mul_div_assoc _ div];exact congrArg (·/d) (Nat.ordProj_mul_ordCompl_eq_self n 2).symm
  rwa [eqn,rank_pow n _ _ (odd_partner_mem hd) le_rfl] at h

theorem odd_block_transfer (n k : ℕ) (hk : k≤blocks n) (f : ℕ → ℕ) :
    (∑ d∈oddDiv n,if rank n d=other n k then f d else 0)=
    ∑ d∈oddDiv n,if rank n d=k then f (oddPart n/d) else 0 := by
  apply sum_bij' (fun d _ => oddPart n/d) (fun d _ => oddPart n/d)
  · exact fun _ h => odd_partner_mem h
  · exact fun _ h => odd_partner_mem h
  · exact fun _ h => odd_invol h
  · exact fun _ h => odd_invol h
  · intro d hd
    have ha := odd_rank hd
    have he : rank n d=other n k ↔ rank n (oddPart n/d)=k := by unfold other;omega
    simp [he,odd_invol hd]

theorem row_integral (n k : ℕ) (hk : k≤blocks n) : ∃ z : ℕ,row n k=(z:ℚ) := by
  let f := fun d => if rank n d=k then (d+oddPart n/d)/2 else 0
  refine ⟨∑ d∈oddDiv n,f d,?_⟩
  have ev : 2*(∑ d∈oddDiv n,f d)=oddWeight n k+oddWeight n (other n k) := by
    rw [oddWeight,oddWeight,odd_block_transfer n k hk (fun d => d),←sum_add_distrib,mul_sum]
    apply sum_congr rfl;intro d hd
    have oh := (mem_filter.mp hd).2
    have ch := (mem_filter.mp (odd_partner_mem hd)).2
    dsimp [f];split <;> omega
  unfold row;exact_mod_cast (show ((oddWeight n k:ℚ)+oddWeight n (other n k))/2=(∑ d∈oddDiv n,f d:ℕ) by
    have hq := congrArg (fun z : ℕ => (z:ℚ)) ev
    push_cast at hq ⊢;linarith)

end Conjectures.DenseDivisors
