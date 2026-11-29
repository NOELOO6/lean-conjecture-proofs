module

public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import Mathlib.Data.Finset.NatDivisors
public import Conjectures.CentralBinomialProducts

/-! # Primitive balanced counts by Möbius inversion

The divisor sum of the primitive counts is the central binomial
coefficient. We record positivity and a prime-power layer formula
before extracting the Lyndon exponents.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset ArithmeticFunction

def primitive (n : ℕ) : ℤ := ∑ x∈n.divisorsAntidiagonal, moebius x.1*(x.2.centralBinom:ℤ)

theorem primitive_sum (n : ℕ) (hn : 0<n) :
    ∑ d∈n.divisors,primitive d=(n.centralBinom:ℤ) :=
  (sum_eq_iff_sum_mul_moebius_eq (f:=primitive) (g:=fun n => (n.centralBinom:ℤ))).mpr
    (fun _ _ => rfl) n hn

theorem prior_binomials (n : ℕ) : ∑ j∈range n,(j.centralBinom:ℤ) ≤ n.centralBinom := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ]
    have h:=Nat.succ_mul_centralBinom_succ n
    have h' : 2*n.centralBinom ≤ (n+1).centralBinom := by
      apply Nat.le_of_mul_le_mul_left (c:=n+1) (by nlinarith [Nat.zero_le (n*n.centralBinom)]) (by omega)
    exact_mod_cast (show ∑ j∈range n,(j.centralBinom:ℤ) + (n.centralBinom:ℤ) ≤ ((n+1).centralBinom:ℤ) by
      push_cast at *; linarith [show (2:ℤ)*n.centralBinom ≤ (n+1).centralBinom by exact_mod_cast h'])

theorem primitive_bounds (n : ℕ) : 0≤primitive n ∧ primitive n≤n.centralBinom := by
  induction n using Nat.strong_induction_on with | _ n ih
  by_cases h0 : n=0
  · subst n; simp [primitive]
  have hn : n∈n.divisors := Nat.mem_divisors.mpr ⟨dvd_rfl,h0⟩
  let s:=n.divisors.erase n
  have sub : s⊆range n := by
    intro d hd
    obtain ⟨ne,h⟩:=mem_erase.mp hd
    exact mem_range.mpr (lt_of_le_of_ne (Nat.le_of_dvd (by omega) (Nat.dvd_of_mem_divisors h)) ne)
  have eqn:=sum_erase_add n.divisors primitive hn
  rw [primitive_sum n (by omega)] at eqn
  have lo : 0≤∑ d∈s,primitive d := sum_nonneg fun d h => (ih d (mem_range.mp (sub h))).1
  have hi : ∑ d∈s,primitive d ≤ n.centralBinom := calc
    _ ≤ ∑ d∈s,(d.centralBinom:ℤ) := sum_le_sum fun d h => (ih d (mem_range.mp (sub h))).2
    _ ≤ ∑ d∈range n,(d.centralBinom:ℤ) := sum_le_sum_of_subset_of_nonneg sub (fun _ _ _ => by positivity)
    _ ≤ _ := prior_binomials n
  change (∑ d∈s,primitive d)+primitive n=_ at eqn
  omega

theorem divisor_product_sum {a b : ℕ} (h : a.Coprime b) (f : ℕ → ℤ) :
    ∑ d∈(a*b).divisors,f d=∑ x∈a.divisors,∑ y∈b.divisors,f (x*y) := by
  rw [h.divisors_mul,sum_map]
  change (∑ z ∈ (a.divisors ×ˢ b.divisors).attach, f (z.val.1*z.val.2)) = _
  rw [sum_attach (f:=fun z : ℕ×ℕ => f (z.1*z.2)),sum_product]

theorem primitive_layer {p m : ℕ} (hp : p.Prime) (hm : 0<m) (hn : ¬p∣m) (e : ℕ) :
    ∑ d∈m.divisors,primitive (p^(e+1)*d) =
      ((p^(e+1)*m).centralBinom:ℤ)-(p^e*m).centralBinom := by
  have sums (k : ℕ) :
      (∑ j∈range (k+1),∑ d∈m.divisors,primitive (p^j*d))=((p^k*m).centralBinom:ℤ) := by
    rw [← primitive_sum _ (Nat.mul_pos (pow_pos hp.pos _) hm),divisor_product_sum ((hp.coprime_iff_not_dvd.mpr hn).pow_left k),Nat.sum_divisors_prime_pow hp]
  have h:=sums (e+1)
  rw [sum_range_succ,sums] at h
  linarith

/-- Invert a divisor sum restricted to the numbers coprime to p. -/
theorem invert_dvd (p : ℕ) (q : ℤ) (f : ℕ → ℤ)
    (h : ∀ m,0<m → ¬p∣m → q∣∑ d∈m.divisors,f d) :
    ∀ m,0<m → ¬p∣m → q∣f m := by
  intro m
  induction m using Nat.strong_induction_on with | _ m ih
  intro hm hu
  have self:=Nat.mem_divisors.mpr ⟨dvd_rfl,hm.ne'⟩
  have r:=h m hm hu
  rw [← sum_erase_add _ _ self] at r
  exact (dvd_add_right (Finset.dvd_sum fun d hd => by
    obtain ⟨ne,hd⟩:=mem_erase.mp hd
    have div:=Nat.dvd_of_mem_divisors hd
    exact ih d (lt_of_le_of_ne (Nat.le_of_dvd hm div) ne) (Nat.pos_of_mem_divisors hd) (fun H => hu (H.trans div)))).mp r

end Conjectures.CatalanDivisibility
