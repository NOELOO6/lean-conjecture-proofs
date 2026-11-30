import Conjectures.LightsObstruction

namespace LightsTable
open LightsBits LightsModFib LightsObstruction LightsRank Polynomial
open scoped Polynomial

structure Entry where
  dimension : ℕ
  mask : ℕ
  period : ℕ
  reject : ℕ
  doubleWitness : ℕ
deriving DecidableEq, Repr

def rows : List Entry := [
  ⟨2,6,6,0,8⟩,
  ⟨2,7,5,21,0⟩,
  ⟨4,18,30,126,0⟩,
  ⟨4,19,17,261,0⟩,
  ⟨4,20,12,40,0⟩,
  ⟨4,21,5,0,107⟩,
  ⟨6,106,102,1566,0⟩,
  ⟨6,107,10,273,0⟩,
  ⟨6,108,60,216,0⟩,
  ⟨6,109,63,991,0⟩,
  ⟨6,120,12,0,128⟩,
  ⟨6,121,85,367,0⟩,
  ⟨6,126,30,378,0⟩,
  ⟨6,127,63,889,0⟩,
  ⟨8,258,126,2838,0⟩,
  ⟨8,259,315,1801,0⟩,
  ⟨8,260,60,520,0⟩,
  ⟨8,261,17,0,4959⟩,
  ⟨8,272,24,544,0⟩,
  ⟨8,273,10,0,1911⟩,
  ⟨8,278,510,1890,0⟩,
  ⟨8,279,255,1893,0⟩,
  ⟨8,360,60,1560,0⟩,
  ⟨8,361,255,1567,0⟩,
  ⟨8,366,126,2242,0⟩,
  ⟨8,367,85,5441,0⟩,
  ⟨8,378,30,1638,0⟩,
  ⟨8,379,257,89141,0⟩,
  ⟨8,380,204,760,0⟩,
  ⟨8,381,315,1651,0⟩,
  ⟨10,1546,630,4662,0⟩,
  ⟨10,1547,341,57159,0⟩,
  ⟨10,1548,252,3096,0⟩,
  ⟨10,1549,170,4643,0⟩,
  ⟨10,1560,60,4680,0⟩,
  ⟨10,1561,33,57767,0⟩,
  ⟨10,1566,102,27586,0⟩,
  ⟨10,1567,255,4701,0⟩,
  ⟨10,1632,24,3264,0⟩,
  ⟨10,1633,1285,4903,0⟩,
  ⟨10,1638,30,0,4680⟩,
  ⟨10,1639,1071,14737,0⟩,
  ⟨10,1650,510,4958,0⟩,
  ⟨10,1651,315,14605,0⟩,
  ⟨10,1652,1020,3304,0⟩,
  ⟨10,1653,31,64381,0⟩,
  ⟨10,1800,204,31128,0⟩,
  ⟨10,1801,315,12627,0⟩,
  ⟨10,1806,630,5418,0⟩,
  ⟨10,1807,205,5421,0⟩,
  ⟨10,1818,1542,510142,0⟩,
  ⟨10,1819,85,5441,0⟩,
  ⟨10,1820,60,3640,0⟩,
  ⟨10,1821,1023,63689,0⟩,
  ⟨10,1890,510,5166,0⟩,
  ⟨10,1891,1025,5161,0⟩,
  ⟨10,1892,252,3784,0⟩,
  ⟨10,1893,255,5179,0⟩,
  ⟨10,1904,120,3808,0⟩,
  ⟨10,1905,1071,12827,0⟩,
  ⟨10,1910,510,5186,0⟩,
  ⟨10,1911,20,5189,0⟩]

/-- The only periods that survive at each dimension. -/
def allowed (d m : ℕ) : Bool :=
  [(2,6),(4,5),(6,12),(8,10),(8,17),(10,30)].contains (d,m)

def smallDimension (d : ℕ) : Bool := [2,4,6,8,10].contains d

def covered (u : ℕ) : Bool :=
  let s:=decode 11 u
  let d:=(degreeCode s).getD 0
  if smallDimension d && same (subst s varShift) s then
    rows.any (fun e => e.dimension==d && e.mask==u)
  else true

abbrev Valid (e : Entry) : Prop :=
  PeriodCheck (decode 11 e.mask) e.dimension e.period ∧
  (if e.reject=0 then
    allowed e.dimension e.period=true ∧ ObstructionCheck (decode 20 e.doubleWitness) e.dimension (2*e.period)
   else ObstructionCheck (decode 20 e.reject) e.dimension e.period)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem cover_verified : (List.range 2048).all covered=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem interaction_verified : ObstructionCheck (decode 20 4643) 8 170 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem all_verified : rows.all (fun e => decide (Valid e))=true := by decide +kernel

