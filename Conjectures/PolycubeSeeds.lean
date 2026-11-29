module

public import Conjectures.PolycubeAssemblies

/-! # A free-orbit seed for each residue modulo 48

Cells are specified by short lists of orbit representatives. The
certificate checks that each new representative touches an earlier
one, that the fourth-power invariants are distinct, and that the sum
of the independently verified orbit sizes has the requested residue.
Thus it only enumerates small lists of representatives.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
def bases : List Piece := [((1,0,0),6),((1,1,0),12)]
def backbone : List Piece := [((2,0,0),6),((2,1,0),24),((2,1,1),24),((2,2,0),12),((2,2,1),24),((3,2,1),48)]
def stock : List Piece := [((1,0,0),6),((1,1,0),12),((2,0,0),6),((2,1,0),24),((2,1,1),24),((2,2,0),12),((2,2,1),24),((3,2,1),48),((0,0,0),1),((1,1,1),8),((2,2,2),8),((3,0,0),6),((4,0,0),6),((5,0,0),6),((6,0,0),6),((7,0,0),6),((8,0,0),6),((9,0,0),6)]
set_option maxRecDepth 8000 in
private theorem size0 : (block (emit (1,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size1 : (block (emit (1,1,0))).card=12 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size2 : (block (emit (2,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size3 : (block (emit (2,1,0))).card=24 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size4 : (block (emit (2,1,1))).card=24 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size5 : (block (emit (2,2,0))).card=12 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size6 : (block (emit (2,2,1))).card=24 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size7 : (block (emit (3,2,1))).card=48 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size8 : (block (emit (0,0,0))).card=1 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size9 : (block (emit (1,1,1))).card=8 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size10 : (block (emit (2,2,2))).card=8 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size11 : (block (emit (3,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size12 : (block (emit (4,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size13 : (block (emit (5,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size14 : (block (emit (6,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size15 : (block (emit (7,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size16 : (block (emit (8,0,0))).card=6 := by decide +kernel
set_option maxRecDepth 8000 in
private theorem size17 : (block (emit (9,0,0))).card=6 := by decide +kernel

theorem stock_sizes {p : Piece} (h : p∈stock) : (block (emit p.1)).card=p.2 := by
  simp only [stock,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact size0
  · exact size1
  · exact size2
  · exact size3
  · exact size4
  · exact size5
  · exact size6
  · exact size7
  · exact size8
  · exact size9
  · exact size10
  · exact size11
  · exact size12
  · exact size13
  · exact size14
  · exact size15
  · exact size16
  · exact size17

def pieces (r : ℕ) : List Piece :=
  let o:=r%2
  let s:=r%6/2
  let k:=(r+240-(156+o+8*s))%48/6
  backbone ++ (if o=1 then [((0,0,0),1)] else []) ++
    (if 0<s then [((1,1,1),8)] else []) ++
    (if 1<s then [((2,2,2),8)] else []) ++
    (List.range k).map (fun i => ((((3+i:ℕ):ℤ),0,0),6))

def seed (r : ℕ) := grow cross (pieces r)

def good (r : ℕ) := parentsOK (bases.map Prod.fst) (pieces r)=true ∧
  (bases++pieces r).all (fun p => decide (p∈stock))=true ∧
  ((bases++pieces r).map key).Nodup ∧
  ((bases++pieces r).map Prod.snd).sum%48=r ∧
  (((3,2,1),48):Piece)∈pieces r

theorem base_assembly : assembly bases=cross := by
  simp [bases,assembly,cross,seedRoot,emit]

theorem assembly_append (ps qs : List Piece) : assembly (ps++qs)=assembly ps∪assembly qs := by
  induction ps with
  | nil => simp [assembly]
  | cons p ps ih => simp [assembly,ih,union_assoc]

theorem seed_of_good (r : ℕ) (ok : good r) :
    Connected (seed r) ∧ (seed r).card%48=r ∧ ∃ x∈seed r,(orbit (seed r) x).card=48 := by
  obtain ⟨ok,known,distinct,total,generic⟩:=ok
  have incl (p : Piece) (h : p∈bases++pieces r) : p∈stock :=
    of_decide_eq_true (List.all_eq_true.mp known p h)
  have base (q : Code) (h : q∈bases.map Prod.fst) : emit q∈cross := by
    obtain ⟨p,hp,rfl⟩:=List.mem_map.mp h
    rw [← base_assembly];exact assembly_mem.mpr ⟨p,hp,block_self _⟩
  obtain ⟨c,inv⟩:=grow_connected _ _ _ base cross_connected (inv_union (block_invariant _) (block_invariant _)) ok
  have eq : seed r=assembly (bases++pieces r) := by rw [seed,grow_eq,assembly_append,base_assembly]
  have card:=assembly_size _ distinct (fun p h => stock_sizes (incl p h))
  have mem : point 3 2 1∈seed r := by
    rw [eq];exact assembly_mem.mpr ⟨((3,2,1),48),List.mem_append_right _ generic,block_self _⟩
  refine ⟨c,by rw [eq,card];exact total,_,mem,le_antisymm (orbit_bound ..) ?_⟩
  exact generic_size ▸ card_le_card (block_subset (connected_ne c) inv (point 3 2 1))

end Conjectures.Polycube
