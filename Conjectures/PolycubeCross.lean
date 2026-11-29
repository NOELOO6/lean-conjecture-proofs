module

public import Conjectures.PolycubeBlocks

/-! # Connected symmetric seeds in every residue class modulo 48

The central cross and its edge neighbours are connected. Attach the
signed coordinate orbits of six successive representative cells to
reach a generic cell (3,2,1). An optional centre adds one cell. One or
two optional diagonal orbits add eight cells each. Up to seven extra
axis layers add six cells apiece. Together these choices realize all
48 residues while retaining the generic orbit.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset

instance (x y : V) : Decidable (Adj x y) := by unfold Adj;infer_instance

def near (S : Finset V) (y : V) := decide (∃ x∈S,Adj x y)
theorem near_iff {S : Finset V} {y : V} : near S y=true ↔ ∃ x∈S,Adj x y := by simp [near]

def seedRoot := point 1 0 0
def cross := block seedRoot ∪ block (point 1 1 0)
def crossOrder : List V := [point 1 (-1) 0,point 1 0 (-1),point 1 0 1,point 1 1 0,point 0 (-1) 0,point 0 0 (-1),point 0 0 1,point 0 1 0,point (-1) (-1) 0,point 0 (-1) (-1),point 0 (-1) 1,point (-1) 0 (-1),point 0 1 (-1),point (-1) 0 1,point 0 1 1,point (-1) 1 0,point (-1) 0 0]

def insertCells (S : Finset V) : List V → Finset V
  | [] => S
  | y::ys => insertCells (insert y S) ys
def cellsOK (S : Finset V) : List V → Bool
  | [] => true
  | y::ys => near S y && cellsOK (insert y S) ys

theorem insertCells_conn (S : Finset V) (xs : List V) (h : Connected S)
    (ok : cellsOK S xs=true) : Connected (insertCells S xs) := by
  induction xs generalizing S with
  | nil => exact h
  | cons y ys ih =>
    have e:=Bool.and_eq_true_iff.mp ok
    apply ih _ _ e.2
    rw [← singleton_union,union_comm]
    apply connected_attach h
    intro z hz
    rw [mem_singleton.mp hz]
    exact near_iff.mp e.1

set_option maxRecDepth 8000 in
theorem cross_certified : cellsOK {seedRoot} crossOrder=true ∧ insertCells {seedRoot} crossOrder=cross := by decide +kernel

theorem cross_connected : Connected cross := by
  have h : Connected {seedRoot} := by
    refine ⟨seedRoot,mem_singleton_self _,?_⟩
    intro y hy;rw [mem_singleton.mp hy];exact Relation.ReflTransGen.refl
  rw [← cross_certified.2];exact insertCells_conn _ _ h cross_certified.1

end Conjectures.Polycube
