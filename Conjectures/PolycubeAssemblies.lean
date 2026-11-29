module

public import Conjectures.PolycubeCross

/-! # Counting a disjoint union of signed-permutation orbits

The sum of the fourth powers of the coordinates is invariant under
every signed permutation. Distinct values distinguish all the orbit
types in the seed construction, so their cardinalities add.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
abbrev Code := ℤ×ℤ×ℤ
abbrev Piece := Code×ℕ
def emit (p : Code) := point p.1 p.2.1 p.2.2
def tag (p : V) : ℤ := ∑ i,p i^4
def key (p : Piece) := p.1.1^4+p.1.2.1^4+p.1.2.2^4

theorem tag_emit (p : Piece) : tag (emit p.1)=key p := by
  simp [tag,emit,point,key,Fin.sum_univ_succ,add_assoc]

theorem tag_turn (g : Orient) (p : V) : tag (turn g p)=tag p := by
  unfold tag
  calc
    _ = ∑ i,p (g.1 i)^4 := sum_congr rfl fun i _ => by
      simp only [turn];split_ifs <;> ring
    _ = _ := Equiv.sum_comp g.1 (fun i => p i^4)

theorem tag_block {y : V} {p : Piece} (h : y∈block (emit p.1)) : tag y=key p := by
  obtain ⟨g,_,rfl⟩:=mem_image.mp h
  rw [tag_turn,tag_emit]

def assembly : List Piece → Finset V
  | [] => ∅
  | p::ps => block (emit p.1)∪assembly ps

theorem assembly_mem {ps : List Piece} {y : V} :
    y∈assembly ps ↔ ∃ p∈ps,y∈block (emit p.1) := by
  induction ps with
  | nil => simp [assembly]
  | cons p ps ih => simp [assembly,ih]

theorem assembly_size (ps : List Piece) (keys : (ps.map key).Nodup)
    (sizes : ∀ p∈ps,(block (emit p.1)).card=p.2) :
    (assembly ps).card=(ps.map Prod.snd).sum := by
  induction ps with
  | nil => simp [assembly]
  | cons p ps ih =>
    have no:=List.nodup_cons.mp keys
    have dis : Disjoint (block (emit p.1)) (assembly ps) := by
      apply disjoint_left.mpr
      intro y hp hps
      obtain ⟨q,hq,hy⟩:=assembly_mem.mp hps
      exact no.1 (List.mem_map.mpr ⟨q,hq,(tag_block hy).symm.trans (tag_block hp)⟩)
    rw [assembly,card_union_of_disjoint dis,sizes p (by simp),
      ih no.2 (fun q hq => sizes q (List.mem_cons_of_mem _ hq))]
    rfl

def grow (S : Finset V) : List Piece → Finset V
  | [] => S
  | p::ps => grow (S∪block (emit p.1)) ps

theorem grow_eq (S : Finset V) (ps : List Piece) : grow S ps=S∪assembly ps := by
  induction ps generalizing S with
  | nil => simp [grow,assembly]
  | cons p ps ih => rw [grow,ih,assembly,union_assoc]

def parentsOK (seen : List Code) : List Piece → Bool
  | [] => true
  | p::ps => (seen.any fun q => decide (Adj (emit q) (emit p.1))) &&
      parentsOK (p.1::seen) ps

theorem grow_connected (ps : List Piece) (S : Finset V) (seen : List Code)
    (base : ∀ q∈seen,emit q∈S) (c : Connected S) (inv : Invariant S)
    (ok : parentsOK seen ps=true) : Connected (grow S ps) ∧ Invariant (grow S ps) := by
  induction ps generalizing S seen with
  | nil => exact ⟨c,inv⟩
  | cons p ps ih =>
    have pair:=Bool.and_eq_true_iff.mp ok
    obtain ⟨q,hq,adj⟩:=List.any_eq_true.mp pair.1
    refine ih _ _ ?_ (add_block c inv (base q hq) (of_decide_eq_true adj))
      (inv_union inv (block_invariant _)) pair.2
    intro z hz
    rcases List.mem_cons.mp hz with rfl|hz
    · exact mem_union_right _ (block_self _)
    · exact mem_union_left _ (base z hz)

end Conjectures.Polycube
