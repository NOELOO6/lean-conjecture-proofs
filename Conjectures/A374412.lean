/-
Exponents of the roots of the divisor-weight polynomial

Which signed roots of unity occur in Granvik’s parametrization, and with what
multiplicities?

Granvik verified the signed exponential parametrization numerically through 200. Let q be
the product of the distinct odd primes dividing n. Every reduced fraction j/q with 1 ≤ j
≤ q gives one root, and each root occurs exactly once. The generator −exp(πi/q) has order
q. For even n, negating its primitive powers gives exactly the roots of order 2q. The
proof checks the signs, the reduced numerator and denominator, and the original infinite
generating series.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A374412.md
-/

module

public import Conjectures.A374385
public import Conjectures.CyclotomicOriginalSeries

/-! # Granvik's signed roots, with one-based reduced exponents -/
@[expose] public section
namespace Conjectures.RadicalCyclotomics.RootIndices
open Finset Polynomial
noncomputable section

def oddRad (n : ℕ) := ∏ p∈n.primeFactors.erase 2,p

def listed (n j : ℕ) : ℂ :=
  -(-1:ℂ)^(j+n)*Complex.exp (Real.pi*Complex.I*((j:ℂ)/oddRad n))

theorem oddRad_odd (n : ℕ) : Odd (oddRad n) := by
  apply Nat.coprime_two_left.mp
  apply Nat.coprime_prod_right_iff.mpr
  intro p hp
  exact Nat.coprime_two_left.mpr ((Nat.prime_of_mem_primeFactors (mem_erase.mp hp).2).odd_of_ne_two (mem_erase.mp hp).1)

theorem rad_split (n : ℕ) (hn : n≠0) :
    radical n=if 2∣n then 2*oddRad n else oddRad n := by
  by_cases h : 2∣n
  · rw [if_pos h,radical,oddRad]
    exact (Finset.mul_prod_erase _ (fun x : ℕ => x) (Nat.mem_primeFactors.mpr ⟨Nat.prime_two,h,hn⟩)).symm
  · have h2 : 2∉n.primeFactors := fun he => h (Nat.mem_primeFactors.mp he).2.1
    simp [h,radical,oddRad,erase_eq_of_notMem h2]

def gen (q : ℕ) : ℂ := -Complex.exp (Real.pi*Complex.I/q)

theorem gen_prim (q : ℕ) (ho : Odd q) : IsPrimitiveRoot (gen q) q := by
  obtain ⟨k,hk⟩ := ho
  have hq : q≠0 := by omega
  have hqC : (q:ℂ)≠0 := by exact_mod_cast hq
  have eqn : 2*(k+1)=q+1 := by omega
  have hc : (k+1).Coprime q := by
    apply Nat.Coprime.of_dvd_left (dvd_mul_left (k+1) 2)
    rw [eqn,Nat.coprime_comm];simp
  have ec : (2:ℂ)*((k:ℂ)+1)=(q:ℂ)+1 := by exact_mod_cast eqn
  rw [gen,←Complex.exp_add_pi_mul_I]
  convert Complex.isPrimitiveRoot_exp_of_coprime (k+1) q hq hc using 2
  push_cast
  field_simp
  rw [show (q:ℂ)=2*((k:ℂ)+1)-1 by linear_combination -ec]
  ring

