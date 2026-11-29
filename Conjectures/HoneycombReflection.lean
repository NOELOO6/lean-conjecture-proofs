module

public import Conjectures.HoneycombBoard
public import Conjectures.EnergyReflection
public import Mathlib.Tactic.Abel
public import Mathlib.Data.Fin.Rev

/-! # Reflection across row-constant functions -/

@[expose] public section
namespace Conjectures.Honeycomb
open Matrix BigOperators
noncomputable section

def rowMean (n : ℕ) : Matrix (Vertex n) (Vertex n) ℝ :=
  fun u v => if u.1=v.1 then (((n-u.1.val:ℕ):ℝ))⁻¹ else 0

theorem mean_left {n : ℕ} (A : Matrix (Vertex n) (Vertex n) ℝ) (u v : Vertex n) :
    (rowMean n * A) u v = (((n-u.1.val:ℕ):ℝ))⁻¹ * ∑ j, A ⟨u.1,j⟩ v := by
  rw [Matrix.mul_apply,Fintype.sum_sigma]
  calc
    _ = ∑ i : Fin n, if i=u.1 then (((n-u.1.val:ℕ):ℝ))⁻¹ * ∑ j, A ⟨u.1,j⟩ v else 0 := by
      apply Finset.sum_congr rfl
      intro i hi
      by_cases e : i=u.1
      · subst i;simp [rowMean,Finset.mul_sum]
      · simp [rowMean,e,Ne.symm e]
    _ = _ := by simp

theorem mean_idem (n : ℕ) : rowMean n * rowMean n = rowMean n := by
  ext u v
  rw [mean_left]
  have hp : (0:ℝ) < ((n-u.1.val:ℕ):ℝ) := by exact_mod_cast Nat.sub_pos_of_lt u.1.isLt
  by_cases e : u.1=v.1 <;> simp [rowMean,e]
  have pos : (v.1.val:ℝ)<n := by exact_mod_cast v.1.isLt
  field_simp [sub_ne_zero.mpr pos.ne']

theorem mean_star (n : ℕ) : star (rowMean n)=rowMean n := by
  ext u v
  change (if v.1=u.1 then (((n-v.1.val:ℕ):ℝ))⁻¹ else 0) = _
  by_cases e : u.1=v.1 <;> simp [rowMean,e,Ne.symm,eq_comm]

def rowReflect (n : ℕ) : unitary (Matrix (Vertex n) (Vertex n) ℝ) := by
  let P := rowMean n
  let R := P+P-1
  have sym : star R=R := by simp [R,P,mean_star]
  have sq : R*R=1 := by
    simp only [R,sub_mul,add_mul,mul_sub,mul_add,one_mul,mul_one,P,mean_idem]
    abel
  exact ⟨R,by change star R*R=1 ∧ R*star R=1;rw [sym];exact ⟨sq,sq⟩⟩

theorem sum_row_lengths (n : ℕ) :
    2*(∑ i : Fin n, (((n-i.val:ℕ):ℝ)-1)) = (n:ℝ)*(n-1) := by
  let f (i : Fin n) := (((n-i.val:ℕ):ℝ)-1)
  have pair (i : Fin n) : f i + f (Fin.revPerm i) = n-1 := by
    have er : (n-(Fin.revPerm i).val) = i.val+1 := by
      change n-(n-(i.val+1))=i.val+1
      have := i.isLt;omega
    simp only [f,er,Nat.cast_add,Nat.cast_one,Nat.cast_sub i.isLt.le];ring
  change 2 * ∑ i, f i = _
  calc
    _ = (∑ i, f i) + ∑ i, f (Fin.revPerm i) := by rw [Equiv.sum_comp];ring
    _ = ∑ i, (f i+f (Fin.revPerm i)) := (Finset.sum_add_distrib).symm
    _ = _ := by simp_rw [pair]; simp; ring

end
end Conjectures.Honeycomb
