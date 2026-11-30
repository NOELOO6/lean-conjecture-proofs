import Conjectures.CyclicExtensionCount
import Conjectures.OddPowerNeighbours

namespace GroupLabels

/-- A cubic lower bound at the power of two dominates the number of odd-order
groups whenever those are encoded with one short row per prime factor. -/
theorem compare_by_factor_count (a g w : ℕ → ℕ)
    (upper : ∀ n, a n ≤ n.factorial*g n)
    (lower : ∀ r, (2^r).factorial*g (2^r) ≤ a (2^r)*(2^r)^r)
    (higman : ∃ R, ∀ r ≥ R, 2^(r^3) ≤ g (2^r)^16)
    (sparse : ∃ R, ∀ r ≥ R, 64*w (2^r+1) ≤ r)
    (codes : ∀ s n, Odd n → n ≤ 2^s → g n ≤ (2^s)^(w n*(s+2))) :
    ∃ R : ℕ, ∀ r ≥ R, a (2^r+1) < a (2^r) := by
  obtain ⟨R,hR⟩ := higman
  obtain ⟨S,hS⟩ := sparse
  refine ⟨max 1000 (max R S),?_⟩
  intro r hr
  have big : 1000 ≤ r := by omega
  let N := 2^r
  let s := r+1
  let k := w (N+1)
  let c := r^2+r+1
  have pos : 0 < N := Nat.two_pow_pos _
  have ns : N+1 ≤ 2^s := by
    change N+1 ≤ 2^(r+1)
    rw [pow_succ]
    change N+1 ≤ N*2
    omega
  have oddN : Odd (N+1) := by
    obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show r≠0 by omega)
    simp [N,pow_succ]
  have low : 2^(r^3) ≤ g N^16 := hR r (by omega)
  have high : g (N+1) ≤ (2^s)^(k*(s+2)) := codes s (N+1) oddN ns
  have small : 64*k ≤ r := hS r (by omega)
  by_contra! bad
  have compare : g N ≤ g (N+1)*2^c := by
    have hh : N.factorial*g N ≤ (N+1).factorial*g (N+1)*N^r :=
      (lower r).trans (Nat.mul_le_mul_right _ (bad.trans (upper _)))
    rw [Nat.factorial_succ] at hh
    have raw : g N ≤ g (N+1)*((N+1)*N^r) := by
      apply Nat.le_of_mul_le_mul_left (c:=N.factorial) _ (Nat.factorial_pos _)
      calc
        _ ≤ _ := hh
        _ = _ := by ring
    apply raw.trans
    apply Nat.mul_le_mul_left
    calc
      (N+1)*N^r ≤ 2^s*N^r := Nat.mul_le_mul_right _ ns
      _ = 2^c := by dsimp [s,N,c]; rw [←pow_mul,←pow_add]; ring_nf
  have inequality : 2^(r^3) ≤ 2^((s*(k*(s+2))+c)*16) := calc
    _ ≤ (g (N+1)*2^c)^16 := low.trans (Nat.pow_le_pow_left compare _)
    _ ≤ ((2^s)^(k*(s+2))*2^c)^16 := Nat.pow_le_pow_left (Nat.mul_le_mul_right _ high) _
    _ = _ := by rw [←pow_mul,←pow_add,←pow_mul]
  have impossible := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp inequality
  have scale := Nat.mul_le_mul_right ((r+1)*(r+3)) small
  obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le big
  dsimp [s,c] at impossible
  rw [ht] at impossible scale
  nlinarith

end GroupLabels

namespace GroupLabels

/-- Jianing Song's eventual inequality follows from odd-order solvability,
with explicit proofs of the enumeration and number-theoretic estimates. -/
theorem song_of_odd_solvable (odd_solvable : ∀ (m : ℕ) (B : Group (Fin m)), Odd m →
    @Group.IsSolvable (Fin m) B) :
    ∃ R : ℕ, ∀ r ≥ R, Nat.card (Group (Fin (2^r+1))) < Nat.card (Group (Fin (2^r))) :=
  compare_by_factor_count (fun n => Nat.card (Group (Fin n))) unlabelledCount
    ArithmeticFunction.cardFactors
    (fun n => by
      simpa only [unlabelledCount,Nat.card_fin,Nat.mul_comm] using labelled_upper (Fin n))
    (fun r => by
      simpa only [unlabelledCount,Nat.card_fin,Nat.mul_comm] using
        labelled_lower (Fin (2^r)) r (by simp))
    Higman.higman_weak (OddNeighbours.few_prime_factors 64)
    (fun s n hn h => CyclicExtension.odd_count odd_solvable s _ n hn h le_rfl)

#print axioms song_of_odd_solvable
end GroupLabels