theorem classify (N d : ℕ) (deg : (common N).natDegree=d) (small : smallDimension d=true) :
    ∃ m, allowed d m=true ∧ m ∣ N ∧ ¬(2*m) ∣ N := by
  have ds : d=2 ∨ d=4 ∨ d=6 ∨ d=8 ∨ d=10 := by simpa [smallDimension] using small
  have nonzero : common N≠0 := by intro z; rw [z] at deg; simp at deg; omega
  obtain ⟨u,repr⟩ := represent (common N) (by omega)
  let s:=decode 11 u.val
  change poly s=common N at repr
  have sdeg : (poly s).natDegree=d := repr ▸ deg
  have top : (degreeCode s).getD 0=d := by
    cases eq : degreeCode s with
    | none => exact (nonzero (repr.symm.trans (poly_eq_zero_of_none eq))).elim
    | some k => simpa [eq] using (natDegree_of_some eq).symm.trans sdeg
  have fixed : same (subst s varShift) s=true := by
    apply (same_iff ..).mpr
    rw [poly_subst,poly_varShift,repr]
    exact common_invariant N
  have cov := List.all_eq_true.mp cover_verified u.val (List.mem_range.mpr u.isLt)
  change (if smallDimension ((degreeCode s).getD 0) && same (subst s varShift) s then _ else true)=true at cov
  rw [top,small,fixed] at cov
  obtain ⟨e,em,match_e⟩ := List.any_eq_true.mp cov
  obtain ⟨ed,eu⟩ : e.dimension=d ∧ e.mask=u.val := by simpa using match_e
  have val := of_decide_eq_true (List.all_eq_true.mp all_verified e em)
  obtain ⟨period,more⟩ := val
  have pdeg : (poly (decode 11 e.mask)).natDegree=e.dimension := by rw [eu,ed]; exact sdeg
  have div : e.period ∣ N := (period_sound pdeg period N).mp (by
    rw [eu]; change poly s ∣ _; rw [repr]; exact gcd_dvd_left _ _)
  rw [ed] at more
  by_cases skip : e.reject=0
  · rw [if_pos skip] at more
    exact ⟨e.period,more.1,div,obstruction_sound nonzero deg more.2⟩
  · rw [if_neg skip] at more
    exact (obstruction_sound nonzero deg more div).elim

theorem no_intersection (N : ℕ) (h : (common N).natDegree=8) : ¬170 ∣ N := by
  apply obstruction_sound _ h interaction_verified
  intro z; simp [z] at h

theorem size_factor {N m : ℕ} (hd : m ∣ N) (even : ¬(2*m) ∣ N) :
    ∃ k, Odd k ∧ N=m*k := by
  obtain ⟨k,hk⟩ := hd
  refine ⟨k,?_,hk⟩
  rcases Nat.even_or_odd k with ⟨t,ht⟩ | h
  · exact (even ⟨t,by rw [hk,ht]; ring⟩).elim
  · exact h

theorem five_cases (N : ℕ) :
  ((common N).natDegree=2 → ∃ k, Odd k ∧ N=6*k) ∧
  ((common N).natDegree=4 → ∃ k, Odd k ∧ N=5*k) ∧
  ((common N).natDegree=6 → ∃ k, Odd k ∧ N=12*k) ∧
  ((common N).natDegree=8 → (∃ k, Odd k ∧ N=10*k ∧ ¬17 ∣ N) ∨
    (∃ k, Odd k ∧ N=17*k ∧ ¬10 ∣ N)) ∧
  ((common N).natDegree=10 → ∃ k, Odd k ∧ N=30*k) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 2 h (by decide)
    have eq : m=6 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 4 h (by decide)
    have eq : m=5 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 6 h (by decide)
    have eq : m=12 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 8 h (by decide)
    have eq : m=10 ∨ m=17 := by simpa [allowed] using fit
    have no_both (a : 10 ∣ N) (b : 17 ∣ N) : False :=
      no_intersection N h (by simpa only [show Nat.lcm 10 17 = 170 by decide] using Nat.lcm_dvd a b)
    obtain ⟨k,hk,hN⟩ := size_factor hd ne
    rcases eq with rfl | rfl
    · exact Or.inl ⟨k,hk,hN,no_both hd⟩
    · exact Or.inr ⟨k,hk,hN,fun a => no_both a hd⟩
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 10 h (by decide)
    have eq : m=30 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne

#print axioms five_cases
end LightsTable
