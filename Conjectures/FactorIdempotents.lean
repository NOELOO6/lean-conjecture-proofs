module

public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.Algebra.Squarefree.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.FieldTheory.Separable
public import Mathlib.Algebra.Field.ZMod

/-! # Counting the idempotents of a squarefree polynomial quotient -/

@[expose] public section
namespace Conjectures.PerfectShuffle
open Polynomial UniqueFactorizationMonoid BigOperators
noncomputable section

abbrev BitField := ZMod 2
abbrev Idems (R : Type*) [Mul R] := {x : R // x*x=x}

def idemCongr {R S : Type*} [NonAssocSemiring R] [NonAssocSemiring S] (e : R ≃+* S) :
    Idems R ≃ Idems S where
  toFun x := ⟨e x.1, (e.map_mul ..).symm.trans (congrArg e x.2)⟩
  invFun x := ⟨e.symm x.1, (e.symm.map_mul ..).symm.trans (congrArg e.symm x.2)⟩
  left_inv _ := Subtype.ext (e.symm_apply_apply _)
  right_inv _ := Subtype.ext (e.apply_symm_apply _)

def fieldBits {I : Type*} (BitField : I → Type*) [∀ i, Field (BitField i)] : Idems (∀ i, BitField i) ≃ (I → Bool) := by
  classical
  refine {
    toFun := fun x i => decide (x.1 i=1)
    invFun := fun b => ⟨fun i => if b i then 1 else 0,funext (fun i => by cases h : b i <;> simp [h])⟩
    left_inv := ?_
    right_inv := ?_ }
  · intro x;apply Subtype.ext;funext i
    have h : x.1 i*x.1 i=x.1 i := congrFun x.2 i
    have z : x.1 i * (x.1 i-1)=0 := by rw [mul_sub,h,mul_one,sub_self]
    rcases mul_eq_zero.mp z with eq|eq
    · simp [eq]
    · simp [sub_eq_zero.mp eq]
  · intro b;funext i;cases h : b i <;> simp [h]

theorem count_factors (p : BitField[X]) (hm : p.Monic) (hs : Squarefree p) :
    Nat.card (Idems (AdjoinRoot p)) = 2^(normalizedFactors p).toFinset.card := by
  classical
  let F := (normalizedFactors p).toFinset
  let T := ↥F
  let J (i : T) : Ideal BitField[X] := Ideal.span {i.val}
  have mem (i : T) : i.val ∈ normalizedFactors p := Multiset.mem_toFinset.mp i.2
  have irr (i : T) := irreducible_of_normalized_factor _ (mem i)
  have norm (i : T) := normalize_normalized_factor _ (mem i)
  have cop : Pairwise (fun i j : T => IsCoprime (J i) (J j)) := by
    intro i j ne
    apply (Ideal.isCoprime_span_singleton_iff _ _).2
    apply (irr i).coprime_iff_not_dvd.mpr
    intro hd
    exact ne (Subtype.ext (((irr i).associated_of_dvd (irr j) hd).eq_of_normalized (norm i) (norm j)))
  have nd := (squarefree_iff_nodup_normalizedFactors hm.ne_zero).mp hs
  have eqprod : (∏ i : T, i.val) = p := by
    change (∏ i : ↥(normalizedFactors p).toFinset, i.val) = _
    rw [show (∏ i : ↥(normalizedFactors p).toFinset, i.val) = ∏ i ∈ (normalizedFactors p).toFinset, id i from Finset.prod_coe_sort _ id]
    rw [← Finset.prod_val]
    rw [Multiset.toFinset_val,Multiset.dedup_eq_self.mpr nd,prod_normalizedFactors_eq hm.ne_zero,hm.normalize_eq_self]
  have ideal : Ideal.span {p} = ⨅ i : T, J i := by
    calc
      Ideal.span {p} = ∏ i : T, J i := by simp only [J,Ideal.prod_span_singleton,eqprod]
      _ = _ := by simpa using Ideal.prod_eq_iInf_of_pairwise_isCoprime (s:=Finset.univ)
                        (J:=J) (fun i _ j _ h => cop h)
  let e : AdjoinRoot p ≃+* (∀ i : T, AdjoinRoot i.val) :=
    (Ideal.quotEquivOfEq ideal).trans (Ideal.quotientInfRingEquivPiQuotient J cop)
  letI (i : T) : Fact (Irreducible i.val) := ⟨irr i⟩
  have q := Nat.card_congr ((idemCongr e).trans (fieldBits (fun i : T => AdjoinRoot i.val)))
  refine q.trans ?_
  change Nat.card (↥F → Bool)=2^F.card
  simp only [Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_bool,Fintype.card_coe]

end
end Conjectures.PerfectShuffle
