import IndexedLeaves
namespace FiroozCount

structure FactorLookup where
  least : ℕ→ℕ
  sign : ℕ→ℤ

/-- All data for n reduces to its claimed first prime and the smaller cofactor. -/
def FactorLookup.check (t : FactorLookup) (isPrime : ℕ→Bool) (n : ℕ) : Bool :=
  if n=0 then decide (t.least n=2 ∧ t.sign n=1) else
  if n=1 then decide (t.least n=1 ∧ t.sign n=1) else
  let p:=t.least n
  let q:=n/p
  decide (2≤p ∧ n%p=0 ∧ isPrime p=true ∧ (q=1 ∨ p≤t.least q) ∧
    t.sign n=(if q%p=0 then 0 else -t.sign q))

theorem first_factor {p q : ℕ} (prime : p.Prime) (pos : 0<q) (low : q=1 ∨ p≤q.minFac) :
    (p*q).minFac=p := by
  rcases low with rfl|low
  · simp [prime.minFac_eq]
  apply Nat.le_antisymm (Nat.minFac_le_of_dvd prime.two_le (dvd_mul_right _ _))
  have small := Nat.minFac_prime (by nlinarith [prime.two_le] : p*q≠1)
  rcases small.dvd_mul.mp (Nat.minFac_dvd (p*q)) with d|d
  · exact ((Nat.prime_dvd_prime_iff_eq small prime).mp d).ge
  · exact low.trans (Nat.minFac_le_of_dvd small.two_le d)

theorem FactorLookup.sound (t : FactorLookup) (isPrime : ℕ→Bool) {cap : ℕ}
    (primality : ∀ p≤cap, isPrime p=true → p.Prime)
    (checks : ∀ n≤cap,t.check isPrime n=true) (n : ℕ) (bound : n≤cap) :
    t.least n=n.minFac ∧ t.sign n=factorSign n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have row := checks n bound
    by_cases zero : n=0
    · subst n;simp [FactorLookup.check] at row
      simpa [factorSign,Nat.minFac_zero] using row
    by_cases one : n=1
    · subst n;simp [FactorLookup.check] at row
      simpa [factorSign] using row
    let p:=t.least n
    let q:=n/p
    obtain ⟨large,divides,yes,least,sign⟩ :
        2≤p ∧ n%p=0 ∧ isPrime p=true ∧ (q=1 ∨ p≤t.least q) ∧
        t.sign n=(if q%p=0 then 0 else -t.sign q) := by
      simpa only [FactorLookup.check,zero,one,if_false,decide_eq_true_eq,p,q] using row
    have d : p∣n:=Nat.dvd_of_mod_eq_zero divides
    have mult : p*q=n:=Nat.mul_div_cancel' d
    have qp : 0<q := Nat.div_pos (Nat.le_of_dvd (by omega) d) (by omega)
    have smaller : q<n:=Nat.div_lt_self (by omega) (by omega)
    have prev:=ih q smaller (smaller.le.trans bound)
    have primal:=primality p ((Nat.le_of_dvd (by omega) d).trans bound) yes
    have mf := first_factor primal qp (least.imp_right (fun k => k.trans_eq prev.1))
    rw [mult] at mf
    refine ⟨mf.symm,?_⟩
    rw [factorSign,dif_neg (by omega),mf,sign]
    simp only [q,Nat.dvd_iff_mod_eq_zero,prev.2] at *

end FiroozCount
#print axioms FiroozCount.FactorLookup.sound
