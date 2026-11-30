module
public import Order
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351 Finset

/-- A prime gap of prescribed length arbitrarily far out, by the factorial construction. -/
theorem prime_gap (N d : ℕ) : ∃ a b : ℕ, N<a ∧ a.Prime ∧ a+d<b ∧ b.Prime ∧
    ∀ u, a<u → u<b → ¬u.Prime := by
  classical
  obtain ⟨p,hp,hp'⟩ := Nat.exists_infinite_primes (N+1)
  let L := (p+d+3).factorial
  have hL : p+d+3≤L := Nat.self_le_factorial _
  have nop (w : ℕ) (h1 : L+2≤w) (h2 : w≤L+d+2) : ¬w.Prime := by
    let t := w-L
    have ht : 2≤t := by dsimp [t];omega
    have hle : t≤p+d+3 := by dsimp [t];omega
    have dvd : t ∣ L := Nat.dvd_factorial (by omega) hle
    have eq : w=L+t := by dsimp [t];omega
    have divw : t∣w := eq ▸ dvd_add dvd (dvd_refl t)
    intro pw
    rcases (Nat.dvd_prime pw).mp divw with e|e <;> omega
  let ps := (range (L+2)).filter Nat.Prime
  have pm : p∈ps := mem_filter.mpr ⟨mem_range.mpr (by omega),hp'⟩
  let a := ps.max' ⟨p,pm⟩
  have ha : a∈ps := max'_mem _ _
  have pa : p≤a := le_max' _ _ pm
  obtain ⟨la,ap⟩ := mem_filter.mp ha
  have al : a<L+2 := mem_range.mp la
  have ex : ∃ x : ℕ, L+d+2<x ∧ x.Prime := by
    obtain ⟨x,hx,hp⟩ := Nat.exists_infinite_primes (L+d+3)
    exact ⟨x,by omega,hp⟩
  let b := Nat.find ex
  obtain ⟨bl,bp⟩ := Nat.find_spec ex
  change L+d+2<b at bl
  refine ⟨a,b,by omega,ap,by omega,bp,?_⟩
  intro u hu hub hup
  by_cases hsmall : u<L+2
  · have hm : u∈ps := mem_filter.mpr ⟨mem_range.mpr hsmall,hup⟩
    exact (Nat.not_le_of_lt hu) (le_max' _ _ hm)
  by_cases hmid : u≤L+d+2
  · exact nop u (by omega) hmid hup
  · exact (Nat.not_le_of_lt hub) (Nat.find_min' ex ⟨by omega,hup⟩)

/-- Distinct prefix sums admit arbitrarily large prime-row, composite-column choices. -/
theorem shifted_candidate (R C N : ℕ) (h : R≠C) : ∃ m : ℕ,
    N<m ∧ (R+m).Prime ∧ 2≤C+m ∧ ¬(C+m).Prime := by
  obtain ⟨a,b,lo,pa,gap,pb,hole⟩ := prime_gap (N+R+C+3) (R+C+1)
  by_cases e : R<C
  · refine ⟨a-R,by omega,?_,by omega,hole _ (by omega) (by omega)⟩
    rwa [show R+(a-R)=a by omega]
  · refine ⟨b-R,by omega,?_,by omega,hole _ (by omega) (by omega)⟩
    rwa [show R+(b-R)=b by omega]

def row (A : ArrayFn) (r c : ℕ) := (range c).sum (A r)
def col (A : ArrayFn) (r c : ℕ) := (range r).sum (fun i => A i c)

/-- At any cell, values from preceding positions are bounded. -/
theorem bound_past (A : ArrayFn) (r c : ℕ) : ∃ N, ∀ i j,
    position i j<position r c → A i j≤N := by
  let f := range (position r c+1)
  refine ⟨(f ×ˢ f).sup (fun z => A z.1 z.2),?_⟩
  intro i j lt
  have h := (base_ge (i+j)).trans (position_bounds i j).1
  exact le_sup (f:=fun z : ℕ × ℕ => A z.1 z.2)
    (mem_product.mpr ⟨mem_range.mpr (by omega),mem_range.mpr (by omega)⟩ : (i,j)∈f ×ˢ f)

theorem extend_at (A : ArrayFn) (r c : ℕ) :
    (∃ m, Eligible A r c m) ↔ (r=0 ∨ c=0 ∨ row A r c ≠ col A r c) := by
  classical
  obtain ⟨N,hN⟩ := bound_past A r c
  constructor
  · rintro ⟨m,_,_,hrow,hcol⟩
    by_cases hr : r=0
    · exact Or.inl hr
    by_cases hc : c=0
    · exact Or.inr (Or.inl hc)
    refine Or.inr (Or.inr ?_)
    intro eq
    have hp : (row A r c+m).Prime := hrow (by omega)
    rw [eq] at hp
    exact (hcol (by omega)).2 hp
  · rintro (rfl|rfl|neq)
    · obtain ⟨p,hp,pp⟩ := Nat.exists_infinite_primes (N+row A 0 c+1)
      refine ⟨p-row A 0 c,by omega,fun i j lt => ?_,fun _ => ?_,by omega⟩
      · have := hN i j lt;omega
      · change (row A 0 c+(p-row A 0 c)).Prime
        rwa [show row A 0 c+(p-row A 0 c)=p by omega]
    · let C := col A r 0
      let m := C+2*(N+2)
      refine ⟨m,by dsimp [m];omega,fun i j lt => ?_,by omega,fun _ => ?_⟩
      · have := hN i j lt;dsimp [m];omega
      · change 2≤C+m ∧ ¬(C+m).Prime
        have h : C+m=2*(C+N+2) := by dsimp [m];ring
        rw [h]
        exact ⟨by omega,by simp [Nat.prime_mul_iff]⟩
    · obtain ⟨m,hm,hp,big,hc⟩ := shifted_candidate _ _ N neq
      exact ⟨m,by omega,fun i j h => by have := hN i j h;omega,fun _ => hp,fun _ => ⟨big,hc⟩⟩

end PrimeArray
