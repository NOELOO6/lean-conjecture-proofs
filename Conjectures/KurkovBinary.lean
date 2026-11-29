module

public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Tactic

/-! # Kurkov's binary recurrence

Write a positive integer as 2ᵃ(2k+1). The original A025480 at the
preceding integer is k. Removing or moving the least binary one leads
to the two prefVal identities used in the enumeration.
-/

@[expose] public section
namespace Conjectures.Kurkov
open Finset

def low (n : ℕ) := 2^(padicValNat 2 n)
def tail (n : ℕ) := n/(2*low n)
def ruler (n : ℕ) := tail (n+1)

def b (m : ℕ) : ℕ :=
  if m≤1 then 1 else
    let n := m/2
    if m%2=1 then b n+b (tail n)
    else b (n-low n)+b (m-low n)+b (tail n)
termination_by m
decreasing_by
  all_goals have hlo : 0<low (m/2) := by unfold low; positivity
  all_goals have ht : tail (m/2)≤m/2 := Nat.div_le_self _ _
  all_goals omega

def node (a k : ℕ) := 2^a*(2*k+1)
theorem node_pos (a k : ℕ) : 0<node a k := by unfold node; positivity
theorem low_node (a k : ℕ) : low (node a k)=2^a := by
  unfold low node
  rw [padicValNat.mul (by positivity) (by positivity),padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd (show ¬2∣2*k+1 by omega),add_zero]
theorem tail_node (a k : ℕ) : tail (node a k)=k := by
  rw [tail,low_node,node,mul_comm 2 (2^a),Nat.mul_div_mul_left _ _ (by positivity : 0<2^a)]
  omega
theorem ruler_even (n : ℕ) : ruler (2*n)=n := by
  simpa [ruler,node] using tail_node 0 n
theorem ruler_odd (n : ℕ) : ruler (2*n+1)=ruler n := by
  have h : low (2*(n+1))=2*low (n+1) := by
    simp only [low,padicValNat.mul (by decide : (2:ℕ)≠0) (by omega : n+1≠0),padicValNat_self,
      pow_add,pow_one]
  rw [ruler,ruler,show 2*n+1+1=2*(n+1) by omega,tail,tail,h,Nat.mul_div_mul_left _ _ (by decide : 0<2)]

theorem b_zero : b 0=1 := by rw [b,if_pos (by decide)]
theorem b_one : b 1=1 := by rw [b,if_pos (by decide)]
theorem b_odd {n : ℕ} (hn : 0<n) : b (2*n+1)=b n+b (tail n) := by
  rw [b,if_neg (by omega)]
  simp [show (2*n+1)/2=n by omega,show (2*n+1)%2=1 by omega]
theorem b_even {n : ℕ} (hn : 0<n) : b (2*n)=b (n-low n)+b (2*n-low n)+b (tail n) := by
  rw [b,if_neg (by omega)]
  simp [show 2*n/2=n by omega,show 2*n%2=0 by omega]

def val (n : ℕ) : ℤ := b n
def prefVal (a k : ℕ) := val (node a k)

theorem prefix_inc (a k : ℕ) :
    prefVal (a+1) k=val (2^(a+1)*k)+prefVal a (2*k)+val k := by
  have he : node (a+1) k=2*node a k := by simp [node,pow_succ]; ring
  have h₁ : node a k-low (node a k)=2^(a+1)*k := by
    rw [low_node,node,pow_succ,mul_add,mul_one,Nat.add_sub_cancel,mul_assoc]
  have h₂ : 2*node a k-low (node a k)=node a (2*k) := by
    rw [low_node,node,node,show 2*(2^a*(2*k+1))=2^a*(2*(2*k)+1)+2^a by ring,Nat.add_sub_cancel]
  unfold prefVal val
  rw [he,b_even (node_pos a k),h₁,h₂,tail_node]
  push_cast; rfl

theorem prefix_zero_node (b k : ℕ) : prefVal 0 (node b k)=prefVal b k+val k := by
  have h : node 0 (node b k)=2*node b k+1 := by simp [node]
  unfold prefVal val
  rw [h,b_odd (node_pos b k),tail_node]
  push_cast; rfl

theorem prefix_pair (a b k : ℕ) :
    prefVal a (node b k)=val k+(a+1:ℤ)*prefVal (a+b) k+
      ∑ j∈range a,prefVal (b+j) k := by
  induction a generalizing b with
  | zero => rw [prefix_zero_node]; simp; ring
  | succ a ih =>
    rw [prefix_inc]
    have h₁ : 2^(a+1)*node b k=node (a+b+1) k := by unfold node; rw [←mul_assoc,←pow_add]; congr 2; omega
    have h₂ : 2*node b k=node (b+1) k := by unfold node; rw [pow_succ]; ring
    rw [h₁,h₂,ih,sum_range_succ']
    change prefVal (a+b+1) k+_+prefVal b k=_
    simp only [Nat.cast_succ]
    rw [show a+(b+1)=a+b+1 by omega,show a+1+b=a+b+1 by omega]
    have shifted : (∑ j∈range a,prefVal (b+(j+1)) k)=∑ j∈range a,prefVal (b+1+j) k :=
      sum_congr rfl fun j _ => congrArg (fun t => prefVal t k) (by omega)
    rw [shifted,Nat.add_zero]
    ring

end Conjectures.Kurkov
