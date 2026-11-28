module

public import Mathlib.Data.Nat.PrimeFin
public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Tactic

/-! # Repeated partial sums after deleting the triangularly placed terms

The input is split into consecutive blocks of lengths 1,2,3,... .
At each stage the last surviving element of every block is circled
and removed before taking partial sums. The partial sums start from
the previous block's circled value at that stage. After t stages the
current block has length n-t.
-/

@[expose] public section
namespace Conjectures.Moessner
open Finset

def tri (n : ℕ) := n*(n+1)/2
def cell (input boundary : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0,j => input j
  | t+1,j => boundary (t+1)+∑ i∈range j,cell input boundary t (i+1)

def block (s : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0,_ => 0
  | n+1,t => if t≤n then cell (fun j => s (tri n+j)) (block s n) t (n+1-t) else 0

def rowSum (s : ℕ → ℕ) (n : ℕ) := ∑ t∈range n,block s n t
noncomputable def primes (j : ℕ) := Nat.nth Nat.Prime (j-1)
def ones (_ : ℕ) := 1

theorem cell_mono {a b c d : ℕ → ℕ} (hab : ∀ i,a i≤b i) (hcd : ∀ i,c i≤d i)
    (t j : ℕ) : cell a c t j≤cell b d t j := by
  induction t generalizing j with
  | zero => exact hab j
  | succ t ih =>
    exact Nat.add_le_add (hcd _) (sum_le_sum fun k _ => ih (k+1))

theorem block_mono {a b : ℕ → ℕ} (h : ∀ i,a i≤b i) (n t : ℕ) : block a n t≤block b n t := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [block]
    split
    · exact cell_mono (fun _ => h _) ih _ _
    · exact le_rfl

theorem prime_ge_one (j : ℕ) : 1≤primes j := (show Nat.Prime (primes j) from Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime _).one_lt.le

theorem prime_dominates (n : ℕ) : rowSum ones n≤rowSum primes n :=
  sum_le_sum fun t _ => block_mono prime_ge_one n t

def seed (b : ℕ → ℕ) (i : ℕ) := if i=0 then 1 else b i

theorem cell_one (b : ℕ → ℕ) (t : ℕ) :
    cell ones b t 1=∑ i∈range (t+1),seed b i := by
  induction t with
  | zero => simp [cell,ones,seed]
  | succ t ih =>
    rw [cell,sum_range_one,Nat.zero_add,ih,sum_range_succ (n:=t+1)]
    simp only [seed,Nat.succ_ne_zero,if_false]; omega

theorem cell_succ (b : ℕ → ℕ) (t j : ℕ) :
    cell ones b (t+1) (j+1)=cell ones b (t+1) j+cell ones b t (j+1) := by
  simp [cell,sum_range_succ,add_assoc]

theorem uniform_cell (b : ℕ → ℕ) (t j : ℕ) :
    cell ones b t (j+1)=∑ i∈range (t+1), (j+(t-i)).choose (t-i)*seed b i := by
  induction t generalizing j with
  | zero => simp [cell,ones,seed]
  | succ t ih =>
    induction j with
    | zero => simp [cell_one]
    | succ j hj =>
      rw [cell_succ,hj,ih]
      rw [sum_range_succ (f:=fun i => (j+(t+1-i)).choose (t+1-i)*seed b i),
        sum_range_succ (f:=fun i => (j+1+(t+1-i)).choose (t+1-i)*seed b i)]
      simp only [Nat.sub_self,Nat.add_zero,Nat.choose_zero_right,one_mul]
      rw [add_right_comm,←sum_add_distrib]
      apply congrArg (·+seed b (t+1))
      apply sum_congr rfl
      intro i hi
      have h := mem_range.mp hi
      rw [show t+1-i=(t-i)+1 by omega,show j+1+(t-i+1)=(j+1+(t-i))+1 by omega,
        Nat.choose_succ_succ,show j+(t-i+1)=j+1+(t-i) by omega]
      ring

theorem block_top (n : ℕ) : block ones (n+1) 0=1 := by simp [block,cell,ones]

theorem transfer {n t : ℕ} (hn : 0<n) (ht : t≤n) :
    block ones (n+1) t=∑ i∈range (t+1), (n-i).choose (t-i)*block ones n i := by
  rw [block,if_pos ht]
  change cell ones (block ones n) t (n+1-t)=_
  rw [show n+1-t=(n-t)+1 by omega,uniform_cell]
  apply sum_congr rfl
  intro i hi
  have h := mem_range.mp hi
  rw [show n-t+(t-i)=n-i by omega]
  unfold seed
  split
  next he =>
    subst i
    obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    rw [block_top]
  next => rfl

end Conjectures.Moessner
