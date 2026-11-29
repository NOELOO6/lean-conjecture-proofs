module

public import Conjectures.CyclotomicPeriodSpectrum
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand
public import Mathlib.Analysis.Complex.Polynomial.Basic

/-! # Exactly the primitive spectral modes survive reduction -/
@[expose] public section
namespace Conjectures.RadicalCyclotomics
open Finset Polynomial
open scoped Classical
noncomputable section

theorem den_ne {n : ℕ} (hn : n≠0) : periodDen n≠0 := by
  intro h
  have e := congrArg (Polynomial.eval (0:ℂ)) h
  simpa [periodDen,hn] using e

theorem eval_den (n : ℕ) (hn : n≠0) (z : ℂ) : (seriesRat n).denom.eval z=0 ↔
    IsPrimitiveRoot z (radical n) := by
  let F := seriesRat n
  have cross : F.num*periodDen n=periodPoly n*F.denom := (RatFunc.num_mul_eq_mul_denom_iff (den_ne hn)).2 rfl
  have denom_dvd : F.denom∣periodDen n := RatFunc.denom_div_dvd _ _
  have crossAt := congrArg (Polynomial.eval z) cross
  simp only [eval_mul,periodDen,eval_sub,eval_one,eval_pow,eval_X] at crossAt
  change F.denom.eval z=0 ↔ _
  have coeff : (parity n:ℂ)*(n:ℂ)≠0 := by simp [parity,hn]
  constructor
  · intro hd
    have qz : (periodDen n).eval z=0 := by obtain ⟨q,eqn⟩ := denom_dvd;rw [eqn,eval_mul,hd,zero_mul]
    have hz : z^n=1 := by
      simp only [periodDen,eval_sub,eval_one,eval_pow,eval_X,sub_eq_zero] at qz
      exact qz.symm
    by_contra hp
    have az : (periodPoly n).eval z=0 := by rw [spectrum _ hn _ hz,if_neg hp]
    obtain ⟨a,b,bez⟩ := F.isCoprime_num_denom
    have nz : F.num.eval z≠0 := by
      intro hh
      have e := congrArg (Polynomial.eval z) bez;simp [hd,hh] at e
    have zd : z≠0 := by intro h;rw [h,zero_pow hn] at hz;exact zero_ne_one hz
    have de := congrArg (fun p : ℂ[X] => (derivative p).eval z) cross
    simp only [derivative_mul,eval_add,eval_mul,hd,az,qz,mul_zero,zero_mul,zero_add,add_zero] at de
    have dval : (periodDen n).derivative.eval z≠0 := by simp [periodDen,derivative_X_pow,hn,zd]
    exact (mul_ne_zero nz dval) de
  · intro hp
    have hz := (hp.pow_eq_one_iff_dvd n).mpr (rad_dvd n)
    rw [hz,sub_self,mul_zero,spectrum _ hn _ hz,if_pos hp] at crossAt
    exact (mul_eq_zero.mp crossAt.symm).resolve_left coeff

theorem denom_eq (n : ℕ) (hn : n≠0) : (seriesRat n).denom=cyclotomic (radical n) ℂ := by
  let F := seriesRat n
  have hnC : (n:ℂ)≠0 := by exact_mod_cast hn
  have hsep : F.denom.Separable := by
    apply (separable_X_pow_sub_C (1:ℂ) hnC one_ne_zero).of_dvd
    have h : F.denom∣periodDen n := RatFunc.denom_div_dvd _ _
    simpa only [periodDen,neg_sub,C_1] using (dvd_neg.mpr h)
  haveI : NeZero (radical n:ℂ) := ⟨by exact_mod_cast (rad_pos n).ne'⟩
  have eqroots : F.denom.roots=(cyclotomic (radical n) ℂ).roots := by
    apply (Multiset.Nodup.ext (nodup_roots hsep) roots_cyclotomic_nodup).2
    intro z
    rw [mem_roots F.denom_ne_zero,mem_roots (cyclotomic_ne_zero (radical n) ℂ),isRoot_cyclotomic_iff]
    exact eval_den n hn z
  have a := (IsAlgClosed.splits F.denom).eq_prod_roots_of_monic F.monic_denom
  have b := (IsAlgClosed.splits (cyclotomic (radical n) ℂ)).eq_prod_roots_of_monic (cyclotomic.monic ..)
  rw [eqroots] at a
  exact a.trans b.symm

theorem radical_eval_one (n : ℕ) (hn : 0<n) :
    (cyclotomic (radical n) ℂ).eval 1=(cyclotomic n ℂ).eval 1 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hsq : Squarefree n
    · rw [radical,Nat.prod_primeFactors_of_squarefree hsq]
    · rw [Nat.squarefree_iff_prime_squarefree] at hsq
      push_neg at hsq
      obtain ⟨p,hp,q,hq⟩ := hsq
      let m := p*q
      have eqn : n=m*p := by dsimp [m];rw [hq];ring
      have hm : 0<m := by
        by_contra! h
        have zm : m=0 := by omega
        rw [eqn,zm,zero_mul] at hn
        exact (Nat.lt_irrefl 0) hn
      have small : m<n := eqn ▸ (by simpa using Nat.mul_lt_mul_of_pos_left hp.one_lt hm)
      have dv : p∣m := dvd_mul_right .. 
      have rad : radical n=radical m := by
        rw [eqn];simp [radical,Nat.primeFactors_mul hm.ne' hp.ne_zero,hp.primeFactors,
          insert_eq_of_mem (Nat.mem_primeFactors.mpr ⟨hp,dv,hm.ne'⟩)]
      rw [rad,ih m small hm,eqn,←cyclotomic_expand_eq_cyclotomic hp dv ℂ,expand_eval,one_pow]

end
end Conjectures.RadicalCyclotomics
