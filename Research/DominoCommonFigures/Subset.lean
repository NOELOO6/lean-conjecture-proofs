module
public import Directions
@[expose] public section

namespace DominoCharts
open OMA.S_mo_425311
open Finset

def subPoint {n : ℕ} (v : Fin n → Lattice) (s : Finset (Fin n)) : Lattice :=
  ∑ i ∈ s, v i

def Dissociated {n : ℕ} (D : Fin n → Finset Lattice) : Prop :=
  ∃ a b : Fin n → Lattice, (∀ i, D i = {a i,b i}) ∧
    Function.Injective (subPoint (fun i => b i-a i))

/-- The distinct subset sums form a common figure. Removing the ith bit gives
the index of the translate in the tiling by the ith domino. -/
theorem common_dissociated {n : ℕ} {D : Fin n → Finset Lattice} (h : Dissociated D) :
    ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B := by
  classical
  obtain ⟨a,b,hpair,hinj⟩ := h
  let v := fun i => b i-a i
  let pos := subPoint v
  let B := (univ : Finset (Finset (Fin n))).image pos
  refine ⟨B,⟨pos ∅,mem_image.mpr ⟨∅,mem_univ _,rfl⟩⟩,?_⟩
  intro i
  rw [hpair]
  let T := {s : Finset (Fin n) // i ∉ s}
  let code := fun (s : T) (c : Bool) => if c then insert i s.val else s.val
  let start := fun (s : T) => pos s.val - a i
  have chart (s : T) (c : Bool) :
      start s + (if c then b i else a i) = pos (code s c) := by
    cases c with
    | false => exact sub_add_cancel _ _
    | true =>
      change pos s.val - a i + b i = ∑ j ∈ insert i s.val, v j
      rw [sum_insert s.property]
      change pos s.val - a i + b i = (b i-a i) + pos s.val
      abel
  apply tile_chart (a i) (b i) start
  · intro z
    constructor
    · rintro hz
      obtain ⟨s,_,rfl⟩ := mem_image.mp hz
      by_cases hi : i∈s
      · let t : T := ⟨s.erase i,notMem_erase i s⟩
        exact ⟨t,true,by rw [chart]; change pos s=pos (insert i (s.erase i)); rw [insert_erase hi]⟩
      · exact ⟨⟨s,hi⟩,false,by rw [chart];rfl⟩
    · rintro ⟨s,c,rfl⟩
      rw [chart]
      exact mem_image.mpr ⟨code s c,mem_univ _,rfl⟩
  · intro s t c e he
    rw [chart,chart] at he
    have eqcode := hinj he
    have eraseCode (z : T) (f : Bool) : (code z f).erase i = z.val := by
      cases f <;> simp [code,z.property]
    exact Subtype.ext ((eraseCode s c).symm.trans
      ((congrArg (fun X : Finset (Fin n) => X.erase i) eqcode).trans (eraseCode t e)))

end DominoCharts
