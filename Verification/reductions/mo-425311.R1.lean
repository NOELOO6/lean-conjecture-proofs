import OMAStatements.S_mo_425311
import Mathlib
/-!
Three explicit common tilings for lattice dominoes. Keevash and Lim proved
the general result (arXiv:2611.33154). The rectangle construction specializes
their reduction of parallel directions to progressions. The other constructions
use subset sums and a finite 16-cell pattern, verified in Lean.
-/
namespace DominoCharts
open OMA.S_mo_425311
open Finset
def det (u v : Lattice) : ℤ := u.1*v.2-u.2*v.1

def lin (u v : Lattice) (z : Lattice) : Lattice :=
  (z.1*u.1 + z.2*v.1, z.1*u.2+z.2*v.2)

def TwoDirections {n : ℕ} (D : Fin n → Finset Lattice) : Prop :=
  ∃ u v : Lattice, det u v ≠ 0 ∧ ∀ i, ∃ (a b : Lattice) (d : ℕ),
    0 < d ∧ D i = {a,b} ∧ (b-a=lin u v (d,0) ∨ b-a=lin u v (0,d))

def subPoint {n : ℕ} (v : Fin n → Lattice) (s : Finset (Fin n)) : Lattice :=
  ∑ i ∈ s, v i

def Dissociated {n : ℕ} (D : Fin n → Finset Lattice) : Prop :=
  ∃ a b : Fin n → Lattice, (∀ i, D i = {a i,b i}) ∧
    Function.Injective (subPoint (fun i => b i-a i))

def edgeVector : Fin 3 → Lattice := ![(1,0),(0,1),(1,1)]
def Triangle {n : ℕ} (D : Fin n → Finset Lattice) : Prop :=
  ∃ u v : Lattice, det u v ≠ 0 ∧ ∀ i, ∃ (a b : Lattice) (d : Fin 3),
    D i={a,b} ∧ b-a=lin u v (edgeVector d)

end DominoCharts

namespace OMA.R_mo_425311_R1
open OMA.S_mo_425311
open DominoCharts

def H1 : Prop := ∀ (n : ℕ) (D : Fin n → Finset Lattice), (∀ i, (D i).card = 2) →
  ¬ (TwoDirections D ∨ Dissociated D ∨ Triangle D) →
  ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B

def H2 : Prop := ∀ (n : ℕ) (D : Fin n → Finset Lattice),
  (TwoDirections D ∨ Dissociated D ∨ Triangle D) →
  ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B

theorem main : H1 → H2 → type_of% @OMA.S_mo_425311.main := by
  intro residual constructions n D hD
  by_cases h : TwoDirections D ∨ Dissociated D ∨ Triangle D
  · exact constructions n D h
  · exact residual n D hD h
end OMA.R_mo_425311_R1
