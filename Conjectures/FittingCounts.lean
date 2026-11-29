module

public import Conjectures.FittingFrames
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic.Positivity

/-! # Counting adapted frames gives all stable-nullity counts at once -/
@[expose] public section
namespace Conjectures.BinaryNullity
open Finset Module LinearMap
noncomputable section

local instance finiteMap {X Y : Type*} [AddCommGroup X] [Module F X] [AddCommGroup Y] [Module F Y]
    [Finite X] [Finite Y] : Finite (X →ₗ[F] Y) :=
  Finite.of_injective (fun f : X →ₗ[F] Y => (f : X → Y)) DFunLike.coe_injective

local instance finiteEquiv {X Y : Type*} [AddCommGroup X] [Module F X] [AddCommGroup Y] [Module F Y]
    [Finite X] [Finite Y] : Finite (X ≃ₗ[F] Y) :=
  Finite.of_injective (fun e : X ≃ₗ[F] Y => (e : X → Y)) DFunLike.coe_injective

def gl (n : ℕ) := Nat.card (Auto n)
def nilCount (n : ℕ) := Nat.card (Nil n)
def count (n k : ℕ) := Nat.card {f : End n // finrank F (stableKer f)=k}

theorem gl_pos (n : ℕ) : 0<gl n := Nat.card_pos

def domainSwitch {X Y Z : Type*} [AddCommGroup X] [Module F X] [AddCommGroup Y] [Module F Y]
    [AddCommGroup Z] [Module F Z] (e : X ≃ₗ[F] Y) : (X ≃ₗ[F] Z) ≃ (Y ≃ₗ[F] Z) where
  toFun a := e.symm.trans a
  invFun b := e.trans b
  left_inv a := LinearEquiv.ext fun _ => by simp
  right_inv b := LinearEquiv.ext fun _ => by simp

def codomainSwitch {X Y Z : Type*} [AddCommGroup X] [Module F X] [AddCommGroup Y] [Module F Y]
    [AddCommGroup Z] [Module F Z] (e : Y ≃ₗ[F] Z) : (X ≃ₗ[F] Y) ≃ (X ≃ₗ[F] Z) where
  toFun a := a.trans e
  invFun b := b.trans e.symm
  left_inv a := LinearEquiv.ext fun _ => by simp
  right_inv b := LinearEquiv.ext fun _ => by simp

theorem bases_count (k l : ℕ) (f : End (k+l)) : Nat.card (Bases k l f) =
    if finrank F (stableKer f)=k then gl k*gl l else 0 := by
  classical
  by_cases e : finrank F (stableKer f)=k
  · rw [if_pos e,Nat.card_prod]
    have ed := stable_dimensions f
    have ku : finrank F (V k)=finrank F (stableKer f) := (dim_space k).trans e.symm
    have iv : finrank F (V l)=finrank F (stableIm f) := by rw [dim_space];omega
    rw [Nat.card_congr (codomainSwitch (X:=V k) (LinearEquiv.ofFinrankEq _ _ ku).symm),
      Nat.card_congr (codomainSwitch (X:=V l) (LinearEquiv.ofFinrankEq _ _ iv).symm)]
    rfl
  · rw [if_neg e]
    letI : IsEmpty (Bases k l f) := ⟨fun b => e ((b.1.finrank_eq.symm).trans (dim_space k))⟩
    exact Nat.card_of_isEmpty

theorem chart_count (k l : ℕ) : Nat.card (Chart k l)=gl (k+l) := by
  have e : finrank F (V k × V l)=finrank F (V (k+l)) := by rw [Module.finrank_prod];simp only [dim_space]
  exact Nat.card_congr (domainSwitch (Z:=V (k+l)) (LinearEquiv.ofFinrankEq _ _ e))

theorem count_sum (n k : ℕ) [Fintype (End n)] :
    count n k = ∑ f : End n, if finrank F (stableKer f)=k then 1 else 0 := by
  classical
  rw [count,Nat.card_eq_fintype_card,Fintype.card_subtype]
  simp

theorem exact_count (k l : ℕ) : count (k+l) k*gl k=gl (k+l)*nilCount k := by
  classical
  letI := Fintype.ofFinite (End (k+l))
  have h := Nat.card_congr (frameEquiv k l)
  rw [Nat.card_sigma,Nat.card_prod,Nat.card_prod,chart_count] at h
  simp_rw [bases_count] at h
  change (∑ f : End (k+l), if finrank F (stableKer f)=k then gl k*gl l else 0)=
    gl (k+l)*(nilCount k*gl l) at h
  apply Nat.eq_of_mul_eq_mul_right (gl_pos l)
  rw [Nat.mul_assoc,Nat.mul_assoc,count_sum,Finset.sum_mul]
  simpa only [ite_mul,one_mul,zero_mul] using h

theorem matrix_count (n : ℕ) : Nat.card (End n)=2^(n*n) := by
  have e : Mat n ≃ End n := Matrix.toLinAlgEquiv'.toEquiv
  rw [← Nat.card_congr e]
  simp [Mat,Matrix,Nat.card_fun,ZMod.card,pow_mul]

theorem sum_counts (n : ℕ) : ∑ k∈range (n+1),count n k=2^(n*n) := by
  classical
  letI := Fintype.ofFinite (End n)
  simp_rw [count_sum]
  rw [sum_comm]
  have each (f : End n) : (∑ k∈range (n+1), if finrank F (stableKer f)=k then 1 else 0)=1 := by
    have le := (Submodule.finrank_le (stableKer f)).trans_eq (dim_space n)
    simp [mem_range.mpr (Nat.lt_succ_of_le le)]
  simp_rw [each]
  simpa only [sum_const,card_univ,nsmul_eq_mul,mul_one,Nat.cast_id,Nat.card_eq_fintype_card] using matrix_count n

end
end Conjectures.BinaryNullity
