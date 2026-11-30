module
public import Sieve
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351 Finset Filter

theorem shifted_primes {m : ℕ} (hm : 0<m) (absent : ∀ i j,arr i j≠m) :
    ∃ R, ∀ r≥R, (col arr r 0+m).Prime ∧ 3≤col arr r 0 := by
  have inj : Function.Injective (fun i => arr i 0) := by
    intro i j h
    exact congrArg Prod.fst (injective (a₁:=(i,0)) (a₂:=(j,0)) h)
  obtain ⟨K,hK⟩ := eventually_atTop.mp (inj.nat_tendsto_atTop.eventually_gt_atTop m)
  refine ⟨max K 3,fun r hr => ?_⟩
  have big : m<arr r 0 := hK r (by omega)
  have low := col_lower (A:=arr) (r:=r) (c:=0) (t:=position r 0)
    (fun a b _ => admissible a b) (fun i hi => before (by omega))
  have C3 : 3≤col arr r 0 := by
    have : 3≤r := by omega
    nlinarith
  refine ⟨?_,C3⟩
  by_contra nonprime
  have cand : Eligible arr r 0 m :=
    ⟨hm,fun i j _ => absent i j,by omega,fun _ => ⟨by change 2≤col arr r 0+m;omega,nonprime⟩⟩
  exact big.not_ge ((least r 0).2 cand)

theorem small_if_odd_col {r : ℕ} (oddC : col arr r 0%2=1) (C3 : 3≤col arr r 0) :
    arr r 0≤2*r+1 := by
  classical
  let val := fun j : ℕ => 2*j+1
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
    have past : Past arr (position r 0) := fun a b _ => admissible a b
    have got := odd_eq_rep past hl (e ▸ odd)
    exact hn (mem_image.mpr ⟨i,mem_range.mpr ilt,got.symm.trans e⟩)
  have nc : ¬(col arr r 0+val j).Prime := by
    intro hp
    rcases hp.eq_two_or_odd with h|h <;> omega
  have cand : Eligible arr r 0 (val j) := ⟨by dsimp [val];omega,fm,by omega,
    fun _ => ⟨by change 2≤col arr r 0+val j;omega,nc⟩⟩
  exact ((least r 0).2 cand).trans (by dsimp [val];omega)

theorem no_even_tail (R : ℕ)
    (tail : ∀ r≥R, arr r 0%2=0 ∧ arr r 0≤2*r+1) : False := by
  classical
  let extra := fun j : ℕ => arr 0 (j+2)
  let L := (range (R+2)).sup extra + 1
  let cell (i : ℕ) : ℕ × ℕ := if i<L then (R+i,0) else (0,i-L+2)
  let g (i : ℕ) := arr (cell i).1 (cell i).2
  have bounds {i : ℕ} (hi : i<L+R+2) : g i%2=0 ∧ g i/2<R+L+1 := by
    by_cases h : i<L
    · obtain ⟨e,ub⟩ := tail (R+i) (by omega)
      simp only [g,cell,if_pos h]
      omega
    · have jlt : i-L<R+2 := by omega
      have ub := le_sup (f:=extra) (mem_range.mpr jlt)
      change arr 0 (i-L+2) ≤ (range (R+2)).sup extra at ub
      have past : Past arr (position 0 (i-L+2)+1) := fun a b _ => admissible a b
      have even : arr 0 (i-L+2)%2≠1 := fun odd => by
        have := odd_column past (Nat.lt_succ_self _) odd
        omega
      simp only [g,cell,if_neg h]
      dsimp [L] at *;omega
  let f := fun i : ℕ => g i/2
  have inj : Set.InjOn f (range (L+R+2)) := by
    intro i hi j hj e
    have ei := (bounds (mem_range.mp hi)).1
    have ej := (bounds (mem_range.mp hj)).1
    have eq : g i=g j := by change g i/2=g j/2 at e;omega
    have ecell := injective (a₁:=cell i) (a₂:=cell j) eq
    have hx := congrArg Prod.fst ecell
    have hy := congrArg Prod.snd ecell
    dsimp only [cell] at hx hy
    split_ifs at hx hy <;> simp_all <;> try omega
  have sub : (range (L+R+2)).image f ⊆ range (R+L+1) := by
    intro y hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
    exact mem_range.mpr (bounds (mem_range.mp hi)).2
  have impossible := card_le_card sub
  rw [card_image_of_injOn inj,card_range,card_range] at impossible
  omega

/-- Every positive even integer occurs in the array. -/
theorem all_even (m : ℕ) (hm : 0<m) (even : m%2=0) : ∃ r c, arr r c=m := by
  by_contra! absent
  obtain ⟨R,hR⟩ := shifted_primes hm absent
  apply no_even_tail R
  intro r hr
  obtain ⟨hp,hC⟩ := hR r hr
  obtain ⟨hq,hD⟩ := hR (r+1) (by omega)
  have curr := hp.eq_two_or_odd
  have next := hq.eq_two_or_odd
  rw [col_succ] at next hD
  have odd : col arr r 0%2=1 := by omega
  exact ⟨by omega,small_if_odd_col odd hC⟩
end PrimeArray
