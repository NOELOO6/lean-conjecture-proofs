import Conjectures.NeighborUnits
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.NormNum.Prime

/-! # Algebraic obstruction for odd side parameters prime to five

Reduction above two forces a factor equal to two. The other factors would
then be reciprocal. The all-conjugates estimate forces a fourth or tenth
root of unity, which is impossible at the given orders.
-/

namespace Conjectures.NeighborSum
open NumberField

private theorem no_reciprocal {K : Type*} [Field K] [NumberField K]
    {m : ℕ} (hm : Odd m) (hfive : ¬5∣m)
    (z y : (𝓞 K)ˣ)
    (hz : (z:𝓞 K)^(2*m)=1) (hy : (y:𝓞 K)^(2*m)=1)
    (hz2 : (z:𝓞 K)^2≠1) (hy2 : (y:𝓞 K)^2≠1) :
    factor z * factor y ≠ 1 := by
  intro he
  have hmpos : 0 < m := by obtain ⟨a,ha⟩ := hm; omega
  have bound (u : (𝓞 K)ˣ) (hu : (u:𝓞 K)^(2*m)=1) (hne : (u:𝓞 K)^2≠1)
      (σ : K →+* ℂ) := real_factor (σ.comp (algebraMap (𝓞 K) K))
        (σ.injective.comp (FaithfulSMul.algebraMap_injective _ _)) (by omega : 0<2*m) u hu hne
  rcases small_house (factor z) (factor y) he (bound z hz hz2) (bound y hy hy2) with h|h
  · have hlin : factor z * (z:𝓞 K) = (z:𝓞 K)^2+(z:𝓞 K)+1 := by
      simp only [factor,add_mul,one_mul,Units.inv_mul]; ring
    rw [h,one_mul] at hlin
    have e : (z:𝓞 K)^2 = -1 := by linear_combination -hlin
    have h4 : (z:𝓞 K)^4=1 := by rw [show 4=2*2 by decide,pow_mul,e]; norm_num
    have hg : Nat.gcd 4 (2*m) = 2 := by
      change Nat.gcd (2*2) (2*m) = 2
      rw [Nat.gcd_mul_left, Nat.coprime_two_left.mpr hm, mul_one]
    apply hz2
    exact orderOf_dvd_iff_pow_eq_one.mp <| hg ▸ Nat.dvd_gcd
      (orderOf_dvd_of_pow_eq_one h4) (orderOf_dvd_of_pow_eq_one hz)
  · have h10 : (z:𝓞 K)^10=1 := by
      let x : 𝓞 K := z
      have hxu : x*(↑z⁻¹:𝓞 K)=1 := Units.mul_inv z
      have hpol : x^4-x^3+x^2-x+1=0 := by
        dsimp [factor] at h
        change (1+x+(↑z⁻¹:𝓞 K))^2-3*(1+x+(↑z⁻¹:𝓞 K))+1=0 at h
        linear_combination x^2*h - (2*x^2 - x + (x*(↑z⁻¹:𝓞 K)+1))*hxu
      have h5 : x^5 = -1 := by linear_combination (x+1)*hpol
      change x^10=1
      rw [show 10=5*2 by decide,pow_mul,h5]; norm_num
    have hg : Nat.gcd 10 (2*m) = 2 := by
      change Nat.gcd (2*5) (2*m) = 2
      rw [Nat.gcd_mul_left, (Nat.prime_five.coprime_iff_not_dvd.mpr hfive), mul_one]
    apply hz2
    exact orderOf_dvd_iff_pow_eq_one.mp <| hg ▸ Nat.dvd_gcd
      (orderOf_dvd_of_pow_eq_one h10) (orderOf_dvd_of_pow_eq_one hz)

theorem three_factors_ne_two {K : Type*} [Field K] [NumberField K]
    {m : ℕ} (hm : Odd m) (hfive : ¬5∣m)
    (x y z : (𝓞 K)ˣ)
    (hx : (x:𝓞 K)^(2*m)=1) (hy : (y:𝓞 K)^(2*m)=1) (hz : (z:𝓞 K)^(2*m)=1)
    (hx2 : (x:𝓞 K)^2≠1) (hy2 : (y:𝓞 K)^2≠1) (hz2 : (z:𝓞 K)^2≠1) :
    factor x * factor y * factor z ≠ 2 := by
  intro he
  let p : Ideal ℤ := Ideal.span {2}
  haveI : p.IsMaximal := (Ideal.irreducible_iff_isMaximal_span_singleton (by norm_num : (2:ℤ)≠0)).mp
    (show Irreducible (2:ℤ) from Int.prime_two.irreducible)
  obtain ⟨P, hP, hover⟩ := Ideal.exists_maximal_ideal_liesOver_of_isIntegral p (S:=𝓞 K)
  letI := hP
  letI := hover
  letI : Field ((𝓞 K) ⧸ P) := Ideal.Quotient.field P
  let f := Ideal.Quotient.mk P
  have hmem : (2:𝓞 K) ∈ P := by
    simpa using (Ideal.mem_of_liesOver P p (2:ℤ)).mp (Ideal.subset_span (by simp))
  have htwo : (2: (𝓞 K) ⧸ P)=0 := by
    rw [←map_ofNat (Ideal.Quotient.mk P) 2]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hmem
  have hred := congrArg f he
  simp only [map_mul,map_ofNat,htwo,mul_eq_zero] at hred
  have h0 : (2:𝓞 K) ≠ 0 := by norm_num
  have h1 (a b : 𝓞 K) (h : 2*(a*b)=2) : a*b=1 :=
    mul_left_cancel₀ h0 (h.trans (mul_one _).symm)
  rcases hred with (h|h)|h
  · rcases reduced_factor f htwo hm x hx hx2 h with e|e
    · simp [e] at he
    · rw [e,mul_assoc] at he
      exact no_reciprocal hm hfive y z hy hz hy2 hz2 (h1 _ _ he)
  · rcases reduced_factor f htwo hm y hy hy2 h with e|e
    · simp [e] at he
    · rw [e,mul_comm (factor x) 2,mul_assoc] at he
      exact no_reciprocal hm hfive x z hx hz hx2 hz2 (h1 _ _ he)
  · rcases reduced_factor f htwo hm z hz hz2 h with e|e
    · simp [e] at he
    · rw [e,mul_comm _ 2] at he
      exact no_reciprocal hm hfive x y hx hy hx2 hy2 (h1 _ _ he)

end Conjectures.NeighborSum
