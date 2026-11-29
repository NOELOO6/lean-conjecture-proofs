module

public import Conjectures.FactorIdempotents
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Data.ZMod.Basic

/-! # Squaring rotates coefficients in the binary cyclic polynomial algebra -/

@[expose] public section
namespace Conjectures.PerfectShuffle
open Polynomial BigOperators
noncomputable section

abbrev Residue (k : ℕ) := ZMod (2*k+1)
def modulus (k : ℕ) : BitField[X] := X^(2*k+1)-1
abbrev Cyclic (k : ℕ) := AdjoinRoot (modulus k)

theorem mod_monic (k : ℕ) : (modulus k).Monic := monic_X_pow_sub_C 1 (by omega)
theorem mod_degree (k : ℕ) : (modulus k).natDegree=2*k+1 := natDegree_X_pow_sub_C (r := (1:BitField))
theorem mod_squarefree (k : ℕ) : Squarefree (modulus k) := by
  apply (X_pow_sub_one_separable_iff.mpr ?_).squarefree
  have z : (2:BitField)=0 := by decide
  push_cast
  simp [z]

def doublePerm (k : ℕ) : Equiv.Perm (Residue k) :=
  (ZMod.unitOfCoprime 2 (by simp [Nat.coprime_two_left])).mulLeft

theorem double_apply (k : ℕ) (i : Residue k) : doublePerm k i=2*i := rfl

def indexEquiv (k : ℕ) : Fin (modulus k).natDegree ≃ Residue k :=
  (finCongr (mod_degree k)).trans (ZMod.finEquiv (2*k+1)).toEquiv

def basis (k : ℕ) : Module.Basis (Residue k) BitField (Cyclic k) :=
  (AdjoinRoot.powerBasis' (mod_monic k)).basis.reindex (indexEquiv k)

theorem basis_value (k : ℕ) (i : Residue k) : basis k i = AdjoinRoot.root (modulus k)^i.val := by
  let B:=AdjoinRoot.powerBasis' (mod_monic k)
  exact (B.basis.reindex_apply (indexEquiv k) i).trans (B.basis_eq_pow _)

theorem root_pow (k : ℕ) : AdjoinRoot.root (modulus k)^(2*k+1)=1 := by
  have h:=AdjoinRoot.mk_self (f := modulus k)
  change AdjoinRoot.mk (modulus k) (X^(2*k+1)-1)=0 at h
  rw [map_sub,map_pow,AdjoinRoot.mk_X,map_one,sub_eq_zero] at h
  exact h

theorem basis_square (k : ℕ) (i : Residue k) :
    (basis k i)^2=basis k (doublePerm k i) := by
  rw [basis_value,basis_value,double_apply,← pow_mul]
  have e : (2*i).val=(2*i.val)%(2*k+1) := by
    have hc : ((2*i.val : ℕ) : Residue k)=2*i := by simp
    rw [← hc,ZMod.val_natCast]
  rw [e,Nat.mul_comm i.val]
  let m:=2*k+1
  let t:=2*i.val
  change AdjoinRoot.root (modulus k)^t=AdjoinRoot.root (modulus k)^(t%m)
  conv_lhs => rw [← Nat.mod_add_div t m]
  rw [pow_add,pow_mul,root_pow,one_pow,mul_one]

def assemble (k : ℕ) : (Residue k → BitField) ≃ Cyclic k := (basis k).equivFun.symm.toEquiv

theorem assemble_sum (k : ℕ) (f : Residue k → BitField) :
    assemble k f=∑ i, f i • basis k i := (basis k).equivFun_symm_apply f

theorem assemble_sq (k : ℕ) (f : Residue k → BitField) :
    (assemble k f)^2=assemble k (fun i => f ((doublePerm k).symm i)) := by
  letI : Nontrivial (Cyclic k) := AdjoinRoot.nontrivial _ (by
    exact (Polynomial.natDegree_pos_iff_degree_pos.mp (by rw [mod_degree];omega)).ne')
  letI : CharP (Cyclic k) 2 := charP_of_injective_algebraMap (algebraMap BitField (Cyclic k)).injective 2
  rw [assemble_sum,assemble_sum,sum_pow_char]
  calc
    _ = ∑ i, f i • basis k (doublePerm k i) := by
      apply Finset.sum_congr rfl
      intro i _
      have bit : f i=0 ∨ f i=1 := by
        have := (f i).val_lt
        exact (show (f i).val=0 ∨ (f i).val=1 by omega).elim
          (fun h => Or.inl (by rw [← ZMod.natCast_zmod_val (f i),h];rfl))
          (fun h => Or.inr (by rw [← ZMod.natCast_zmod_val (f i),h];rfl))
      rcases bit with h|h <;> simp [h,basis_square]
    _ = ∑ i, f ((doublePerm k).symm i) • basis k i := by
      simpa using Equiv.sum_comp (doublePerm k) (fun i => f ((doublePerm k).symm i) • basis k i)

def FixedBits {V : Type*} (d : Equiv.Perm V) := {f : V → BitField // ∀ i, f (d i)=f i}

def fixedEquiv (k : ℕ) : FixedBits (doublePerm k) ≃ Idems (Cyclic k) := by
  let e:=assemble k
  have he (f : Residue k → BitField) :
      e f*e f=e f ↔ ∀ i, f (doublePerm k i)=f i := by
    change (assemble k f)*(assemble k f)=assemble k f ↔ _
    rw [← pow_two,assemble_sq,Equiv.apply_eq_iff_eq]
    constructor
    · intro h i
      simpa using (congrFun h (doublePerm k i)).symm
    · intro h;funext i;exact (by simpa using (h ((doublePerm k).symm i)).symm)
  exact e.subtypeEquiv fun f => (he f).symm

end
end Conjectures.PerfectShuffle
