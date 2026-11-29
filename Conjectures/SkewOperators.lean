module

public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic

/-! # Raising and lowering operators for the weighted paths

A down step from height h carries the weight 1+q+...+q^(h-1).
The two transition operators below give a second-difference identity
and a telescoping boundary identity for their matrix entries. -/
@[expose] public section
namespace Conjectures.Skew
open Finset
variable {R : Type*} [CommRing R]

def qnum (q : R) : ℕ → R
  | 0 => 0 | k+1 => 1+q*qnum q k

abbrev Endo (R : Type*) [CommRing R] := Module.End R (ℕ → R)

def raiseOp : Endo R where
  toFun v := fun k => Nat.casesOn k 0 v
  map_add' _ _ := by ext k; cases k <;> simp
  map_smul' _ _ := by ext k; cases k <;> simp

def lowerOp (q : R) : Endo R where
  toFun v := fun k => qnum q (k+1)*v (k+1)
  map_add' _ _ := by ext; simp [mul_add]
  map_smul' _ _ := by ext; simp [mul_left_comm]

def ordinaryOp (q : R) : Endo R := raiseOp+lowerOp q
def markedOp (q : R) : Endo R := raiseOp+q • lowerOp q

@[simp] theorem raise_zero (v : ℕ → R) : raiseOp v 0=0 := rfl
@[simp] theorem raise_succ (v : ℕ → R) (k : ℕ) : raiseOp v (k+1)=v k := rfl
@[simp] theorem lower_apply (q : R) (v : ℕ → R) (k : ℕ) :
    lowerOp q v k=qnum q (k+1)*v (k+1) := rfl

theorem commute_raise (q : R) : ordinaryOp q * raiseOp=1+raiseOp * markedOp q := by
  ext v h
  cases h <;> simp [ordinaryOp,markedOp,Module.End.mul_apply,qnum] <;> ring

theorem quadratic (q : R) :
    (markedOp q)^2 + q • ((ordinaryOp q)^2) =
      (q+1) • (ordinaryOp q*markedOp q)+(q-1) • (1 : Endo R) := by
  ext v h
  cases h with
  | zero => simp [ordinaryOp,markedOp,pow_two,Module.End.mul_apply,qnum] ; ring
  | succ h =>
    cases h <;> simp [ordinaryOp,markedOp,pow_two,Module.End.mul_apply,qnum] <;> ring

def vacuum : ℕ → R | 0 => 1 | _+1 => 0

theorem lower_vacuum (q : R) : lowerOp q vacuum=0 := by ext h; simp [vacuum]

def observe : Endo R →ₗ[R] R where
  toFun M := M vacuum 0
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem observe_left (M : Endo R) : observe (raiseOp*M)=0 := rfl

theorem observe_right (q : R) (M : Endo R) :
    observe (M*raiseOp)=observe (M*ordinaryOp q) := by
  change M (raiseOp vacuum) 0=M (ordinaryOp q vacuum) 0
  simp [ordinaryOp,lower_vacuum]

theorem observe_marked (q : R) (M : Endo R) : observe (M*markedOp q)=observe (M*ordinaryOp q) := by
  change M (markedOp q vacuum) 0=M (ordinaryOp q vacuum) 0
  simp [ordinaryOp,markedOp,lower_vacuum]

theorem telescope (q : R) (m : ℕ) :
    ordinaryOp q^m * raiseOp=raiseOp * markedOp q^m+
      ∑ k ∈ range m, ordinaryOp q^(m-1-k)*markedOp q^k := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ (ordinaryOp q),mul_assoc,commute_raise,mul_add,mul_one,← mul_assoc,ih,add_mul,
      Finset.sum_mul,Finset.sum_range_succ']
    simp only [Nat.add_sub_cancel,Nat.sub_zero,pow_zero,mul_one]
    have hs : (∑ k ∈ range m, ordinaryOp q^(m-1-k)*markedOp q^k*markedOp q) =
        ∑ k ∈ range m, ordinaryOp q^(m-(k+1))*markedOp q^(k+1) := by
      apply sum_congr rfl; intro k _
      rw [mul_assoc,← pow_succ,show m-1-k=m-(k+1) by omega]
    rw [hs,mul_assoc,← pow_succ]
    abel

def entry (q : R) (j k : ℕ) := observe (ordinaryOp q^(2*j-k)*markedOp q^k)

theorem entry_left (q : R) (j : ℕ) :
    entry q (j+1) 0=∑ k ∈ range (2*j+1), entry q j k := by
  have h:=congrArg (observe (R:=R)) (telescope q (2*j+1))
  rw [observe_right q _] at h
  simp only [map_add,map_sum,observe_left,zero_add,← pow_succ] at h
  simpa [entry,show 2*(j+1)=2*j+1+1 by omega] using h

theorem entry_one (q : R) (j : ℕ) : entry q (j+1) 1=entry q (j+1) 0 := by
  simp [entry,observe_marked,← pow_succ,show 2*(j+1)-1+1=2*(j+1) by omega]

theorem entry_difference (q : R) (j k : ℕ) (hk : k ≤ 2*j) :
    entry q (j+1) (k+2)+q*entry q (j+1) k=
      (q+1)*entry q (j+1) (k+1)+(q-1)*entry q j k := by
  let S:=ordinaryOp q; let B:=markedOp q
  let m:=2*j-k
  have h:=congrArg (fun M : Endo R => observe (S^m*M*B^k)) (quadratic q)
  change observe (S^m*(B^2+q • S^2)*B^k)=observe (S^m*((q+1) • (S*B)+(q-1) • 1)*B^k) at h
  simp only [mul_add,add_mul,mul_smul_comm,smul_mul_assoc,map_add,map_smul,smul_eq_mul,mul_one] at h
  have e0 : 2*(j+1)-k=m+2 := by dsimp [m];omega
  have e1 : 2*(j+1)-(k+1)=m+1 := by dsimp [m];omega
  have e2 : 2*(j+1)-(k+2)=m := by dsimp [m];omega
  change observe (S^_ * B^_) + q*observe (S^_ * B^_) =
    (q+1)*observe (S^_ * B^_)+(q-1)*observe (S^_ * B^_)
  rw [e0,e1,e2]
  have middle : S^m*(S*B)*B^k=S^(m+1)*B^(k+1) := by
    rw [pow_succ S m,pow_succ' B k];simp only [mul_assoc]
  have first : S^m*B^2*B^k=S^m*B^(k+2) := by rw [mul_assoc,← pow_add,Nat.add_comm 2 k]
  have second : S^m*S^2*B^k=S^(m+2)*B^k := by rw [← pow_add]
  simpa only [middle,first,second,add_mul] using h

end Conjectures.Skew
