module

public import Conjectures.GrammarObjects

/-! # The finite product for distinct grammar branches

Expanding the product over eligible branches chooses a subset. The
coding equivalence identifies each choice of mass k with exactly one
grammar object. Grouping equal weights gives the diagonal truncations
of Manyama's double product.
-/

@[expose] public section
namespace Conjectures.SetGrammar
open Finset PowerSeries
open scoped PowerSeries
noncomputable section
abbrev Series := ℚ⟦X⟧

def A : Series := mk fun n => ((branchCount (n+1)-branchCount n:ℕ):ℚ)
def B : Series := mk fun n => (branchCount n:ℚ)
def objectProduct (N : ℕ) : Series := ∏ b∈branchPool N,(1+X^(weight b))
def doubleProduct (N : ℕ) : Series := ∏ d∈range N,∏ k∈range (d+1),
  (1+X^(d+1))^(objectCount k)

@[simp] theorem coeff_A (n : ℕ) : coeff n A=(objectCount n:ℚ) := by simp [A,first_difference]
@[simp] theorem coeff_B (n : ℕ) : coeff n B=(branchCount n:ℚ) := by simp [B]

theorem subset_card {n N : ℕ} (h : n≤N) :
    (((branchPool N).powerset).filter (fun s => ∑ b∈s,weight b=n)).card=objectCount n := by
  unfold objectCount
  apply card_bij (fun s _ => children.symm s)
  · intro s hs
    rw [mem_objects,mass_eq,children.apply_symm_apply]
    exact (mem_filter.mp hs).2
  · intro _ _ _ _ e;exact children.symm.injective e
  · intro t ht
    have eq:=mem_objects.mp ht
    refine ⟨children t,mem_filter.mpr ⟨mem_powerset.mpr ?_,(mass_eq t).symm.trans eq⟩,
      children.symm_apply_apply t⟩
    intro b hb
    exact mem_pool.mpr ((whole_small hb).trans (eq ▸ h))

theorem coeff_objectProduct {n N : ℕ} (h : n≤N) : coeff n (objectProduct N)=coeff n A := by
  rw [objectProduct,prod_one_add,map_sum]
  simp_rw [prod_pow_eq_pow_sum,coeff_X_pow]
  rw [sum_boole,coeff_A]
  exact_mod_cast (by
    simpa only [eq_comm] using subset_card h :
    (((branchPool N).powerset).filter (fun s => n=∑ b∈s,weight b)).card=objectCount n)

theorem pool_same (N w : ℕ) (hw : w≤N) :
    ((branchPool N).filter fun b => weight b=w)=((branchPool w).filter fun b => weight b=w) := by
  ext b
  simp only [mem_filter,mem_pool]
  omega

theorem weight_product (N : ℕ) : objectProduct N=∏ w∈range (N+1),(1+(X:Series)^w)^branchCount w := by
  rw [objectProduct,← prod_fiberwise_of_maps_to (s:=branchPool N) (t:=range (N+1)) (g:=weight)
    (fun b hb => mem_range.mpr (by have := mem_pool.mp hb;omega)) (fun b => (1+(X:Series)^weight b))]
  apply prod_congr rfl
  intro w hw
  rw [prod_congr rfl (g:=fun _ => 1+(X:Series)^w) (fun b hb => by rw [(mem_filter.mp hb).2]),
    prod_const,pool_same _ _ (by simpa using mem_range.mp hw)]
  rfl

theorem product_stable {n N : ℕ} (h : n≤N) : coeff n (doubleProduct N)=coeff n A := by
  rw [← coeff_objectProduct h,weight_product,prod_range_succ',doubleProduct]
  have z : branchCount 0=0 := by simp [branchCount,branchPool]
  rw [z,pow_zero,mul_one]
  apply congrArg (coeff n)
  apply prod_congr rfl
  intro d _
  rw [prod_pow_eq_pow_sum,branch_cumulative]

end
end Conjectures.SetGrammar
