import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic

/-! The rational half-integer evaluations of the Selberg product used in
Wybourne's coefficient-sum formula. The common factor π for each integrated
reciprocal eigenvalue pair cancels in the normalized averages. -/
namespace Wybourne
open Finset

/-- Gamma(k/2), divided by sqrt(π) at odd k. Only positive arguments occur. -/
def halfGamma : ℕ → ℚ
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | k+3 => ((k+1:ℕ):ℚ)/2 * halfGamma (k+1)

theorem gamma_step (k : ℕ) (hk : 0 < k) :
    halfGamma (k+2)=(k:ℚ)/2*halfGamma k := by cases k <;> first | rfl | omega

theorem gamma_pos (n : ℕ) : 0 < halfGamma n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 | 1 | 2 => norm_num [halfGamma]
    | k+3 =>
      rw [halfGamma]
      have := ih (k+1) (by omega)
      positivity

/-- Duplication at integer and half-integer arguments, without real powers. -/
theorem gamma_dup (n : ℕ) :
    4^n * halfGamma (2*n+1)*halfGamma (2*n+2)=halfGamma (4*n+2) := by
  induction n with
  | zero => norm_num [halfGamma]
  | succ n ih =>
    rw [show 2*(n+1)+1=(2*n+1)+2 by omega, gamma_step (2*n+1) (by omega),
      show 2*(n+1)+2=(2*n+2)+2 by omega,gamma_step (2*n+2) (by omega),
      show 4*(n+1)+2=((4*n+2)+2)+2 by omega,gamma_step ((4*n+2)+2) (by omega),
      gamma_step (4*n+2) (by omega),pow_succ,←ih]
    push_cast
    ring

def chain (a g m : ℕ) : ℚ := ∏ j ∈ range m, halfGamma (a+g*j)

theorem chain_pos (a g m : ℕ) : 0 < chain a g m := prod_pos (fun _ _ => gamma_pos _)

theorem chain_last (a g m : ℕ) : chain a g (m+1) = chain a g m * halfGamma (a+g*m) :=
  prod_range_succ _ _

theorem chain_first (a g m : ℕ) : chain a g (m+1) = halfGamma a * chain (a+g) g m := by
  unfold chain
  rw [prod_range_succ',mul_comm]
  simp only [mul_zero,add_zero,Nat.mul_add,mul_one]
  apply congrArg (halfGamma a * ·)
  apply prod_congr rfl
  intro j _
  congr 1
  omega

/-- The Selberg gamma product after clearing the matching powers of π,
with all half-integer parameters doubled. -/
def sel (m a b g : ℕ) : ℚ :=
  chain a g m*chain b g m*chain (2+g) g m /
    (chain (a+b+g*(m-1)) g m * halfGamma (2+g)^m)

theorem sel_pos (m a b g : ℕ) : 0 < sel m a b g := by
  unfold sel
  exact div_pos (mul_pos (mul_pos (chain_pos ..) (chain_pos ..)) (chain_pos ..))
    (mul_pos (chain_pos ..) (pow_pos (gamma_pos _) _))

/-- Contiguous Selberg shift in a, in the form without denominators. -/
theorem shift_a (m a b g : ℕ) (hm : 0<m) :
    sel m (a+g) b g * halfGamma a * halfGamma (a+b+g*(2*m-1)) =
    sel m a b g * halfGamma (a+g*m) * halfGamma (a+b+g*(m-1)) := by
  let z := a+b+g*(m-1)
  have shift (x : ℕ) : chain (x+g) g m * halfGamma x = chain x g m*halfGamma (x+g*m) := by
    rw [←chain_last,chain_first,mul_comm]
  have off : a+g+b+g*(m-1)=z+g := by dsimp [z]; omega
  have off2 : a+b+g*(2*m-1)=z+g*m := by
    have eq : 2*m-1=(m-1)+m := by omega
    rw [eq,Nat.mul_add]; dsimp [z]; omega
  unfold sel
  rw [off,off2]
  change _ = _ / (chain z g m * _) * _ * halfGamma z
  have ca := shift a
  have cz := shift z
  field_simp [(chain_pos ..).ne',(gamma_pos _).ne']
  linear_combination (norm := ring_nf)
    chain z g m * halfGamma (z+g*m) * ca
      - chain a g m * halfGamma (a+g*m) * cz

/-- Changing the dimension by one and shifting a removes one endpoint
from each of the four gamma progressions. -/
theorem raise_dim (m a b g : ℕ) :
    sel (m+1) a b g * halfGamma (2+g) * halfGamma (a+b+2*(g*m)) =
    sel m (a+g) b g * halfGamma a * halfGamma (b+g*m) * halfGamma (2+g+g*m) := by
  cases m with
  | zero =>
    simp [sel,chain]
    field_simp [(gamma_pos _).ne']
  | succ k =>
    let m := k+1
    change sel (m+1) a b g * _ * _ = sel m (a+g) b g * _ * _ * _
    have h : a+g+b+g*(m-1)=a+b+g*m := by dsimp [m]; simp [Nat.mul_succ]; omega
    have hz : a+b+g*m+g*m=a+b+2*(g*m) := by omega
    unfold sel
    rw [h]
    simp only [Nat.add_sub_cancel,chain_first a g m,chain_last b g m,
      chain_last (2+g) g m, chain_last (a+b+g*m) g m, hz,pow_succ]
    field_simp [(gamma_pos _).ne',(chain_pos ..).ne']
    <;> ring

#print axioms raise_dim
#print axioms gamma_dup
#print axioms shift_a
end Wybourne
