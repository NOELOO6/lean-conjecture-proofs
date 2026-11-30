module
public import Subset
@[expose] public section
namespace DominoCharts
open OMA.S_mo_425311
open Finset

def triangleCells : Finset Lattice := {(0,0),(0,1),(1,0),(1,1),(1,2),(1,3),(2,1),(2,2),(2,3),(2,4),(3,1),(3,2),(3,3),(3,4),(4,2),(4,3)}
def edgeVector : Fin 3 → Lattice := ![(1,0),(0,1),(1,1)]
def edgeStart : Fin 3 → Fin 8 → Lattice := ![![(0,0),(0,1),(1,2),(1,3),(2,1),(2,4),(3,2),(3,3)],![(0,0),(1,0),(1,2),(2,1),(2,3),(3,1),(3,3),(4,2)],![(0,0),(0,1),(1,0),(1,3),(2,2),(2,3),(3,1),(3,2)]]

def vertex (d : Fin 3) (p : Fin 8 × Bool) : Lattice :=
  edgeStart d p.1 + (if p.2 then edgeVector d else 0)

theorem triangle_cover : ∀ d : Fin 3,
    (univ : Finset (Fin 8 × Bool)).image (vertex d) = triangleCells := by decide +kernel

theorem triangle_unique : ∀ (d : Fin 3) (p q : Fin 8 × Bool),
    vertex d p = vertex d q → p=q := by decide +kernel

def Triangle {n : ℕ} (D : Fin n → Finset Lattice) : Prop :=
  ∃ u v : Lattice, det u v ≠ 0 ∧ ∀ i, ∃ (a b : Lattice) (d : Fin 3),
    D i={a,b} ∧ b-a=lin u v (edgeVector d)

theorem common_triangle {n : ℕ} {D : Fin n → Finset Lattice} (h : Triangle D) :
    ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B := by
  classical
  obtain ⟨u,v,hd,hD⟩ := h
  have nonempty : triangleCells.Nonempty := ⟨(0,0),by decide⟩
  refine ⟨triangleCells.image (lin u v),nonempty.image _,?_⟩
  intro i
  obtain ⟨a,b,d,hpair,hdir⟩ := hD i
  rw [hpair]
  let start := fun j => lin u v (edgeStart d j)-a
  have chart (j : Fin 8) (c : Bool) :
      start j + (if c then b else a) = lin u v (vertex d (j,c)) := by
    cases c with
    | false => simp [start,vertex]
    | true =>
      change lin u v (edgeStart d j)-a+b=lin u v (edgeStart d j+edgeVector d)
      rw [lin_add,←hdir]
      abel
  apply tile_chart a b start
  · intro z
    constructor
    · intro hz
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
      rw [←triangle_cover d] at hx
      obtain ⟨⟨j,c⟩,_,rfl⟩ := mem_image.mp hx
      exact ⟨j,c,(chart j c).symm⟩
    · rintro ⟨j,c,rfl⟩
      rw [chart]
      apply mem_image.mpr
      refine ⟨_,?_,rfl⟩
      rw [←triangle_cover d]
      exact mem_image.mpr ⟨(j,c),mem_univ _,rfl⟩
  · intro j k c e he
    rw [chart,chart] at he
    exact congrArg (fun z : Fin 8 × Bool => z.1) (triangle_unique d _ _ (lin_injective hd he))
end DominoCharts
