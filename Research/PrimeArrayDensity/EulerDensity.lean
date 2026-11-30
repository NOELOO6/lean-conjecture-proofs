module
public import Density
@[expose] public section
namespace PrimeArray.Density
open Finset

theorem harmonic_bound (s : Finset Nat.Primes) :
    (1+∑ p ∈ s, (1:ℝ)/(p.val:ℝ))*(allowed s:ℝ) ≤ (period s:ℝ) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [allowed,period]
  | @insert a s ha ih =>
    let U := ∑ p ∈ s, (1:ℝ)/(p.val:ℝ)
    have hU : 0≤U := sum_nonneg (fun p _ => by positivity)
    have hpos : 0<(a.val:ℝ) := by exact_mod_cast a.prop.pos
    have sub : ((a.val-1:ℕ):ℝ)=(a.val:ℝ)-1 := by
      rw [Nat.cast_sub a.prop.one_lt.le,Nat.cast_one]
    have scalar : (1+((1:ℝ)/a.val+U))*((a.val:ℝ)-1)≤(a.val:ℝ)*(1+U) := by
      field_simp
      nlinarith [mul_nonneg hU hpos.le]
    have side := mul_le_mul_of_nonneg_right scalar (Nat.cast_nonneg (α:=ℝ) (allowed s))
    have scaled := mul_le_mul_of_nonneg_left ih hpos.le
    rw [show allowed (insert a s)=(a.val-1)*allowed s by simp [allowed,ha],
        show period (insert a s)=a.val*period s by simp [period,ha],sum_insert ha,
        Nat.cast_mul,Nat.cast_mul,sub]
    change (1+(1/(a.val:ℝ)+U))*(((a.val:ℝ)-1)*_)≤_
    rw [←mul_assoc]
    exact side.trans (by simpa only [mul_assoc,U] using scaled)

theorem thin_period (k : ℕ) : ∃ s : Finset Nat.Primes, 2*k*allowed s ≤ period s := by
  classical
  obtain ⟨s,hs⟩ : ∃ s : Finset Nat.Primes, (2*(k:ℝ))<∑ p ∈ s,(1:ℝ)/p.val := by
    by_contra! bounded
    exact Nat.Primes.not_summable_one_div (summable_of_sum_le (fun p => by positivity) bounded)
  have bound := harmonic_bound s
  have hs' : (2*(k:ℝ))≤1+∑ p ∈ s,(1:ℝ)/p.val := by linarith
  have result := (mul_le_mul_of_nonneg_right hs' (Nat.cast_nonneg (α:=ℝ) (allowed s))).trans bound
  exact ⟨s,by exact_mod_cast result⟩

theorem zero_density (a : (p : Nat.Primes) → Fin p.val) (missing : ℕ → Prop)
    [DecidablePred missing] (avoid : ∀ x, missing x → ∀ p : Nat.Primes, x%p.val ≠ (a p).val)
    (k : ℕ) : ∃ N, ∀ n≥N, k*((range n).filter missing).card≤n := by
  obtain ⟨s,hs⟩ := thin_period k
  refine ⟨period s,fun n hn => ?_⟩
  let q := n/period s
  have pos : 0<period s := prod_pos (fun p _ => p.prop.pos)
  have one : 1≤q := (Nat.le_div_iff_mul_le pos).mpr (by simpa using hn)
  have base := count s a missing avoid n
  calc k*((range n).filter missing).card
    _ ≤ k*((q+1)*allowed s) := Nat.mul_le_mul_left _ base
    _ ≤ k*((q+q)*allowed s) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (by omega))
    _ = q*(2*k*allowed s) := by ring
    _ ≤ q*period s := Nat.mul_le_mul_left _ hs
    _ ≤ n := Nat.div_mul_le_self ..
end PrimeArray.Density
