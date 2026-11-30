import OMAStatements.S_oeis_a374445
import Mathlib

/-!
# A374445 and recurrent powers of two

Sudharsan Rajendiran formalized David James Sycamore’s sequence at https://oeis.org/A374445.
The greedy walk moves between disjoint sets of prime divisors whose union is an initial
segment of the primes. Their connected component containing 2 consists precisely of the
supports containing exactly one of 2 and 3. Recurrence of any one support propagates
through this component, since a permanently missed neighbor would force infinitely many
distinct next values below a fixed bound. The power-of-two condition is also necessary.
See LeftToSolve research note 628701 for the argument.
-/

open Finset Nat OMA.S_oeis_a374445
namespace PrimorialWalk

def Edge (S T : Finset ℕ) : Prop :=
  Disjoint S T ∧ ∃ k, S ∪ T = primesLE k

theorem Edge.symm {S T : Finset ℕ} (h : Edge S T) : Edge T S :=
  ⟨h.1.symm, by simpa only [Finset.union_comm] using h.2⟩

theorem edge_iff {x y : ℕ} (hx : 0 < x) (hy : 0 < y) :
    Edge x.primeFactors y.primeFactors ↔ x.Coprime y ∧ IsPrimorial (rad (x*y)) := by
  have hf : (rad (x*y)).primeFactors = x.primeFactors ∪ y.primeFactors := by
    rw [rad, Nat.primeFactors_prod (fun p hp => Nat.prime_of_mem_primeFactors hp),
      Nat.primeFactors_mul hx.ne' hy.ne']
  rw [Edge, Nat.disjoint_primeFactors hx.ne' hy.ne']
  constructor
  · rintro ⟨hc,k,hk⟩
    refine ⟨hc,k,?_⟩
    rw [rad,Nat.primeFactors_mul hx.ne' hy.ne',hk,primorial_eq_prod_primesLE]
  · rintro ⟨hc,k,hk⟩
    exact ⟨hc,k,by rw [← hf,← hk,primeFactors_primorial]⟩

def value (S : Finset ℕ) := ∏ p ∈ S, p

theorem value_pos {S : Finset ℕ} (hS : ∀ p ∈ S, p.Prime) : 0 < value S :=
  Finset.prod_pos (fun i hi => (hS i hi).pos)

theorem value_support {S : Finset ℕ} (hS : ∀ p ∈ S, p.Prime) :
    (value S).primeFactors = S := Nat.primeFactors_prod hS

theorem extend (x B : ℕ) (hx : 0 < x) :
    ∃ y, B < y ∧ x.Coprime y ∧ IsPrimorial (rad (x*y)) := by
  obtain ⟨q,hq,hpq⟩ := Nat.exists_infinite_primes (max x B + 1)
  let S := primesLE q \ x.primeFactors
  have hs : ∀ p ∈ S, p.Prime := fun p hp => prime_of_mem_primesLE (mem_sdiff.mp hp).1
  have hqS : q ∈ S := by
    refine mem_sdiff.mpr ⟨mem_primesLE.mpr ⟨le_rfl,hpq⟩,?_⟩
    intro h
    have := Nat.le_of_dvd hx (Nat.dvd_of_mem_primeFactors h)
    omega
  have hsub : x.primeFactors ⊆ primesLE q := by
    intro p hp
    exact mem_primesLE.mpr ⟨le_trans (Nat.le_of_dvd hx (Nat.dvd_of_mem_primeFactors hp)) (by omega),
      Nat.prime_of_mem_primeFactors hp⟩
  have hE : Edge x.primeFactors S := by
    exact ⟨Finset.disjoint_sdiff, q, Finset.union_sdiff_of_subset hsub⟩
  refine ⟨value S,?_,(edge_iff hx (value_pos hs)).mp (by rwa [value_support hs])⟩
  have hd : q ∣ value S := Finset.dvd_prod_of_mem (fun j : ℕ => j) hqS
  have := Nat.le_of_dvd (value_pos hs) hd
  omega

