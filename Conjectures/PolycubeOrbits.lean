module

public import Conjectures.PolycubeRigid

/-! # Cell orbits and their 48 possible orientations

For each allowed signed permutation pick its unique symmetry
translation. The orbit of a point is the set of its images under
those maps. An orbit of size 48 uses every signed permutation once.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
noncomputable section
open Classical

def allowed (S : Finset V) (g : Orient) := ∃ w : V,Sym S ⟨g,w⟩
noncomputable def rotations (S : Finset V) := univ.filter (allowed S)
noncomputable def lift (S : Finset V) (g : Orient) : Rigid :=
  ⟨g,if h : allowed S g then h.choose else 0⟩
def orbit (S : Finset V) (x : V) := (rotations S).image fun g => (lift S g).act x
def equivalent (S : Finset V) (x y : V) := ∃ f : Rigid,Sym S f ∧ f.act x=y

theorem mem_rot {S : Finset V} {g : Orient} : g∈rotations S ↔ allowed S g := by simp [rotations]

theorem lifted {S : Finset V} {g : Orient} (h : g∈rotations S) : Sym S (lift S g) := by
  have a:=mem_rot.mp h
  simpa only [lift,dif_pos a] using a.choose_spec

theorem lifted_eq {S : Finset V} (hs : S.Nonempty) {f : Rigid} (hf : Sym S f) :
    lift S f.orient=f := by
  apply same_shift (f:=lift S f.orient) (g:=f) hs _ hf rfl
  apply lifted
  exact mem_rot.mpr ⟨f.shift,hf⟩

theorem mem_orbit {S : Finset V} (hs : S.Nonempty) {x y : V} :
    y∈orbit S x ↔ equivalent S x y := by
  constructor
  · intro h;obtain ⟨g,hg,e⟩:=mem_image.mp h
    exact ⟨_,lifted hg,e⟩
  · rintro ⟨f,hf,e⟩
    exact mem_image.mpr ⟨f.orient,mem_rot.mpr ⟨f.shift,hf⟩,by rw [lifted_eq hs hf,e]⟩

theorem self_equiv (S : Finset V) (x : V) : equivalent S x x := by
  let f : Rigid:=⟨ident,0⟩
  have h (v : V) : f.act v=v := by simp [f,Rigid.act,linear,turn_id]
  exact ⟨f,sym_iff.mpr (fun p hp => by rw [h];exact hp),h x⟩

theorem equiv_trans {S : Finset V} {x y z : V} (a : equivalent S x y)
    (b : equivalent S y z) : equivalent S x z := by
  obtain ⟨f,hf,h⟩:=a;obtain ⟨g,hg,k⟩:=b
  exact ⟨g.comp f,sym_comp hg hf,by rw [Rigid.comp_act,h,k]⟩

theorem orbit_bound (S : Finset V) (p : V) : (orbit S p).card≤48 := by
  calc
    _ ≤ (rotations S).card := card_image_le
    _ ≤ Fintype.card Orient := card_le_univ _
    _ = 48 := orientation_count

theorem full_orbit {S : Finset V} {x : V} (h : (orbit S x).card=48) :
    rotations S=univ ∧ Function.Injective (fun g => (lift S g).act x) := by
  have eq : (rotations S).card=48 := by
    have a : (orbit S x).card≤(rotations S).card := card_image_le
    have b:=card_le_univ (rotations S)
    rw [orientation_count] at b;omega
  have r : rotations S=univ := eq_univ_of_card _ (eq.trans orientation_count.symm)
  refine ⟨r,?_⟩
  have inj := (card_image_iff (s:=rotations S) (f:=fun g => (lift S g).act x)).mp (h.trans eq.symm)
  intro i j hi;exact inj (by simp [r]) (by simp [r]) hi

theorem full_card {S : Finset V} (all : rotations S=univ) {x : V}
    (inj : Function.Injective (fun g => (lift S g).act x)) : (orbit S x).card=48 := by
  rw [orbit,card_image_of_injective _ inj,all,card_univ,orientation_count]

theorem orbit_sym {S : Finset V} (hs : S.Nonempty) {f : Rigid} (hf : Sym S f) (y : V) :
    Sym (orbit S y) f := by
  apply sym_iff.mpr
  intro p hp
  obtain ⟨g,hg,e⟩:=(mem_orbit hs).mp hp
  exact (mem_orbit hs).mpr ⟨f.comp g,sym_comp hf hg,by rw [Rigid.comp_act,e]⟩

theorem sym_union {S T : Finset V} {f : Rigid} (s : Sym S f) (t : Sym T f) : Sym (S∪T) f := by
  apply sym_iff.mpr
  intro p hp
  rcases mem_union.mp hp with hp|hp
  · exact mem_union_left _ (sym_iff.mp s _ hp)
  · exact mem_union_right _ (sym_iff.mp t _ hp)

theorem orbit_disjoint {S : Finset V} (hs : S.Nonempty) {y : V} (hy : y∉S) :
    Disjoint S (orbit S y) := by
  apply disjoint_left.mpr
  intro p hp ho
  obtain ⟨f,hf,e⟩:=(mem_orbit hs).mp ho
  have mem : p∈S.image f.act := by rw [show S.image f.act=S from hf];exact hp
  obtain ⟨x,hx,k⟩:=mem_image.mp mem
  exact hy (by rw [f.inj (e.trans k.symm)];exact hx)

end
end Conjectures.Polycube
