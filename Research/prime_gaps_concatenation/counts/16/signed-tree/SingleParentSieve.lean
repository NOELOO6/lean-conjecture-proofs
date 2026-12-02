import WeightedSieveGraph

namespace FiroozCount
open Finset
open scoped BigOperators

/-- Recover a child weight from a single inverse edge lookup. -/
def routed {I R : Type*} [Zero R] (owner : I → Option (I × Bool)) (weight : I → R)
    (side : Bool) (i : I) := match owner i with
  | none => 0
  | some (j,b) => if b=side then weight j else 0

private theorem incoming_routed {I R : Type*} [DecidableEq I] [AddCommMonoid R]
    (steps : Finset I) (owner : I → Option (I × Bool)) (weight : I → R)
    (child : I → I) (side : Bool)
    (back : ∀ j ∈ steps, owner (child j) = some (j,side))
    (forward : ∀ i j, owner i = some (j,side) → j ∈ steps ∧ child j=i) (i : I) :
    incoming steps weight child i = routed owner weight side i := by
  unfold incoming routed
  cases h : owner i with
  | none =>
    apply sum_eq_zero
    intro j hj
    have ne : child j ≠ i := fun same => by
      have := back j hj
      rw [same,h] at this
      contradiction
    simp [ne]
  | some pair =>
    obtain ⟨parent,bit⟩ := pair
    change (∑ j ∈ steps, if child j = i then weight j else 0) = (if bit=side then weight parent else 0)
    by_cases same : bit=side
    · subst bit
      obtain ⟨present,edge⟩ := forward i parent h
      rw [if_pos rfl, sum_eq_single_of_mem parent present]
      · simp [edge]
      · intro j hj distinct
        have ne : child j ≠ i := fun eq => by
          have inv := back j hj
          rw [eq,h] at inv
          exact distinct (congrArg Prod.fst (Option.some.inj inv)).symm
        simp [ne]
    · rw [if_neg same]
      apply sum_eq_zero
      intro j hj
      have ne : child j ≠ i := fun eq => by
        have inv:=back j hj
        rw [eq,h] at inv
        exact same (congrArg Prod.snd (Option.some.inj inv))
      simp [ne]

/-- On a tree, verify the flow with two local child lookups and one parent lookup
per vertex. These identities suffice for the same signed terminal sum as the
general graph theorem. -/
theorem weighted_sieve_single_parent {I R : Type*} [Fintype I] [DecidableEq I] [CommRing R]
    (steps : Finset I) (root : I) (weight value : I → R) (child : Bool → I → I)
    (owner : I → Option (I × Bool))
    (back : ∀ side j, j ∈ steps → owner (child side j) = some (j,side))
    (forward : ∀ i j side, owner i = some (j,side) → j ∈ steps ∧ child side j=i)
    (step : ∀ i ∈ steps, value i = value (child false i) - value (child true i))
    (balance : ∀ i, weight i = (if i=root then 1 else 0) +
      routed owner weight false i - routed owner weight true i) :
    value root = ∑ i ∈ univ \ steps, weight i * value i := by
  apply weighted_sieve_terminals steps root weight value (child false) (child true) step
  intro i
  have asRouted (side : Bool) := incoming_routed steps owner weight (child side) side
    (back side) (fun i j => forward i j side) i
  rw [asRouted false,asRouted true]
  exact balance i

end FiroozCount
#print axioms FiroozCount.weighted_sieve_single_parent