end PrimorialWalk
open Finset Nat OMA.S_oeis_a374445
namespace PrimorialWalk

noncomputable def b (n : ℕ) := (terms n).headD 0

theorem b_zero : b 0 = 1 := rfl
theorem b_succ (n : ℕ) : b (n+1) = next (terms n) := rfl

def cand (l : List ℕ) (x : ℕ) := 0 < x ∧ x ∉ l ∧ x.Coprime (l.headD 0) ∧
  IsPrimorial (rad (x * l.headD 0))

theorem step_spec {l : List ℕ} (h : 0 < l.headD 0) :
    IsLeast {x | cand l x} (next l) := by
  obtain ⟨y,hy,hc,he⟩ := extend (l.headD 0) l.sum h
  have hne : y ∉ l := fun hm => by have := List.single_le_sum (fun _ _ => Nat.zero_le _) _ hm; omega
  have hex : ({x | cand l x} : Set ℕ).Nonempty :=
    ⟨y,by exact ⟨by omega,hne,hc.symm,by simpa only [mul_comm y] using he⟩⟩
  exact ⟨Nat.sInf_mem hex,fun _ hx => Nat.sInf_le hx⟩

theorem b_pos (n : ℕ) : 0 < b n := by
  induction n with
  | zero => decide
  | succ n ih => exact (step_spec ih).1.1

theorem b_step (n : ℕ) : IsLeast {x | cand (terms n) x} (b (n+1)) := step_spec (b_pos n)

theorem mem_terms {x n : ℕ} : x ∈ terms n ↔ ∃ j ≤ n, b j = x := by
  induction n with
  | zero => simp [terms,b,eq_comm]
  | succ n ih =>
    change x ∈ b (n+1) :: terms n ↔ _
    rw [List.mem_cons,ih]
    constructor
    · rintro (he | ⟨j,hj,hb⟩)
      · exact ⟨n+1,le_rfl,he.symm⟩
      · exact ⟨j,by omega,hb⟩
    · rintro ⟨j,hj,hb⟩
      rcases Nat.eq_or_lt_of_le hj with rfl | hlt
      · exact Or.inl hb.symm
      · exact Or.inr ⟨j,by omega,hb⟩

theorem b_inj : Function.Injective b := by
  have hlt : ∀ i j, i < j → b i ≠ b j := by
    intro i j hij he
    cases j with
    | zero => omega
    | succ j =>
      exact (b_step j).1.2.1 (mem_terms.mpr ⟨i,by omega,he⟩)
  intro i j he
  rcases lt_trichotomy i j with h | h | h
  · exact False.elim (hlt _ _ h he)
  · exact h
  · exact False.elim (hlt _ _ h he.symm)

theorem b_escape (k : ℕ) : ∃ N, ∀ n ≥ N, k < b n := by
  have h : Filter.Tendsto b Filter.atTop Filter.atTop := by
    simpa only [Nat.cofinite_eq_atTop] using b_inj.tendsto_cofinite
  obtain ⟨N,hN⟩ := Filter.tendsto_atTop_atTop.mp h (k+1)
  exact ⟨N,fun n hn => hN n hn⟩

def Recurs (S : Finset ℕ) := ∀ N, ∃ n ≥ N, (b n).primeFactors = S

def HitProperty : Prop := ∀ {S : Finset ℕ}, Recurs S → ∀ {x : ℕ}, 0 < x →
    Edge S x.primeFactors → ∃ n, b n = x

