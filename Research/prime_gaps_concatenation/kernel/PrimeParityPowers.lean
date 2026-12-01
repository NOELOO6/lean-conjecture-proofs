import PrimeParityIdentity
namespace FiroozCount.PrimeParity
open Finset Nat
private def candidates (r : ℕ) := (range (r+1)).filter Nat.Prime

private theorem factor_unique {p q i j : ℕ} (a : p.Prime) (b : q.Prime)
    (pos : 0 < i) (eq : p^i=q^j) : p=q ∧ i=j := by
  have dvd : p∣q^j := eq ▸ dvd_pow_self p pos.ne'
  have e:=(Nat.prime_dvd_prime_iff_eq a b).mp (a.dvd_of_dvd_pow dvd)
  exact ⟨e,Nat.pow_right_injective b.two_le (e ▸ eq)⟩

private theorem power_cut {x k r p : ℕ} (hk : 0 < k) (low : r^k ≤ x) (high : x < (r+1)^k) :
    p^k ≤ x ↔ p ≤ r := by
  constructor
  · intro h;by_contra! h'
    exact high.not_ge ((Nat.pow_le_pow_left (by omega : r+1 ≤ p) k).trans h)
  · intro h;exact (Nat.pow_le_pow_left h k).trans low

theorem count_powers {x cap : ℕ} (r : ℕ→ℕ) (last : x < 2^(cap+1))
    (bounds : ∀ i, 0 < i → i ≤ cap → (r i)^i ≤ x ∧ x < (r i+1)^i) :
    primePowers x=∑ i∈Ioc 0 cap,(r i).primeCounting := by
  classical
  let domain := (Ioc 0 cap).sigma (fun i=>candidates (r i))
  let value := fun a : (Σ _:ℕ,ℕ) => a.2 ^ a.1
  have image : domain.image value=(Ioc 0 x).filter IsPrimePow := by
    ext n
    constructor
    · intro h; obtain ⟨⟨k,p⟩,hp,rfl⟩:=mem_image.mp h
      obtain ⟨h,pr⟩:=mem_sigma.mp hp
      obtain ⟨hk,top⟩:=mem_Ioc.mp h
      obtain ⟨size,pp⟩:=mem_filter.mp pr
      have fit : p ≤ r k := Nat.le_of_lt_succ (mem_range.mp size)
      obtain ⟨low,high⟩:=bounds k hk top
      exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨pow_pos pp.pos _,(power_cut hk low high).mpr fit⟩,
        (isPrimePow_nat_iff _).mpr ⟨p,k,pp,hk,rfl⟩⟩
    · intro h
      obtain ⟨hx,pr⟩:=mem_filter.mp h
      obtain ⟨p,k,pp,hk,rfl⟩:=(isPrimePow_nat_iff n).mp pr
      have fit:=(mem_Ioc.mp hx).2
      have upto : k ≤ cap := by
        by_contra! above
        exact last.not_ge (((Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : cap+1 ≤ k)).trans
          (Nat.pow_le_pow_left pp.two_le _)).trans fit)
      obtain ⟨lower,upper⟩:=bounds k hk upto
      have bound:=(power_cut hk lower upper).mp fit
      exact mem_image.mpr ⟨⟨k,p⟩,mem_sigma.mpr ⟨mem_Ioc.mpr ⟨hk,upto⟩,
        mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le bound),pp⟩⟩,rfl⟩
  have inject : Set.InjOn value domain := by
    rintro ⟨k,p⟩ a ⟨j,q⟩ b eq
    obtain ⟨first,hp⟩:=mem_sigma.mp a
    obtain ⟨_,hq⟩:=mem_sigma.mp b
    obtain ⟨rfl,rfl⟩:=factor_unique (mem_filter.mp hp).2 (mem_filter.mp hq).2 (mem_Ioc.mp first).1 eq
    rfl
  change ((Ioc 0 x).filter IsPrimePow).card=_
  rw [←image,Finset.card_image_of_injOn inject,show domain=(Ioc 0 cap).sigma _ by rfl,card_sigma]
  exact sum_congr rfl fun i _=>(Nat.count_eq_card_filter_range _ _).symm

/-- After subtracting the first-power column, only prime counts through the square root remain. -/
theorem prime_and_higher {x cap : ℕ} (r : ℕ→ℕ) (one : 1 ≤ cap) (r1 : r 1=x)
    (last : x < 2^(cap+1)) (bounds : ∀ i, 0 < i → i ≤ cap → (r i)^i ≤ x ∧ x < (r i+1)^i) :
    primePowers x=x.primeCounting + ∑ i∈Ioc 1 cap,(r i).primeCounting := by
  rw [count_powers r last bounds,←Ioc_union_Ioc_eq_Ioc (by decide : 0 ≤ 1) one,
    sum_union (by apply disjoint_left.mpr;intro j h1 h2;have := mem_Ioc.mp h1;have := mem_Ioc.mp h2;omega)]
  simp [r1]
end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.prime_and_higher
