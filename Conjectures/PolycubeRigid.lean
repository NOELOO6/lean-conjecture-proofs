module

public import Mathlib.GroupTheory.Perm.Fin
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Tactic

/-! # Rigid symmetries of polycubes

Cell centres are points of the integer lattice. A cubic-lattice
isometry consists of a permutation and three independent sign choices
on the coordinates, followed by translation. This includes reflections.
For a nonempty finite shape the translation of a symmetry is determined
by its signed permutation, since the symmetry fixes the barycentre.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
abbrev Axis := Fin 3
abbrev V := Axis → ℤ
abbrev Orient := Equiv.Perm Axis × (Axis → Bool)

theorem orientation_count : Fintype.card Orient=48 := by
  simp [Fintype.card_perm];decide

def turn (g : Orient) (p : V) : V := fun i => if g.2 i then -p (g.1 i) else p (g.1 i)
def ident : Orient := (Equiv.refl _,fun _ => false)
def compose (g h : Orient) : Orient :=
  (g.1.trans h.1,fun i => g.2 i ^^ h.2 (g.1 i))
def inverse (g : Orient) : Orient := (g.1.symm,fun i => g.2 (g.1.symm i))

theorem turn_id (p : V) : turn ident p=p := rfl
theorem turn_comp (g h : Orient) (p : V) : turn (compose g h) p=turn g (turn h p) := by
  funext i
  simp only [turn,compose,Equiv.trans_apply]
  have signs (a b : Bool) (z : ℤ) : (if a ^^ b then -z else z) =
      (if a then -(if b then -z else z) else if b then -z else z) := by
    cases a <;> cases b <;> simp
  exact signs _ _ _

theorem turn_left (g : Orient) (p : V) : turn (inverse g) (turn g p)=p := by
  funext i;simp only [turn,inverse,Equiv.apply_symm_apply]
  cases g.2 (g.1.symm i) <;> simp

theorem turn_inj (g : Orient) : Function.Injective (turn g) :=
  Function.LeftInverse.injective (turn_left g)

def linear (g : Orient) : V →+ V where
  toFun := turn g
  map_zero' := by funext i;simp [turn]
  map_add' p q := by funext i;cases h : g.2 i <;> simp [turn,h,Pi.add_apply,add_comm]

structure Rigid where
  orient : Orient
  shift : V

def Rigid.act (f : Rigid) (p : V) := linear f.orient p + f.shift
theorem Rigid.inj (f : Rigid) : Function.Injective f.act := fun _ _ eq =>
  turn_inj f.orient (add_right_cancel eq)

def Rigid.comp (f g : Rigid) : Rigid :=
  ⟨compose f.orient g.orient,linear f.orient g.shift+f.shift⟩
theorem Rigid.comp_act (f g : Rigid) (p : V) : (f.comp g).act p=f.act (g.act p) := by
  simp only [Rigid.comp,Rigid.act,map_add,← add_assoc]
  rw [show linear (compose f.orient g.orient) p=linear f.orient (linear g.orient p) from turn_comp ..]

def Sym (S : Finset V) (f : Rigid) := S.image f.act=S

theorem sym_iff {S : Finset V} {f : Rigid} : Sym S f ↔ ∀ p∈S,f.act p∈S := by
  constructor
  · intro h p hp;rw [←h];exact mem_image_of_mem _ hp
  · intro h;apply eq_of_subset_of_card_le (image_subset_iff.mpr h)
    rw [card_image_of_injective _ f.inj]

theorem sym_comp {S : Finset V} {f g : Rigid} (hf : Sym S f) (hg : Sym S g) : Sym S (f.comp g) := by
  apply sym_iff.mpr
  intro p hp
  rw [Rigid.comp_act];exact sym_iff.mp hf _ (sym_iff.mp hg p hp)

def center (S : Finset V) (p : V) := S.card • p - ∑ q∈S,q

theorem center_inj {S : Finset V} (hs : S.Nonempty) : Function.Injective (center S) := by
  intro p q h
  have e := sub_left_inj.mp h
  funext i
  have eq := congrFun e i
  have hn : (0:ℤ)<S.card := by exact_mod_cast card_pos.mpr hs
  change (S.card:ℤ)*p i=(S.card:ℤ)*q i at eq
  exact mul_left_cancel₀ hn.ne' eq

theorem center_act {S : Finset V} {f : Rigid} (h : Sym S f) (p : V) :
    center S (f.act p)=linear f.orient (center S p) := by
  have s : (∑ q∈S,f.act q)=∑ q∈S,q := by
    conv_rhs => rw [← h]
    exact (sum_image (f:=fun q : V => q) (s:=S) (g:=f.act) (fun _ _ _ _ eq => f.inj eq)).symm
  have e : (∑ q∈S,q)=linear f.orient (∑ q∈S,q)+S.card • f.shift := by
    calc
      _ = ∑ q∈S,f.act q := s.symm
      _ = _ := by simp only [Rigid.act,sum_add_distrib,sum_const,map_sum]
  rw [center,center,Rigid.act,nsmul_add,map_sub,map_nsmul]
  nth_rw 1 [e]
  abel

theorem same_shift {S : Finset V} (hs : S.Nonempty) {f g : Rigid} (hf : Sym S f)
    (hg : Sym S g) (e : f.orient=g.orient) : f=g := by
  have eq : f.act 0=g.act 0 := center_inj hs (by rw [center_act hf,center_act hg,e])
  cases f with | mk a u =>
  cases g with | mk b v =>
  simp only [Rigid.act,map_zero,zero_add] at eq
  cases e;cases eq;rfl

end Conjectures.Polycube
