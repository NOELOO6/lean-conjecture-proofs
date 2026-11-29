module

public import Conjectures.KurkovBinary

/-! # Two sums over complete binary intervals -/

@[expose] public section
namespace Conjectures.Kurkov
open Finset

def shifted (n a : ℕ) : ℤ := ∑ k∈range (2^n),val (2^a*k)
def headed (n a : ℕ) : ℤ := ∑ k∈range (2^n),prefVal a k

private theorem split_bits (f : ℕ → ℤ) (m : ℕ) :
    (∑ i∈range (2*m),f i)=(∑ i∈range m,f (2*i)) + ∑ i∈range m,f (2*i+1) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [show 2*(m+1)=2*m+1+1 by omega,sum_range_succ,sum_range_succ,ih,sum_range_succ,sum_range_succ]
    ring

theorem shift_next (n a : ℕ) : shifted (n+1) a=shifted n (a+1)+headed n a := by
  unfold shifted headed
  rw [pow_succ',split_bits]
  simp [prefVal,node,pow_succ,mul_assoc]

theorem head_next (n a : ℕ) : headed (n+1) a=headed n (a+1)-shifted n (a+1)+
    (a+1:ℤ)*headed n a+∑ j∈range a,headed n j := by
  unfold shifted headed
  rw [pow_succ',split_bits]
  have odd (k : ℕ) : prefVal a (2*k+1)=val k+(a+1:ℤ)*prefVal a k+∑ j∈range a,prefVal j k := by
    simpa only [node,pow_zero,one_mul,Nat.add_zero,Nat.zero_add] using prefix_pair a 0 k
  have even (k : ℕ) : prefVal a (2*k)=prefVal (a+1) k-val (2^(a+1)*k)-val k := by
    rw [prefix_inc]; ring
  simp_rw [odd,even]
  rw [mul_sum,sum_comm (s:=range a) (t:=range (2^n))]
  simp only [sum_add_distrib,sum_sub_distrib]
  ring

theorem shift_initial (a : ℕ) : shifted 0 a=1 := by simp [shifted,val,b_zero]
theorem head_initial (a : ℕ) : headed 0 a=2*a+1 := by
  simp only [headed,pow_zero,sum_range_one]
  induction a with
  | zero => simp [prefVal,node,val,b_one]
  | succ a ih => simp [prefix_inc,val,b_zero] at *; linarith

end Conjectures.Kurkov
