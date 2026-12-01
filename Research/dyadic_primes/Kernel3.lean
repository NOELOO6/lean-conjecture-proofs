import Analytic3
open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

def unitIndex (d a : ℕ) := inv3 d * a % 3

theorem unitIndex_unit {d a : ℕ} (hd : d.Coprime 3) (ha : a.Coprime 3) :
    (unitIndex d a).Coprime 3 := (cop_mod _).2 ((inv3_unit hd).mul_left ha)

theorem shift_twice (d a r : ℕ) : inv3 d*(a*r%3)%3 = (unitIndex d a*r)%3 := by
  dsimp [unitIndex]; rw [Nat.mul_mod_mod, Nat.mod_mul_mod, Nat.mul_assoc]

theorem expansion {X a : ℕ} (ha : a.Coprime 3) :
    form X a = ∑ d ∈ unitsTo X, vonMangoldt d * (kernelZ (X/d) (unitIndex d a):ℝ) := by
  have hj (j : Fin 75) := convolution (N:=X/scale j) (X:=X) (Nat.div_le_self _ _)
    (shifted_unit ha j) (Nat.mod_lt _ (by decide))
  unfold form prodLog
  simp_rw [hj,mul_sum]
  rw [sum_comm (s:=univ) (t:=unitsTo X)]
  apply sum_congr rfl; intro d _
  have eqd j : X/scale j/d = X/d/scale j := by simp [Nat.div_div_eq_div_mul, Nat.mul_comm]
  simp only [eqd,shift_twice,kernelZ,Int.cast_sum,Int.cast_mul,Int.cast_natCast,mul_sum]
  apply Finset.sum_congr rfl; intro j _
  change scalar j * (vonMangoldt d * (count _ _ : ℝ)) = vonMangoldt d * (scalar j * (count _ _ : ℝ))
  ring

theorem count_scaled {R i s : ℕ} (hi : 0 < i) (hs : 0<s) (hu : s<3) :
    (R:ℝ)/(3*i) - 1 ≤ (count (R/i) s : ℝ) ∧ (count (R/i) s : ℝ) ≤ (R:ℝ)/(3*i)+1 := by
  have hi' : (0:ℝ) < i := by exact_mod_cast hi
  have hfloor : ⌊(R:ℝ)/i⌋₊ = R/i := by rw [Nat.floor_div_natCast, Nat.floor_natCast]
  have low := Nat.floor_le (show (0:ℝ) ≤ (R:ℝ)/i by positivity)
  have high := Nat.lt_floor_add_one ((R:ℝ)/i)
  rw [hfloor] at low high
  have ends := count_endpoint (N:=R/i) (s:=s) hs (by omega)
  have h1 : (R/i:ℕ)+1 ≤ s + 3 * count (R/i) s := ends.1
  have he1 : (R/i:ℕ)+(1:ℝ) ≤ s + 3*(count (R/i) s:ℝ) := by exact_mod_cast h1
  have he2 : (s:ℝ)+3*(count (R/i) s:ℝ) ≤ (R/i:ℕ)+(3:ℝ) := by exact_mod_cast ends.2
  have hs3 : (s:ℝ) ≤ 3 := by exact_mod_cast hu.le
  have hs0 : 0 ≤ (s:ℝ) := by positivity
  rw [mul_comm (3:ℝ), ← div_div]
  constructor <;> linarith



theorem far_kernel {R u : ℕ} (hu : u.Coprime 3) : (kernelZ R u : ℝ) ≤ ∑ j : Fin 75, |scalar j| := by
  have row (j : Fin 75) : scalar j * (count (R/scale j) (u*shift j%3) : ℝ) ≤
      (idx j:ℝ)*((R:ℝ)/3) + |scalar j| := by
    have hi := (scale_spec j).1
    have h := count_scaled (R:=R) (i:=scale j) hi (unit_pos (shifted_unit hu j)) (Nat.mod_lt _ (by decide))
    have he : |(count (R/scale j) (u*shift j%3):ℝ) - (R:ℝ)/(3*scale j)| ≤ 1 := by rw [abs_le]; constructor <;> linarith
    have hb := mul_le_mul_of_nonneg_left he (abs_nonneg (scalar j))
    rw [← abs_mul,mul_one] at hb
    have hi' : (0:ℝ)<scale j := by exact_mod_cast hi
    have hc : scalar j*((R:ℝ)/(3*scale j)) = (idx j:ℝ)*((R:ℝ)/3) := by
      simp only [scalar,weight,Int.cast_mul,Int.cast_natCast]; field_simp <;> ring
    have he' := (abs_le.mp hb).2
    rw [mul_sub,hc] at he'; linarith only [he']
  have h := sum_le_sum (s:=univ) (fun j (_ : j∈(univ : Finset (Fin 75))) => row j)
  rw [sum_add_distrib,← sum_mul] at h
  have hz : (∑ j : Fin 75, (idx j:ℝ))=0 := by exact_mod_cast density_zero
  rw [hz,zero_mul,zero_add] at h
  simpa only [kernelZ,Int.cast_sum,Int.cast_mul,Int.cast_natCast,countRaw,count,scalar] using h

def HasKernel := ∀ {R u : ℕ}, R<5001 → u.Coprime 3 → u<3 → raw R u

theorem kernel_upper (cert : HasKernel) {R u : ℕ} (hu : u.Coprime 3) (hb : u<3) :
    (kernelZ R u : ℝ) ≤ (wantedZ R u:ℝ) + (budgetZ R:ℝ) := by
  by_cases h : R<5001
  · have H := cert h hu hb
    change kernelZ R u ≤ wantedZ R u + budgetZ R at H
    exact_mod_cast H
  · have hgate (j : Fin 16) : gate j ≤ R := by have := (gate_spec j).2; omega
    simp only [wantedZ,if_neg (show R≠1 by omega),Int.cast_zero,zero_add,budgetZ,if_pos (hgate _)]
    apply (far_kernel hu).trans; exact_mod_cast far_budget
end
end ProgressionEstimate
