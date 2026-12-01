import ParityPackets
import SquarefreeWindow
import PopTotal
namespace FiroozCount.PrimeParity
open Finset

def contribution (x d : ℕ) := if Squarefree d then halfDivisor (x/d^2) else 0

def rejected (bits off len : ℕ) :=
  if len=1 then (bits.testBit off).toNat else
  popWords ((bits>>>off) % (1 <<< len)) ((len+15)/16)

private theorem rejected_count (b o l : ℕ) (room : l ≤ 32768) :
    rejected b o l=ones (b>>>o) l := by
  rw [rejected];split
  · subst l;simp [ones,Nat.testBit_shiftRight]
  · rw [Nat.shiftLeft_eq,Nat.one_mul,pop_prefix (by omega) (by omega)]

private theorem quotient_const {x a l i : ℕ} (pos : 0 < a) (hi : i < l)
    (ends : x/a^2=x/(a+(l-1))^2) : x/(a+i)^2=x/a^2 := by
  have above := Nat.div_le_div_left (a:=x) (Nat.pow_le_pow_left (by omega : a ≤ a+i) 2) (pow_pos pos _)
  have below := Nat.div_le_div_left (a:=x) (Nat.pow_le_pow_left (by omega : a+i ≤ a+(l-1)) 2)
    (pow_pos (by omega : 0<a+i) _)
  omega

private theorem group_weight {x b a off n q : ℕ}
    (mask : ∀ i < n,Squarefree (a+i) ↔ b.testBit (off+i)=false)
    (same : ∀ i < n,x/(a+i)^2=q) :
    linearSum (contribution x) a n+ones (b>>>off) n*halfDivisor q=n*halfDivisor q := by
  induction n with
  | zero => simp [linearSum,ones]
  | succ n ih =>
    have prev:=ih (fun i h=>mask i (by omega)) (fun i h=>same i (by omega))
    have step : ones (b>>>off) (n+1)=ones (b>>>off) n+(b.testBit (off+n)).toNat := by
      simp only [ones,sum_range_succ,Nat.testBit_shiftRight]
    rw [linearSum,step,Nat.add_mul,Nat.succ_mul,contribution,same n (by omega)]
    cases e : b.testBit (off+n) with
    | false =>
      rw [if_pos ((mask n (by omega)).mpr e)]
      simp only [Bool.toNat_false,Nat.zero_mul,Nat.add_zero];omega
    | true =>
      have reject : ¬Squarefree (a+n) := fun h=>by have := (mask n (by omega)).mp h; rw [e] at this; contradiction
      rw [if_neg reject];simp only [Bool.toNat_true,Nat.one_mul,Nat.add_zero];omega

theorem group_value {x base off l b : ℕ} (pos : 0<base+off) (width : l ≤ 32768)
    (mask : ∀ i < l, Squarefree (base+off+i) ↔ b.testBit (off+i)=false)
    (ends : x/(base+off)^2=x/(base+off+(l-1))^2) :
    linearSum (contribution x) (base+off) l=(l-rejected b off l)*halfDivisor (x/(base+off)^2) := by
  rw [rejected_count _ _ _ width,Nat.sub_mul]
  have eq:=group_weight mask (fun i h=>quotient_const pos h ends)
  omega

end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.group_value
