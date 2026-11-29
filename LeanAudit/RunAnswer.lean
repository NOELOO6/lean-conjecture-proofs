import Triples
import Enumerate
namespace Conjectures.FibonacciSections
open OMA.S_oeis_a339950
noncomputable section

theorem good_range : Set.ofPred Good=Set.range entry := by
  ext k
  constructor
  · intro h
    obtain ⟨hk,hb⟩ := (good_iff k).mp h
    exact bands_in_range k hk hb
  · rintro ⟨m,rfl⟩
    exact (good_iff _).mpr ⟨entry_pos m,entry_in_bands m⟩

theorem nth_good (m : ℕ) : Nat.nth Good m=entry m := by
  have hinf : (Set.ofPred Good).Infinite := by
    rw [good_range]; exact Set.infinite_range_of_injective entry_strict.injective
  have huniv : {n : ℕ | ∀ hf : (Set.ofPred Good).Finite, n<hf.toFinset.card}=Set.univ := by
    ext i; simp [hinf]
  have hS : Set.SurjOn entry Set.univ (Set.ofPred Good) := by
    rw [good_range]; exact fun _ ⟨a,ha⟩ => ⟨a,Set.mem_univ _,ha⟩
  have hM : Set.MapsTo entry Set.univ (Set.ofPred Good) := by
    rw [good_range]; exact fun x _ => ⟨x,rfl⟩
  have hh := Nat.eq_nth_of_strictMonoOn_of_mapsTo_of_surjOn (p:=Good) entry
    (huniv ▸ hS) (huniv ▸ hM) entry_strict.strictMonoOn
  exact (hh (fun hf => (hinf hf).elim)).symm

theorem reble (n : ℕ) (_hn : 2≤n) : (a n:ℤ)=b (n-1)+1 := by
  rw [a,nth_good,entry_cast,entry_formula]
end
end Conjectures.FibonacciSections
