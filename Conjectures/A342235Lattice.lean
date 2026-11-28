module

public import Conjectures.A342235

/-! # The original unshifted lattice description of the tetrastix graph -/

@[expose] public section
namespace Conjectures.Tetrastix
noncomputable section

def admissible (v : Point) := ¬(v.1%2=v.2.1%2 ∧ v.2.1%2=v.2.2%2)
abbrev Lattice := {p : Point // admissible p}

def tetragraph : SimpleGraph Lattice where
  Adj u v := near u.val v.val
  symm := by constructor; intro p q h; unfold near unitStep at *; omega
  loopless := by constructor; intro p; unfold near unitStep; omega

def center : Lattice := ⟨(1,0,0),by unfold admissible; decide⟩

def translation : SimpleGraph.Iso graph tetragraph where
  toFun p := ⟨(p.val.1+1,p.val.2),p.property⟩
  invFun p := ⟨(p.val.1-1,p.val.2),by
    have h := p.property
    simpa only [admissible,allowed,sub_add_cancel] using h⟩
  left_inv p := Subtype.ext (by simp)
  right_inv p := Subtype.ext (by simp)
  map_rel_iff' := by
    intro p q
    change near (p.val.1+1,p.val.2) (q.val.1+1,q.val.2) ↔ near p.val q.val
    dsimp only [near,unitStep]
    omega

theorem original_distance (v : Vertex) :
    tetragraph.dist center (translation v)=graph.dist origin v := by
  obtain ⟨w,hw⟩ := walking v
  have reach : graph.Reachable origin v := ⟨w.reverse⟩
  obtain ⟨p,hp⟩ := reach.exists_walk_length_eq_dist
  let mapped := p.map translation.toHom
  have reach' : tetragraph.Reachable center (translation v) := ⟨mapped⟩
  obtain ⟨q,hq⟩ := reach'.exists_walk_length_eq_dist
  apply le_antisymm
  · exact (tetragraph.dist_le mapped).trans_eq ((SimpleGraph.Walk.length_map ..).trans hp)
  · have h := graph.dist_le (q.map translation.symm.toHom)
    change graph.dist (translation.symm (translation origin)) (translation.symm (translation v)) ≤ _ at h
    simpa only [RelIso.symm_apply_apply,SimpleGraph.Walk.length_map,hq] using h

def coordination (n : ℕ) := Nat.card {p : Lattice // tetragraph.dist center p=n}

theorem coordination_eq (n : ℕ) : coordination n=sequence n := by
  let e : {v : Vertex // graph.dist origin v=n} ≃ {v : Lattice // tetragraph.dist center v=n} :=
    translation.toEquiv.subtypeEquiv fun x => (original_distance x).symm.congr_left
  exact (Nat.card_congr e).symm

theorem coordination_second (i : ℕ) : (coordination (i+2) : ℤ)-2*(coordination (i+1) : ℤ)+coordination i=
    if i=0 then 5 else if i=1 then 8 else if i=2 then 6 else if i%2=1 then 4 else 8 := by
  simpa only [coordination_eq,second] using wechsler i

#print axioms coordination_second
end
end Conjectures.Tetrastix
