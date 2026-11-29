module

public import Conjectures.BinaryGreedyMatching
public import Mathlib.Data.Nat.Prime.Basic

/-! # Location of primes in Sycamore's sequence -/

@[expose] public section
namespace Conjectures.BinaryGreedy

private theorem first_weight (n : ℕ) (hn : 0 < n) :
    ∃ s, 0 < s ∧ wt s=wt n ∧ (∀ i, 0 < i → wt i=wt n → s ≤ i) := by
  let ex : ∃ i, 0 < i ∧ wt i=wt n := ⟨n,hn,rfl⟩
  classical
  exact ⟨Nat.find ex,(Nat.find_spec ex).1,(Nat.find_spec ex).2,
    fun i hi hw => Nat.find_min' ex ⟨hi,hw⟩⟩

theorem even_bound (u : ℕ) : a (2*u) ≤ 2*(2*u) := by
  classical
  let n:=2*u
  change a n ≤ 2*n
  by_contra! bad
  have hu : 0 < u := by
    by_contra! zero
    have : u=0 := by omega
    subst u;exact Nat.lt_irrefl 0 bad
  have hn : 0 < n := by dsimp [n];omega
  have nong : ¬PowTwo n := by
    intro h
    obtain ⟨k,e⟩:=Nat.exists_eq_succ_of_ne_zero hn.ne'
    have hp : PowTwo (k+1) := by simpa only [e] using h
    rw [e,fixed_power hp] at bad
    omega
  obtain ⟨s,hs,hw,first⟩:=first_weight n hn
  have us : s ≤ u := first u hu (wt_double u).symm
  have odd : ¬2∣s := by
    rintro ⟨v,eq⟩
    have vpos : 0 < v := by omega
    have smaller:=first v vpos (by rw [← wt_double v,← eq,hw])
    omega
  have sgt : 1 < s := by
    by_contra! le
    have eq : s=1 := by omega
    exact nong ((power_iff n).mpr (by rw [← hw,eq];decide))
  have fresh_s : ∀ k < s, a k≠2*s := by
    intro k hk eq
    have pos : 0 < k := by
      by_contra! z
      have : k=0 := by omega
      subst k
      change 0=2*s at eq
      omega
    have := first k pos (by rw [← weight_eq k,eq,wt_double,hw])
    omega
  have s2 : a s ≤ 2*s := greedy_le s (2*s) (Or.inr
    ⟨hs,by omega,by omega,(wt_double s).symm,by rwa [Nat.gcd_eq_left (dvd_mul_left _ _)]⟩) fresh_s
  have early : a s < n := by
    dsimp [n] at *
    by_contra! ge
    have eq : a s=2*u := by omega
    have small:=involutive s
    rw [eq] at small
    omega
  let T:=(Finset.range n).filter (fun i => 0 < i ∧ wt i=wt n)
  let S:=insert n T
  let A:=S.image (fun i => 2*i)
  let B:=insert n (T.image a)
  have inc : A ⊆ B := by
    intro v hv
    obtain ⟨i,hi,rfl⟩:=Finset.mem_image.mp hv
    have props : 0 < i ∧ i ≤ n ∧ wt i=wt n := by
      rcases Finset.mem_insert.mp hi with eq|ht
      · simpa only [eq] using (show 0 < n ∧ n ≤ n ∧ wt n=wt n from ⟨hn,le_rfl,rfl⟩)
      · obtain ⟨hr,hpos,hw'⟩:=Finset.mem_filter.mp ht
        exact ⟨hpos,(Finset.mem_range.mp hr).le,hw'⟩
    obtain ⟨hip,hin,hiw⟩:=props
    by_cases eq : 2*i=n
    · exact Finset.mem_insert.mpr (Or.inl eq)
    · by_contra miss
      have avail : ∀ k < n, a k≠2*i := by
        intro k hk e
        apply miss
        apply Finset.mem_insert_of_mem
        refine Finset.mem_image.mpr ⟨k,Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hk,?_,?_⟩,e⟩
        · by_contra! z
          have : k=0 := by omega
          subst k;change 0=2*i at e;omega
        · rw [← weight_eq k,e,wt_double,hiw]
      have gcdge : 2 ≤ Nat.gcd n (2*i) := Nat.le_of_dvd
        (Nat.gcd_pos_of_pos_left _ hn) (Nat.dvd_gcd ⟨u,rfl⟩ ⟨i,rfl⟩)
      have le:=greedy_le n (2*i) (Or.inr
        ⟨hn,by omega,Ne.symm eq,hiw.symm.trans (wt_double i).symm,gcdge⟩) avail
      omega
  have sin : s∈B := by
    apply Finset.mem_insert_of_mem
    exact Finset.mem_image.mpr ⟨a s,Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr early,positive hs,(weight_eq s).trans hw⟩,involutive s⟩
  have sout : s∉A := by
    intro h
    obtain ⟨i,_,eq⟩:=Finset.mem_image.mp h
    exact odd ⟨i,eq.symm⟩
  have strict := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
    ⟨inc,fun eq => sout (eq ▸ sin)⟩)
  have ca : A.card=T.card+1 := by
    rw [Finset.card_image_of_injective _ (by intro x y e;dsimp at e;omega : Function.Injective (fun i : ℕ => 2*i))]
    exact Finset.card_insert_of_notMem (by simp [T])
  have cb : B.card ≤ T.card+1 := (Finset.card_insert_le _ _).trans
    (Nat.add_le_add_right Finset.card_image_le _)
  omega

end Conjectures.BinaryGreedy
