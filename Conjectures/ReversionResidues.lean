module

public import Conjectures.ReversionDifferential
public import Conjectures.ReversionSupport
public import Mathlib.RingTheory.PowerSeries.Expand
public import Mathlib.RingTheory.MvPowerSeries.Expand
public import Mathlib.FieldTheory.Finite.Basic

/-! # Residues at prime reversion parameters

At parameter p the correction to the first series vanishes modulo p.
The second then satisfies B = x²+Bᵖ. Its zero constant term and the
Frobenius map force a coefficient of one exactly at the exponents
2pʲ and zero everywhere else.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries
open scoped PowerSeries Classical
noncomputable section

theorem frobenius_series (p : ℕ) [Fact p.Prime] (f : PS (ZMod p)) :
    f^p=expand p (Fact.out : p.Prime).ne_zero f := by
  have h := MvPowerSeries.map_frobenius_expand (R:=ZMod p) (f:=f) p (Fact.out : p.Prime).ne_zero
  rw [ZMod.frobenius_zmod,MvPowerSeries.map_id] at h
  exact h.symm

private theorem special_div {p n : ℕ} (hp : 1<p) (h : n≠2) :
    (∃ j,n=2*p^j) ↔ p ∣ n ∧ ∃ j,n/p=2*p^j := by
  constructor
  · rintro ⟨j,eq⟩
    cases j with
    | zero => simp_all
    | succ j =>
      rw [pow_succ,← Nat.mul_assoc] at eq
      refine ⟨eq ▸ dvd_mul_left _ _,j,?_⟩
      rw [eq,Nat.mul_div_cancel _ (by omega)]
  · rintro ⟨hd,j,hj⟩
    exact ⟨j+1,by rw [pow_succ,← Nat.mul_assoc,← hj,Nat.div_mul_cancel hd]⟩

theorem sparse_prime {p : ℕ} [Fact p.Prime] {b : PS (ZMod p)} (hb : Vanish b) (e : b=X^2+b^p)
    (n : ℕ) : coeff n b=if ∃ j,n=2*p^j then 1 else 0 := by
  classical
  have hp : 1<p := (Fact.out : p.Prime).one_lt
  have recu (m : ℕ) : coeff m b=(if m=2 then 1 else 0)+if p ∣ m then coeff (m/p) b else 0 := by
    have hh := congrArg (coeff m) e
    simpa only [map_add,coeff_X_pow,frobenius_series,coeff_expand] using hh
  have onezero : coeff 1 b=0 := by
    rw [recu,if_neg (by decide),if_neg (Nat.not_dvd_of_pos_of_lt (by decide) hp)]
    simp
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n=0
    · subst n
      rw [coeff_zero_eq_constantCoeff_apply,hb,if_neg]
      rintro ⟨j,h⟩
      have := pow_pos (by omega : 0<p) j
      omega
    by_cases h₂ : n=2
    · subst n
      rw [if_pos (show ∃ j,2=2*p^j from ⟨0,by simp⟩),recu,if_pos rfl]
      by_cases hd : p ∣ 2
      · have ep : p=2 := by have := Nat.le_of_dvd (by decide : 0<2) hd; omega
        rw [if_pos hd,show 2/p=1 by rw [ep],onezero,add_zero]
      · rw [if_neg hd,add_zero]
    rw [recu,if_neg h₂,zero_add,special_div hp h₂]
    by_cases hd : p ∣ n
    · rw [if_pos hd,ih (n/p) (Nat.div_lt_self (by omega) hp)]
      simp [hd]
    · simp [hd]

theorem reduced_system (k : ℕ) (hk : 0<k) :
    (canonical (ZMod (k+1)) k).1=X ∧
    (canonical (ZMod (k+1)) k).2=X^2+(canonical (ZMod (k+1)) k).2^(k+1) := by
  have f:=canonical_fixed (R:=ZMod (k+1)) hk
  have a:=congrArg Prod.fst f
  have b:=congrArg Prod.snd f
  simp only [step,ZMod.natCast_self,map_zero,zero_mul,add_zero] at a
  refine ⟨a,?_⟩
  simpa only [step,a,sub_self,zero_pow (by decide : 2≠0),sub_zero,X_subst] using b

theorem integer_residue (k : ℕ) (hk : 0<k) [Fact (Nat.Prime (k+1))] (n : ℕ) :
    ((coeff n (canonical ℤ k).2:ℤ):ZMod (k+1))=
      if ∃ j,n=2*(k+1)^j then 1 else 0 := by
  classical
  have eq:=congrArg (fun q : Pair (ZMod (k+1)) => coeff n q.2)
    (transfer_canonical (Int.castRingHom (ZMod (k+1))) hk)
  change coeff n (map (Int.castRingHom (ZMod (k+1))) (canonical ℤ k).2)=_ at eq
  rw [coeff_map] at eq
  exact eq.trans (sparse_prime (canonical_normal (R:=ZMod (k+1)) k).2 (reduced_system k hk).2 n)

end
end Conjectures.Reversion
