import Conjectures.PolypletModel

/-! # Completing triangles in a king tree

Each cell of a tree with at least two cells is next to a vacant site that
would complete a triangle. After any set of these sites is added, all cells
belonging to triangles lie in the nine-site boxes of the additions.
-/
namespace Conjectures.Polyplet
open Finset
noncomputable section
open Classical

theorem corner {u v : Cell} (h : Adj u v) : ∃ w, Adj u w ∧ Adj v w := by
  -- The two off-edge corners, or a perpendicular step for an axial edge.
  by_cases hx : u.1 = v.1
  · refine ⟨(u.1+1,u.2),?_,?_⟩ <;> simp_all [Adj, Prod.ext_iff] <;> omega
  · by_cases hy : u.2=v.2
    · refine ⟨(u.1,u.2+1),?_,?_⟩ <;> simp_all [Adj, Prod.ext_iff] <;> omega
    · refine ⟨(u.1,v.2),?_,?_⟩ <;> simp_all [Adj, Prod.ext_iff] <;> omega

def sites (s : Shape) : Shape := (fringe s).filter fun v => v ∉ s ∧ Triangle s v
def marked (s : Shape) : Shape := s.filter (Triangle s)
theorem site_props {s : Shape} {v : Cell} (h : v ∈ sites s) : v ∉ s ∧ Triangle s v :=
  (mem_filter.mp h).2

theorem sites_large {n : ℕ} {s : Shape} (hs : s ∈ grown true n) (hn : 2 ≤ n) :
    n ≤ 9*(sites s).card := by
  have hc : s ⊆ fringe (sites s) := by
    intro v hv
    obtain ⟨u,hu,hav⟩ := (grown_props _ _ hs).2.2 hn v hv
    obtain ⟨w,huw,hvw⟩ := corner hav
    have tr : Triangle s w := ⟨u,hu,v,hv,hav,huw,hvw⟩
    have hw : w ∈ sites s := mem_filter.mpr
      ⟨mem_biUnion.mpr ⟨v,hv,mem_box hvw⟩,fun h => tree_no_triangle n hs w h tr,tr⟩
    exact mem_biUnion.mpr ⟨w,hw,mem_box (adj_symm hvw)⟩
  rw [← (grown_props _ _ hs).1]
  exact (card_le_card hc).trans (fringe_bound _)

theorem union_grown {n : ℕ} {s : Shape} (hs : s ∈ grown true n)
    {d : Shape} (hd : d ⊆ sites s) : s ∪ d ∈ grown false (n+d.card) := by
  have hn : 0 < n := by
    by_contra! h
    have he : n=0 := by omega
    simp [he,grown] at hs
  induction d using Finset.induction_on with
  | empty => simpa using tree_sub n hs
  | @insert v d hv ih =>
    have hds : d ⊆ sites s := fun _ h => hd (mem_insert_of_mem h)
    have hvs := site_props (hd (mem_insert_self ..))
    obtain ⟨u,hu,w,_,_,huv,_⟩ := hvs.2
    have fresh : v ∉ s ∪ d := fun h => (mem_union.mp h).elim hvs.1 hv
    have hnext : insert v (s∪d) ∈ child false (s∪d) := mem_child.mpr
      ⟨v,fresh,⟨u,mem_union_left _ hu,huv⟩,by simp,rfl⟩
    have hp := ih hds
    have neq : n+d.card = (n+d.card-1)+1 := by omega
    rw [neq] at hp
    have hr : insert v (s∪d) ∈ grown false ((n+d.card-1)+2) :=
      mem_biUnion.mpr ⟨s∪d,hp,hnext⟩
    rw [card_insert_of_notMem hv,union_insert]
    rw [show n+(d.card+1)=(n+d.card-1)+2 by omega]
    exact hr

theorem new_marked {s d : Shape} (hd : d ⊆ sites s) : d ⊆ marked (s∪d) := by
  intro v hv
  obtain ⟨u,hu,w,hw,had,huv,hwv⟩ := (site_props (hd hv)).2
  exact mem_filter.mpr ⟨mem_union_right _ hv,u,mem_union_left _ hu,w,mem_union_left _ hw,had,huv,hwv⟩

theorem marked_bound {n : ℕ} {s d : Shape} (hs : s ∈ grown true n) :
    (marked (s∪d)).card ≤ 9*d.card := by
  have sub : marked (s∪d) ⊆ fringe d := by
    intro v hv
    obtain ⟨hval,u,hus,w,hws,had,huv,hwv⟩ := mem_filter.mp hv
    by_cases vd : v ∈ d
    · exact mem_biUnion.mpr ⟨v,vd,self_box _⟩
    by_cases ud : u ∈ d
    · exact mem_biUnion.mpr ⟨u,ud,mem_box huv⟩
    by_cases wd : w ∈ d
    · exact mem_biUnion.mpr ⟨w,wd,mem_box hwv⟩
    exact False.elim (tree_no_triangle n hs v ((mem_union.mp hval).resolve_right vd)
      ⟨u,(mem_union.mp hus).resolve_right ud,w,(mem_union.mp hws).resolve_right wd,had,huv,hwv⟩)
  exact (card_le_card sub).trans (fringe_bound _)

end
end Conjectures.Polyplet
