import ProgressionAnalysis
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.Floor.Semifield

open Finset Real ArithmeticFunction ProgressionEstimate
namespace NoeDyadic
noncomputable section

def factLog (n : ℕ) := ∑ d ∈ Ioc 0 n, Real.log d

theorem factLog_progression (n : ℕ) : factLog n = logAP 1 1 n := by
  induction n with
  | zero => simp [factLog,logAP]
  | succ n ih =>
    rw [factLog,Finset.sum_Ioc_succ_top (Nat.zero_le _)]
    rw [← factLog,ih]
    simp [logAP,Finset.sum_range_succ,Nat.add_comm]

/- For 1 ≤ t the error is at most 1 + log(t+1). -/
theorem factLog_error {t : ℝ} (ht : 1 ≤ t) :
    |factLog ⌊t⌋₊ - H t| ≤ 1 + Real.log (t+1) := by
  let k := ⌊t⌋₊
  let e : ℝ := 1 + (k:ℝ)
  have he : t ≤ e := by dsimp [e,k]; linarith [Nat.lt_floor_add_one t]
  have he' : e ≤ t+1 := by dsimp [e,k]; linarith [Nat.floor_le (by linarith : 0 ≤ t)]
  have hepos : 0 < e := by linarith
  have heLog := Real.log_nonneg (ht.trans he)
  have htLog := Real.log_nonneg ht
  have hl := Real.log_le_log hepos he'
  have hb := logAP_bracket 1 1 k (by decide) (by decide)
  dsimp only at hb
  norm_num only [Nat.cast_one,one_mul,Real.log_one,sub_zero] at hb
  have hOne : H 1 = -1 := by norm_num [H]
  rw [hOne] at hb
  have hi := H_increment (show 0<t by linarith) he
  have hdiff : H e - H t ≤ Real.log e :=
    hi.2.trans ((mul_le_mul_of_nonneg_right (by linarith : e-t≤1) heLog).trans_eq (one_mul _))
  have hmono : 0 ≤ H e-H t := (mul_nonneg (by linarith) htLog).trans hi.1
  change H e - -1 - Real.log e ≤ logAP 1 1 k ∧ logAP 1 1 k ≤ H e - -1 at hb
  rw [factLog_progression,abs_le]
  change -(1+Real.log (t+1)) ≤ logAP 1 1 k - H t ∧ _
  constructor <;> linarith only [hb.1,hb.2,hdiff,hmono,hl]

theorem divisible_count {d N : ℕ} (h : 0 < d) :
    ((Ioc 0 N).filter (fun n => d ∣ n)).card = N/d := by
  have he : (Ioc 0 N).filter (fun n => d∣n) = (Ioc 0 (N/d)).image (fun i => d*i) := by
    ext n; simp only [mem_filter,mem_Ioc,mem_image]
    constructor
    · rintro ⟨⟨hp,hl⟩,j,rfl⟩
      exact ⟨j,⟨by by_contra! hz; simp [show j=0 by omega] at hp,
        (Nat.le_div_iff_mul_le h).2 (by simpa [Nat.mul_comm] using hl)⟩,rfl⟩
    · rintro ⟨j,⟨hj,hl⟩,rfl⟩
      exact ⟨⟨Nat.mul_pos h hj,by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le h).1 hl⟩,dvd_mul_right _ _⟩
  rw [he,card_image_of_injective]
  · simp
  · intro j k he; exact Nat.eq_of_mul_eq_mul_left h he

theorem convolution {N X : ℕ} (hn : N ≤ X) :
    factLog N = ∑ d ∈ Ioc 0 X, vonMangoldt d * (N/d : ℕ) := by
  classical
  have hdiv (n : ℕ) (h : n∈Ioc 0 N) : n.divisors = (Ioc 0 X).filter (fun d => d∣n) := by
    obtain ⟨h0,hN⟩ := mem_Ioc.mp h; ext d
    simp only [Nat.mem_divisors,mem_filter,mem_Ioc]
    constructor
    · rintro ⟨hd,_⟩; exact ⟨⟨Nat.pos_of_dvd_of_pos hd h0,(Nat.le_of_dvd h0 hd).trans (hN.trans hn)⟩,hd⟩
    · exact fun h => ⟨h.2,h0.ne'⟩
  calc
    _ = ∑ n ∈ Ioc 0 N, ∑ d ∈ Ioc 0 X, if d∣n then vonMangoldt d else 0 := by
      apply sum_congr rfl; intro n h; rw [← vonMangoldt_sum,hdiv n h,sum_filter]
    _ = ∑ d ∈ Ioc 0 X, ∑ n ∈ Ioc 0 N, if d∣n then vonMangoldt d else 0 := sum_comm
    _ = _ := by
      apply sum_congr rfl; intro d h
      rw [← sum_filter,sum_const,divisible_count (mem_Ioc.mp h).1,nsmul_eq_mul,mul_comm]
end
end NoeDyadic
