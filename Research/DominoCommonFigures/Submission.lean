module
public import Triangle
@[expose] public section
namespace OMA.R_mo_425311_R1
open OMA.S_mo_425311

def H1 : Prop := ∀ (n : ℕ) (D : Fin n → Finset Lattice), (∀ i, (D i).card = 2) →
  ¬ (let linear := fun (u v z : Lattice) =>
    (z.1*u.1+z.2*v.1, z.1*u.2+z.2*v.2)
  let directions := ∃ u v : Lattice, u.1*v.2-u.2*v.1 ≠ 0 ∧
    ∀ i, ∃ (a b : Lattice) (d : ℕ), 0<d ∧ D i={a,b} ∧
      (b-a=linear u v (d,0) ∨ b-a=linear u v (0,d))
  let subsets := ∃ a b : Fin n → Lattice, (∀ i, D i={a i,b i}) ∧
    Function.Injective (fun s : Finset (Fin n) => ∑ i ∈ s, (b i-a i))
  let triangle := ∃ u v : Lattice, u.1*v.2-u.2*v.1 ≠ 0 ∧
    ∀ i, ∃ (a b : Lattice) (d : Fin 3), D i={a,b} ∧
      b-a=linear u v (![(1,0),(0,1),(1,1)] d)
  directions ∨ subsets ∨ triangle) →
  ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B

def H2 : Prop := ∀ (n : ℕ) (D : Fin n → Finset Lattice),
  (let linear := fun (u v z : Lattice) =>
    (z.1*u.1+z.2*v.1, z.1*u.2+z.2*v.2)
  let directions := ∃ u v : Lattice, u.1*v.2-u.2*v.1 ≠ 0 ∧
    ∀ i, ∃ (a b : Lattice) (d : ℕ), 0<d ∧ D i={a,b} ∧
      (b-a=linear u v (d,0) ∨ b-a=linear u v (0,d))
  let subsets := ∃ a b : Fin n → Lattice, (∀ i, D i={a i,b i}) ∧
    Function.Injective (fun s : Finset (Fin n) => ∑ i ∈ s, (b i-a i))
  let triangle := ∃ u v : Lattice, u.1*v.2-u.2*v.1 ≠ 0 ∧
    ∀ i, ∃ (a b : Lattice) (d : Fin 3), D i={a,b} ∧
      b-a=linear u v (![(1,0),(0,1),(1,1)] d)
  directions ∨ subsets ∨ triangle) →
  ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B

theorem main : H1 → H2 → ∀ (n : ℕ) (D : Fin n → Finset Lattice), (∀ i, (D i).card=2) → ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B := by
  intro residual constructions n D hD
  by_contra missing
  exact missing (residual n D hD (fun h => missing (constructions n D h)))
end OMA.R_mo_425311_R1
theorem OMA.solution : OMA.R_mo_425311_R1.H2 := by
  intro n D h
  rcases h with h | h | h
  · exact DominoCharts.common_two_directions h
  · exact DominoCharts.common_dissociated h
  · exact DominoCharts.common_triangle h

#print axioms OMA.solution
