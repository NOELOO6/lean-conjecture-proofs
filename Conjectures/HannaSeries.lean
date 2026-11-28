import Conjectures.A368593
import Mathlib.Tactic.FinCases
import Mathlib.RingTheory.Ideal.Quotient.Basic

namespace A368593
open PowerSeries
open scoped PowerSeries
noncomputable section
/-!
## Existence over the integers

Write A(x) = E(x²) + x S(x²). An auxiliary integer series U removes the
division by two from the square-root equation. All three series are fixed
points of a polynomial update of the form V ↦ 1 + X P(X,V), so each
iteration fixes one more coefficient.
-/

private abbrev Vec := Fin 3 → ℤ⟦X⟧

private def polynomial (V : Vec) (i : Fin 3) : ℤ⟦X⟧ :=
  let e := 2*V 0*V 1
  let s := 2*e + X*e^2 + V 1^2 + 2*V 2
  match i with
  | 0 => e
  | 1 => s
  | 2 => 2*s+X*s^2 + (2*e+X*e^2)*(1+X*s)^2 -
      (2*e+X*e^2+V 1^2+V 2)*V 2

private def update (V : Vec) : Vec := fun i => 1+X*polynomial V i

private def approximation : ℕ → Vec
  | 0 => fun _ => 0
  | n+1 => update (approximation n)

private abbrev modulus (n : ℕ) := Ideal.span ({(X : ℤ⟦X⟧)^n} : Set ℤ⟦X⟧)
private abbrev agree (n : ℕ) (V W : Vec) :=
  ∀ i, Ideal.Quotient.mk (modulus n) (V i) = Ideal.Quotient.mk (modulus n) (W i)

private theorem agree_iff (n : ℕ) (V W : Vec) :
    agree n V W ↔ ∀ i m, m<n → coeff m (V i) = coeff m (W i) := by
  simp only [agree,modulus,Ideal.Quotient.eq,Ideal.mem_span_singleton,X_pow_dvd_iff,
    map_sub,sub_eq_zero]

private theorem improves {n : ℕ} {V W : Vec} (h : agree n V W) :
    agree (n+1) (update V) (update W) := by
  intro i
  have hp : Ideal.Quotient.mk (modulus n) (polynomial V i) =
      Ideal.Quotient.mk (modulus n) (polynomial W i) := by
    fin_cases i <;> simp only [polynomial,Fin.isValue,map_sub,map_add,map_mul,map_pow,
      map_one,map_ofNat,h]
  obtain ⟨f,hf⟩ := Ideal.mem_span_singleton.mp (Ideal.Quotient.eq.mp hp)
  apply Ideal.Quotient.eq.mpr
  apply Ideal.mem_span_singleton.mpr
  exact ⟨f,calc
    update V i - update W i = X*(polynomial V i - polynomial W i) := by simp [update,mul_sub]
    _ = X^(n+1)*f := by rw [hf,pow_succ]; ring⟩

private theorem consecutive (n : ℕ) : agree n (approximation n) (approximation (n+1)) := by
  induction n with
  | zero => exact (agree_iff ..).mpr (by simp)
  | succ n h => exact improves h

private def fixed : Vec := fun i => mk fun m => coeff m (approximation (m+1) i)

private theorem close (n : ℕ) : agree n (approximation n) fixed := by
  apply (agree_iff ..).mpr
  intro i m hm
  change coeff m (approximation n i) = coeff m (mk _)
  rw [coeff_mk]
  induction n,hm using Nat.le_induction with
  | base => rfl
  | succ n h ih =>
    exact (((agree_iff ..).mp (consecutive n)) i m h).symm.trans ih

private theorem fixed_eq (i : Fin 3) : fixed i = update fixed i := by
  ext n
  change coeff n (mk _) = _
  rw [coeff_mk]
  exact (agree_iff ..).mp (improves (close n)) i n (by omega)

private theorem integral_system :
    let E := fixed 0
    let S := fixed 1
    E = 1+2*X*E*S ∧ S^2 = E^4+6*X*E^2*S^2+X^2*S^4 ∧ constantCoeff S = 1 := by
  let E := fixed 0
  let S := fixed 1
  let U := fixed 2
  let e := 2*E*S
  let s := 2*e+X*e^2+S^2+2*U
  have he : E = 1+X*e := fixed_eq 0
  have hs : S = 1+X*s := fixed_eq 1
  have hu : U = 1+X*(2*s+X*s^2 + (2*e+X*e^2)*(1+X*s)^2 -
      (2*e+X*e^2+S^2+U)*U) := fixed_eq 2
  have eqS : S = E^2+X*S^2+2*X*U := by
    calc
      S = 1+X*s := hs
      _ = _ := by rw [he]; dsimp only [s]; ring
  have eqU : U*(E^2+X*S^2+X*U) = E^2*S^2 := by
    calc
      _ = U + X*(2*e+X*e^2+S^2+U)*U := by rw [he]; ring
      _ = (1+X*e)^2*(1+X*s)^2 := by linear_combination hu
      _ = _ := by rw [← he,← hs]
  refine ⟨?_,?_,?_⟩
  · change E = _
    simpa [e,mul_left_comm,mul_assoc,mul_comm] using he
  · change S^2 = E^4+6*X*E^2*S^2+X^2*S^4
    linear_combination (S+E^2+X*S^2+2*X*U)*eqS + 4*X*eqU
  · simpa using congrArg (constantCoeff (R := ℤ)) hs

private abbrev double := expand (R := ℤ) 2 (by decide)

private theorem sign_double (T : ℤ⟦X⟧) : negArg (double T) = double T := by
  ext n
  rw [negArg,coeff_mk]
  rcases Nat.even_or_odd n with h | h
  · simp [h.neg_one_pow]
  · rw [coeff_expand_of_not_dvd _ _ _ (by rcases h with ⟨j,hj⟩; omega),mul_zero]

private theorem sign_series (E S : ℤ⟦X⟧) :
    negArg (double E+X*double S) = double E-X*double S := by
  ext n
  have hE := congrArg (coeff (R := ℤ) n) (sign_double E)
  simp only [negArg,coeff_mk] at hE
  cases n with
  | zero => simp [negArg]
  | succ n =>
    have hS := congrArg (coeff (R := ℤ) n) (sign_double S)
    simp only [negArg,coeff_mk] at hS
    simp only [negArg,coeff_mk,map_add,map_sub,coeff_succ_X_mul,mul_add]
    linear_combination hE - hS

/-- The integral power series specified by Hanna's generating equation. -/
noncomputable def series : ℤ⟦X⟧ := double (fixed 0)+X*double (fixed 1)

theorem series_equation : IsA368593 series := by
  obtain ⟨he,hs,hc⟩ := integral_system
  have e := congrArg double he
  have s := congrArg double hs
  simp only [map_add,map_mul,map_pow,map_one,map_ofNat, double, expand_X] at e s
  refine ⟨double (fixed 1), ?_, ?_, ?_⟩
  · simpa using hc
  · rw [series,sign_series]
    linear_combination 2*s
  · rw [series,sign_series]
    linear_combination 2*e

/-- Unconditional parity theorem for the explicitly constructed generating series. -/
theorem parity_of_series (n : ℕ) :
    coeff n series % 2 = 1 ↔ ∃ k : ℕ, n = 2^k-1 := parity series_equation n

#print axioms series_equation
#print axioms parity_of_series

end
end A368593
