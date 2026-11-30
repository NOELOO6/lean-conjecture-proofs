module
public import Extend
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351 Finset
def GoodAt (A : ArrayFn) (r c : ℕ) := Eligible A r c (A r c)
def Past (A : ArrayFn) (t : ℕ) := ∀ r c, position r c<t → GoodAt A r c

theorem distinct {A : ArrayFn} {t : ℕ} (all : Past A t) {i j r c : ℕ}
    (hij : position i j<t) (hrc : position r c<t) (he : A i j=A r c) :
    i=r ∧ j=c := by
  rcases lt_trichotomy (position i j) (position r c) with e|e|e
  · exact False.elim ((all _ _ hrc).2.1 i j e he)
  · exact position_injective e
  · exact False.elim ((all _ _ hij).2.1 r c e he.symm)

theorem row_succ (A : ArrayFn) (i j : ℕ) : row A i (j+1)=row A i j + A i j := Finset.sum_range_succ ..
theorem col_succ (A : ArrayFn) (i j : ℕ) : col A (i+1) j=col A i j+A i j := Finset.sum_range_succ ..

theorem row_prime {A : ArrayFn} {t r c : ℕ} (all : Past A t)
    (past : position r (c+1)<t) : (row A r (c+2)).Prime ∧ row A r (c+2)%2=1 := by
  have hp : (row A r (c+1)+A r (c+1)).Prime := (all _ _ past).2.2.1 (by omega)
  rw [←row_succ] at hp
  refine ⟨hp,(hp.eq_two_or_odd).resolve_left ?_⟩
  have cur := (all _ _ past).1
  have hp0 : position r 0<t := (before (show r+0<r+(c+1) by omega)).trans past
  have first := (all _ _ hp0).1
  have low : A r 0≤row A r (c+1) :=
    single_le_sum (f:=A r) (fun _ _ => Nat.zero_le _) (mem_range.mpr (by omega : 0<c+1))
  have diff : A r 0≠A r (c+1) := by
    intro e
    obtain ⟨_,h⟩ := distinct all hp0 past e;omega
  rw [row_succ];omega

theorem odd_column {A : ArrayFn} {t r c : ℕ} (all : Past A t)
    (past : position r c<t) (odd : A r c%2=1) : c≤1 := by
  by_contra! h
  obtain ⟨j,rfl⟩ : ∃ j,c=j+2 := ⟨c-2,by omega⟩
  have prev : position r (j+1)<t := (before (show r+(j+1)<r+(j+2) by omega)).trans past
  have h1 := (row_prime all prev).2
  have h2 := (row_prime (c:=j+1) all past).2
  rw [show j+1+2=(j+2)+1 by omega,row_succ] at h2
  omega

theorem unique_odd {A : ArrayFn} {t r j k : ℕ} (all : Past A t)
    (hj : position r j<t) (hk : position r k<t)
    (oj : A r j%2=1) (ok : A r k%2=1) : j=k := by
  have bj := odd_column all hj oj
  have bk := odd_column all hk ok
  by_contra neq
  have both : A r 0%2=1 ∧ A r 1%2=1 ∧ position r 1<t := by
    interval_cases j <;> interval_cases k <;> simp_all
  have sum := (row_prime (c:=0) all both.2.2).2
  simp [row,Finset.sum_range_succ] at sum
  omega

theorem lower_sum (xs : Finset ℕ) (pos : ∀ x∈xs, 0<x) :
    xs.card*(xs.card+1)≤2*∑ x ∈ xs,x := by
  induction xs using Finset.strongInductionOn
  rename_i s ih
  by_cases emp : s.Nonempty
  · let m := s.max' emp
    have hm : m∈s := max'_mem _ _
    have sub : s ⊆ Icc 1 m := fun x hx => mem_Icc.mpr ⟨pos x hx,le_max' _ _ hx⟩
    have le : s.card≤m := by simpa using card_le_card sub
    have old := ih (s.erase m) (erase_ssubset hm) (fun x hx => pos x (mem_of_mem_erase hx))
    have cards : (s.erase m).card+1=s.card := card_erase_add_one hm
    have sums := sum_erase_add (s:=s) (fun x : ℕ => x) hm
    rw [←cards] at le ⊢
    nlinarith
  · rw [not_nonempty_iff_eq_empty.mp emp];simp

theorem col_lower {A : ArrayFn} {r c t : ℕ} (all : Past A t)
    (prior : ∀ i<r, position i c<t) : r*(r+1)≤2*col A r c := by
  let f := fun i => A i c
  have inj : Set.InjOn f (range r) := by
    intro i hi j hj he
    exact (distinct all (prior i (mem_range.mp hi)) (prior j (mem_range.mp hj)) he).1
  have he := lower_sum ((range r).image f) (by
    intro x hx;obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    exact (all _ _ (prior i (mem_range.mp hi))).1)
  rwa [card_image_of_injOn inj,card_range,sum_image (fun i hi j hj e => inj hi hj e)] at he

end PrimeArray
