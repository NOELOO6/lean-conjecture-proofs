import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
namespace OMA.S_mo_317288

open Polynomial

/-- `Abasis j = A(t^(3j+1))`: `A(t) = 0`, `A(t⁴) = t`, `A(t⁷) = t⁴`,
`A(t^(3j+10)) = 2t⁹ A(t^(3j+1)) + t³ A(t^(3j+4))`. -/
noncomputable def Abasis : ℕ → (ZMod 3)[X]
  | 0 => 0
  | 1 => X
  | 2 => X ^ 4
  | j + 3 => 2 * X ^ 9 * Abasis j + X ^ 3 * Abasis (j + 1)

/-! Paul Monsky's recursion (MO 317288), as formalized by @lightsmite.
    The normalized cubic relation is used by @clf65577-spec, note #928956.
    The polynomial parametrization and transfer below are by @NOELOO6 with Codex.
    The minimal degree identities remain open. -/
variable {R : Type*} [CommRing R]
structure Coords (R : Type*) where
  a : R
  b : R
  c : R

def step (x : R) (w : Coords R) : Coords R :=
  ⟨x*(w.b-w.a), w.a-x*w.b-x*w.c, w.a-x*w.c⟩
def orbit (x : R) : ℕ → Coords R
  | 0 => ⟨1,0,0⟩
  | n+1 => step x (orbit x n)

def xi (v : R) := v^2*(1-v)
def zeta (v : R) := v*(1-v)^2
def realize (v : R) (w : Coords R) := w.a+v*w.b-v^2*w.c

theorem step_param (v : R) (w : Coords R) :
    realize v (step (xi v) w) = zeta v * realize v w := by
  unfold realize step xi zeta
  dsimp only
  ring

theorem orbit_param (v : R) (n : ℕ) :
    realize v (orbit (xi v) n) = (zeta v)^n := by
  induction n with
  | zero => simp [realize,orbit]
  | succ n ih => rw [orbit,step_param,ih,pow_succ,mul_comm]

theorem transfer (x : R) (w : Coords R) (h : (3 : R)=0) :
    (step x (step x (step x w))).c = 2*x^3*w.c + x*(step x w).c := by
  simp only [step]
  linear_combination (x^2*(w.a-w.b)-x^3*w.c)*h

theorem orbit_recurrence (x : R) (n : ℕ) (h : (3 : R)=0) :
    (orbit x (n+3)).c = 2*x^3*(orbit x n).c + x*(orbit x (n+1)).c :=
  transfer x (orbit x n) h

theorem param_basis (n : ℕ) :
    Abasis n = X * (orbit ((X : (ZMod 3)[X])^3) n).c := by
  have hc : (3 : (ZMod 3)[X]) = 0 := by
    simpa only [map_ofNat,map_zero] using congrArg (C : ZMod 3 →+* (ZMod 3)[X]) (show (3 : ZMod 3)=0 by decide)
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => simp [Abasis,orbit]
    | 1 => simp [Abasis,orbit,step]
    | 2 =>
      simp only [Abasis,orbit,step]
      linear_combination X^4*hc
    | j+3 =>
      rw [Abasis,ih j (by omega),ih (j+1) (by omega),orbit_recurrence _ j hc]
      ring
end OMA.S_mo_317288
#print axioms OMA.S_mo_317288.orbit_param
#print axioms OMA.S_mo_317288.param_basis

namespace OMA.S_mo_317288
variable {R : Type*} [CommRing R]

def lift3 (x : R) (w : Coords R) : Coords R :=
  ⟨w.a-x*w.b+(x-x^2)*w.c, x*w.c, -w.b+(1+x)*w.c⟩

theorem commutation (x : R) (w : Coords R) (h : (3 : R)=0) :
    step x (step x (step x (lift3 x w))) = lift3 x (step (x^3) w) := by
  simp only [step, lift3, Coords.mk.injEq]
  refine ⟨?_,?_,?_⟩
  · linear_combination x^2*(-w.a+3*w.c*x^2)*h
  · linear_combination x^2*(2*w.a-w.b*x-3*w.c*x^2-w.c*x)*h
  · linear_combination x^2*(w.a-w.b*x-w.c*x^2-w.c*x)*h

theorem orbit_triple (x : R) (n : ℕ) (h : (3 : R)=0) :
    orbit x (3*n) = lift3 x (orbit (x^3) n) := by
  induction n with
  | zero => simp [orbit,lift3]
  | succ n ih =>
    rw [Nat.mul_succ]
    change step x (step x (step x (orbit x (3*n)))) = lift3 x (step (x^3) (orbit (x^3) n))
    rw [ih,commutation x _ h]

def residue1 (x : R) (w : Coords R) : Coords R :=
  ⟨-x*w.a+x^2*w.b+x^3*w.c, w.a, w.a+x^2*w.c⟩
def residue2 (x : R) (w : Coords R) : Coords R :=
  ⟨(x^2+x)*w.a-x^3*w.b-x^4*w.c, x^2*w.b, x*w.a+x^2*w.b⟩

theorem phase_one (x : R) (w : Coords R) (h : (3 : R)=0) :
    step x (lift3 x w) = residue1 x w := by
  simp only [step,lift3,residue1,Coords.mk.injEq]
  refine ⟨?_,?_,?_⟩
  · ring
  · linear_combination -x^2*w.c*h
  · linear_combination -x^2*w.c*h

theorem phase_two (x : R) (w : Coords R) (h : (3 : R)=0) :
    step x (residue1 x w) = residue2 x w := by
  simp only [step,residue1,residue2,Coords.mk.injEq]
  refine ⟨?_,?_,?_⟩
  · ring
  · linear_combination -x*w.a*h
  · linear_combination -x*w.a*h

theorem digit_one (x : R) (n : ℕ) (h : (3 : R)=0) :
    orbit x (3*n+1) = residue1 x (orbit (x^3) n) := by
  rw [orbit,orbit_triple x n h,phase_one x _ h]

theorem digit_two (x : R) (n : ℕ) (h : (3 : R)=0) :
    orbit x (3*n+2) = residue2 x (orbit (x^3) n) := by
  rw [orbit,digit_one x n h,phase_two x _ h]
end OMA.S_mo_317288
#print axioms OMA.S_mo_317288.digit_two
#print axioms OMA.S_mo_317288.orbit_triple
#print axioms OMA.S_mo_317288.digit_one
