module

public import Conjectures.PolycubeConnectivity
public import Mathlib.Data.Fin.VecNotation

/-! # Explicit integer-centred symmetric building blocks -/

@[expose] public section
namespace Conjectures.Polycube
open Finset

def point (a b c : ℤ) : V := ![a,b,c]
def block (x : V) : Finset V := univ.image fun g : Orient => turn g x
def Invariant (S : Finset V) := ∀ g : Orient,Sym S ⟨g,0⟩

theorem lin_act (g : Orient) (p : V) : (Rigid.mk g 0).act p=turn g p := by
  simp only [Rigid.act,add_zero];rfl

theorem block_invariant (x : V) : Invariant (block x) := by
  intro g;apply sym_iff.mpr
  intro q hq
  obtain ⟨h,_,rfl⟩:=mem_image.mp hq
  exact mem_image.mpr ⟨compose g h,mem_univ _,by rw [lin_act,turn_comp]⟩

theorem block_self (x : V) : x∈block x :=
  mem_image.mpr ⟨ident,mem_univ _,turn_id x⟩
theorem inv_union {S T : Finset V} (h : Invariant S) (k : Invariant T) : Invariant (S∪T) :=
  fun g => sym_union (h g) (k g)

theorem add_block {S : Finset V} (hc : Connected S) (hi : Invariant S)
    {x y : V} (hx : x∈S) (h : Adj x y) : Connected (S∪block y) := by
  apply connected_attach hc
  intro v hv
  obtain ⟨g,_,rfl⟩:=mem_image.mp hv
  refine ⟨(Rigid.mk g 0).act x,sym_iff.mp (hi g) x hx,?_⟩
  rw [← lin_act];exact adj_act _ h

theorem block_subset {S : Finset V} (hs : S.Nonempty) (hi : Invariant S) (x : V) :
    block x⊆orbit S x := by
  intro p hp
  obtain ⟨g,_,e⟩:=mem_image.mp hp
  exact (mem_orbit hs).mpr ⟨⟨g,0⟩,hi g,(lin_act g x).trans e⟩

set_option maxRecDepth 8000 in
theorem generic_size : (block (point 3 2 1)).card=48 := by decide +kernel

end Conjectures.Polycube
