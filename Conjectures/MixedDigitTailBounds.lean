module

public import Conjectures.MixedDigitLargePrimes
public import Conjectures.MixedDigitDivisorLimits
public import Mathlib.Analysis.PSeries
public import Mathlib.NumberTheory.PrimeCounting

/-! # A uniform tail bound for common prime divisors -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset Filter Topology
noncomputable section

def bigHit (R : Radix) (cut n : ℕ) : ℝ := mark (0<n ∧
  ∃ p, p.Prime ∧ cut≤p ∧ p∣n ∧ p∣digitSum R 0 n)

def cutoff (R : Radix) (k : ℕ) := 32*(R.r k)^2

def tailSq (cut : ℕ) := ∑' d : ℕ, if cut≤d then invsq d else 0

theorem summable_sq : Summable invsq := by
  exact (show Summable (fun n : ℕ => ((n:ℝ)^2)⁻¹) from Real.summable_nat_pow_inv.mpr (by decide : 1<2)) |>.congr (fun n => by simp only [invsq,one_div])

theorem summable_tail (b : ℕ) : Summable (fun d : ℕ => if b≤d then invsq d else 0) :=
  Summable.of_nonneg_of_le (fun _ => by split <;> simp [invsq_nonneg])
    (fun _ => by split <;> simp [invsq_nonneg]) summable_sq

theorem tailSq_nonneg (b : ℕ) : 0 ≤ tailSq b := tsum_nonneg (fun d => by split <;> simp [invsq_nonneg])

theorem cutoff_sum (R : Radix) {k n : ℕ} (hn : n<weight R (k+4)) :
    digitSum R 0 n ≤ cutoff R k := by
  have b := upper_sum R 0 (k+4) n hn
  simp only [Nat.zero_add] at b
  have r0 := R.lower k
  have r1 := R.step_le k
  have r2 := R.step_le (k+1)
  have r3 := R.step_le (k+2)
  have r4 := R.step_le (k+3)
  change R.r (k+2)≤2*R.r (k+1) at r2
  change R.r (k+3)≤2*R.r (k+2) at r3
  change R.r (k+4)≤2*R.r (k+3) at r4
  have a : k+4≤2*R.r k := by omega
  have c : R.r (k+4)≤16*R.r k := by omega
  exact b.trans ((Nat.mul_le_mul a c).trans_eq (by dsimp [cutoff];ring))

theorem total_mul (f : ℕ → ℝ) (w s H : ℕ) :
    total f (w*s) H = ∑ v∈range s,total f w (s*H+v) := by
  unfold total
  conv_lhs => arg 1;rw [Nat.mul_comm]
  rw [blocks_sum]
  apply sum_congr rfl
  intro v _
  apply sum_congr rfl
  intro x _
  congr 1
  ring

theorem small_wide (R : Radix) (k H p : ℕ) (hp : p.Prime) (hr : p<R.r k) :
    total (both R p) (weight R (k+2)) H ≤ (weight R (k+2):ℝ)*(2*invsq p) := by
  let w := weight R (k+1)
  let s := R.r (k+1)
  have hw := (R.factors k p hp).mpr hr
  have hp0 : (0:ℝ)<p := by exact_mod_cast hp.pos
  have hrp : (p:ℝ)≤R.r k := by exact_mod_cast hr.le
  have each (v : ℕ) : total (both R p) w (s*H+v) ≤ w*(2*invsq p) := by
    have b := (abs_le.mp (small_block R k (s*H+v) p hp.pos hw)).2
    have er : (weight R k:ℝ)/p ≤ w/p^2 := by
      dsimp [w];rw [weight_next];push_cast
      field_simp
      exact mul_le_mul_of_nonneg_left hrp (by positivity)
    rw [show (w:ℝ)*(2*invsq p)=2*((w:ℝ)/p^2) by unfold invsq;ring]
    dsimp only [w] at *
    linarith
  have e : weight R (k+2)=w*s := weight_next R (k+1)
  rw [e,total_mul]
  calc
    _ ≤ ∑ _v∈range s,(w:ℝ)*(2*invsq p) := sum_le_sum fun v _ => each v
    _ = _ := by simp;push_cast;ring

