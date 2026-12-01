import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic

namespace FiroozCount
open Finset
open scoped BigOperators

/-- Weight arriving through the chosen child of a sieve subtraction. -/
def incoming {I R : Type*} [DecidableEq I] [AddCommMonoid R] (steps : Finset I)
    (weight : I → R) (child : I → I) (i : I) :=
  ∑ j ∈ steps, if child j = i then weight j else 0

private theorem sum_incoming {I R : Type*} [Fintype I] [DecidableEq I] [CommRing R]
    (steps : Finset I) (weight value : I → R) (child : I → I) :
    ∑ i, incoming steps weight child i * value i = ∑ j ∈ steps, weight j * value (child j) := by
  unfold incoming
  simp_rw [sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro j hj
  simp [ite_mul]

/-- An arithmetic sieve graph can certify its root using just the weighted terminal values.
This applies over the integers and over the residue ring used by the concatenation. -/
theorem weighted_sieve_terminals {I R : Type*} [Fintype I] [DecidableEq I] [CommRing R]
    (steps : Finset I) (root : I) (weight value : I → R) (left right : I → I)
    (step : ∀ i ∈ steps, value i = value (left i) - value (right i))
    (balance : ∀ i, weight i = (if i = root then 1 else 0) +
      incoming steps weight left i - incoming steps weight right i) :
    value root = ∑ i ∈ univ \ steps, weight i * value i := by
  have injections : ∑ i : I, (if i = root then (1 : R) else 0) * value i = value root := by
    simp [ite_mul]
  have total : ∑ i, weight i * value i =
      value root + (∑ j ∈ steps, weight j * value (left j)) -
        ∑ j ∈ steps, weight j * value (right j) := by
    calc
      _ = ∑ i, ((if i = root then (1 : R) else 0) +
          incoming steps weight left i - incoming steps weight right i) * value i :=
        sum_congr rfl fun i _ => congrArg (· * value i) (balance i)
      _ = _ := by
        simp only [sub_mul, add_mul, sum_sub_distrib, sum_add_distrib, injections, sum_incoming]
  have interior : ∑ j ∈ steps, weight j * value j =
      (∑ j ∈ steps, weight j * value (left j)) - ∑ j ∈ steps, weight j * value (right j) := by
    rw [←sum_sub_distrib]
    apply sum_congr rfl
    intro j hj
    rw [←mul_sub, ←step j hj]
  have partition := sum_sdiff (f := fun i => weight i * value i) (subset_univ steps)
  rw [total, interior] at partition
  rw [add_sub_assoc] at partition
  exact (add_right_cancel partition).symm

end FiroozCount
#print axioms FiroozCount.weighted_sieve_terminals
