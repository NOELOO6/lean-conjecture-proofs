module
public import Convex
public import EulerDensity
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351 Finset Filter

/-- A uniform sieve for translated intervals beyond the interval length. -/
theorem translated_bound (k : ℕ) : ∃ E, ∀ n≥E, ∀ C>n,
    k*((range n).filter (fun x => (C+x).Prime)).card≤n := by
  classical
  obtain ⟨s,hs⟩ := Density.thin_period k
  refine ⟨Density.period s,fun n hn C hC => ?_⟩
  let hit := fun x => x<n ∧ (C+x).Prime
  let a (p : Nat.Primes) : Fin p.val := if h : n<p.val then ⟨n,h⟩ else
    ⟨(p.val-C%p.val)%p.val,Nat.mod_lt _ p.prop.pos⟩
  have avoid (x : ℕ) (hx : hit x) (p : Nat.Primes) : x%p.val≠(a p).val := by
    obtain ⟨lt,prime⟩ := hx
    unfold a
    split_ifs with h
    · simp only [Nat.mod_eq_of_lt (lt.trans h)]
      omega
    · intro e
      have rem := Nat.mod_lt C p.prop.pos
      have dv : p.val ∣ C+x := by
        apply Nat.dvd_of_mod_eq_zero
        rw [Nat.add_mod,e]
        by_cases hz : C%p.val=0
        · simp [hz]
        · simp only [Nat.mod_eq_of_lt (by omega : p.val-C%p.val<p.val),
             Nat.add_sub_of_le rem.le,Nat.mod_self]
      rcases (Nat.dvd_prime prime).mp dv with eq|eq
      · have := p.prop.two_le;omega
      · omega
  have cnt := @Density.count s a hit (fun x => inferInstance) avoid n
  have filters : (range n).filter hit=(range n).filter (fun x => (C+x).Prime) := by ext x;simp [hit]
  rw [filters] at cnt
  let q := n/Density.period s
  have pos : 0<Density.period s := prod_pos (fun p _ => p.prop.pos)
  have one : 1≤q := (Nat.le_div_iff_mul_le pos).mpr (by simpa using hn)
  calc k*((range n).filter (fun x => (C+x).Prime)).card
    _ ≤ k*((q+1)*Density.allowed s) := Nat.mul_le_mul_left _ cnt
    _ ≤ k*((q+q)*Density.allowed s) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (by omega))
    _ = q*(2*k*Density.allowed s) := by ring
    _ ≤ q*Density.period s := Nat.mul_le_mul_left _ hs
    _ ≤ n := Nat.div_mul_le_self ..

theorem odd_or_prime (r : ℕ) (r3 : 3≤r) :
    arr r 0/2 ≤ r+((range (arr r 0)).filter (fun x => (col arr r 0+x).Prime)).card := by
  classical
  let e := arr r 0
  let C := col arr r 0
  let B := (range (e/2)).image (fun j => 2*j+1)
  let S := (range r).image (oddRep arr)
  let P := (range e).filter (fun x => (C+x).Prime)
  have bs : B.card=e/2 := by
    dsimp [B]
    rw [card_image_of_injective _ (by intro i j h;dsimp at h;omega),card_range]
  have ss : S.card≤r := by simpa [S] using (card_image_le (s:=range r) (f:=oddRep arr))
  have sub : B⊆S∪P := by
    intro x hx
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hx
    have jl := mem_range.mp hj
    have lt : 2*j+1<e := by omega
    by_cases used : ∃ i k, position i k<position r 0 ∧ arr i k=2*j+1
    · obtain ⟨i,k,hl,eq⟩ := used
      have ilt : i<r := by
        by_contra! inge
        by_cases eq : i+k=r
        · have ir : i=r := by omega
          have kz : k=0 := by omega
          subst i;subst k;omega
        · have := before (r:=i) (c:=k) (i:=r) (j:=0) (by omega)
          omega
      have all : Past arr (position r 0) := fun a b _ => admissible a b
      have rep := odd_eq_rep all hl (by rw [eq];omega)
      exact mem_union_left _ (mem_image.mpr ⟨i,mem_range.mpr ilt,rep.symm.trans eq⟩)
    · apply mem_union_right
      apply mem_filter.mpr
      refine ⟨mem_range.mpr lt,?_⟩
      by_contra! nonprime
      have cand : Eligible arr r 0 (2*j+1) := ⟨by omega,
        fun i k hl eq => used ⟨i,k,hl,eq⟩,by omega,fun _ => ⟨?_,nonprime⟩⟩
      · exact lt.not_ge ((least r 0).2 cand)
      · change 2≤col arr r 0+(2*j+1)
        have low := col_lower (r:=r) (c:=0) (t:=position r 0) (A:=arr)
          (fun i k _ => admissible i k) (fun i hi => before (by omega))
        nlinarith
  have cnt := (card_le_card sub).trans (card_union_le S P)
  rw [bs] at cnt
  exact cnt.trans (Nat.add_le_add_right ss _)

theorem first_column_rate (k : ℕ) : ∃ R, ∀ r≥R, k*arr r 0≤(2*k+1)*r := by
  obtain ⟨E,hE⟩ := translated_bound (32*k)
  have inj : Function.Injective (fun r => arr r 0) := by
    intro r s eq;exact congrArg Prod.fst (injective (a₁:=(r,0)) (a₂:=(s,0)) eq)
  obtain ⟨L,hL⟩ := eventually_atTop.mp (inj.nat_tendsto_atTop.eventually_gt_atTop E)
  refine ⟨max (max L 20) (2*k),fun r hr => ?_⟩
  have r20 : 20≤r := by omega
  have kr : 2*k≤r := by omega
  have eE := hL r (by omega)
  have cheapB := cheap (r:=r) (t:=position r 0) (by omega) (fun i j _ => admissible i j) le_rfl
  have low := col_lower (r:=r) (c:=0) (t:=position r 0) (A:=arr)
    (fun i j _ => admissible i j) (fun i hi => before (by omega))
  have ec : arr r 0<col arr r 0 := by
    nlinarith [Nat.mul_le_mul_left r r20]
  have hb := hE (arr r 0) eE.le (col arr r 0) ec
  have odd := odd_or_prime r (by omega)
  have factor := Nat.mul_le_mul_left (2*k) odd
  have ea : arr r 0≤ 2*(arr r 0/2)+1 := by omega
  have mult := Nat.mul_le_mul_left k ea
  nlinarith
end PrimeArray
