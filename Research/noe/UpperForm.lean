import Linear

open Finset Real ArithmeticFunction
namespace NoeDyadic
noncomputable section

def mass (X : ℕ) := ∑ d ∈ Ioc (X/2) X, vonMangoldt d
def cost (gs : List Gate) : ℚ := (gs.map fun g => (g.2:ℚ)/(g.1:ℚ)).sum

theorem single_gate {X : ℕ} (g : Gate) (hg : 0<g.1) :
    (∑ d ∈ Ioc 0 X, (if g.1 ≤ X/d then vonMangoldt d else 0)) =
    ∑ d ∈ Ioc 0 (X/g.1), vonMangoldt d := by
  rw [← sum_filter]
  congr 1; ext d; simp only [mem_filter,mem_Ioc]
  constructor
  · rintro ⟨⟨hd,_⟩,h⟩; exact ⟨hd,(Nat.le_div_iff_mul_le hg).2
      (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hd).1 h)⟩
  · rintro ⟨hd,h⟩; exact ⟨⟨hd,h.trans (Nat.div_le_self _ _)⟩,(Nat.le_div_iff_mul_le hd).2
      (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hg).1 h)⟩

theorem all_gates {X : ℕ} (H : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i))
    (gs : List Gate) (hg : ∀ g∈gs, 0<g.1) :
    (∑ d ∈ Ioc 0 X, vonMangoldt d*(budget gs (X/d):ℝ)) ≤
      (X:ℝ)*(7/5)*(cost gs:ℝ) := by
  induction gs with
  | nil => simp [cost,budget]
  | cons g t ih =>
    have hp := hg g (by simp)
    have ht := ih (fun v hv => hg v (by simp [hv]))
    have row (d : ℕ) : vonMangoldt d*(budget (g::t) (X/d):ℝ) =
        (g.2:ℝ)*(if g.1≤X/d then vonMangoldt d else 0)+vonMangoldt d*(budget t (X/d):ℝ) := by
      simp only [budget,List.map_cons,List.sum_cons,Int.cast_add,mul_add]
      split_ifs <;> simp [mul_comm]
    simp_rw [row]; rw [sum_add_distrib,← mul_sum,single_gate g hp]
    have h := mul_le_mul_of_nonneg_left (H g.1 hp) (Nat.cast_nonneg (α:=ℝ) g.2)
    change _ ≤ (X:ℝ)*(7/5)*(((g.2:ℚ)/(g.1:ℚ)+cost t:ℚ):ℝ)
    push_cast
    exact (add_le_add h ht).trans_eq (by ring)

theorem wanted_sum (u : ℤ) (X : ℕ) :
    (∑ d ∈ Ioc 0 X, vonMangoldt d*(wanted u (X/d):ℝ)) = (u:ℝ)*mass X := by
  have eq (d : ℕ) (hd : d ∈ Ioc 0 X) : X/d = 1 ↔ X/2<d := by
    obtain ⟨hd,hh⟩ := mem_Ioc.mp hd
    rw [Nat.div_eq_iff hd]; omega
  have row (d : ℕ) (hd : d∈Ioc 0 X) : vonMangoldt d*(wanted u (X/d):ℝ) =
      (u:ℝ)*(if X/2<d then vonMangoldt d else 0) := by
    unfold wanted; by_cases h : X/2<d
    · simp [h,(eq d hd).2 h,mul_comm]
    · simp [h,show X/d≠1 from fun he => h ((eq d hd).1 he)]
  rw [sum_congr rfl row,← mul_sum,← sum_filter]
  unfold mass
  congr 2; ext d; simp only [mem_filter,mem_Ioc]; omega

theorem form_upper {X : ℕ} (H : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i))
    (ws : List Term) (gs : List Gate) (u : ℤ) (hg : ∀ g∈gs, 0<g.1)
    (hc : ∀ r, kernel ws r ≤ wanted u r + budget gs r) :
    form ws X ≤ (u:ℝ)*mass X+(X:ℝ)*(7/5)*(cost gs:ℝ) := by
  rw [expanded]
  have point (d : ℕ) : (kernel ws (X/d):ℝ) ≤ (wanted u (X/d):ℝ)+(budget gs (X/d):ℝ) := by exact_mod_cast hc (X/d)
  have h : (∑ d ∈ Ioc 0 X, vonMangoldt d*(kernel ws (X/d):ℝ)) ≤
      ∑ d ∈ Ioc 0 X, vonMangoldt d*((wanted u (X/d):ℝ)+(budget gs (X/d):ℝ)) :=
    sum_le_sum (fun d _ => mul_le_mul_of_nonneg_left (point d) vonMangoldt_nonneg)
  simp only [mul_add,sum_add_distrib,wanted_sum] at h
  exact h.trans (add_le_add le_rfl (all_gates H gs hg))
end
end NoeDyadic
