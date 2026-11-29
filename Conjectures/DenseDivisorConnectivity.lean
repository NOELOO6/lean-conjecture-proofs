module

public import Conjectures.DenseDivisorBands

/-! # The breaks between consecutive bands are exactly the divisor gaps -/
@[expose] public section
namespace Conjectures.DenseDivisors
open Finset

theorem rank_mono (n : ℕ) : Monotone (rank n) := by
  intro a b h
  exact Nat.add_le_add_left (card_le_card (fun _ hx => mem_filter.mpr ⟨(mem_filter.mp hx).1,(mem_filter.mp hx).2.trans h⟩)) 1

theorem left_mono {n d e : ℕ} (hd : d∈oddDiv n) (h : d<e) : leftEnd n d<leftEnd n e := by
  have hq := Nat.div_le_div_left (a:=n) h.le (Nat.pos_of_mem_divisors (mem_filter.mp hd).1)
  unfold leftEnd;omega

theorem end_comparison {n d e : ℕ} (hd : d∈oddDiv n) (he : e∈oddDiv n) :
    leftEnd n e<rightEnd n d ↔ e<2*(2^(n.factorization 2)*d) := by
  let v := 2^(n.factorization 2)
  let u := oddPart n
  have div {a : ℕ} (ha : a∈oddDiv n) : a∣u :=
    Nat.dvd_ordCompl_of_dvd_not_dvd (Nat.mem_divisors.mp (mem_filter.mp ha).1).1 (mem_filter.mp ha).2
  have dc := Nat.mul_div_cancel' (div hd)
  have ec := Nat.mul_div_cancel' (div he)
  have dp := Nat.pos_of_mem_divisors (mem_filter.mp hd).1
  have fp := Nat.pos_of_mem_divisors (mem_filter.mp (odd_partner_mem he)).1
  have cross : d*(u/d)=e*(u/e) := dc.trans ec.symm
  have fracle : u/d≤2*(v*(u/e)) ↔ e≤2*(v*d) := by
    rw [←mul_le_mul_iff_right₀ dp,cross,show d*(2*(v*(u/e)))=2*(v*d)*(u/e) by ring]
    exact mul_le_mul_iff_left₀ fp
  have rev := quot_pair (odd_partner_mem hd)
  rw [odd_invol hd] at rev
  unfold rightEnd leftEnd
  rw [quot_pair he,rev]
  change (e:ℤ)-2*((v*(u/e):ℕ):ℤ)< -(((u/d:ℕ):ℤ)-2*((v*d:ℕ):ℤ)) ↔ _
  constructor
  · intro h
    by_contra! hn
    have odd := (mem_filter.mp he).2
    have lt : 2*(v*d)<e := by dsimp [v];omega
    have f := mt fracle.mp (not_le.mpr lt)
    change ¬u/d≤2*(v*(u/e)) at f;omega
  · intro h
    have le := fracle.mpr h.le
    change e<2*(v*d) at h
    omega

theorem consecutive_bands {n d e : ℕ} (hd : d∈oddDiv n) (he : e∈oddDiv n)
    (hde : d<e) (adj : ∀ q∈oddDiv n,q≤d ∨ e≤q) :
    rank n d=rank n e ↔ leftEnd n e<rightEnd n d := by
  let v := 2^(n.factorization 2)
  rw [end_comparison hd he]
  have vm := scaled_mem n d (n.factorization 2) hd le_rfl
  have vr := rank_pow n d (n.factorization 2) hd le_rfl
  change rank n (v*d)=rank n d at vr
  have odd := (mem_filter.mp he).2
  constructor
  · intro same
    by_contra! nl
    have gt : 2*(v*d)<e := by dsimp [v];omega
    have cut : (v*d,e)∈cuts n := by
      refine mem_filter.mpr ⟨mem_product.mpr ⟨vm,(mem_filter.mp he).1⟩,gt,?_⟩
      intro x hx
      have pos := Nat.pos_of_mem_divisors hx
      have hm := Nat.mem_divisors.mp hx
      let q := x/2^(x.factorization 2)
      have hq : q∈oddDiv n := mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨(Nat.ordCompl_dvd x 2).trans hm.1,hm.2⟩,
        Nat.not_dvd_ordCompl Nat.prime_two pos.ne'⟩
      have ex : 2^(x.factorization 2)*q=x := Nat.ordProj_mul_ordCompl_eq_self x 2
      rcases adj q hq with le|le
      · left;rw [←ex];exact Nat.mul_le_mul (Nat.pow_le_pow_right (by decide)
          ((Nat.factorization_le_iff_dvd pos.ne' hm.2).mpr hm.1 2)) le
      · right;exact le.trans (Nat.le_of_dvd pos (Nat.ordCompl_dvd x 2))
    have incl : (cuts n).filter (fun p => p.2≤d) ⊂ (cuts n).filter (fun p => p.2≤e) := by
      apply ssubset_iff_subset_ne.mpr
      refine ⟨fun _ hx => mem_filter.mpr ⟨(mem_filter.mp hx).1,(mem_filter.mp hx).2.trans hde.le⟩,?_⟩
      intro eqn
      have mem : (v*d,e)∈(cuts n).filter (fun p => p.2≤e) := mem_filter.mpr ⟨cut,le_rfl⟩
      rw [←eqn] at mem
      exact hde.not_ge (mem_filter.mp mem).2
    have lt := card_lt_card incl;unfold rank at same;omega
  · intro h
    have up := rank_mono n (show e≤2*(v*d) from h.le)
    rw [rank_double n _ vm,vr] at up
    exact le_antisymm (rank_mono n hde.le) up

end Conjectures.DenseDivisors
