import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic

/-! Linear algebra for the square Lights Out nullity formula. -/
namespace LightsOut
open Polynomial
open scoped Polynomial

/-- The nullity of multiplication by g in the polynomial algebra modulo f
is the degree of their greatest common divisor. -/
theorem mul_nullity {K : Type*} [Field K] [DecidableEq K] (f g : K[X]) (hf : f.Monic) :
    Module.finrank K (LinearMap.mulLeft K (AdjoinRoot.mk f g)).ker =
      (GCDMonoid.gcd f g).natDegree := by
  classical
  let I : Ideal K[X] := Ideal.span {f}
  let J : Ideal K[X] := Ideal.span {g}
  let A := AdjoinRoot f
  let h : A →ₗ[K] A := LinearMap.mulLeft K (AdjoinRoot.mk f g)
  let S : Ideal A := J.map (Ideal.Quotient.mk I)
  letI : Module.Finite K A := hf.finite_adjoinRoot
  have spanS : S = Ideal.span {AdjoinRoot.mk f g} := by
    change Ideal.map (Ideal.Quotient.mk I) (Ideal.span {g}) =
      Ideal.span {(Ideal.Quotient.mk I) g}
    rw [Ideal.map_span,Set.image_singleton]
  have ran : LinearMap.range h = S.restrictScalars K := by
    ext x
    change (∃ y, AdjoinRoot.mk f g * y = x) ↔ x ∈ S
    rw [spanS,Ideal.mem_span_singleton]
    exact exists_congr (fun y => eq_comm)
  have supid : I ⊔ J = Ideal.span {GCDMonoid.gcd f g} := by
    rw [_root_.span_gcd]
    exact (Ideal.span_union ({f} : Set K[X]) {g}).symm
  have quot_dim : Module.finrank K (A ⧸ S) = (GCDMonoid.gcd f g).natDegree := by
    let e := DoubleQuot.quotQuotEquivQuotSupₐ K I J
    let e' := Ideal.quotientEquivAlgOfEq K supid
    exact (e.trans e').toLinearEquiv.finrank_eq.trans finrank_quotient_span_eq_natDegree
  have ranks := h.finrank_range_add_finrank_ker
  have quot := (S.restrictScalars K).finrank_quotient_add_finrank
  rw [ran] at ranks
  change Module.finrank K (A ⧸ S) + _ = _ at quot
  change Module.finrank K h.ker = _
  omega

#print axioms mul_nullity
end LightsOut
