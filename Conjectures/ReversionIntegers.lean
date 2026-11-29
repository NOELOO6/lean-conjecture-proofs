module

public import Conjectures.ReversionDifferential
public import Conjectures.ReversionSupport

/-! # Divisibility in the binary and ternary reversion equations

The defining pair over the rationals comes from the canonical integral
pair. Differentiating its second component relates each coefficient of
the first series to the corresponding integer coefficient of the second.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries
open scoped PowerSeries
noncomputable section

theorem unique_rational (k : ℕ) (hk : 0<k) : ∃! p : Pair ℚ, Defines k p := by
  exact ⟨canonical ℚ k,canonical_defines hk,fun p h => (integer_origin hk h).trans (transfer_canonical _ hk)⟩

theorem even_derivative (k : ℕ) (hk : 0<k) (j : ℕ) :
    coeff (2*j+1) (canonical ℤ k).1=((j:ℤ)+1)*coeff (2*j+2) (canonical ℤ k).2 := by
  have e:=congrArg (coeff (2*j+1)) (derivative_fixed hk (canonical_normal (R:=ℤ) k) (canonical_fixed hk))
  change coeff (2*j+1) (derivative ℤ (canonical ℤ k).2)=coeff (2*j+1) (2*(canonical ℤ k).1) at e
  rw [coeff_derivative,show (2:PS ℤ)=C (2:ℤ) by simp,coeff_C_mul] at e
  push_cast at e
  linarith

theorem divisibility_binary (n : ℕ) (hn : 0<n) :
    coeff (2*n-1) (canonical ℤ 1).1=(n:ℤ)*coeff (2*n) (canonical ℤ 1).2 := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  simpa only [Nat.mul_succ,Nat.add_sub_cancel,Nat.cast_succ,show 2*j+2-1=2*j+1 by omega] using
    even_derivative 1 (by decide) j

theorem divisibility_ternary (n : ℕ) (hn : 0<n) :
    coeff (4*n-3) (canonical ℤ 2).1=((2:ℤ)*n-1)*coeff (4*n-2) (canonical ℤ 2).2 := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have e:=even_derivative 2 (by decide) (2*j)
  rw [show 4*(j+1)-3=2*(2*j)+1 by omega,show 4*(j+1)-2=2*(2*j)+2 by omega]
  push_cast at e ⊢
  linear_combination e

end
end Conjectures.Reversion
