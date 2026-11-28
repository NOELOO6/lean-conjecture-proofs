module

public import Conjectures.A352408

/-! # Binary descent for the geometric series

For an odd multiplier L and a positive k, the kth coefficient of
(1−X)⁻⁽ᵏᴸ⁺¹⁾ is even. An even index halves, while an odd index meets
a square, whose odd coefficients vanish in characteristic two.
-/

@[expose] public section

namespace Conjectures.Hanna.Binary
open PowerSeries
open scoped PowerSeries
noncomputable section

abbrev R := (ZMod 2)⟦X⟧
abbrev E := expand 2 (by decide : (2:ℕ)≠0) (R := ZMod 2)
def ones {S : Type*} [Semiring S] : PowerSeries S := mk fun _ => 1
abbrev g : R := ones

theorem ones_eq {S : Type*} [CommRing S] :
    (ones : S⟦X⟧)=1+X*ones := by
  ext n
  cases n with
  | zero => simp [ones]
  | succ n => simp [ones,coeff_succ_X_mul]

theorem two_zero : (2:R)=0 := by
  rw [← map_ofNat (C (R := ZMod 2)) 2,show (2:ZMod 2)=0 by decide,map_zero]

theorem square (v : R) : v^2=E v := by
  have h := MvPowerSeries.map_frobenius_expand (R := ZMod 2) (f := v) 2 (by decide)
  rw [ZMod.frobenius_zmod,MvPowerSeries.map_id] at h
  exact h.symm

theorem double_pow (v : R) (k : ℕ) : v^(2*k)=E (v^k) := by
  rw [mul_comm,pow_mul,square]

theorem deriv_g : derivative (ZMod 2) g=g^2 := by
  have h₁ : (1-X)*g=1 := by linear_combination (ones_eq (S := ZMod 2))
  have hd := congrArg (derivative (ZMod 2)) h₁
  simp only [Derivation.leibniz,map_sub,derivative_one,derivative_X,smul_eq_mul] at hd
  linear_combination g*hd - derivative (ZMod 2) g*h₁

theorem g_split : g=E g+X*E g := by
  rw [← square]
  linear_combination -g*(ones_eq (S := ZMod 2)) - (X*g^2)*two_zero

theorem even_digit (v : R) (s : ℕ) :
    coeff (2*s) (g*E v)=coeff s (g*v) := by
  conv_lhs => rw [g_split,add_mul,mul_assoc,← map_mul]
  rw [map_add,coeff_expand_mul]
  have h : coeff (2*s) (X*E (g*v))=0 := by
    rw [← pow_one (X:R),coeff_X_pow_mul']
    split_ifs with h
    · exact coeff_expand_of_not_dvd _ _ _ (by omega)
    · rfl
  rw [h,add_zero]

theorem vanishing {L : ℕ} (hL : L%2=1) (k : ℕ) (hk : 0<k) :
    coeff k (g^(k*L+1))=0 := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases h : 2 ∣ k
    · obtain ⟨s,rfl⟩ := h
      rw [Nat.mul_assoc,pow_succ,double_pow,mul_comm (E _) g,even_digit,mul_comm g,← pow_succ]
      exact ih s (by omega) (by omega)
    · have he : k*L%2=1 := by
        rw [Nat.mul_mod,hL,mul_one,Nat.mod_mod]
        omega
      have ht : 2∣k*L+1 := by omega
      obtain ⟨t,ht⟩ := ht
      rw [ht,double_pow]
      exact coeff_expand_of_not_dvd _ _ _ h

theorem ones_reduce (p : ℕ) : reduce p ones=(ones : (ZMod p)⟦X⟧) := by
  ext n
  simp [ones]

theorem F_ones : reduce 2 (F ones)=g := by
  simp only [F,map_add,map_sub,map_one,map_mul,map_pow,map_X,ones_reduce]
  have h := ones_eq (S := ZMod 2)
  change 1+X-X^2*g=g
  linear_combination -(1+X)*h - (X^2*g)*two_zero

theorem normalized_even (n : ℕ) (hn : 0<n) : (normalized (F ones) n:ZMod 2)=0 := by
  by_cases hr : n%2=1
  · have h := reduce_raw 2 (F ones) n hn
    rw [F_ones] at h
    let L := 2*n-1
    have hd : expnt n=(n+1)*L+1 := by
      have e : 2*n-1+1=2*n := by omega
      have e' := congrArg (fun y : ℕ => n*y) e
      dsimp [expnt,L]
      nlinarith only [e,e']
    rw [hd,vanishing (show L%2=1 by dsimp [L]; omega) (n+1) (by omega)] at h
    apply (mul_eq_zero.mp h).resolve_left
    rw [ZMod.natCast_eq_zero_iff]
    intro hz
    have he := Nat.mod_eq_zero_of_dvd hz
    have hm : (n+1)%2=0 := by omega
    rw [Nat.add_mod,Nat.mul_mod,hm,zero_mul] at he
    omega
  · have h := reduce_diff 2 (F ones) n hn
    have hp : 0<expnt n := Nat.mul_pos hn (by omega)
    rw [F_ones,deriv_g,← pow_add,show expnt n-1+2=expnt n+1 by omega,expnt,
      vanishing (show (2*n+1)%2=1 by omega) n hn] at h
    apply (mul_eq_zero.mp h).resolve_left
    rw [← Nat.cast_one,← Nat.cast_add,ZMod.natCast_eq_zero_iff]
    omega

end
end Conjectures.Hanna.Binary
