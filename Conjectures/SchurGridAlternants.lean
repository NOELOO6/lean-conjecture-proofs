import Conjectures.SchurGridModel

namespace Conjectures.SchurGrid
variable {K : Type*} [Field K] [CharZero K]
open Finset Matrix

noncomputable def sgn {n : ℕ} (σ : Equiv.Perm (Fin n)) : K := (Equiv.Perm.sign σ : ℤ)
noncomputable def alternant {n : ℕ} (x : Fin n → K) (e : Fin n → ℕ) : K :=
  (Matrix.of fun i j => x i ^ e j).det
def stair {n : ℕ} (i : Fin n) := i.val
def shifted {n : ℕ} (e : Fin n → ℕ) (i : Fin n) := i.val + e i

lemma alternant_sum {n : ℕ} (x : Fin n → K) (e : Fin n → ℕ) :
    alternant x e = ∑ σ : Equiv.Perm (Fin n), sgn σ * mon (x ∘ σ) e := by
  rw [alternant,Matrix.det_apply']
  rfl

lemma mon_shift {n : ℕ} (x : Fin n → K) (e : Fin n → ℕ) :
    mon x (shifted e)=mon x stair * mon x e := by
  simp [mon,shifted,stair,pow_add,Finset.prod_mul_distrib]

/-- Antisymmetrize after multiplying by the staircase monomial. -/
noncomputable def project {n : ℕ} (x : Fin n → K) : ((Fin n → K) → K) →ₗ[K] K :=
  ∑ σ : Equiv.Perm (Fin n), (sgn σ * mon (x ∘ σ) stair) • LinearMap.proj (x ∘ σ)

lemma project_apply {n : ℕ} (x : Fin n → K) (F : (Fin n → K) → K) :
    project x F= ∑ σ : Equiv.Perm (Fin n), sgn σ * mon (x ∘ σ) stair * F (x ∘ σ) := by
  classical
  simp [project,LinearMap.sum_apply,LinearMap.smul_apply,smul_eq_mul]

lemma project_invariant {n : ℕ} (x : Fin n → K) (F : (Fin n → K) → K)
    (inv : ∀ σ : Equiv.Perm (Fin n), F (x ∘ σ)=F x) :
    project x F=alternant x stair * F x := by
  simp [project_apply,alternant_sum,inv,Finset.sum_mul]

lemma project_mon {n : ℕ} (x : Fin n → K) (e : Fin n → ℕ) :
    project x (fun X => mon X e)=alternant x (shifted e) := by
  rw [project_apply,alternant_sum]
  simp [mon_shift,mul_assoc]

lemma project_scaled {n : ℕ} (x : Fin n → K) (c : K) (F : (Fin n → K) → K) :
    project x (fun X => c*F X)=c*project x F := (project x).map_smul c F

lemma project_separated {m n : ℕ} (d : ℕ) (w : K) (x : Fin m → K) (y : Fin n → K) :
    productCoeff d w x y * alternant x stair * alternant y stair =
      ∑ a : Atom m n d, weight w a * alternant x (shifted (rowDegree a)) *
        alternant y (shifted (colDegree a)) := by
  classical
  let F := productCoeff (m:=m) (n:=n) d w
  have iy (X : Fin m → K) : project y (F X)=alternant y stair * F X y := by
    apply project_invariant
    intro τ
    exact product_symm d w X y (Equiv.refl _) τ
  have ix : project x (fun X => F X y)=alternant x stair*F x y := by
    apply project_invariant
    intro σ
    exact product_symm d w x y σ (Equiv.refl _)
  have closed : project x (fun X => project y (F X)) =
      productCoeff d w x y * alternant x stair * alternant y stair := by
    simp_rw [iy]
    rw [project_scaled,ix]
    dsimp [F]
    ring
  rw [←closed]
  have yform (X : Fin m → K) : project y (F X) =
      ∑ a : Atom m n d, weight w a * mon X (rowDegree a) * alternant y (shifted (colDegree a)) := by
    have eq : F X = ∑ a : Atom m n d, fun Y => weight w a * mon X (rowDegree a) * mon Y (colDegree a) := by
      funext Y
      simpa only [Finset.sum_apply] using product_expansion d w X Y
    rw [eq,map_sum]
    simp only [project_scaled,project_mon]
  simp_rw [yform]
  have eq : (fun X => ∑ a : Atom m n d, weight w a * mon X (rowDegree a) * alternant y (shifted (colDegree a))) =
      ∑ a : Atom m n d, fun X => (weight w a*alternant y (shifted (colDegree a))) * mon X (rowDegree a) := by
    funext X
    simp only [Finset.sum_apply]
    apply Finset.sum_congr rfl
    intro a _
    ring
  rw [eq,map_sum]
  simp only [project_scaled,project_mon]
  apply Finset.sum_congr rfl
  intro a _
  ring

end Conjectures.SchurGrid
