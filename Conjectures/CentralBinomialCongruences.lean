module

public import Conjectures.CentralBinomialProducts

/-! # Pairing complementary unit positions in the binomial product

For M = pm and p not dividing i, pair i with M−i. The two shifted
factors differ from the unshifted product by exactly 2M². The only
possible fixed position is M/2. It is absent for odd p and for p=2
with m even.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset

private theorem paired_product {A R : Type*} [DecidableEq A] [CommMonoid R]
    (s : Finset A) (r : A → A) (f g : A → R)
    (mem : ∀ x∈s,r x∈s) (inv : ∀ x∈s,r (r x)=x)
    (free : ∀ x∈s,r x≠x) (pair : ∀ x∈s,f x*f (r x)=g x*g (r x)) :
    ∏ x∈s,f x=∏ x∈s,g x := by
  induction s using Finset.strongInduction with
  | H s ih =>
    obtain rfl|⟨x,hx⟩:=s.eq_empty_or_nonempty
    · simp
    have sub : {x,r x}⊆s := by simp [insert_subset_iff,hx,mem x hx]
    let t:=s \ {x,r x}
    have smaller : t⊂s := ssubset_iff.mpr ⟨x,by simp [t,insert_subset_iff,hx]⟩
    have step : ∀ a∈t,r a∈t := by
      intro a ha
      obtain ⟨ha,na⟩:=mem_sdiff.mp ha
      apply mem_sdiff.mpr
      refine ⟨mem a ha,?_⟩
      simp only [mem_insert,mem_singleton,not_or] at na ⊢
      constructor
      · intro e
        exact na.2 ((inv a ha).symm.trans (congrArg r e))
      · intro e
        exact na.1 ((inv a ha).symm.trans ((congrArg r e).trans (inv x hx)))
    have rest:=ih t smaller step (fun a ha => inv a (sdiff_subset ha))
      (fun a ha => free a (sdiff_subset ha)) (fun a ha => pair a (sdiff_subset ha))
    rw [← prod_sdiff sub (f:=f),← prod_sdiff sub (f:=g)]
    change (∏ a∈t,f a)*_= (∏ a∈t,g a)*_
    rw [rest]
    simp only [prod_insert (by simpa using (free x hx).symm : x∉{r x}),prod_singleton,pair x hx]

private theorem partner_mem {p M i : ℕ} (hp : p∣M) (hi : i∈indices p M) : M-i∈indices p M := by
  obtain ⟨range,unit⟩:=mem_filter.mp hi
  obtain ⟨lo,le⟩:=mem_Icc.mp range
  have ne : i≠M := by rintro rfl; exact unit hp
  apply mem_filter.mpr
  refine ⟨mem_Icc.mpr ⟨by omega,by omega⟩,?_⟩
  intro h
  apply unit
  have eq : M-(M-i)=i := by omega
  exact eq ▸ Nat.dvd_sub hp h

private theorem partner_free {p n i : ℕ} (hp : Nat.Prime p) (safe : p≠2 ∨ 2∣n)
    (hi : i∈indices p (p*n)) : p*n-i≠i := by
  obtain ⟨range,unit⟩:=mem_filter.mp hi
  have le:=(mem_Icc.mp range).2
  intro eq
  have mm : p*n=2*i := by omega
  have d : p∣2*i := mm ▸ dvd_mul_right p n
  rcases hp.dvd_mul.mp d with h|h
  · have p2 : p=2 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h
    subst p
    have even:=safe.resolve_left (by simp)
    have en : n=i := by omega
    exact unit (en ▸ even)
  · exact unit h

theorem kept_pair {p n q : ℕ} (hp : Nat.Prime p) (safe : p≠2 ∨ 2∣n)
    (modulus : q∣2*(p*n)^2) :
    (kept p (p*n) (p*n):ZMod q)=(kept p (p*n) 0:ZMod q) := by
  let M:=p*n
  rw [kept_indices,kept_indices]
  simp only [Nat.cast_prod,Nat.cast_add,Nat.cast_zero,zero_add]
  change (∏ i∈indices p M,((M:ZMod q)+i))=∏ i∈indices p M,(i:ZMod q)
  apply paired_product _ (fun i => M-i) _ _ (fun _ h => partner_mem (dvd_mul_right p n) h)
    (fun _ h => Nat.sub_sub_self (mem_Icc.mp (mem_filter.mp h).1).2) (fun _ h => partner_free hp safe h)
  intro i hi
  have le:=(mem_Icc.mp (mem_filter.mp hi).1).2
  have z := (ZMod.natCast_eq_zero_iff (2*M^2) q).mpr modulus
  push_cast at z
  rw [Nat.cast_sub le]
  linear_combination z

theorem central_mod {p n q : ℕ} (hp : Nat.Prime p) (safe : p≠2 ∨ 2∣n)
    (co : q.Coprime (kept p (p*n) 0)) (m : q∣2*(p*n)^2) :
    (p*n).centralBinom ≡ n.centralBinom [MOD q] := by
  apply Nat.ModEq.cancel_right_of_coprime co
  apply (ZMod.natCast_eq_natCast_iff ..).mp
  have eq:=congrArg (fun t : ℕ => (t:ZMod q)) (central_cancel p n hp.pos)
  push_cast at eq ⊢
  rwa [kept_pair hp safe m] at eq

end Conjectures.CatalanDivisibility