theorem spread (hhit : HitProperty) {S T : Finset ℕ} (h : Recurs S) (he : Edge S T)
    (hp : ∀ p ∈ T, p.Prime) (ht : T.Nonempty) : Recurs T := by
  intro N
  let v := value T
  obtain ⟨p,hpT⟩ := ht
  have hq := (hp p hpT).two_le
  have hdiv : p ∣ v := Finset.dvd_prod_of_mem (fun i : ℕ => i) hpT
  have hv : 1 < v := by have := Nat.le_of_dvd (value_pos hp) hdiv; omega
  let e := (terms N).sum + 1
  have hepos : 0 < e := by dsimp [e];omega
  have hf : (v^e).primeFactors = T := by rw [Nat.primeFactors_pow _ hepos.ne',value_support hp]
  obtain ⟨n,hn⟩ := hhit h (pow_pos (by omega : 0 < v) _) (by rwa [hf])
  refine ⟨n,?_,by rwa [hn]⟩
  by_contra! hsmall
  have hm := (mem_terms (n:=N)).mpr ⟨n,by omega,hn⟩
  have hu := List.single_le_sum (fun _ _ => Nat.zero_le _) _ hm
  have hl := Nat.lt_pow_self hv (n:=e)
  dsimp [e] at hl hu
  omega

end PrimorialWalk
open Finset Nat OMA.S_oeis_a374445
namespace PrimorialWalk

def Good (S : Finset ℕ) : Prop := (2 ∈ S ∧ 3 ∉ S) ∨ (2 ∉ S ∧ 3 ∈ S)

theorem good_nonempty {S} (h : Good S) : S.Nonempty := by
  rcases h with h | h
  · exact ⟨_,h.1⟩
  · exact ⟨_,h.2⟩

theorem good_residues (x : ℕ) (hx : 0 < x) :
    Good x.primeFactors ↔ x%6 = 2 ∨ x%6 = 3 ∨ x%6 = 4 := by
  simp only [Good,Nat.mem_primeFactors_of_ne_zero hx.ne',Nat.prime_two,Nat.prime_three,true_and]
  omega

theorem good_other {S T : Finset ℕ} (hs : Good S) (ht : T.Nonempty) (he : Edge S T) :
    Good T := by
  obtain ⟨hd,k,hk⟩ := he
  have hk3 : 3 ≤ k := by
    by_contra! h
    have small {p : ℕ} (hm : p ∈ S ∪ T) : p = 2 := by
      rw [hk] at hm
      obtain ⟨hl,hpr⟩ := mem_primesLE.mp hm
      have := hpr.two_le
      omega
    obtain ⟨s,hS⟩ := good_nonempty hs
    obtain ⟨t,hT⟩ := ht
    have h1 := small (Finset.mem_union_left T hS)
    have h2 := small (Finset.mem_union_right S hT)
    exact (Finset.disjoint_left.mp hd) hS (by simpa [h1,h2] using hT)
  have h2 : 2 ∈ S ∪ T := hk ▸ mem_primesLE.mpr ⟨by omega,Nat.prime_two⟩
  have h3 : 3 ∈ S ∪ T := hk ▸ mem_primesLE.mpr ⟨hk3,Nat.prime_three⟩
  simp only [mem_union] at h2 h3
  have hd2 : 2 ∈ S → 2 ∉ T := fun h => Finset.disjoint_left.mp hd h
  have hd3 : 3 ∈ S → 3 ∉ T := fun h => Finset.disjoint_left.mp hd h
  rcases hs with h | h
  · exact Or.inr ⟨hd2 h.1,h3.resolve_left h.2⟩
  · exact Or.inl ⟨h2.resolve_left h.1,hd3 h.2⟩

theorem every_support (hhit : HitProperty) (hbase : Recurs {2}) (k : ℕ) (S : Finset ℕ)
    (hsub : S ⊆ primesLE k) (hs : Good S) : Recurs S := by
  induction k using Nat.strong_induction_on generalizing S with
  | h k ih =>
    have low : k ≤ 2 → S = {2} := by
      intro hk
      have hu (p : ℕ) (hp : p ∈ S) : p = 2 := by
        obtain ⟨hl,hpr⟩ := mem_primesLE.mp (hsub hp)
        have := hpr.two_le
        omega
      obtain ⟨p,hp⟩ := good_nonempty hs
      have he := hu p hp
      ext i
      simp only [mem_singleton]
      exact ⟨hu i,fun h => by simpa [h,he] using hp⟩
    by_cases hk : k ≤ 2
    · simpa only [low hk] using hbase
    by_cases hkS : k ∈ S
    · let T := primesLE k \ S
      have he : Edge S T := ⟨Finset.disjoint_sdiff,k,Finset.union_sdiff_of_subset hsub⟩
      have ht : T.Nonempty := by
        rcases hs with h | h
        · exact ⟨3,mem_sdiff.mpr ⟨mem_primesLE.mpr ⟨by omega,Nat.prime_three⟩,h.2⟩⟩
        · exact ⟨2,mem_sdiff.mpr ⟨mem_primesLE.mpr ⟨by omega,Nat.prime_two⟩,h.1⟩⟩
      have hsm : T ⊆ primesLE (k-1) := by
        intro q hq
        obtain ⟨hm,hn⟩ := mem_sdiff.mp hq
        obtain ⟨hl,hp⟩ := mem_primesLE.mp hm
        exact mem_primesLE.mpr ⟨by have : q ≠ k := fun h => hn (h ▸ hkS); omega,hp⟩
      exact spread hhit (ih (k-1) (by omega) T hsm (good_other hs ht he)) he.symm
        (fun _ hp => prime_of_mem_primesLE (hsub hp)) (good_nonempty hs)
    · apply ih (k-1) (by omega) S _ hs
      intro p hp
      obtain ⟨hl,hpr⟩ := mem_primesLE.mp (hsub hp)
      exact mem_primesLE.mpr ⟨by have : p ≠ k := fun e => hkS (e ▸ hp); omega,hpr⟩

end PrimorialWalk
open Finset Nat OMA.S_oeis_a374445
namespace PrimorialWalk

theorem b_one : b 1 = 2 := by
  have hcan : cand (terms 0) 2 := by
    change 0 < 2 ∧ 2 ∉ [1] ∧ Nat.Coprime 2 1 ∧ ∃ t, primorial t = rad (2*1)
    refine ⟨by decide,by decide,by decide,2,?_⟩
    simp [rad,Nat.prime_two.primeFactors]
  have hu := (b_step 0).2 hcan
  change b 1 ≤ 2 at hu
  have hp := b_pos 1
  have hm : b 1 ≠ 1 := fun h => (by
    have hc := b_inj (show b 1 = b 0 by rwa [b_zero])
    omega : False)
  omega

theorem b_large {n : ℕ} (hn : 0 < n) : 1 < b n := by
  have hp := b_pos n
  have hne : b n ≠ 1 := fun h => by
    have hc := b_inj (show b n = b 0 by rwa [b_zero])
    omega
  omega

theorem support_nonempty {x : ℕ} (h : 1 < x) : x.primeFactors.Nonempty := by
  obtain ⟨p,hp,hpd⟩ := Nat.exists_prime_and_dvd (n:=x) (by omega)
  exact ⟨p,(Nat.mem_primeFactors_of_ne_zero (by omega : x ≠ 0)).mpr ⟨hp,hpd⟩⟩

theorem b_good {n : ℕ} (hn : 0 < n) : Good (b n).primeFactors := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hp
    · rw [b_one,Nat.prime_two.primeFactors]
      exact Or.inl ⟨by decide,by decide⟩
    have hs := (b_step n).1
    have hedge := (edge_iff (b_pos (n+1)) (b_pos n)).mpr ⟨hs.2.2.1,hs.2.2.2⟩
    exact good_other (ih hp) (support_nonempty (b_large (by omega : 0 < n+1))) hedge.symm

theorem b_eq (n : ℕ) : a (n+1) = b n := by simp [a,b]

def VisitsTwo := ∀ N : ℕ, ∃ n ≥ N, ∃ e : ℕ, 0 < e ∧ a n = 2^e

theorem base_of_visits (h : VisitsTwo) : Recurs {2} := by
  intro N
  obtain ⟨n,hn,e,he,ha⟩ := h (N+1)
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  rw [b_eq] at ha
  exact ⟨j,by omega,by rw [ha,Nat.primeFactors_prime_pow he.ne' Nat.prime_two]⟩

theorem coverage (hhit : HitProperty) (hb : Recurs {2}) :
    Set.BijOn a {n : ℕ | 2 ≤ n} {x : ℕ | x%6 = 2 ∨ x%6 = 3 ∨ x%6 = 4} := by
  constructor
  · rintro n hn
    change 2 ≤ n at hn
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    rw [b_eq]
    exact (good_residues _ (b_pos j)).mp (b_good (by omega))
  constructor
  · rintro n hn m hm he
    change 2 ≤ n at hn
    change 2 ≤ m at hm
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : m ≠ 0)
    simp only [b_eq] at he
    rw [b_inj he]
  · rintro x hx
    change x%6 = 2 ∨ x%6 = 3 ∨ x%6 = 4 at hx
    have hl : 1 < x := by omega
    have hxg := (good_residues _ (by omega : 0 < x)).mpr hx
    obtain ⟨y,hy,hc,hr⟩ := extend x x (by omega)
    have he := (edge_iff (by omega : 0 < x) (by omega : 0 < y)).mpr ⟨hc,hr⟩
    have yg := good_other hxg (support_nonempty (by omega : 1 < y)) he
    have ys : y.primeFactors ⊆ primesLE y := fun p hp => mem_primesLE.mpr
      ⟨Nat.le_of_dvd (by omega) (Nat.dvd_of_mem_primeFactors hp),Nat.prime_of_mem_primeFactors hp⟩
    obtain ⟨j,hj⟩ := hhit (every_support hhit hb y _ ys yg) (by omega : 0 < x) he.symm
    have hpos : j ≠ 0 := by rintro rfl; rw [b_zero] at hj; omega
    exact ⟨j+1,by change 2 ≤ j+1;omega,by rwa [b_eq]⟩

theorem visits_of_coverage (ha : Set.SurjOn a {n : ℕ | 2 ≤ n}
    {x : ℕ | x%6 = 2 ∨ x%6 = 3 ∨ x%6 = 4}) : VisitsTwo := by
  intro N
  let e := (terms N).sum + 1
  have he : 0 < e := by dsimp [e];omega
  have hgood : Good (2^e).primeFactors := by
    rw [Nat.primeFactors_prime_pow he.ne' Nat.prime_two]
    exact Or.inl ⟨by decide,by decide⟩
  obtain ⟨m,hm,hv⟩ := ha ((good_residues _ (by positivity : 0 < 2^e)).mp hgood)
  change 2 ≤ m at hm
  refine ⟨m,?_,e,he,hv⟩
  by_contra! hsmall
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : m ≠ 0)
  rw [b_eq] at hv
  have hj := (mem_terms (n:=N)).mpr ⟨j,by omega,hv⟩
  have hu := List.single_le_sum (fun _ _ => Nat.zero_le _) _ hj
  have hl := Nat.lt_pow_self (by decide : 1 < 2) (n:=e)
  dsimp [e] at hu hl
  omega

end PrimorialWalk

namespace OMA.R_oeis_a374445_R1
open PrimorialWalk

/-- The orbit visits pure powers of two arbitrarily late. -/
def H1 : Prop := VisitsTwo

/-- Every positive value adjacent to an infinitely recurring prime support is selected. -/
def H2 : Prop := HitProperty

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a374445.main := by
  intro h1 h2
  exact coverage h2 (base_of_visits h1)

end OMA.R_oeis_a374445_R1
