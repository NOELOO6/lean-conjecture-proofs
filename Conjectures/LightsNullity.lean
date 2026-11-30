import Conjectures.LightsGrid
import Conjectures.LightsCyclic
import Conjectures.LightsAlgebra
import Mathlib.FieldTheory.Finite.Basic

namespace LightsNullity
open LightsGrid LightsCyclic Polynomial
open scoped Polynomial
abbrev K := ZMod 2

noncomputable def shifted (n : ℕ) : K[X] := (pathPoly n).comp (X+1)

theorem encode_step {n : ℕ} (u : Row n) :
    encode n ((1+path n) u)=(1+AdjoinRoot.root (pathPoly n))*encode n u := by
  change encode n (u+horizontal u)=_
  rw [map_add,encode_horizontal,add_mul,one_mul]

theorem encode_chase {n : ℕ} (v : Row n) : ∀ k,
    encode n (chase v (k+1))=AdjoinRoot.mk (pathPoly n) (shifted k)*encode n v := by
  apply Nat.twoStepInduction
  · simp [shifted,pathPoly,chase]
  · change encode n ((1+path n) v+0)=_
    rw [add_zero,encode_step]
    simp [shifted,pathPoly,AdjoinRoot.mk_X,add_comm]
  · intro k a b
    change encode n ((1+path n) (chase v (k+1+1))+chase v (k+1))=_
    rw [map_add,encode_step,b,a]
    simp only [shifted,pathPoly,add_comp,mul_comp,X_comp,map_add,map_mul,AdjoinRoot.mk_X,map_one]
    ring

noncomputable def multiplier (n : ℕ) := LinearMap.mulLeft K (AdjoinRoot.mk (pathPoly n) (shifted n))

/-- Transfer the original matrix kernel into the polynomial quotient. -/
noncomputable def kernelEquiv (n : ℕ) :
    (toggleMatrix n).toLin'.ker ≃ (multiplier n).ker := by
  let e := LightsGrid.kernelEquiv n
  let a := encodeEquiv n
  have mul (v : Row n) : (multiplier n) (a v)=a (chase v (n+1)) := (encode_chase v n).symm
  let b : {v : Row n // chase v (n+1)=0} ≃ (multiplier n).ker := {
    toFun v := ⟨a v.1, by change (multiplier n) (a v.1)=0; rw [mul,v.2,map_zero]⟩
    invFun x := ⟨a.symm x.1, by
      apply a.injective
      rw [map_zero,←mul,a.apply_symm_apply]
      exact x.2⟩
    left_inv v := Subtype.ext (a.symm_apply_apply _)
    right_inv v := Subtype.ext (a.apply_symm_apply _) }
  exact e.trans b

/-- The nullity of the five-neighbour square grid is a degree of a polynomial gcd. -/
theorem nullity_eq_gcd (n : ℕ) :
    Module.finrank K (toggleMatrix n).toLin'.ker =
    (GCDMonoid.gcd (pathPoly n) (shifted n)).natDegree := by
  letI := (path_monic_degree n).1.finite_adjoinRoot
  have cards := Nat.card_congr (kernelEquiv n)
  rw [Module.natCard_eq_pow_finrank (K:=K) (V:=(toggleMatrix n).toLin'.ker),
    Module.natCard_eq_pow_finrank (K:=K) (V:=(multiplier n).ker)] at cards
  have ranks := Nat.pow_right_injective (show 2≤Nat.card K by simp [K]) cards
  exact ranks.trans (LightsOut.mul_nullity _ _ (path_monic_degree n).1)

#print axioms nullity_eq_gcd
end LightsNullity
