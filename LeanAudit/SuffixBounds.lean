import LucasOddTarget
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
namespace Conjectures.LucasOdd
open Finset OMA.S_oeis_a399306
open scoped goldenRatio

private theorem stable {u : ℝ} (hu : -1 < u ∧ u < φ) : -1 < ψ*u ∧ ψ*u < φ := by
  have hl := mul_lt_mul_of_neg_left hu.2 Real.goldenConj_neg
  have hh := mul_lt_mul_of_neg_left hu.1 Real.goldenConj_neg
  constructor <;> nlinarith [Real.goldenRatio_mul_goldenConj, Real.goldenRatio_add_goldenConj]
private theorem stable_pow (d : ℕ) {u : ℝ} (hu : -1 < u ∧ u < φ) : -1 < ψ^d*u ∧ ψ^d*u < φ := by
  induction d with
  | zero => simpa using hu
  | succ d ih => simpa [pow_succ',mul_assoc] using stable ih

private theorem tail_bound (S : Finset ℕ) (k : ℕ) (hk : ∀ i∈S,k ≤ i) :
    ∃ u : ℝ, (-1 < u ∧ u < φ) ∧ (∑ i ∈ S,ψ^i)=ψ^k*u := by
  induction S using Finset.induction_on_min generalizing k with
  | empty => exact ⟨0,⟨by norm_num,Real.goldenRatio_pos⟩,by simp⟩
  | insert a S ha ih =>
    obtain ⟨v,hv,he⟩:=ih (a+1) (fun i hi => ha i hi)
    have hka := hk a (by simp)
    obtain ⟨d,rfl⟩:=Nat.exists_eq_add_of_le hka
    have hl:=mul_lt_mul_of_neg_left hv.2 Real.goldenConj_neg
    have hh:=mul_lt_mul_of_neg_left hv.1 Real.goldenConj_neg
    have hb : -1 < 1+ψ*v ∧ 1+ψ*v < φ := by
      constructor <;> nlinarith [Real.goldenRatio_mul_goldenConj,Real.goldenRatio_add_goldenConj]
    refine ⟨ψ^d*(1+ψ*v),stable_pow d hb,?_⟩
    rw [Finset.sum_insert (fun h => (lt_irrefl _ (ha _ h))),he,pow_succ,pow_add]; ring

private theorem lucas_trace (i : ℕ) :
    (lucas i : ℝ)=Real.sqrt 5*Nat.fib i+2*ψ^i := by
  induction i using Nat.twoStepInduction with
  | zero => simp [lucas]
  | one => simp [lucas,Real.goldenConj]; ring
  | more i hi hj =>
    rw [lucas,Nat.fib_add_two,pow_add ψ i 2,Real.goldenConj_sq]
    push_cast; rw [hi,hj,pow_succ]; ring

private theorem lucas_par (i : ℕ) : lucas i%2=Nat.fib i%2 := by
  induction i using Nat.twoStepInduction with
  | zero => decide
  | one => decide
  | more i h1 h2 =>
    rw [lucas,Nat.fib_add_two,Nat.add_mod,Nat.add_mod (Nat.fib i),h1,h2,Nat.add_comm (Nat.fib (i+1)%2)]

private theorem sum_par (S : Finset ℕ) : (∑ i ∈ S,lucas i)%2=(∑ i ∈ S,Nat.fib i)%2 := by
  induction S using Finset.induction with
  | empty => simp
  | insert x S h ih =>
    rw [sum_insert h,sum_insert h,Nat.add_mod,Nat.add_mod (Nat.fib x),lucas_par,ih]

private theorem numeric : (2.236:ℝ) < Real.sqrt 5 ∧ Real.sqrt 5 < 2.237 := by
  constructor
  · apply Real.lt_sqrt_of_sq_lt; norm_num
  · apply (Real.sqrt_lt (by norm_num) (by norm_num)).2; norm_num

private theorem certify (n d : ℕ) (H : 0 < (n:ℝ)+1-Real.sqrt 5*d ∧ (n:ℝ)+1-Real.sqrt 5*d < 7/4) :
    5*d^2 < (n+1)^2 ∧ (n+1)^2 < 5*d^2+8*d+4 := by
  have hs:=Real.sq_sqrt (by norm_num : 0 ≤ (5:ℝ))
  have hpos : 0 ≤ Real.sqrt 5*(d:ℝ) := by positivity
  have ha : (Real.sqrt 5*(d:ℝ))^2 < ((n:ℝ)+1)^2 := by
    apply sq_lt_sq' <;> linarith
  have hb : ((n:ℝ)+1)^2 < (Real.sqrt 5*(d:ℝ)+7/4)^2 := by
    apply sq_lt_sq' <;> linarith
  have hc:=mul_le_mul_of_nonneg_right (le_of_lt numeric.2) (Nat.cast_nonneg d : 0 ≤ (d:ℝ))
  have hh : (Real.sqrt 5*(d:ℝ))^2=5*(d:ℝ)^2 := by rw [mul_pow,hs]
  constructor
  · exact_mod_cast (hh ▸ ha)
  · have hsq : (Real.sqrt 5*(d:ℝ)+7/4)^2 = 5*(d:ℝ)^2+7/2*(Real.sqrt 5*d)+49/16 := by
      calc
        _ = (Real.sqrt 5*(d:ℝ))^2+7/2*(Real.sqrt 5*d)+49/16 := by ring
        _ = _ := by rw [hh]
    rw [hsq] at hb
    exact_mod_cast (show ((n:ℝ)+1)^2 < 5*(d:ℝ)^2+8*d+4 by linarith [show (0:ℝ) ≤ d from Nat.cast_nonneg d])

theorem suffix_test {n : ℕ} (H : InA399306 n) :
    ∃ d : ℕ, d ≤ n ∧ (n+1)%2=d%2 ∧ 5*d^2 < (n+1)^2 ∧ (n+1)^2 < 5*d^2+8*d+4 := by
  obtain ⟨S,⟨hs,hn,h02⟩,hf⟩:=H
  let t := ∑ i ∈ S,Nat.fib i
  have ht : n%2=t%2 := by simpa [t,hs] using sum_par S
  have htrace : (n:ℝ)=Real.sqrt 5*(t:ℝ)+2*∑ i ∈ S,ψ^i := by
    rw [←hs]; dsimp [t]; push_cast; simp_rw [lucas_trace]
    rw [sum_add_distrib,←mul_sum,←mul_sum]
  have hψ := Real.goldenConj_sq
  have hφ := Real.goldenRatio_add_goldenConj
  have hprod := Real.goldenRatio_mul_goldenConj
  have hroot := Real.goldenRatio_sub_goldenConj
  have ht3 : ψ^3=2*ψ+1 := by calc
    _ = ψ^2*ψ := by ring
    _ = _ := by rw [hψ]; nlinarith [hψ]
  have ht5 : ψ^5=5*ψ+3 := by calc
    _ = ψ^3*ψ^2 := by ring
    _ = _ := by rw [ht3,hψ]; nlinarith [hψ]
  have neg3 : ψ^3 < 0 := by rw [ht3]; linarith [numeric.1]
  have neg5 : ψ^5 < 0 := by rw [ht5]; linarith [numeric.1]
  rcases hf with h0|⟨h3,h2,h1,h0⟩
  · let V:=S.erase 0
    obtain ⟨u,hu,he⟩:=tail_bound V 3 (by
      intro i hi
      obtain ⟨hne,hi⟩:=mem_erase.mp hi
      have h1:=hn 0 h0
      by_contra! h
      have : i=0 ∨ i=1 ∨ i=2 := by omega
      rcases this with rfl|rfl|rfl
      · contradiction
      · exact h1 hi
      · exact h02 ⟨h0,hi⟩)
    have hz := Finset.add_sum_erase S (fun i => ψ^i) h0
    change ψ^0+(∑ i ∈ V, ψ^i)=_ at hz
    rw [←hz,he,pow_zero] at htrace
    have low:=mul_lt_mul_of_neg_left hu.2 neg3
    have high:=mul_lt_mul_of_neg_left hu.1 neg3
    have eh : 0 < (n:ℝ)+1-Real.sqrt 5*((t+1:ℕ):ℝ) ∧ (n:ℝ)+1-Real.sqrt 5*((t+1:ℕ):ℝ) < 7/4 := by
      push_cast
      have pe : ψ^3*φ= -(ψ+1) := by rw [ht3]; nlinarith [hprod,hφ]
      rw [pe] at low
      have high' : ψ^3*u < -(2*ψ+1) := calc
        _ < ψ^3*(-1) := high
        _ = _ := by rw [ht3]; ring
      constructor <;> linarith [numeric.1,numeric.2]
    refine ⟨t+1,?_,by omega,certify _ _ eh⟩
    by_contra! hh
    have hnt : (n:ℝ)+1 ≤ t+1 := by exact_mod_cast (show n+1 ≤ t+1 by omega)
    have hmul:=mul_le_mul_of_nonneg_right (le_of_lt (show (1:ℝ) < Real.sqrt 5 by linarith [numeric.1])) (show (0:ℝ) ≤ t+1 by positivity)
    push_cast at eh; linarith [eh.1]
  · let V:=(S.erase 1).erase 3
    obtain ⟨u,hu,he⟩:=tail_bound V 5 (by
      intro i hi
      obtain ⟨h3',hi⟩:=mem_erase.mp hi
      obtain ⟨h1',hi⟩:=mem_erase.mp hi
      have h4:=hn 3 h3
      by_contra! h
      have : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
      rcases this with rfl|rfl|rfl|rfl|rfl <;> contradiction)
    have h3' : 3∈S.erase 1 := mem_erase.mpr ⟨by decide,h3⟩
    have hz1:=Finset.add_sum_erase S (fun i => ψ^i) h1
    have hz3:=Finset.add_sum_erase (S.erase 1) (fun i => ψ^i) h3'
    change ψ^3+(∑ i ∈ V,ψ^i)=_ at hz3
    rw [←hz1,←hz3,he,pow_one] at htrace
    have low:=mul_lt_mul_of_neg_left hu.2 neg5
    have high:=mul_lt_mul_of_neg_left hu.1 neg5
    have hpos : 1 ≤ t := by
      have hv:=Finset.single_le_sum (f:=Nat.fib) (fun i _ => Nat.zero_le _) h1
      simpa [t] using hv
    have tm : ((t-1:ℕ):ℝ)=(t:ℝ)-1 := by rw [Nat.cast_sub hpos]; norm_num
    have eh : 0 < (n:ℝ)+1-Real.sqrt 5*((t-1:ℕ):ℝ) ∧ (n:ℝ)+1-Real.sqrt 5*((t-1:ℕ):ℝ) < 7/4 := by
      rw [tm]
      have pe : ψ^5*φ= -(3*ψ+2) := by rw [ht5]; nlinarith [hprod,hφ]
      rw [pe] at low
      have high' : ψ^5*u < -(5*ψ+3) := calc
        _ < ψ^5*(-1) := high
        _ = _ := by rw [ht5]; ring
      rw [ht3] at htrace
      constructor <;> linarith [numeric.1,numeric.2]
    refine ⟨t-1,?_,by omega,certify _ _ eh⟩
    by_contra! hh
    have hd : (n:ℝ)+1 ≤ ((t-1:ℕ):ℝ) := by exact_mod_cast (show n+1 ≤ t-1 by omega)
    have hmul:=mul_le_mul_of_nonneg_right (le_of_lt (show (1:ℝ) < Real.sqrt 5 by linarith [numeric.1])) (Nat.cast_nonneg (t-1) : (0:ℝ) ≤ (t-1:ℕ))
    linarith [eh.1]
end Conjectures.LucasOdd
