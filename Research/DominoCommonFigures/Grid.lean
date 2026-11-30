module
public import Charts
@[expose] public section

namespace DominoCharts
open OMA.S_mo_425311
open Finset

def rows {T : Type*} [Fintype T] (w : ℕ) (pos : ℕ → T → Lattice) : Finset Lattice :=
  univ.image (fun z : Fin w × T => pos z.1 z.2)

/-- Every row is paired in alternating blocks of length d. All other coordinates are free. -/
theorem tiles_rows {T : Type*} [Fintype T] (pos : ℕ → T → Lattice)
    (inj : Function.Injective (fun z : ℕ × T => pos z.1 z.2))
    (a b : Lattice) (q d : ℕ) (hd : 0 < d)
    (step : ∀ k t, pos (k+d) t = pos k t + (b-a)) :
    TilesByTranslation {a,b} (rows (2*(q*d)) pos) := by
  classical
  let start := fun z : (Fin q × Fin d) × T => pos (index z.1 false) z.2 - a
  have chart (z : (Fin q × Fin d) × T) (c : Bool) :
      start z + (if c then b else a) = pos (index z.1 c) z.2 := by
    cases c with
    | false => exact sub_add_cancel _ _
    | true =>
      have he : index z.1 true = index z.1 false+d := by simp [index, Bool.toNat]; ring
      rw [he, step]
      dsimp [start]
      abel
  apply tile_chart a b start
  · intro z
    constructor
    · intro hz
      obtain ⟨⟨x,t⟩,_,rfl⟩ := mem_image.mp hz
      obtain ⟨v,c,he⟩ := index_surjective hd x.isLt
      exact ⟨(v,t),c, by rw [chart,he]⟩
    · rintro ⟨⟨v,t⟩,c,rfl⟩
      rw [chart]
      exact mem_image.mpr ⟨(⟨index v c,index_bound v c⟩,t),mem_univ _,rfl⟩
  · intro z w c e he
    rw [chart,chart] at he
    have coords := @inj (index z.1 c,z.2) (index w.1 e,w.2) he
    exact Prod.ext (index_injective (congrArg Prod.fst coords)).1
      (congrArg (fun z : ℕ × T => z.2) coords)

def grid (w : ℕ) (pos : ℕ → ℕ → Lattice) : Finset Lattice :=
  rows w (fun k (j : Fin w) => pos k j.val)

theorem grid_swap (w : ℕ) (pos : ℕ → ℕ → Lattice) :
    grid w pos = grid w (fun i j => pos j i) := by
  ext z
  constructor <;> intro hz <;> obtain ⟨⟨i,j⟩,_,rfl⟩ := mem_image.mp hz <;>
    exact mem_image.mpr ⟨(j,i),mem_univ _,rfl⟩

theorem grid_nonempty {w : ℕ} (hw : 0<w) (pos : ℕ → ℕ → Lattice) :
    (grid w pos).Nonempty := by
  let i : Fin w := ⟨0,hw⟩
  exact ⟨pos i i, mem_image.mpr ⟨(i,i),mem_univ _,rfl⟩⟩

theorem tiles_grid_left {L d : ℕ} (hd : 0 < d) (hdL : d ∣ L)
    (pos : ℕ → ℕ → Lattice) (hi : Function.Injective (fun z : ℕ × ℕ => pos z.1 z.2))
    (a b : Lattice) (hs : ∀ k j, pos (k+d) j = pos k j + (b-a)) :
    TilesByTranslation {a,b} (grid (2*L) pos) := by
  obtain ⟨q,rfl⟩ := hdL
  rw [Nat.mul_comm d q]
  refine tiles_rows (T := Fin (2*(q*d))) (fun k j => pos k j.val) ?_ a b q d hd
    (fun k j => hs k j.val)
  rintro ⟨x,i⟩ ⟨y,j⟩ he
  have e := @hi (x,i.val) (y,j.val) he
  exact Prod.ext (congrArg (fun z : ℕ × ℕ => z.1) e)
    (Fin.ext (congrArg (fun z : ℕ × ℕ => z.2) e))

theorem tiles_grid_right {L d : ℕ} (hd : 0<d) (hdL : d∣L)
    (pos : ℕ → ℕ → Lattice) (hi : Function.Injective (fun z : ℕ × ℕ => pos z.1 z.2))
    (a b : Lattice) (hs : ∀ k j, pos k (j+d) = pos k j + (b-a)) :
    TilesByTranslation {a,b} (grid (2*L) pos) := by
  rw [grid_swap]
  apply tiles_grid_left hd hdL _ _ a b (fun k j => hs j k)
  intro p r he
  have e := @hi (p.2,p.1) (r.2,r.1) he
  exact Prod.ext (congrArg Prod.snd e) (congrArg Prod.fst e)

end DominoCharts
