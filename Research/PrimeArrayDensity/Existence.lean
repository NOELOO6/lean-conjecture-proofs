module
public import Column
public import Prefix
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351
theorem separate {r c : ℕ} (all : Past arr (position r c)) (hr : 0<r) (hc : 0<c) :
    row arr r c≠col arr r c := by
  by_cases c1 : c=1
  · subst c
    have er : row arr r 1=arr r 0 := by simp [row]
    rw [er]
    by_cases small : r<5
    · exact Prefix.small_col hr small
    have cheapBound := cheap (r:=r) (by omega) all ((before (by omega : r+0<r+1)).le)
    by_cases mid : r<12
    · have mono : col arr 5 1≤col arr r 1 :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega)) (by intros;omega)
      rw [Prefix.first_five] at mono
      omega
    obtain ⟨d,hd⟩ : ∃ d, r=12+d := ⟨r-12,by omega⟩
    have cheapBound := cheap (r:=r) (by omega) all ((before (by omega : r+0<r+1)).le)
    have low := col_lower (r:=r) (c:=1) all
      (fun i hi => before (by omega : i + 1 < r + 1))
    intro he
    rw [←he,hd] at low
    rw [hd] at cheapBound
    nlinarith [Nat.zero_le (d*d)]
  obtain ⟨j,rfl⟩ : ∃ j, c=j+2 := ⟨c-2,by omega⟩
  have prev : position r (j+1)<position r (j+2) := before (by omega)
  have ⟨hp,ho⟩ := row_prime all prev
  by_cases r1 : r=1
  · subst r
    have prev0 : position 0 (j+2)<position 1 (j+2) := before (by omega)
    have even : arr 0 (j+2)%2≠1 := fun odd => by have := odd_column all prev0 odd;omega
    intro eq
    rw [eq] at ho
    exact even (by simpa [col] using ho)
  · obtain ⟨i,rfl⟩ : ∃ i,r=i+2 := ⟨r-2,by omega⟩
    have prev0 : position (i+1) (j+2)<position (i+2) (j+2) := before (by omega)
    have notPrime := ((all _ _ prev0).2.2.2 (by omega)).2
    change ¬(col arr (i+1) (j+2)+arr (i+1) (j+2)).Prime at notPrime
    rw [←col_succ] at notPrime
    exact fun eq => notPrime (eq ▸ hp)

theorem admissible : ∀ r c, GoodAt arr r c := by
  suffices H : ∀ n, ∀ r c, position r c=n → GoodAt arr r c from fun r c => H _ r c rfl
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro r c he
    have past : Past arr (position r c) := fun i j h => ih _ (h.trans_eq he) i j rfl
    apply (greedy_at ?_).1
    apply (extend_at _ _ _).2
    by_cases hr : r=0
    · exact Or.inl hr
    by_cases hc : c=0
    · exact Or.inr (Or.inl hc)
    exact Or.inr (Or.inr (separate past (by omega) (by omega)))

theorem least (r c : ℕ) : IsLeast {m | Eligible arr r c m} (arr r c) :=
  greedy_at ⟨_,admissible r c⟩

theorem injective : Function.Injective (fun cell : ℕ × ℕ => arr cell.1 cell.2) := by
  rintro ⟨r,c⟩ ⟨i,j⟩ eq
  have all : Past arr (position r c+position i j+1) := fun a b _ => admissible a b
  obtain ⟨e,f⟩ := distinct all (by omega : position r c<_) (by omega : position i j<_) eq
  exact Prod.ext e f

theorem unique_array {A : ArrayFn} (hA : ∀ r c, IsLeast {m | Eligible A r c m} (A r c)) :
    A=arr := by
  suffices H : ∀ n r c, position r c=n → A r c=arr r c by
    funext r c;exact H _ r c rfl
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro r c he
    have ec := eligible_congr (A:=A) (B:=arr) (r:=r) (c:=c) (fun i j e => ih _ (e.trans_eq he) i j rfl)
    exact le_antisymm ((hA r c).2 ((ec _).mpr (least r c).1)) ((least r c).2 ((ec _).mp (hA r c).1))

end PrimeArray
