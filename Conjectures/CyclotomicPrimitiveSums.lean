module

public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.Data.Nat.Totient
public import Mathlib.Tactic

/-! # Power sums of all primitive roots of squarefree order -/
@[expose] public section
namespace Conjectures.RadicalCyclotomics
open Finset Polynomial
noncomputable section

def ram (n k : ℕ) : ℂ := ∑ z∈primitiveRoots n ℂ,z^k

theorem primitive_card {n : ℕ} (hn : n≠0) : (primitiveRoots n ℂ).card=n.totient :=
  (Complex.isPrimitiveRoot_exp n hn).card_primitiveRoots

theorem ram_one (k : ℕ) : ram 1 k=1 := by simp [ram,IsPrimitiveRoot.primitiveRoots_one]

theorem ram_mul (a b k : ℕ) (ha : a≠0) (hb : b≠0) (hab : a.Coprime b) :
    ram (a*b) k=ram a k*ram b k := by
  classical
  let P := primitiveRoots a ℂ ×ˢ primitiveRoots b ℂ
  let f : ℂ × ℂ → ℂ := fun v => v.1*v.2
  have roots {p : ℂ × ℂ} (hp : p∈P) : IsPrimitiveRoot p.1 a ∧ IsPrimitiveRoot p.2 b :=
    ⟨isPrimitiveRoot_of_mem_primitiveRoots (mem_product.mp hp).1,isPrimitiveRoot_of_mem_primitiveRoots (mem_product.mp hp).2⟩
  have sub : P.image f⊆primitiveRoots (a*b) ℂ := by
    intro z hz;obtain ⟨v,hv,rfl⟩ := mem_image.mp hz
    have h := roots hv
    rw [mem_primitiveRoots (Nat.mul_pos (by omega) (by omega)),IsPrimitiveRoot.iff_orderOf]
    change orderOf (v.1*v.2)=_
    rw [(Commute.all _ _).orderOf_mul_eq_mul_orderOf_of_coprime (by rwa [←h.1.eq_orderOf,←h.2.eq_orderOf]),←h.1.eq_orderOf,←h.2.eq_orderOf]
  have inj : Set.InjOn f P := by
    intro u hu v hv eqn
    obtain ⟨xa,xb⟩ := roots hu
    obtain ⟨ya,yb⟩ := roots hv
    change u.1*u.2=v.1*v.2 at eqn
    have ev := congrArg (·^b) eqn
    simp only [mul_pow,xb.pow_eq_one,yb.pow_eq_one,mul_one] at ev
    have aa : (u.1/v.1)^a=1 := by rw [div_pow,xa.pow_eq_one,ya.pow_eq_one,div_one]
    have bb : (u.1/v.1)^b=1 := by rw [div_pow,ev,div_self (pow_ne_zero _ (ya.ne_zero ha))]
    have g := Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one aa) (orderOf_dvd_of_pow_eq_one bb)
    have z := orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_one (hab.gcd_eq_one ▸ g))
    have first : u.1=v.1 := (div_eq_one_iff_eq (ya.ne_zero ha)).mp z
    rw [first] at eqn;exact Prod.ext first (mul_left_cancel₀ (ya.ne_zero ha) eqn)
  have eqn := eq_of_subset_of_card_le sub (show (primitiveRoots (a*b) ℂ).card≤(P.image f).card by
    rw [card_image_of_injOn inj,primitive_card (Nat.mul_ne_zero ha hb),Nat.totient_mul hab]
    simp [P,primitive_card ha,primitive_card hb])
  rw [ram,←eqn,sum_image inj]
  simp only [P,f,mul_pow,ram,mul_sum,sum_mul]
  rw [sum_product];rw [sum_comm]

theorem ram_prime (p k : ℕ) (hp : p.Prime) :
    ram p k=if p∣k then (p:ℂ)-1 else -1 := by
  classical
  let z := Complex.exp (2*Real.pi*Complex.I/p)
  have hz : IsPrimitiveRoot z p := Complex.isPrimitiveRoot_exp p hp.ne_zero
  have hsum : (∑ u∈nthRootsFinset p (1:ℂ),u^k)=1+ram p k := by
    rw [IsPrimitiveRoot.nthRoots_one_eq_biUnion_primitiveRoots,sum_biUnion (fun i _ j _ h => IsPrimitiveRoot.disjoint h),
      Nat.Prime.divisors hp]
    simp [ram,IsPrimitiveRoot.primitiveRoots_one,hp.ne_one.symm]
  have rangeEq : nthRootsFinset p (1:ℂ)=(range p).image (z^·) := by
    ext u
    rw [nthRootsFinset,Multiset.mem_toFinset,hz.nthRoots_eq (show (1:ℂ)^p=1 by simp)]
    simp [Multiset.mem_map]
  rw [rangeEq,sum_image (fun i hi j hj e => hz.pow_inj (mem_range.mp hi) (mem_range.mp hj) e)] at hsum
  simp_rw [←pow_mul,Nat.mul_comm _ k,pow_mul] at hsum
  by_cases hd : p∣k
  · rw [if_pos hd];rw [(hz.pow_eq_one_iff_dvd k).mpr hd] at hsum;simp at hsum;linear_combination -hsum
  · rw [if_neg hd]
    have nz : z^k≠1 := fun h => hd ((hz.pow_eq_one_iff_dvd k).mp h)
    have zero := geom_sum_mul (z^k) p
    rw [←pow_mul,Nat.mul_comm k p,pow_mul,hz.pow_eq_one,one_pow,sub_self] at zero
    have hh := (mul_eq_zero.mp zero).resolve_right (sub_ne_zero.mpr nz)
    rw [hh] at hsum;linear_combination -hsum

end
end Conjectures.RadicalCyclotomics
