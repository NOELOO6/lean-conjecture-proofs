module

public import Conjectures.GranvikMultiplicative
public import Mathlib.NumberTheory.EulerProduct.DirichletLSeries

/-! # Absolute convergence and Euler products for the two coefficient systems -/

@[expose] public section
namespace Conjectures.Granvik
open ArithmeticFunction Finset Complex

theorem base_bound (n : ℕ) : |base n|≤3*(n.divisors.card:ℤ) := by
  rw [base,abs_mul,abs_of_nonneg (by positivity : (0:ℤ)≤n.divisors.card)]
  have h := mul_le_mul_of_nonneg_left (abs_moebius_le_one (n:=n)) (show (0:ℤ)≤n.divisors.card by positivity)
  linarith

theorem total_bound {p : ℕ} (hp : 0<p) (n : ℕ) : |total p n|≤3*(n.divisors.card:ℤ) := by
  have w (a b : ℕ) : |weight p a b|≤3 := by
    rw [weight_eq hp,extra,oddMu]
    have h₁ := abs_moebius_le_one (n:=a*b)
    have h₂ := abs_moebius_le_one (n:=a/2*(b/2))
    apply (abs_add_le ..).trans
    split_ifs <;> norm_num [abs_mul] <;> linarith
  unfold total
  calc
    _ ≤ _ := abs_sum_le_sum_abs ..
    _ ≤ ∑ _∈n.divisorsAntidiagonal,(3:ℤ) := sum_le_sum fun de _ => w de.1 de.2
    _ = _ := by rw [sum_const,nsmul_eq_mul,←Nat.map_div_right_divisors,card_map]; ring

noncomputable def term (f : ℕ → ℤ) (s : ℂ) (n : ℕ) := (f n:ℂ)*(n:ℂ)^(-s)

private theorem divisorSummable {s : ℂ} (hs : 1<s.re) :
    Summable (fun n : ℕ => ‖(n.divisors.card:ℂ)*(n:ℂ)^(-s)‖) := by
  have z := LSeriesSummable_one_iff.mpr hs
  have z₂ := (z.convolution z).norm
  have eq : LSeries.convolution (1 : ℕ → ℂ) 1=fun n : ℕ => (n.divisors.card:ℂ) := by
    ext n
    rw [LSeries.convolution_def]
    simp [←Nat.map_div_right_divisors]
  rw [eq] at z₂
  simpa only [LSeries.term_of_ne_zero' (ne_zero_of_one_lt_re hs),cpow_neg,div_eq_mul_inv] using z₂

theorem termSummable (f : ℕ → ℤ) (bound : ∀ n,|f n|≤3*(n.divisors.card:ℤ)) {s : ℂ} (hs : 1<s.re) :
    Summable (fun n => ‖term f s n‖) := by
  apply ((divisorSummable hs).mul_left 3).of_nonneg_of_le (fun n => norm_nonneg _)
  intro n
  simp only [term,norm_mul]
  rw [←mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
  have h := bound n
  rw [Complex.norm_intCast,Complex.norm_natCast]
  exact_mod_cast h

theorem prime_product (f : ℕ → ℤ) (h₁ : f 1=1)
    (hm : ∀ {a b : ℕ},a.Coprime b → f (a*b)=f a*f b)
    (hb : ∀ n,|f n|≤3*(n.divisors.card:ℤ)) {s : ℂ} (hs : 1<s.re) :
    HasProd (fun q : Nat.Primes => ∑' j : ℕ,term f s (q.val^j)) (∑' n : ℕ,term f s n) := by
  apply EulerProduct.eulerProduct_hasProd
  · simp [term,h₁]
  · intro a b hc
    have v := (riemannZetaSummandHom (ne_zero_of_one_lt_re hs)).map_mul a b
    change ((a*b:ℕ):ℂ)^(-s)=(a:ℂ)^(-s)*(b:ℂ)^(-s) at v
    simp only [term,hm hc,Int.cast_mul,v]
    ring
  · exact termSummable f hb hs
  · simp [term,ne_zero_of_one_lt_re hs]

end Conjectures.Granvik
