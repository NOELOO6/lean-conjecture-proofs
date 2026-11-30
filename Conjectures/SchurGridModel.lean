import Mathlib

/-! The degree-d coefficient of the negative-binomial product, expanded by allocating the two exponents at every grid cell. -/
namespace Conjectures.SchurGrid
variable {K : Type*} [Field K] [CharZero K]
open scoped BigOperators
open Finset PowerSeries

abbrev Grid (m n : ℕ) := Fin m × Fin n

def degreeGrids (m n d : ℕ) : Finset (Grid m n →₀ ℕ) :=
  Finset.finsuppAntidiag Finset.univ d

abbrev Atom (m n d : ℕ) := (k : ↥(degreeGrids m n d)) × ((i : Grid m n) → Fin (k.val i+1))

noncomputable def cell (w x y : K) : PowerSeries K :=
  PowerSeries.rescale (-(x+y)) (PowerSeries.binomialSeries K (-w))

noncomputable def productCoeff {m n : ℕ} (d : ℕ) (w : K) (x : Fin m → K) (y : Fin n → K) : K :=
  PowerSeries.coeff K d (∏ i : Grid m n, cell w (x i.1) (y i.2))

noncomputable def cellWeight (w : K) (r h : ℕ) : K :=
  (-1:K)^r * Ring.choose (-w) r * (r.choose h : K)

noncomputable def weight {m n d : ℕ} (w : K) (a : Atom m n d) : K :=
  ∏ i, cellWeight w (a.1.val i) (a.2 i).val

def rowDegree {m n d : ℕ} (a : Atom m n d) (i : Fin m) : ℕ := ∑ j : Fin n, (a.2 (i,j)).val
def colDegree {m n d : ℕ} (a : Atom m n d) (j : Fin n) : ℕ :=
  ∑ i : Fin m, a.1.val (i,j) - (a.2 (i,j)).val

noncomputable def mon {n : ℕ} (x : Fin n → K) (e : Fin n → ℕ) : K := ∏ i, x i ^ e i

lemma cell_coeff (w x y : K) (r : ℕ) : PowerSeries.coeff K r (cell w x y) =
    ∑ h : Fin (r+1), cellWeight w r h.val * x^h.val * y^(r-h.val) := by
  rw [cell,PowerSeries.coeff_rescale,PowerSeries.binomialSeries_coeff,smul_eq_mul,mul_one]
  rw [show -(x+y)=(-1:K)*(x+y) by ring,mul_pow,add_pow, Finset.mul_sum,Finset.sum_mul]
  rw [Fin.sum_univ_eq_sum_range (fun h => cellWeight w r h * x^h * y^(r-h)) (r+1)]
  apply Finset.sum_congr rfl
  intro h _
  unfold cellWeight
  ring

lemma atom_monomial {m n d : ℕ} (w : K) (x : Fin m → K) (y : Fin n → K) (a : Atom m n d) :
    (∏ i : Grid m n, cellWeight w (a.1.val i) (a.2 i).val *
      x i.1 ^ (a.2 i).val * y i.2 ^ (a.1.val i-(a.2 i).val)) =
      weight w a * mon x (rowDegree a) * mon y (colDegree a) := by
  simp only [Finset.prod_mul_distrib,weight,mon]
  congr 1
  · congr 1
    rw [Fintype.prod_prod_type]
    apply Finset.prod_congr rfl
    intro i _
    simp [rowDegree,Finset.prod_pow_eq_pow_sum]
  · rw [Fintype.prod_prod_type,Finset.prod_comm]
    apply Finset.prod_congr rfl
    intro j _
    simp [colDegree,Finset.prod_pow_eq_pow_sum]

lemma product_expansion {m n : ℕ} (d : ℕ) (w : K) (x : Fin m → K) (y : Fin n → K) :
    productCoeff d w x y = ∑ a : Atom m n d, weight w a * mon x (rowDegree a) * mon y (colDegree a) := by
  classical
  rw [productCoeff,PowerSeries.coeff_prod,Fintype.sum_sigma]
  change (∑ k ∈ degreeGrids m n d, ∏ i : Grid m n, PowerSeries.coeff K (k i) (cell w (x i.1) (y i.2))) = _
  rw [← Finset.sum_attach]
  apply Finset.sum_congr rfl
  intro k _
  simp_rw [cell_coeff]
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro choice _
  exact atom_monomial w x y ⟨k,choice⟩

lemma product_symm {m n : ℕ} (d : ℕ) (w : K) (x : Fin m → K) (y : Fin n → K)
    (σ : Equiv.Perm (Fin m)) (τ : Equiv.Perm (Fin n)) :
    productCoeff d w (x ∘ σ) (y ∘ τ)=productCoeff d w x y := by
  unfold productCoeff
  congr 1
  exact (σ.prodCongr τ).prod_comp (fun i : Grid m n => cell w (x i.1) (y i.2))

end Conjectures.SchurGrid
