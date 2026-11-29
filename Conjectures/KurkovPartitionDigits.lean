module

public import Conjectures.KurkovBinaryLayers
public import Conjectures.KurkovSweepPolynomials

/-! # Following the signed binary digits through the partition layers -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

def walk (n t : ℕ) : ℕ → ℕ
  | 0 => t
  | b+1 => if n.testBit (n.log2-b) then 2*walk n t b+1 else 2*walk n t b-1

theorem walk_pos (n t b : ℕ) (hn : 0<n) : 0<walk n t (b+1) := by
  induction b with
  | zero => simp [walk,Nat.testBit_log2 hn.ne']
  | succ b ih => rw [walk];split <;> omega

theorem powers_part (t j : ℕ) : powers t j=part j t := by
  induction t generalizing j with
  | zero => simp [powers,part_zero]
  | succ t ih =>
    rw [powers,←act_pos,act_congr true j (g:=fun r => part r t) (fun r _ => ih r),positive_shift]

theorem digit_layers (n t b j : ℕ) (hn : 0<n) (hj : 0<j) :
    digits n (powers t) b j=layer b j (walk n t b) := by
  induction b generalizing j with
  | zero => exact powers_part t j
  | succ b ih =>
    change act _ j (fun r => digits n (powers t) b (r+1))=_
    rw [act_congr _ j (g:=fun r => layer b (r+1) (walk n t b)) (fun r _ => ih _ (by omega))]
    by_cases hb : n.testBit (n.log2-b)=true
    · simp only [hb,walk,if_true];exact forward_layer _ _ _
    · have hfalse : n.testBit (n.log2-b)=false := Bool.eq_false_iff.mpr hb
      have hw : walk n t b≠0 := by
        cases b with
        | zero => simp [Nat.testBit_log2 hn.ne'] at hb
        | succ b => exact (walk_pos n t b hn).ne'
      simp only [hfalse,walk,Bool.false_eq_true,if_false,backward_layer _ _ _ hj,past,if_neg hw]

theorem walk_prefix (n t b : ℕ) (hn : 0<n) (hb : b≤n.log2+1) :
    walk n t b+2^b=2^b*t+2*(n/2^(n.log2+1-b))+1 := by
  induction b with
  | zero =>
    have h : n<2^(n.log2+1) := Nat.lt_log2_self
    simp [walk,Nat.div_eq_of_lt h]
  | succ b ih =>
    have hi := ih (by omega)
    let m := n/2^(n.log2-b)
    have he : n/2^(n.log2+1-b)=m/2 := by
      dsimp [m];rw [Nat.div_div_eq_div_mul,←pow_succ];congr 2;omega
    rw [he] at hi
    have e : n.log2+1-(b+1)=n.log2-b := by omega
    rw [e,walk,pow_succ,Nat.mul_right_comm (2^b) 2 t]
    change _=2^b*t*2+2*m+1
    by_cases ht : n.testBit (n.log2-b)=true
    · rw [if_pos ht]
      have hh : m%2=1 := by simpa [m,Nat.testBit_eq_decide_div_mod_eq] using ht
      omega
    · rw [if_neg ht]
      have hh : m%2≠1 := by simpa [m,Nat.testBit_eq_decide_div_mod_eq] using ht
      have hw : 0<walk n t b := by
        cases b with
        | zero => simp [Nat.testBit_log2 hn.ne'] at ht
        | succ b => exact walk_pos n t b hn
      omega

end Conjectures.KurkovPartitions
