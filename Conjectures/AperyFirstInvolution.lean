import Conjectures.AperyReciprocal

namespace AperyODE

open Polynomial OMA.S_oeis_a228143
variable {K : Type*} [Field K]

/-- All nonconstant summands of the defining binomial sum vanish at p−1. -/
theorem apery_last {p : ℕ} [CharP K p] (hp : 0 < p) : (apery' (p-1) : K) = 1 := by
  unfold apery'
  push_cast
  rw [Finset.sum_eq_single 0]
  · simp
  · intro k hk hne
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hne
    have small : j+1 < p := by have := Finset.mem_range.mp hk; omega
    let N := p-1+(j+1)
    have nd : N-j=p := by dsimp [N]; omega
    have h := Nat.choose_succ_right_eq N j
    rw [nd] at h
    have e := congrArg (fun x : ℕ => (x : K)) h
    simp only [Nat.cast_mul, Nat.cast_succ, CharP.cast_eq_zero K p, mul_zero] at e
    have hnon : ((j+1 : ℕ) : K) ≠ 0 := by
      rw [Ne, CharP.cast_eq_zero_iff K p]
      exact Nat.not_dvd_of_pos_of_lt (by omega) small
    have hzero : (N.choose (j+1) : K)=0 := mul_eq_zero.mp e |>.resolve_right (by simpa using hnon)
    change _ * (N.choose (j+1) : K) = 0
    rw [hzero,mul_zero]
  · simp [hp]

theorem trunc_natDegree {p : ℕ} (hp : 0<p) : (trunc (K:=K) p).natDegree < p := by
  have h : (trunc (K:=K) p).natDegree ≤ p-1 := by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro k hk
    simp [trunc_coeff, show ¬k<p by omega]
  omega

theorem reciprocal_degree (d : ℕ) (c : K) (f : K[X]) (hf : f.natDegree ≤ d) :
    (reciprocal d c f).natDegree ≤ d := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  simp [reciprocal, coeff_reflect, revAt_eq_self_of_lt hi,
    coeff_eq_zero_of_natDegree_lt (hf.trans_lt hi)]

/-- The signed truncation is fixed by the homogeneous involution (X,Y) ↦ (−Y,X). -/
theorem first_involution {p : ℕ} [CharP K p] (hp : 5 < p) :
    reciprocal (p-1) (-1:K) (trunc p) = trunc p := by
  have deg := trunc_natDegree (K:=K) (p:=p) (by omega)
  have hd := reciprocal_degree (p-1) (-1:K) (trunc p) (by omega)
  have fsol := trunc_solves (K:=K) hp
  have gsol := reciprocal_solves (by omega : 2 ≤ p) fsol deg
  have cz : (reciprocal (p-1) (-1:K) (trunc p)).coeff 0 = 1*(trunc (K:=K) p).coeff 0 := by
    rw [reciprocal_coeff (Nat.zero_le _), Nat.sub_zero, trunc_coeff, trunc_coeff]
    simp only [show p-1<p by omega, show 0<p by omega, if_true, apery_last (K:=K) (by omega : 0<p),
      pow_zero, one_mul, mul_one]
    have init : apery' 0 = 1 := by decide
    rw [init, Nat.cast_one, ← mul_pow]
    simp
  ext i
  by_cases hi : i<p
  · simpa using solution_coeff_unique (b:=(-11:K)) (a:=(-3:K)) (z:=(1:K)) (by norm_num)
      fsol gsol cz i hi
  · have fi : (trunc (K:=K) p).natDegree < i := by omega
    have gi : (reciprocal (p-1) (-1:K) (trunc p)).natDegree < i := by omega
    rw [coeff_eq_zero_of_natDegree_lt gi, coeff_eq_zero_of_natDegree_lt fi]

end AperyODE
