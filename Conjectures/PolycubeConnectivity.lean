module

public import Conjectures.PolycubeOrbits

/-! # Face connectivity and orbit representatives

A polycube is a finite set of integer cell centres connected by unit
axis steps. A representative set meets every symmetry orbit. Attaching
an entire orbit along one face at each new cell preserves connectivity
and costs at most one additional representative.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
noncomputable section

def unit (i : Axis) (neg : Bool) : V := fun j => if j=i then (if neg then -1 else 1) else 0
def Adj (x y : V) := ∃ i b,y=x+unit i b
def Walk (S : Finset V) := Relation.ReflTransGen (fun x y : V => y∈S ∧ Adj x y)
def Connected (S : Finset V) := ∃ x∈S, ∀ y∈S,Walk S x y
def Covers (S R : Finset V) := R⊆S ∧ ∀ y∈S,∃ x∈R,equivalent S x y

theorem connected_ne {S : Finset V} (hc : Connected S) : S.Nonempty := by
  obtain ⟨x,h,_⟩:=hc;exact ⟨x,h⟩

theorem turn_unit (g : Orient) (i : Axis) (b : Bool) :
    turn g (unit i b)=unit (g.1.symm i) (g.2 (g.1.symm i) ^^ b) := by
  funext j
  by_cases h : j=g.1.symm i
  · subst j
    simp only [turn,unit,Equiv.apply_symm_apply,if_pos rfl]
    cases b <;> by_cases a : g.2 (g.1.symm i)=true <;> simp_all
  · have e : g.1 j≠i := fun e => h (g.1.injective (e.trans (g.1.apply_symm_apply i).symm))
    simp [turn,unit,h,e]

theorem adj_act (f : Rigid) {x y : V} (h : Adj x y) : Adj (f.act x) (f.act y) := by
  obtain ⟨i,b,rfl⟩:=h
  refine ⟨f.orient.1.symm i,f.orient.2 (f.orient.1.symm i) ^^ b,?_⟩
  simp only [Rigid.act,map_add]
  rw [show linear f.orient (unit i b)=_ from turn_unit f.orient i b];abel

theorem walk_mono {S T : Finset V} (h : S⊆T) {x y : V} (p : Walk S x y) : Walk T x y :=
  Relation.ReflTransGen.mono (fun a b (e : b∈S ∧ Adj a b) => (⟨h e.1,e.2⟩ : b∈T ∧ Adj a b)) _ _ p

theorem connected_attach {S T : Finset V} (hc : Connected S)
    (h : ∀ y∈T,∃ x∈S,Adj x y) : Connected (S∪T) := by
  obtain ⟨r,hr,paths⟩:=hc
  refine ⟨r,mem_union_left _ hr,?_⟩
  intro y hy
  rcases mem_union.mp hy with old|new
  · exact walk_mono subset_union_left (paths y old)
  · obtain ⟨x,hx,adj⟩:=h y new
    exact (walk_mono subset_union_left (paths x hx)).tail ⟨hy,adj⟩

theorem connected_orbit {S : Finset V} (hc : Connected S) {z y : V} (hz : z∈S)
    (h : Adj z y) : Connected (S∪orbit S y) := by
  apply connected_attach hc
  intro p hp
  obtain ⟨f,hf,e⟩:=(mem_orbit (connected_ne hc)).mp hp
  exact ⟨f.act z,sym_iff.mp hf z hz,e ▸ adj_act f h⟩

theorem preserve_equiv {S : Finset V} (hs : S.Nonempty) (z : V) {x y : V}
    (e : equivalent S x y) : equivalent (S∪orbit S z) x y := by
  obtain ⟨f,hf,h⟩:=e;exact ⟨f,sym_union hf (orbit_sym hs hf _),h⟩

theorem orbit_mono_attach {S : Finset V} (hs : S.Nonempty) (z x : V) :
    orbit S x⊆orbit (S∪orbit S z) x := by
  intro y hy
  exact (mem_orbit (hs.mono subset_union_left)).mpr (preserve_equiv hs z ((mem_orbit hs).mp hy))

theorem cover_attach {S R : Finset V} (hs : S.Nonempty) (hc : Covers S R) (z : V) :
    Covers (S∪orbit S z) (insert z R) := by
  have hz : z∈orbit S z := (mem_orbit hs).mpr (self_equiv S z)
  constructor
  · intro x hx
    rcases mem_insert.mp hx with rfl|hr
    · exact mem_union_right _ hz
    · exact mem_union_left _ (hc.1 hr)
  · intro y hy
    rcases mem_union.mp hy with old|new
    · obtain ⟨r,hr,h⟩:=hc.2 y old
      exact ⟨r,mem_insert_of_mem hr,preserve_equiv hs z h⟩
    · exact ⟨z,mem_insert_self ..,preserve_equiv hs z ((mem_orbit hs).mp new)⟩

theorem cover_bound {S R : Finset V} (hs : S.Nonempty) (hc : Covers S R)
    {b : ℕ} (bound : ∀ r∈R,(orbit S r).card≤b) : S.card≤R.card*b := by
  have sub : S⊆R.biUnion (orbit S) := by
    intro y hy;obtain ⟨r,hr,e⟩:=hc.2 y hy
    exact mem_biUnion.mpr ⟨r,hr,(mem_orbit hs).mpr e⟩
  calc
    _ ≤ _ := card_le_card sub
    _ ≤ _ := card_biUnion_le
    _ ≤ ∑ _r∈R,b := sum_le_sum bound
    _ = _ := by simp

end
end Conjectures.Polycube
