import Conjectures.PolypletCounting
import Conjectures.PolypletLimits

/-! # Disproof of the proposed common exponential growth rate for tree polyplets -/
namespace Conjectures.Polyplet
open Finset Filter
open scoped Topology
noncomputable section
open Classical

theorem animals_nonempty (n : ℕ) : 0 < n → (grown false n).Nonempty := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => omega
    | 1 => simp [grown]
    | n+2 =>
      intro _
      obtain ⟨s,hs⟩ := ih (n+1) (by omega) (by omega)
      have hroot := (grown_props _ _ hs).2.1
      obtain ⟨u,hu,hmax⟩ := s.exists_max_image Prod.fst ⟨_,hroot⟩
      let v : Cell := (u.1+1,u.2)
      have fresh : v ∉ s := fun h => (by have := hmax v h; dsimp [v] at this; omega)
      have had : Adj u v := by simp [Adj,v,Prod.ext_iff] <;> omega
      refine ⟨insert v s,mem_biUnion.mpr ⟨s,hs,mem_child.mpr ⟨v,fresh,⟨u,hu,had⟩,by simp,rfl⟩⟩⟩

theorem no_common_growth :
    ¬∃ L : ℝ, Tendsto (rate (count true)) atTop (𝓝 L) ∧
      Tendsto (rate (count false)) atTop (𝓝 L) :=
  incompatible (fun n hn => Finset.card_pos.mpr ((animals_nonempty n hn).image orbit)) free_inequality

end
end Conjectures.Polyplet
