module
public import Rows
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351 Finset

def oddRep (A : ArrayFn) (i : ℕ) := if A i 0%2=1 then A i 0 else A i 1

theorem odd_eq_rep {A : ArrayFn} {t i j : ℕ} (all : Past A t) (past : position i j<t)
    (odd : A i j%2=1) : A i j=oddRep A i := by
  have hc := odd_column all past odd
  interval_cases j
  · simp [oddRep,odd]
  · have z : position i 0<t := (before (show i + 0 < i + 1 by omega)).trans past
    have ne : A i 0%2≠1 := fun eq => by have := unique_odd all z past eq odd;omega
    simp [oddRep,ne]

private def start (C : ℕ) := if C%3=0 then 3 else if C%3=1 then 5 else 1

theorem cheap {r t : ℕ} (big : 2≤r) (all : Past arr t) (incl : position r 0≤t) :
    arr r 0 ≤ 6*r+5 := by
  classical
  let C := col arr r 0
  let val := fun j => start C+6*j
  have sd : 1≤start C ∧ start C≤5 ∧ start C%2=1 ∧ (C+start C)%3=0 := by
    unfold start
    split
    · omega
    · split <;> omega
  let S := (range r).image (oddRep arr)
  let B := (range (r+1)).image val
  have bs : B.card=r+1 := by
    change ((range (r+1)).image val).card=_
    rw [card_image_of_injective _ (by intro i j h;dsimp [val] at h;omega),card_range]
  have ss : S.card≤r := by simpa [S] using (card_image_le (s:=range r) (f:=oddRep arr))
  obtain ⟨m,hm,hn⟩ := exists_mem_notMem_of_card_lt_card (s:=S) (t:=B) (by omega)
  obtain ⟨j,hj,rfl⟩ := mem_image.mp hm
  have jlt := mem_range.mp hj
  have odd : val j%2=1 := by dsimp [val];omega
  have fm : ∀ i k, position i k<position r 0 → arr i k≠val j := by
    intro i k hl e
    have ilt : i<r := by
      by_contra! inge
      by_cases eq : i+k=r
      · have ir : i=r := by omega
        have kz : k=0 := by omega
        subst i;subst k;omega
      · have := before (r:=i) (c:=k) (i:=r) (j:=0) (by omega)
        omega
    have got := odd_eq_rep all (lt_of_lt_of_le hl incl) (e ▸ odd)
    exact hn (mem_image.mpr ⟨i,mem_range.mpr ilt,got.symm.trans e⟩)
  have p0 (i : ℕ) (hi : i<r) : position i 0<t := (before (by omega : i+0<r+0)).trans_le incl
  have low := col_lower all p0
  change r*(r+1)≤2*C at low
  have C3 : 3≤C := by nlinarith
  have dvd : 3 ∣ C+val j := Nat.dvd_of_mod_eq_zero (by dsimp [val];omega)
  have composite : ¬(C+val j).Prime := by
    intro hp
    rcases (Nat.dvd_prime hp).mp dvd with e|e <;> dsimp [val] at * <;> omega
  have cand : Eligible arr r 0 (val j) :=
    ⟨by dsimp [val];omega,fm,by omega,fun _ => ⟨by change 2≤C+val j; dsimp [val];omega,composite⟩⟩
  rw [greedy_eq]
  exact (Nat.sInf_le cand).trans (by dsimp [val];omega)

end PrimeArray
