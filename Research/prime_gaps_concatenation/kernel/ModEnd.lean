import ModCounts
import End
namespace FiroozCert
open Firoozbakht

private theorem stop (n : ℕ) (h : ¬n.Prime) : Nat.count Nat.Prime (n+1)=Nat.count Nat.Prime n := by
  rw [Nat.count_succ,if_neg h,Nat.add_zero]

theorem start_boundary : From=below 16 :=
  stop (10^16) (Nat.Prime.not_prime_pow (by decide : 2≤16))

theorem disproof_of_residues_and_pairs (inputs : ResidueInputs) (last : At 692419 18856)
    (pairs : ∀ x y : R, ∃ t : ℕ, (Even t ∧ (t:R)=2 ∧ (279238341033925+t)%3≠1 ∧ t≤18856) ∧
      Prefix From t x y) :
    ∃ n : ℕ, 1≤n ∧ n≠3 ∧ n%3≠1 ∧ ∀ k, ¬(primeConcat n k).Prime := by
  have lo : 2≤From :=
    (show 2≤below 1 by rw [below_one];decide).trans
      (Nat.count_monotone _ (by decide : 10^1≤10^16+1))
  have gap (w : ℕ) : (initial From w).gap=tabSlope w 16 := by
    rw [start_boundary,residue_slopes inputs w (by decide) (by decide)]
  apply from_counts_and_cover From lo ((gap 1).trans (by decide +kernel)) ((gap 2).trans (by decide +kernel))
  intro x y
  obtain ⟨t,⟨et,rt,ht,le⟩,eqs⟩ := pairs x y
  have start : From%3=279238341033925%3 := start_boundary ▸ inputs.2
  have exclude : (From+t)%3≠1 := by omega
  have ne : From+t≠3 := by
    have low4 : 4≤From := (show 4≤below 1 by rw [below_one]).trans
      (Nat.count_monotone _ (by decide : 10^1≤10^16+1))
    omega
  exact ⟨t,et,rt,ne,exclude,in_window last (by decide) le,eqs⟩

end FiroozCert
#print axioms FiroozCert.disproof_of_residues_and_pairs
