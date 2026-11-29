module

public import Mathlib.RingTheory.PowerSeries.WellKnown
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic

/-! # Generating series for finite fibres of a nonnegative weight

Disjoint unions add the series, Cartesian products multiply them, and
a constant shift multiplies by a monomial. Coefficients count the
actual elements in each fibre.
-/

@[expose] public section
namespace Conjectures.Graded
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

def series {A : Type*} (w : A → ℕ) : ℤ⟦X⟧ :=
  mk fun n => (Nat.card {x : A // w x=n} : ℤ)

theorem congr_series {A B : Type*} (e : A ≃ B) (w : A → ℕ) (v : B → ℕ)
    (h : ∀ x,w x=v (e x)) : series w=series v := by
  ext n
  simp only [series,coeff_mk]
  exact_mod_cast Nat.card_congr (e.subtypeEquiv (fun x => by rw [← h x]) :
    {x : A // w x=n} ≃ {y : B // v y=n})

def sigmaFiber {I : Type*} {A : I → Type*} (w : ∀ i,A i → ℕ) (n : ℕ) :
    {u : Σ i,A i // w u.1 u.2=n} ≃ (Σ i,{x : A i // w i x=n}) where
  toFun u := ⟨u.1.1,⟨u.1.2,u.2⟩⟩
  invFun u := ⟨⟨u.1,u.2.1⟩,u.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem sigma_series {I : Type*} [Fintype I] {A : I → Type*} (w : ∀ i,A i → ℕ)
    [∀ i n,Finite {x : A i // w i x=n}] :
    series (fun u : Σ i,A i => w u.1 u.2)=∑ i,series (w i) := by
  ext n
  simp only [map_sum,series,coeff_mk]
  rw [Nat.card_congr (sigmaFiber w n),Nat.card_sigma,Nat.cast_sum]

def productFiber {A B : Type*} (w : A → ℕ) (v : B → ℕ) (n : ℕ) :
    {p : A × B // w p.1+v p.2=n} ≃
    (Σ i : Fin (n+1), {a : A // w a=i.val} × {b : B // v b=n-i.val}) where
  toFun p := ⟨⟨w p.1.1,by have := p.2; omega⟩,⟨p.1.1,rfl⟩,⟨p.1.2,by have := p.2; dsimp; omega⟩⟩
  invFun p := ⟨(p.2.1.1,p.2.2.1),by rw [p.2.1.2,p.2.2.2]; have := p.1.isLt; omega⟩
  left_inv _ := rfl
  right_inv := by
    rintro ⟨⟨i,hi⟩,⟨a,ha⟩,⟨b,hb⟩⟩
    dsimp at ha
    subst i
    rfl

instance productFinite {A B : Type*} (w : A → ℕ) (v : B → ℕ)
    [∀ n,Finite {a : A // w a=n}] [∀ n,Finite {b : B // v b=n}] (n : ℕ) :
    Finite {p : A × B // w p.1+v p.2=n} :=
  Finite.of_equiv _ (productFiber w v n).symm

theorem product_series {A B : Type*} (w : A → ℕ) (v : B → ℕ)
    [∀ n,Finite {a : A // w a=n}] [∀ n,Finite {b : B // v b=n}] :
    series (fun p : A × B => w p.1+v p.2)=series w*series v := by
  ext n
  simp only [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,series,coeff_mk]
  rw [Nat.card_congr (productFiber w v n),Nat.card_sigma,Nat.cast_sum,← Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro i _
  rw [Nat.card_prod,Nat.cast_mul]

theorem shift_series {A : Type*} (w : A → ℕ) (k : ℕ) :
    series (fun a => k+w a)=X^k*series w := by
  ext n
  rw [coeff_X_pow_mul']
  simp only [series,coeff_mk]
  by_cases h : k ≤ n
  · rw [if_pos h]
    exact_mod_cast Nat.card_congr (Equiv.subtypeEquivProp (funext fun a => propext (by omega)) :
      {a : A // k+w a=n} ≃ {a : A // w a=n-k})
  · rw [if_neg h]
    haveI : IsEmpty {a : A // k+w a=n} := ⟨fun a => by have := a.2; omega⟩
    simp

end
end Conjectures.Graded
