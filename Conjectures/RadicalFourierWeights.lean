module

public import Conjectures.CyclotomicPrimitiveSums
public import Mathlib.Data.Nat.Squarefree

/-! # The Dirichlet-inverse totient weights as finite Fourier sums -/
@[expose] public section
namespace Conjectures.RadicalCyclotomics
open Finset Polynomial
noncomputable section

def radical (n : ℕ) := ∏ p∈n.primeFactors,p

def weight (n : ℕ) : ℤ := ∏ p∈n.primeFactors,(1-(p:ℤ))

def parity (n : ℕ) : ℤ := (-1)^n.primeFactors.card

theorem rad_pos (n : ℕ) : 0<radical n := prod_pos (fun _ h => (Nat.prime_of_mem_primeFactors h).pos)

theorem rad_dvd (n : ℕ) : radical n∣n := Nat.prod_primeFactors_dvd n

theorem ram_primes (s : Finset ℕ) (hs : ∀ p∈s,p.Prime) (k : ℕ) :
    ram (∏ p∈s,p) k=∏ p∈s,(if p∣k then (p:ℂ)-1 else -1) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [ram_one]
  | @insert p s hp ih =>
    have pp := hs p (mem_insert_self ..)
    have ss : ∀ q∈s,q.Prime := fun q h => hs q (mem_insert_of_mem h)
    have cop : p.Coprime (∏ q∈s,q) := Nat.coprime_prod_right_iff.mpr fun q hq =>
      (Nat.coprime_primes pp (ss q hq)).mpr (fun he => hp (he ▸ hq))
    rw [prod_insert hp,prod_insert hp,ram_mul _ _ _ pp.ne_zero (prod_ne_zero_iff.mpr fun q hq => (ss q hq).ne_zero) cop,
      ram_prime _ _ pp,ih ss]

theorem primes_gcd (n k : ℕ) (hn : n≠0) : (n.gcd k).primeFactors=n.primeFactors.filter (·∣k) := by
  ext p
  rw [Nat.mem_primeFactors,mem_filter,Nat.mem_primeFactors]
  have hne : n.gcd k≠0 := (Nat.gcd_pos_of_pos_left k (by omega)).ne'
  simp only [Nat.dvd_gcd_iff,hne,and_true,hn,not_false_eq_true];tauto

theorem ram_weight (n k : ℕ) (hn : n≠0) : ram (radical n) k=(parity n:ℂ)*(weight (n.gcd k):ℂ) := by
  rw [radical,ram_primes _ (fun _ hp => Nat.prime_of_mem_primeFactors hp),weight,parity,primes_gcd _ _ hn]
  push_cast
  rw [prod_filter,←prod_const,←prod_mul_distrib]
  apply prod_congr rfl;intro p _;split <;> ring

theorem parity_sq (n : ℕ) : (parity n:ℂ)*(parity n:ℂ)=1 := by
  simp only [parity,Int.cast_pow,Int.cast_neg,Int.cast_one,←mul_pow];norm_num

theorem weight_ram (n k : ℕ) (hn : n≠0) : (weight (n.gcd k):ℂ)=(parity n:ℂ)*ram (radical n) k := by
  rw [ram_weight n k hn,←mul_assoc,parity_sq,one_mul]

end
end Conjectures.RadicalCyclotomics