theorem bad_block (R : Radix) (k cut H N : ℕ) (hN : N<weight R (k+4))
    (hH : H<N/weight R (k+2)) :
    total (bigHit R cut) (weight R (k+2)) H ≤
      (weight R (k+2):ℝ)*(2*tailSq cut)+(2*weight R k)*Nat.primeCounting (cutoff R k) := by
  let L := weight R (k+2)
  let D := cutoff R k
  let S := (Nat.primesLE D).filter (fun p => cut≤p ∧ p<R.r k)
  let B := (Nat.primesLE D).filter (fun p => R.r k≤p)
  have small_mem {p : ℕ} (h : p∈S) := (mem_filter.mp h).2
  have sp {p : ℕ} (h : p∈S) := (Nat.mem_primesLE.mp (mem_filter.mp h).1)
  have bp {p : ℕ} (h : p∈B) := (Nat.mem_primesLE.mp (mem_filter.mp h).1)
  have posS (n : ℕ) : 0 ≤ ∑ p∈S,both R p n := sum_nonneg fun _ _ => both_nonneg _ _ _
  have posB (n : ℕ) : 0 ≤ ∑ p∈B,both R p n := sum_nonneg fun _ _ => both_nonneg _ _ _
  have point (n : ℕ) (hn : n<N) :
      bigHit R cut n ≤ (∑ p∈S,both R p n)+∑ p∈B,both R p n := by
    unfold bigHit mark
    split
    · rename_i ht
      obtain ⟨nz,p,hp,hcut,hpn,hpd⟩ := ht
      have hd : p≤D := (Nat.le_of_dvd (digits_pos R 0 n nz) hpd).trans (cutoff_sum R (hn.trans hN))
      have pr : p∈Nat.primesLE D := Nat.mem_primesLE.mpr ⟨hd,hp⟩
      have one : both R p n=1 := by simp [both,mark,hpn,hpd]
      by_cases he : p<R.r k
      · have h := Finset.single_le_sum (f:=fun q => both R q n)
          (fun _ _ => both_nonneg _ _ _) (show p∈S from mem_filter.mpr ⟨pr,hcut,he⟩)
        linarith [posB n]
      · have h := Finset.single_le_sum (f:=fun q => both R q n)
          (fun _ _ => both_nonneg _ _ _) (show p∈B from mem_filter.mpr ⟨pr,by omega⟩)
        linarith [posS n]
    · linarith [posS n,posB n]
  have summed : total (bigHit R cut) L H ≤
      (∑ p∈S,total (both R p) L H)+∑ p∈B,total (both R p) L H := by
    unfold total
    rw [sum_comm (s:=S),sum_comm (s:=B),← sum_add_distrib]
    apply sum_le_sum
    intro x hx
    have hq : (H+1)*L ≤ N := (Nat.le_div_iff_mul_le (weight_pos R (k+2))).mp hH
    rw [Nat.succ_mul,Nat.mul_comm H L] at hq
    exact point _ (by have := mem_range.mp hx;omega)
  have sumS : ∑ p∈S,invsq p ≤ tailSq cut := by
    calc
      _ = ∑ p∈S,if cut≤p then invsq p else 0 := sum_congr rfl fun p h => (if_pos (small_mem h).1).symm
      _ ≤ _ := (summable_tail cut).sum_le_tsum _ (fun p _ => by split <;> simp [invsq_nonneg])
  have sb : (B.card:ℝ)≤Nat.primeCounting D := by
    exact_mod_cast (Finset.card_le_card (filter_subset _ _)).trans_eq (Nat.primesLE_card_eq_primeCounting D)
  apply summed.trans
  apply add_le_add
  · calc
      _ ≤ ∑ p∈S,(L:ℝ)*(2*invsq p) := sum_le_sum fun p h => small_wide R k H p (sp h).2 (small_mem h).2
      _ = (L:ℝ)*(2*∑ p∈S,invsq p) := by rw [mul_sum,mul_sum]
      _ ≤ _ := by gcongr
  · calc
      _ ≤ ∑ _p∈B,(2:ℝ)*weight R k := sum_le_sum fun p h => large_block R k H p (bp h).2 (mem_filter.mp h).2
      _ = (2*weight R k)*(B.card:ℝ) := by simp [mul_comm]
      _ ≤ _ := by gcongr

end
end Conjectures.MixedDigit
