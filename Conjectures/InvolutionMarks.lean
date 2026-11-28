module

public import Conjectures.InvolutionPopulation
public import Conjectures.PathBinomial

/-! # Binomial moments of adjacent transpositions

An involution's adjacent transpositions form a matching in the line
of n positions. A marked path matching using k edges prescribes k
two-cycles and leaves an arbitrary involution on n-2k points.
-/

@[expose] public section
namespace Conjectures.Involution
open Finset Equiv
open Conjectures.Rook
noncomputable section
open scoped Classical

def marks {n : ℕ} (σ : Inv (Fin n)) : Finset ℕ := (range n).filter fun i =>
  ∃ x : Fin n, x.val=i ∧ (σ.1 x).val=i+1

theorem mem_marks {n i : ℕ} {σ : Inv (Fin n)} : i∈marks σ ↔
    ∃ x : Fin n, x.val=i ∧ (σ.1 x).val=i+1 := by
  simp only [marks,mem_filter,mem_range,and_iff_right_iff_imp]
  rintro ⟨x,rfl,_⟩
  exact x.isLt

theorem marks_sparse {n : ℕ} (σ : Inv (Fin n)) : marks σ∈Path.family n := by
  apply Path.family_iff.mpr
  constructor
  · intro i hi
    obtain ⟨x,_,h⟩ := mem_marks.mp hi
    have := (σ.1 x).isLt
    omega
  · intro i hi hj
    obtain ⟨x,hx,hx'⟩ := mem_marks.mp hi
    obtain ⟨y,hy,hy'⟩ := mem_marks.mp hj
    have he : σ.1 x=y := Fin.ext (hx'.trans hy.symm)
    rw [←he,σ.2] at hy'
    omega

def port {n : ℕ} {s : Finset ℕ} (hs : s∈Path.family n) : (↥s × Bool) ↪ Fin n where
  toFun a := ⟨a.1.val+if a.2 then 1 else 0,by have := (Path.family_iff.mp hs).1 _ a.1.2; split <;> omega⟩
  inj' := by
    rintro ⟨⟨i,hi⟩,a⟩ ⟨⟨j,hj⟩,b⟩ e
    have eq := congrArg Fin.val e
    obtain ⟨_,sp⟩ := Path.family_iff.mp hs
    cases a <;> cases b <;> simp only [Bool.false_eq_true,if_false,if_true,add_zero] at eq
    · simp [eq]
    · exfalso; exact sp j hj (eq ▸ hi)
    · exfalso; exact sp i hi (eq.symm ▸ hj)
    · simp [Nat.add_right_cancel eq]

def flipPorts (s : Finset ℕ) : Inv (↥s × Bool) :=
  ⟨(Equiv.refl _).prodCongr flip.1, by rintro ⟨x,b⟩; cases b <;> rfl⟩

theorem prescribed_iff {n : ℕ} {s : Finset ℕ} (hs : s∈Path.family n) (σ : Inv (Fin n)) :
    s⊆marks σ ↔ ∀ a, σ.1 (port hs a)=port hs ((flipPorts s).1 a) := by
  constructor
  · rintro sub ⟨i,b⟩
    obtain ⟨x,hx,hy⟩ := mem_marks.mp (sub i.2)
    have e : port hs (i,false)=x := Fin.ext hx.symm
    have f : σ.1 x=port hs (i,true) := Fin.ext hy
    cases b with
    | false => exact (congrArg σ.1 e).trans f
    | true => change σ.1 (port hs (i,true))=port hs (i,false); rw [←f,σ.2,e]
  · intro h i hi
    let j : ↥s := ⟨i,hi⟩
    refine mem_marks.mpr ⟨port hs (j,false),rfl,?_⟩
    have eq := congrArg Fin.val (h (j,false))
    exact eq

theorem count_prescribed {n : ℕ} {s : Finset ℕ} (hs : s∈Path.family n) :
    Nat.card {σ : Inv (Fin n) // s⊆marks σ}=number (n-2*s.card) := by
  have e := Equiv.subtypeEquivRight (prescribed_iff hs)
  change Nat.card _=_
  rw [Nat.card_congr e]
  change Nat.card (Extends (port hs) (flipPorts s))=_
  rw [count_extensions]
  simp [mul_comm]

def shapes (n k : ℕ) := (Path.family n).filter fun s => s.card=k

theorem shape_count (n k : ℕ) : (shapes n k).card=(n-k).choose k := by
  have e := Path.path_multiplicity n k
  simp only [Path.eval,Path.delta,←sum_filter,sum_const,nsmul_eq_mul,mul_one] at e
  exact_mod_cast e

theorem subshapes {n : ℕ} (σ : Inv (Fin n)) (k : ℕ) :
    (marks σ).powersetCard k=(shapes n k).filter fun s => s⊆marks σ := by
  ext s
  simp only [mem_powersetCard,shapes,mem_filter]
  constructor
  · rintro ⟨sub,sz⟩
    obtain ⟨bound,sp⟩ := Path.family_iff.mp (marks_sparse σ)
    exact ⟨⟨Path.family_iff.mpr ⟨fun i hi => bound i (sub hi),fun i hi hj => sp i (sub hi) (sub hj)⟩,sz⟩,sub⟩
  · exact fun h => ⟨h.2,h.1.2⟩

theorem moments (n k : ℕ) :
    (∑ σ : Inv (Fin n), (marks σ).card.choose k)=(n-k).choose k*number (n-2*k) := by
  classical
  have h (σ : Inv (Fin n)) : (marks σ).card.choose k=
      ∑ s∈shapes n k, if s⊆marks σ then 1 else 0 := by
    rw [←card_powersetCard,subshapes,←sum_filter]
    simp
  simp_rw [h]
  rw [sum_comm]
  calc
    _ = ∑ _s∈shapes n k, number (n-2*k) := by
      apply sum_congr rfl
      intro s hs
      obtain ⟨hp,sz⟩ := mem_filter.mp hs
      have he := count_prescribed hp
      rw [sz] at he
      rw [←he,←sum_filter]
      simp [Fintype.card_subtype]
    _ = _ := by simp [shape_count]

end
end Conjectures.Involution
