module

public import Conjectures.FactorialWeightedLimit
public import Mathlib.NumberTheory.Harmonic.EulerMascheroni
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! # Grouping A356015 by the value of the floor quotient -/

@[expose] public section
namespace Conjectures.FactorialAverages
open Filter Topology Finset

def harmonicSum (n : ℕ) : ℚ :=
  (n.factorial : ℚ) * ∑ k ∈ Finset.Icc 1 n, (1 : ℚ) / ((k : ℚ) * ((n / k).factorial : ℚ))

noncomputable def H (n : ℕ) : ℝ := ∑ k∈Icc 1 n,(k:ℝ)⁻¹

theorem H_eq (n : ℕ) : H n=(harmonic n:ℝ) := by
  rw [H,sum_one_through,harmonic]
  push_cast
  rfl

theorem H_sub (b a : ℕ) (le : a ≤ b) : H b-H a=∑ k∈Ioc a b,(k:ℝ)⁻¹ := by
  have sets : Icc 1 b=Icc 1 a ∪ Ioc a b := by ext k;simp only [mem_Icc,mem_union,mem_Ioc];omega
  have dis : Disjoint (Icc 1 a) (Ioc a b) := Finset.disjoint_left.mpr (by
    intro k hk hh;exact (mem_Ioc.mp hh).1.not_ge (mem_Icc.mp hk).2)
  unfold H
  rw [sets,sum_union dis];ring

theorem quotient_fiber (n j : ℕ) (hj : 0 < j) :
    (Icc 1 n).filter (fun k => n/k=j) = Ioc (n/(j+1)) (n/j) := by
  ext k
  simp only [mem_filter,mem_Icc,mem_Ioc]
  constructor
  · rintro ⟨⟨hk,_⟩,eq⟩
    have low : k*j ≤ n := by rw [← eq,mul_comm];exact Nat.div_mul_le_self _ _
    have high : n < k*(j+1) := by
      rw [mul_comm];exact (Nat.div_lt_iff_lt_mul hk).mp (by omega)
    exact ⟨(Nat.div_lt_iff_lt_mul (by omega)).mpr high,(Nat.le_div_iff_mul_le hj).mpr low⟩
  · rintro ⟨hl,hh⟩
    have hk : 0 < k := Nat.zero_lt_of_lt hl
    have upper : k ≤ n := hh.trans (Nat.div_le_self ..)
    have a := (Nat.le_div_iff_mul_le hj).mp hh
    have b := (Nat.div_lt_iff_lt_mul (by omega : 0 < j+1)).mp hl
    have jl : j ≤ n/k := (Nat.le_div_iff_mul_le hk).mpr (by simpa [mul_comm] using a)
    have ju : n/k < j+1 := (Nat.div_lt_iff_lt_mul hk).mpr (by simpa [mul_comm] using b)
    exact ⟨⟨hk,upper⟩,by omega⟩

noncomputable def block (n j : ℕ) := H (n/j)-H (n/(j+1))

theorem block_bounds (n j : ℕ) (hj : 0 < j) : 0 ≤ block n j ∧ block n j ≤ 2 := by
  have le:=Nat.div_le_div_left (by omega : j ≤ j+1) hj (a:=n)
  rw [block,H_sub _ _ le]
  let a:=n/(j+1)
  let b:=n/j
  have hp : (0:ℝ)<a+1 := by positivity
  have hi : b ≤ 2*(a+1) := by
    have e : n < (a+1)*(j+1) := (Nat.div_lt_iff_lt_mul (by omega)).mp (Nat.lt_succ_self a)
    have e' : n < (2*(a+1))*j := lt_of_lt_of_le e (by nlinarith)
    exact ((Nat.div_lt_iff_lt_mul hj).mpr e').le
  refine ⟨sum_nonneg (fun _ _ => by positivity),?_⟩
  calc
    _ ≤ ∑ _k∈Ioc a b,(a+1:ℝ)⁻¹ := sum_le_sum (fun k hk => inv_anti₀ hp (by exact_mod_cast (mem_Ioc.mp hk).1))
    _ = ((b-a:ℕ):ℝ)/(a+1:ℝ) := by simp [div_eq_mul_inv]
    _ ≤ 2 := (div_le_iff₀ hp).mpr (by exact_mod_cast (Nat.sub_le b a).trans hi)

noncomputable def harmonicTerm (n i : ℕ) := block n (i+1)/((i+1).factorial:ℝ)
noncomputable def harmonicLimit (i : ℕ) := Real.log (1+(i+1:ℝ)⁻¹)/((i+1).factorial:ℝ)

theorem harmonic_tsum (n : ℕ) : (harmonicSum n:ℝ)/(n.factorial:ℝ)=∑' i,harmonicTerm n i := by
  rw [tsum_eq_sum (s:=range n) (fun i hi => by
    have h : n < i+1 := by simp only [mem_range,not_lt] at hi;omega
    simp [harmonicTerm,block,Nat.div_eq_of_lt h,Nat.div_eq_of_lt (by omega : n < i+1+1)])]
  unfold harmonicSum
  push_cast
  rw [mul_div_cancel_left₀ _ (by positivity : (n.factorial:ℝ)≠0)]
  have maps : ∀ k∈Icc 1 n,n/k∈Icc 1 n := by
    intro k hk;obtain ⟨h,le⟩:=mem_Icc.mp hk
    exact mem_Icc.mpr ⟨Nat.div_pos le h,Nat.div_le_self ..⟩
  unfold harmonicTerm
  rw [← sum_fiberwise_of_maps_to maps,← sum_one_through (fun j => block n j/(j.factorial:ℝ))]
  apply sum_congr rfl
  intro j hj
  have jp:=(mem_Icc.mp hj).1
  rw [block,H_sub _ _ (Nat.div_le_div_left (by omega) jp),sum_div,← quotient_fiber n j jp]
  refine sum_congr rfl (fun k hk => ?_)
  rw [(mem_filter.mp hk).2];ring

end Conjectures.FactorialAverages
