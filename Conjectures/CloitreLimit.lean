import Conjectures.CloitreDescent
import Mathlib.Analysis.SpecificLimits.Basic

namespace Conjectures.Cloitre
open Function Filter Topology

theorem inSeq_reaches (x : ℤ) : InSeq x ↔ 1≤x ∧ Reaches 1 x := by
  constructor
  · rintro ⟨hx,ev⟩
    obtain ⟨k,hk⟩ := eventually_atTop.mp ev
    refine ⟨hx,k,?_⟩
    have f := hk (k+1) (by omega)
    have s := hk (k+2) (by omega)
    simp only [c,Nat.add_sub_cancel] at f
    change (step^[(k+2)-1] (1,x)).1=1 at s
    rw [show k+2-1=k+1 by omega,iterate_succ_apply'] at s
    have helper (p : ℤ×ℤ) : (step p).1=p.2 := by unfold step; split <;> rfl
    rw [helper] at s
    exact Prod.ext f s
  · rintro ⟨hx,k,hk⟩
    refine ⟨hx,eventually_atTop.mpr ⟨k+1,?_⟩⟩
    intro n hn
    unfold c
    rw [show n-1=(n-1-k)+k by omega,iterate_add_apply,hk,
      iterate_fixed (show step (1,1)=(1,1) by decide)]
    
theorem residue_basin (x : ℤ) : Reaches 1 x ↔ Good (1+2*x) := by
  by_cases odd : x%2=1
  · exact basin_odd 1 x (by decide) odd (fun _ h _ => h)
  · have hx : x%2=0 := by omega
    have st : step^[2] (1,x)=(x-1,-1) := by
      change step (step (1,x))=_
      simp [step,show (1-x)%2≠0 by omega,show (x-(x-1))%2≠0 by omega]
    have pr : Primitive (x-1) (-1) := fun d _ hd => dvd_neg.mp hd
    rw [shift st,basin_odd (x-1) (-1) (by omega) (by decide) pr]
    exact congr_good (d:= -1) (by omega)

def residue (n : ℕ) : Prop := n%7=1 ∨ n%7=2 ∨ n%7=6

theorem seeds (n : ℕ) : InSeq (n : ℤ) ↔ residue n := by
  rw [inSeq_reaches,residue_basin]
  unfold Good residue
  omega

instance : DecidablePred residue := fun n => by unfold residue; infer_instance

theorem count_shift (q k : ℕ) : Nat.count residue (7*q+k)=Nat.count residue (7*q)+Nat.count residue k := by
  rw [Nat.count_add]
  congr 2
  funext i
  unfold residue
  simp [Nat.add_mod]

theorem count_blocks (q : ℕ) : Nat.count residue (7*q)=3*q := by
  induction q with
  | zero => decide
  | succ q ih =>
    rw [Nat.mul_succ,count_shift,ih,show Nat.count residue 7=3 by decide]
    omega

def term (k : ℕ) := 7*(k/3) + (if k%3=0 then 1 else if k%3=1 then 2 else 6)

theorem index_term (k : ℕ) : Nat.count residue (term k)=k := by
  unfold term
  split
  · rw [count_shift,count_blocks,show Nat.count residue 1=0 by decide]; omega
  · split
    · rw [count_shift,count_blocks,show Nat.count residue 2=1 by decide]; omega
    · rw [count_shift,count_blocks,show Nat.count residue 6=2 by decide]; omega

theorem exact_term (k : ℕ) : a (k+1)=term k := by
  have e : (fun m : ℕ => InSeq (m:ℤ))=residue := funext fun n => propext (seeds n)
  have r : residue (term k) := by unfold residue term; split_ifs <;> omega
  unfold a
  rw [e,Nat.add_sub_cancel]
  exact (congrArg (Nat.nth residue) (index_term k).symm).trans (Nat.nth_count r)

theorem limit : Tendsto (fun n : ℕ => (a n : ℝ)/n) atTop (𝓝 (7/3:ℝ)) := by
  have lo : Tendsto (fun n : ℕ => (7/3:ℝ)-3/n) atTop (𝓝 (7/3:ℝ)) := by
    simpa using (tendsto_const_nhds (x:=(7/3:ℝ))).sub (tendsto_const_div_atTop_nhds_zero_nat (3:ℝ))
  have hi : Tendsto (fun n : ℕ => (7/3:ℝ)+3/n) atTop (𝓝 (7/3:ℝ)) := by
    simpa using (tendsto_const_nhds (x:=(7/3:ℝ))).add (tendsto_const_div_atTop_nhds_zero_nat (3:ℝ))
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' lo hi
  all_goals
    filter_upwards [eventually_ge_atTop 1] with n hn
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
    rw [exact_term]
    have b₁ : 7*(k+1) ≤ 3*term k+9 := by unfold term; split_ifs <;> omega
    have b₂ : 3*term k ≤ 7*(k+1)+9 := by unfold term; split_ifs <;> omega
    have c₁ : 7*((k:ℝ)+1) ≤ 3*(term k:ℝ)+9 := by exact_mod_cast b₁
    have c₂ : 3*(term k:ℝ) ≤ 7*((k:ℝ)+1)+9 := by exact_mod_cast b₂
    push_cast
    have hp : 0<(k:ℝ)+1 := by positivity
    field_simp <;> linarith

theorem disprove_first :
    ¬ ∃ C : ℝ, (35:ℝ)/10 ≤ C ∧ C < 36/10 ∧
      Tendsto (fun n : ℕ => (a n : ℝ)/n) atTop (𝓝 C) := by
  rintro ⟨C,h,_,t⟩
  have eq := tendsto_nhds_unique t limit
  linarith

#print axioms seeds
#print axioms exact_term
#print axioms limit
#print axioms disprove_first
end Conjectures.Cloitre
