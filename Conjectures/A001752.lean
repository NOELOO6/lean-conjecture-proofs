/-
A coefficient of Spezia’s characteristic polynomial

Which coefficient of the characteristic polynomial records the sequence, and how can it
be read from the matrix entries?

For the integer matrix with entry floor((j−i+1)/2), Stefano Spezia conjectured that the
absolute coefficient of degree n−2 in its characteristic polynomial equals a(n−3). The
proof expands the coefficient into principal minors of order two. Indices at distance d
contribute floor(d²/4), and exactly n−d such pairs occur. It also proves that the
resulting sequence has its original ordinary generating function 1/((1+x)(1−x)⁵).

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A001752.md
-/

import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

/-! Spezia’s coefficient is the sum of all principal minors of order two.
A pair of indices at distance d contributes floor(d²/4). The proposed
formalization by @eliayousf uses Hurt’s weighted sum for A001752.
https://github.com/lefttosolve2/open-math-agents/pull/2667 -/

namespace A001752
open Finset Matrix

/-- A001752, using Hurt's weighted sum formula from the OEIS entry. -/
def a (n : ℕ) : ℕ :=
  ∑ i ∈ Finset.range (n + 4), (n + 3 - i) * ((i ^ 2 / 2) / 2)

/-- The top-left square of Spezia's array described in A010751. -/
def speziaMatrix (n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => ((j.val : ℤ) - i.val + 1) / 2



private def weight (d : ℕ) := d^2 / 2 / 2

private theorem weight_eq (d : ℕ) :
    (weight d : ℤ) = -(((d:ℤ)+1)/2)*((1-(d:ℤ))/2) := by
  rcases Nat.even_or_odd d with ⟨j,rfl⟩ | ⟨j,rfl⟩
  · have hq : (j+j)^2 = 4*(j*j) := by ring
    have hw : weight (j+j) = j*j := by unfold weight; rw [hq]; omega
    rw [hw]
    push_cast
    have h₁ : ((j:ℤ)+j+1)/2=j := by omega
    have h₂ : (1-((j:ℤ)+j))/2= -j := by omega
    rw [h₁,h₂]
    ring
  · have hq : (2*j+1)^2 = 4*(j*(j+1))+1 := by ring
    have hw : weight (2*j+1) = j*(j+1) := by unfold weight; rw [hq]; omega
    rw [hw]
    push_cast
    have h₁ : (2*(j:ℤ)+1+1)/2=j+1 := by omega
    have h₂ : (1-(2*(j:ℤ)+1))/2= -j := by omega
    rw [h₁,h₂]
    ring

private def minor {n : ℕ} (s : Finset (Fin n)) : ℤ :=
  ((speziaMatrix n).submatrix (Subtype.val : s → Fin n) Subtype.val).det

private theorem minor_pair {n : ℕ} {i j : Fin n} (hij : i < j) :
    minor {i,j} = (weight (j.val-i.val) : ℤ) := by
  classical
  let f : Fin 2 → ({i,j} : Finset (Fin n)) :=
    ![⟨i,by simp⟩,⟨j,by simp⟩]
  have hf : Function.Bijective f := by
    constructor
    · intro x y h
      fin_cases x <;> fin_cases y <;> simp [f,Ne.symm hij.ne,hij.ne] at *
    · rintro ⟨x,hx⟩
      simp only [mem_insert,mem_singleton] at hx
      rcases hx with rfl | rfl
      · exact ⟨0,rfl⟩
      · exact ⟨1,rfl⟩
  let e := Equiv.ofBijective f hf
  rw [minor, ← Matrix.det_submatrix_equiv_self e, Matrix.det_fin_two]
  change speziaMatrix n i i * speziaMatrix n j j -
    speziaMatrix n i j * speziaMatrix n j i = _
  rw [weight_eq, Nat.cast_sub (Fin.le_iff_val_le_val.mp hij.le)]
  simp only [speziaMatrix,sub_self,zero_add]
  have hz : (1:ℤ)/2 = 0 := by decide
  rw [hz,zero_mul,zero_sub]
  have h : (i.val:ℤ)-j.val+1 = 1-((j.val:ℤ)-i.val) := by ring
  rw [h]; ring

/-- First choose the distance, then the left index. Distances run from 1 to n−1. -/
private def indices (n : ℕ) : Finset (Σ _ : ℕ, ℕ) :=
  (range n).sigma (fun k => range (n-(k+1)))

private theorem bounds {n : ℕ} {p : Σ _ : ℕ, ℕ} (hp : p ∈ indices n) :
    p.2+p.1+1 < n := by
  have h := mem_range.mp (mem_sigma.mp hp).2
  omega

private def left {n : ℕ} {p : Σ _ : ℕ, ℕ} (hp : p ∈ indices n) : Fin n :=
  ⟨p.2,by have := bounds hp; omega⟩

private def right {n : ℕ} {p : Σ _ : ℕ, ℕ} (hp : p ∈ indices n) : Fin n :=
  ⟨p.2+p.1+1,bounds hp⟩

private theorem ordered {n : ℕ} {p : Σ _ : ℕ, ℕ} (hp : p ∈ indices n) : left hp < right hp := by
  change p.2 < p.2+p.1+1
  omega

private theorem sum_minors (n : ℕ) :
    ∑ s ∈ (univ : Finset (Fin n)).powersetCard 2, minor s =
    ∑ k ∈ range n, (n-(k+1) : ℕ)*(weight (k+1) : ℤ) := by
  classical
  have hsum : ∑ p ∈ indices n, (weight (p.1+1) : ℤ) =
      ∑ s ∈ (univ : Finset (Fin n)).powersetCard 2, minor s := by
    apply sum_bij (fun p hp => {left hp,right hp})
    · intro p hp
      simp [mem_powersetCard,(ordered hp).ne]
    · intro p hp q hq he
      have hl : left hp = left hq ∨ left hp = right hq := by
        have h : left hp ∈ ({left hq,right hq} : Finset (Fin n)) := he ▸ by simp
        simpa using h
      have hr : right hp = left hq ∨ right hp = right hq := by
        have h : right hp ∈ ({left hq,right hq} : Finset (Fin n)) := he ▸ by simp
        simpa using h
      have h₁ := ordered hp
      have h₂ := ordered hq
      have hL : left hp = left hq := by rcases hl with h|h; exact h; rcases hr with g|g <;> order
      have hR : right hp = right hq := by rcases hr with h|h; exfalso; order; exact h
      have el := congrArg Fin.val hL
      have er := congrArg Fin.val hR
      simp only [left,right] at el er
      obtain ⟨a,b⟩ := p
      obtain ⟨c,d⟩ := q
      change b=d at el
      change b+a+1=d+c+1 at er
      have ef : a=c := by omega
      subst c; subst d; rfl
    · intro b hb₀
      obtain ⟨i,j,hne,hb⟩ := card_eq_two.mp (mem_powersetCard.mp hb₀).2
      wlog hij : i < j generalizing i j b
      · apply this b hb₀ j i hne.symm (by rw [hb,pair_comm]) (lt_of_le_of_ne (le_of_not_gt hij) hne.symm)
      let k := j.val-i.val-1
      have hk : k < n := by dsimp [k]; omega
      have hp : (⟨k,i.val⟩ : Σ _ : ℕ, ℕ) ∈ indices n := by
        simp only [indices,mem_sigma,mem_range]
        constructor <;> dsimp [k] <;> omega
      refine ⟨⟨k,i.val⟩,hp,?_⟩
      have hr : right hp = j := Fin.ext (by dsimp [right,k]; omega)
      rw [hr,hb]; rfl
    · intro p hp
      rw [minor_pair (ordered hp)]
      congr 2
      dsimp [left,right]; omega
  rw [← hsum,indices,sum_sigma]
  simp

theorem coefficient (n : ℕ) (hn : 2<n) :
    |(speziaMatrix n).charpoly.coeff (n-2)| = (a (n-3) : ℤ) := by
  have hm := Matrix.charpoly_coeff_eq_sum_minors (speziaMatrix n) 2 (by simpa using hn.le)
  simp only [Fintype.card_fin, neg_one_sq,one_mul] at hm
  change _ = ∑ s ∈ (univ : Finset (Fin n)).powersetCard 2, minor s at hm
  have hpos : 0 ≤ ∑ k ∈ range n, (n-(k+1) : ℕ)*(weight (k+1) : ℤ) :=
    sum_nonneg fun k _ => mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  rw [hm,sum_minors,abs_of_nonneg hpos]
  simp only [a,show n-3+4=n+1 by omega,show n-3+3=n by omega,
    Nat.cast_sum,Nat.cast_mul,weight]
  rw [sum_range_succ']
  simp


/-- The discrete double sum of the quarter-squares. -/
private def T (m : ℕ) : ℤ := ∑ i ∈ range (m+1), ((m:ℤ)-i)*weight i

private theorem term_eq (n : ℕ) : (a n : ℤ) = T (n+3) := by
  simp only [a,T,weight,Nat.cast_sum,Nat.cast_mul]
  apply sum_congr rfl
  intro i hi
  rw [Nat.cast_sub (by have := mem_range.mp hi; omega),Nat.cast_add,Nat.cast_ofNat]

private theorem T_step (m : ℕ) : T (m+1) = T m + ∑ i ∈ range (m+1), (weight i : ℤ) := by
  simp only [T,sum_range_succ (f := fun i => ((↑(m+1):ℤ)-i)*weight i) (m+1)]
  simp only [sub_self,zero_mul,add_zero,← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  push_cast
  ring

private theorem T_second (m : ℕ) : T (m+2)-2*T (m+1)+T m = weight (m+1) := by
  have h := T_step (m+1)
  rw [sum_range_succ] at h
  linear_combination h - T_step m

private theorem weight_four (m : ℕ) :
    (weight (m+4):ℤ)-2*weight (m+3)+2*weight (m+1)-weight m=0 := by
  have we (j : ℕ) : (weight (2*j):ℤ) = (j:ℤ)^2 := by
    have h : (2*j)^2 = 4*(j*j) := by ring
    have hw : weight (2*j) = j*j := by unfold weight; rw [h]; omega
    rw [hw,Nat.cast_mul,pow_two]
  have wo (j : ℕ) : (weight (2*j+1):ℤ) = (j:ℤ)*((j:ℤ)+1) := by
    have h : (2*j+1)^2 = 4*(j*(j+1))+1 := by ring
    have hw : weight (2*j+1) = j*(j+1) := by unfold weight; rw [h]; omega
    rw [hw,Nat.cast_mul,Nat.cast_add_one]
  rcases Nat.even_or_odd m with ⟨j,hj⟩ | ⟨j,rfl⟩
  · rw [show m=2*j by omega,show 2*j+4=2*(j+2) by omega,
      show 2*j+3=2*(j+1)+1 by omega,we,wo,wo,we]
    push_cast; ring
  · rw [show 2*j+1+4=2*(j+2)+1 by omega,show 2*j+1+3=2*(j+2) by omega,
      show 2*j+1+1=2*(j+1) by omega,wo,we,we,wo]
    push_cast; ring

private theorem difference (n : ℕ) :
    (a (n+6):ℤ)-4*a (n+5)+5*a (n+4)-5*a (n+2)+4*a (n+1)-a n=0 := by
  simp only [term_eq]
  linear_combination T_second (n+7) - 2*T_second (n+6) + 2*T_second (n+4) -
    T_second (n+3) + weight_four (n+4)

open PowerSeries
open scoped PowerSeries

/-- The original rational generating function, stated without a denominator. -/
theorem generating_function :
    (1+X)*(1-X)^5*(PowerSeries.mk fun n => (a n : ℤ)) = (1 : ℤ⟦X⟧) := by
  let F : ℤ⟦X⟧ := PowerSeries.mk fun n => (a n : ℤ)
  have h : F-C 4*(X*F)+C 5*(X^2*F)-C 5*(X^4*F)+C 4*(X^5*F)-X^6*F=1 := by
    ext n
    by_cases hn : n < 6
    · interval_cases n <;> simp only [map_sub,map_add,coeff_C_mul,coeff_X_pow_mul',
        coeff_succ_X_mul,F,coeff_mk,coeff_one] <;>
        norm_num [a,sum_range_succ,coeff_zero_eq_constantCoeff_apply]
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show 6 ≤ n by omega)
    rw [Nat.add_comm] at hk
    subst n
    have shift (i j : ℕ) (he : k+6=j+i) :
        coeff (k+6) (X^i*F) = coeff j F := he ▸ coeff_X_pow_mul F i j
    simp only [map_sub,map_add,coeff_C_mul,coeff_succ_X_mul,shift 2 (k+4) rfl,
      shift 4 (k+2) rfl,shift 5 (k+1) rfl,shift 6 k rfl,F,coeff_mk,coeff_one,
      Nat.succ_ne_zero,↓reduceIte]
    exact difference k
  change (1+X)*(1-X)^5*F=1
  simp only [map_ofNat] at h
  linear_combination h

#print axioms coefficient
#print axioms generating_function
end A001752