theorem neg_prim (q : ℕ) (ho : Odd q) (z : ℂ) :
    IsPrimitiveRoot z (2*q) ↔ IsPrimitiveRoot (-z) q := by
  classical
  have hq : 0<q := by obtain ⟨_,hk⟩ := ho;omega
  have cop := Nat.coprime_two_left.mpr ho
  let R := primitiveRoots q ℂ
  have sub : R.image Neg.neg ⊆ primitiveRoots (2*q) ℂ := by
    intro u hu;obtain ⟨v,hv,rfl⟩ := mem_image.mp hu
    have hp := isPrimitiveRoot_of_mem_primitiveRoots hv
    have hh : IsPrimitiveRoot (-1:ℂ) 2 := IsPrimitiveRoot.neg_one 0 (by decide)
    rw [mem_primitiveRoots (by omega),IsPrimitiveRoot.iff_orderOf,←neg_one_mul]
    rw [(Commute.all _ _).orderOf_mul_eq_mul_orderOf_of_coprime (by rwa [←hh.eq_orderOf,←hp.eq_orderOf]),←hh.eq_orderOf,←hp.eq_orderOf]
  have eqn := eq_of_subset_of_card_le sub (show (primitiveRoots (2*q) ℂ).card≤(R.image Neg.neg).card by
    rw [card_image_of_injective _ neg_injective,primitive_card (by omega),Nat.totient_mul cop]
    simp [R,primitive_card hq.ne'])
  rw [←mem_primitiveRoots (by omega),←eqn,←mem_primitiveRoots hq]
  simp [R,mem_image,neg_eq_iff_eq_neg]

theorem listed_eq (n j : ℕ) : listed n j=if 2∣n then -(gen (oddRad n)^j) else gen (oddRad n)^j := by
  have ej : Complex.exp (Real.pi*Complex.I*((j:ℂ)/oddRad n))=
      Complex.exp (Real.pi*Complex.I/oddRad n)^j := by
    rw [←Complex.exp_nat_mul];congr 1;ring
  rw [listed,ej,gen,pow_add,←neg_one_mul (Complex.exp _),mul_pow]
  by_cases h : 2∣n
  · rw [if_pos h,(even_iff_two_dvd.mpr h).neg_one_pow];ring
  · rw [if_neg h,(Nat.not_even_iff_odd.mp (fun he => h (even_iff_two_dvd.mp he))).neg_one_pow];ring

theorem one_based {q : ℕ} (ho : Odd q) (z : ℂ) :
    IsPrimitiveRoot z q ↔ ∃ j : ℕ, 1≤j ∧ j≤q ∧ j.Coprime q ∧ gen q^j=z := by
  have hq : 0<q := by obtain ⟨_,hk⟩ := ho;omega
  letI : NeZero q := ⟨hq.ne'⟩
  have g := gen_prim q ho
  constructor
  · intro h; obtain ⟨j,hj,cj,eqn⟩ := g.isPrimitiveRoot_iff.mp h
    by_cases h0 : j=0
    · subst j;have eq1 : q=1 := by simpa using cj
      exact ⟨q,hq,le_rfl,by simp [eq1],by simpa [g.pow_eq_one] using eqn⟩
    · exact ⟨j,by omega,hj.le,cj,eqn⟩
  · rintro ⟨j,_,_,hj,rfl⟩;exact g.pow_of_coprime j hj

theorem roots_iff : ∀ n : ℕ, 0<n → ∀ z : ℂ, z∈(sourcePoly n).roots ↔
    ∃ j : ℕ, 1≤j ∧ j≤oddRad n ∧ j.Coprime (oddRad n) ∧ listed n j=z := by
  intro n hn z;rw [source_roots n hn.ne',Finset.mem_val,mem_primitiveRoots (rad_pos n),rad_split n hn.ne']
  by_cases h : 2∣n
  · rw [if_pos h,neg_prim _ (oddRad_odd n),one_based (oddRad_odd n)]
    simp only [listed_eq,if_pos h,neg_eq_iff_eq_neg]
  · rw [if_neg h,one_based (oddRad_odd n)]
    simp only [listed_eq,if_neg h]

theorem listed_inj (n i j : ℕ) (hi : 1 ≤ i) (hi' : i ≤ oddRad n)
    (hj : 1≤j) (hj' : j≤oddRad n) (h : listed n i=listed n j) : i=j := by
  let q := oddRad n
  have gp := gen_prim q (oddRad_odd n)
  have hq : 0<q := by change 0 < oddRad n; omega
  have hp : gen q^i=gen q^j := by
    by_cases he : 2∣n <;> simpa [listed_eq,he,q] using h
  obtain ⟨a,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show i≠0 by omega)
  obtain ⟨b,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show j≠0 by omega)
  simp only [pow_succ] at hp
  exact congrArg Nat.succ (gp.pow_inj (by omega) (by omega) (mul_right_cancel₀ (gp.ne_zero hq.ne') hp))

theorem fraction (j q : ℕ) (hq : 0<q) (hc : j.Coprime q) :
    ((j:ℚ)/q).num=j ∧ ((j:ℚ)/q).den=q := by
  have pos : 0<(q:ℤ) := by exact_mod_cast hq
  have cop : (j:ℤ).natAbs.Coprime (q:ℤ).natAbs := hc
  exact ⟨by simpa using Rat.num_div_eq_of_coprime pos cop,by simpa using Rat.den_div_eq_of_coprime pos cop⟩

theorem main : ∀ n : ℕ, 0<n → ∀ z : ℂ, z∈(sourcePoly n).roots ↔
    ∃! j : ℕ, 1≤j ∧ j≤oddRad n ∧ j.Coprime (oddRad n) ∧ listed n j=z ∧
      ((j:ℚ)/oddRad n).num=j ∧ ((j:ℚ)/oddRad n).den=oddRad n := by
  intro n hn z;rw [roots_iff n hn z]
  constructor
  · rintro ⟨j,lo,hi,cj,eqn⟩
    refine ⟨j,⟨lo,hi,cj,eqn,fraction j _ (by omega) cj⟩,?_⟩
    rintro k ⟨kl,kh,_,ek,_⟩
    exact listed_inj n k j kl kh lo hi (ek.trans eqn.symm)
  · rintro ⟨j,⟨lo,hi,cj,eqn,_⟩,_⟩
    exact ⟨j,lo,hi,cj,eqn⟩

end
end Conjectures.RadicalCyclotomics.RootIndices
#print axioms Conjectures.RadicalCyclotomics.RootIndices.main
