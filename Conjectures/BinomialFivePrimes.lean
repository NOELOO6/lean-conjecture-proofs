import Mathlib

namespace BinomialFixedPoints

open Finset

private theorem equation_div {n p s : ℕ} (hp : p.Prime) (hd : p ∣ n) (hs : 2 ≤ s)
    (eq : 2*n=p+p^s) : 2*(n/p)=1+p^(s-1) := by
  have mul : p*(2*(n/p))=p*(1+p^(s-1)) := by
    calc p*(2*(n/p)) = 2*((n/p)*p) := by ring
         _ = 2*n := by rw [Nat.div_mul_cancel hd]
         _ = p+p^s := eq
         _ = p*(1+p^(s-1)) := by
           rw [show s=(s-1)+1 by omega] at *
           simp only [Nat.add_sub_cancel, pow_succ]
           ring
  exact Nat.eq_of_mul_eq_mul_left hp.pos mul

theorem reciprocal_lower {n : ℕ} (sf : Squarefree n) (two : 2 ≤ n)
    (assm : ∀ p ∈ n.primeFactors, ∃ s : ℕ, 2 ≤ s ∧ 2*n=p+p^s) :
    (1/2 : ℚ) < ∑ p ∈ n.primeFactors, (1 : ℚ)/p := by
  let D := ∑ p ∈ n.primeFactors, 2*(n/p)
  have nz : n ≠ 0 := by omega
  have mem : n.minFac ∈ n.primeFactors :=
    Nat.mem_primeFactors.mpr ⟨Nat.minFac_prime (by omega),n.minFac_dvd,nz⟩
  have lower : 2 ≤ D := by
    have h := Finset.single_le_sum (f:=fun p : ℕ => 2*(n/p)) (fun _ _ => Nat.zero_le _) mem
    have pos := Nat.div_pos (Nat.minFac_le (show 0<n by omega)) (Nat.minFac_pos n)
    omega
  have nd : n ∣ D-1 := by
    rw [←Nat.prod_primeFactors_of_squarefree sf]
    apply Finset.prod_primes_dvd
    · intro p hp; exact (Nat.prime_of_mem_primeFactors hp).prime
    · intro p hp
      have prime := Nat.prime_of_mem_primeFactors hp
      have dvd := Nat.dvd_of_mem_primeFactors hp
      obtain ⟨s,hs,eq⟩ := assm p hp
      have c := equation_div prime dvd hs eq
      have lone : D ≡ 2*(n/p) [MOD p] := by
        apply Nat.sum_modEq_single (fun bad => (bad hp).elim)
        intro q hq hqp
        have pr := Nat.prime_of_mem_primeFactors hq
        have divisor := Nat.dvd_of_mem_primeFactors hq
        have pair : p*q ∣ n := (Nat.coprime_primes prime pr).mpr hqp.symm |>.mul_dvd_of_dvd_of_dvd dvd divisor
        obtain ⟨k,hk⟩ := pair
        have quot : n/q = p*k := by
          rw [hk,show p*q*k=p*k*q by ring,Nat.mul_div_cancel _ pr.pos]
        exact Nat.modEq_zero_iff_dvd.mpr ⟨2*k,by rw [quot]; ring⟩
      have residual : 1 ≡ 2*(n/p) [MOD p] := by
        rw [c]
        apply (Nat.modEq_iff_dvd' (by omega)).mpr
        simp only [Nat.add_sub_cancel_left]
        exact dvd_pow_self p (by omega)
      exact (Nat.modEq_iff_dvd' (by omega)).mp (residual.trans lone.symm)
  have le := Nat.le_of_dvd (show 0 < D-1 by omega) nd
  have castD : (D : ℚ) = (2*(n : ℚ)) * ∑ p ∈ n.primeFactors, (1 : ℚ)/p := by
    dsimp [D]
    push_cast
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro p hp
    rw [Nat.cast_div (Nat.dvd_of_mem_primeFactors hp) (by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).ne_zero : (p : ℚ) ≠ 0)]
    ring
  have larger : (n : ℚ) < (D : ℚ) := by exact_mod_cast (show n < D by omega)
  rw [castD] at larger
  by_contra! fail
  have := mul_le_mul_of_nonneg_left fail (show 0 ≤ 2*(n : ℚ) by positivity)
  linarith

private theorem mod3_power {p s : ℕ} (h : p%3=2) : (p^s)%3=1 ∨ (p^s)%3=2 := by
  induction s with
  | zero => simp
  | succ k ih => rw [pow_succ,Nat.mul_mod,h]; rcases ih with a|a <;> rw [a] <;> decide

private theorem all_residues {n : ℕ} (odd : Odd n)
    (assm : ∀ p ∈ n.primeFactors, ∃ s : ℕ, 2 ≤ s ∧ 2*n=p+p^s)
    {p : ℕ} (hp : p ∈ n.primeFactors) (p3 : p ≠ 3) :
    ((2*n)%3=2 → p%3=1) ∧ ((2*n)%3≠2 → p%3=2) := by
  obtain ⟨s,_,eq⟩ := assm p hp
  have prime := Nat.prime_of_mem_primeFactors hp
  have non : p%3 ≠ 0 := by
    intro z
    exact p3 (((Nat.dvd_prime prime).mp (Nat.dvd_of_mod_eq_zero z)).resolve_left (by decide)).symm
  have r := Nat.mod_lt p (by decide : 0<3)
  have eqmod := congrArg (fun x : ℕ => x%3) eq
  change (2*n)%3=(p+p^s)%3 at eqmod
  rw [Nat.add_mod] at eqmod
  rcases (show p%3=1 ∨ p%3=2 by omega) with h|h
  · rw [Nat.pow_mod, h,one_pow] at eqmod
    norm_num [h] at eqmod
    exact ⟨fun _ => h,fun hn => (hn eqmod).elim⟩
  · rcases mod3_power (s:=s) h with g|g <;> rw [h,g] at eqmod <;> norm_num at eqmod <;> omega

private theorem upper_five {S : Finset ℕ} (hcard : S.card=5) {a b c : ℕ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (small : ∀ p ∈ S, p=a ∨ p=b ∨ c ≤ p)
    (bound : (5:ℚ)/c+(1/(a:ℚ)-1/(c:ℚ))+(1/(b:ℚ)-1/(c:ℚ)) < 1/2)
    (ac : a ≤ c) (bc : b ≤ c) : (∑ p ∈ S, (1:ℚ)/p) < 1/2 := by
  have apos : 0 < (a:ℚ) := by exact_mod_cast ha
  have bpos : 0 < (b:ℚ) := by exact_mod_cast hb
  have cpos : 0 < (c:ℚ) := by exact_mod_cast hc
  have ea : 0 ≤ 1/(a:ℚ)-1/(c:ℚ) := sub_nonneg.mpr (one_div_le_one_div_of_le apos (by exact_mod_cast ac))
  have eb : 0 ≤ 1/(b:ℚ)-1/(c:ℚ) := sub_nonneg.mpr (one_div_le_one_div_of_le bpos (by exact_mod_cast bc))
  have each (p : ℕ) (hp : p ∈ S) : (1:ℚ)/p ≤ 1/(c:ℚ) +
      (if p=a then (1/(a:ℚ)-1/(c:ℚ)) else 0) +
      (if p=b then (1/(b:ℚ)-1/(c:ℚ)) else 0) := by
    rcases small p hp with rfl|rfl|ge
    · split_ifs <;> linarith
    · split_ifs <;> linarith
    · have := one_div_le_one_div_of_le cpos (show (c:ℚ) ≤ p by exact_mod_cast ge)
      split_ifs <;> linarith
  have sum := Finset.sum_le_sum each
  simp only [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, hcard,
    Finset.sum_ite_eq', Finset.mem_filter] at sum
  split_ifs at sum <;> linarith

end BinomialFixedPoints
