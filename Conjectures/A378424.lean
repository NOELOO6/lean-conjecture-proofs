/-
Divisors of the Catalan product exponents

How divisible are the exponents in the infinite-product expansion of the Catalan
generating function?

Thomas Scheuerle asked whether the exponent of 1+xⁿ in the Catalan product is divisible
by the multiplicative function with prime-power values p^min(e,p−1). In fact every odd
prime power dividing n divides the exponent, and every even index has even exponent.

The proof pairs factors in central binomial coefficients modulo prime powers. Möbius
inversion transfers the congruences to primitive balanced word counts. Dividing by 2n and
summing along successive halvings gives natural exponents. To identify them, Lean
compares the logarithmic derivative of each finite product to that of the Catalan series
and proves coefficient stabilization and uniqueness in all positive degrees. The necklace
interpretation and halving recurrence appear in Scheuerle’s November 2026 entry.
Christian Bower previously gave the primitive-count formula in A022553.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A378424.md
-/

module

public import Conjectures.CatalanFiniteProducts

/-! # Scheuerle's divisibility conjecture for the Catalan positive-factor product

The finite product through N agrees with the Catalan series in every
degree up to N. Its natural exponents are unique at every positive
index. In fact the whole odd part of n divides its exponent, and every
even index has even exponent.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def Represents (a : ℕ → ℕ) := ∀ n N : ℕ,n≤N → coeff n (product a N)=(catalan n:ℚ)

theorem constant_product (a : ℕ → ℕ) (N : ℕ) : constantCoeff (product a N)=1 := by
  induction N with
  | zero => simp [product]
  | succ N ih => simp [product,ih,zero_pow (Nat.succ_ne_zero N)]

theorem exponent_represents : Represents exponent := by
  intro n N hn
  suffices eq : coeff n (product exponent N)=coeff n catQ by simpa [cat_coeff] using eq
  induction n using Nat.strong_induction_on with | _ n ih
  by_cases hz : n=0
  · subst n
    rw [cat_coeff,coeff_zero_eq_constantCoeff_apply,constant_product]; simp
  have prod:=congrArg (coeff n) (product_diff N)
  rw [E_coeff] at prod
  have cat:=congrArg (coeff n) cat_differential
  rw [show coeff n (2*E catQ)=2*coeff n (E catQ) from coeff_nat_mul n 2 _,E_coeff] at cat
  have e : 2*coeff n (product exponent N*logPartial N)=coeff n (catQ*catLog) := by
    rw [coeff_mul,coeff_mul,mul_sum]
    apply sum_congr rfl
    rintro ⟨i,j⟩ hij
    have add:=Finset.mem_antidiagonal.mp hij
    change i+j=n at add
    have h:=log_coeff (j:=j) (n:=N) (by omega)
    change 2*(coeff i (product exponent N)*coeff j (logPartial N))=coeff i catQ*coeff j catLog
    by_cases hj : j=0
    · subst j
      rw [catLog_coeff] at h ⊢
      norm_num at h ⊢
      simp [h]
    · rw [ih i (by omega) (by omega)]
      linear_combination (coeff i catQ)*h
  rw [← prod,← cat] at e
  have nn : (n:ℚ)≠0 := Nat.cast_ne_zero.mpr hz
  exact (mul_left_cancel₀ nn) (by linarith)

theorem product_congr {a b : ℕ → ℕ} (n : ℕ) (h : ∀ d,0<d → d≤n → a d=b d) :
    product a n=product b n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [product,product,ih (fun d hd le => h d hd (by omega)),h _ (by omega) (by omega)]

theorem next_coeff (f : Series) {n : ℕ} (hn : 0<n) (k : ℕ) :
    coeff n (f*(1+X^n)^k)=coeff n f+k*constantCoeff f := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ,← mul_assoc,mul_add,mul_one,map_add,ih,coeff_mul_X_pow',
      if_pos (le_refl n),Nat.sub_self,coeff_zero_eq_constantCoeff_apply]
    simp [zero_pow hn.ne'];ring

theorem represents_unique {a : ℕ → ℕ} (ha : Represents a) (n : ℕ) (hn : 0<n) :
    a n=exponent n := by
  induction n using Nat.strong_induction_on with | _ n ih
  obtain ⟨k,rfl⟩:=Nat.exists_eq_succ_of_ne_zero hn.ne'
  have eq:= (ha (k+1) (k+1) (le_refl _)).trans (exponent_represents (k+1) (k+1) (le_refl _)).symm
  rw [product,product,next_coeff _ hn,next_coeff _ hn,constant_product,constant_product,
    product_congr k (fun d hd le => ih d (by omega) hd)] at eq
  exact_mod_cast (show ((a (k+1):ℕ):ℚ)=((exponent (k+1):ℕ):ℚ) by linarith)

theorem scheuerle : (∃ a,Represents a) ∧
    ∀ a,Represents a → ∀ n,0<n → scheuerleDivisor n∣a n := by
  refine ⟨⟨exponent,exponent_represents⟩,?_⟩
  intro a ha n hn
  rw [represents_unique ha n hn]
  exact divisor_dvd n hn

end
end Conjectures.CatalanDivisibility
