module

public import Conjectures.KurkovBinaryShifts

/-! # Adding higher binary denominations commutes with the matrix updates -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

def layer : ℕ → ℕ → ℕ → ℚ
  | 0,j,q => part j q
  | i+1,j,q => ∑ d∈range (q/2^(i+1)+1),layer i j (q-2^(i+1)*d)

theorem forward_layer (i j q : ℕ) : act true j (fun r => layer i (r+1) q)=
    layer (i+1) j (2*q+1) := by
  induction i generalizing q with
  | zero =>
    simp only [layer,part,act_sum,positive_shift]
    rw [show (2*q+1)/2^(0+1)=q by omega]
    rw [←sum_range_reflect]
    apply sum_congr rfl;intro x hx
    congr 1;have := mem_range.mp hx;omega
  | succ i ih =>
    change act true j (fun r => ∑ d∈range (q/2^(i+1)+1),layer i (r+1) (q-2^(i+1)*d))=_
    rw [act_sum,layer]
    simp_rw [ih]
    let w := 2^(i+1)
    have hw : 0<w := by positivity
    rw [show 2^(i+1+1)=2*w by dsimp [w];ring,←Nat.div_div_eq_div_mul,
      show (2*q+1)/2=q by omega]
    apply sum_congr rfl;intro d hd
    have bound := (Nat.le_div_iff_mul_le hw).mp (Nat.le_of_lt_succ (mem_range.mp hd))
    rw [Nat.mul_comm d w] at bound
    congr 1
    change 2*(q-w*d)+1=2*q+1-2*w*d
    rw [Nat.mul_sub,Nat.mul_assoc];omega

def past (i j q : ℕ) : ℚ := if q=0 then 0 else layer i j (2*q-1)

theorem past_expand (i j q : ℕ) : past (i+2) j q=
    ∑ d∈range (q/2^(i+1)+1),past (i+1) j (q-2^(i+1)*d) := by
  cases q with
  | zero => simp [past]
  | succ q =>
    let w := 2^(i+1)
    have hw : 0<w := by positivity
    rw [past,if_neg (by omega),layer,show 2^(i+2)=2*w by dsimp [w];ring,
      ←Nat.div_div_eq_div_mul,show (2*(q+1)-1)/2=q by omega]
    apply sum_subset_zero_on_sdiff (range_mono (Nat.succ_le_succ (Nat.div_le_div_right (by omega : q≤q+1)))) _ _
    · intro d hd
      have h := mem_sdiff.mp hd
      simp only [mem_range,not_lt] at h
      have a : q/w<d := by omega
      have b : q < d*w := (Nat.div_lt_iff_lt_mul hw).mp a
      simp [past,show q+1-2^(i+1)*d=0 by change q+1-w*d=0;rw [Nat.mul_comm w];omega]
    · intro d hd
      have b := (Nat.le_div_iff_mul_le hw).mp (Nat.le_of_lt_succ (mem_range.mp hd))
      have b' : w*d≤q := by simpa [Nat.mul_comm] using b
      rw [past,if_neg (show q+1-2^(i+1)*d≠0 by change q+1-w*d≠0;omega)]
      congr 1
      change 2*(q+1)-1-2*w*d=2*(q+1-w*d)-1
      rw [Nat.mul_sub,Nat.mul_assoc];omega

theorem backward_layer (i j q : ℕ) (hj : 0<j) : act false j (fun r => layer i (r+1) q)=
    past (i+1) j q := by
  induction i generalizing q with
  | zero =>
    cases q with
    | zero =>
      simpa [past,layer,part_zero,unitColumn,hj.ne'] using (negative_shifts j).1
    | succ q =>
      change act false j (fun r => ∑ s∈range (q+1+1),part r (2*s))=_
      rw [act_sum,sum_range_succ' (n:=q+1)]
      simp only [mul_zero]
      have h0 := (negative_shifts j).1
      rw [h0,unitColumn,if_neg hj.ne',add_zero]
      have sh (s : ℕ) : act false j (fun r => part r (2*(s+1)))=part j (2*s+1) := by
        rw [show 2*(s+1)=2*s+1+1 by omega];exact (negative_shifts j).2 _
      simp_rw [sh]
      rw [past,if_neg (by omega),layer,show (2*(q+1)-1)/2^(0+1)=q by omega,←sum_range_reflect]
      apply sum_congr rfl;intro x hx
      simp only [layer]
      congr 1;have := mem_range.mp hx;omega
  | succ i ih =>
    change act false j (fun r => ∑ d∈range (q/2^(i+1)+1),layer i (r+1) (q-2^(i+1)*d))=_
    rw [act_sum,past_expand]
    simp_rw [ih]

end Conjectures.KurkovPartitions
