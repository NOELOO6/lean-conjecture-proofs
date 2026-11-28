module

public import Conjectures.MenageBoardCount
public import Mathlib.Tactic.LinearCombination

/-! # Adjacent differences and unimodality of the ménage rows -/

@[expose] public section
namespace Conjectures.Menage
open Conjectures.Rook.Path
noncomputable section

/-- One-based indexing, as in OEIS A332709. -/
def entry : ℕ → ℕ → ℕ
  | N+1,k+1 => Nat.card (fiber N k)
  | _,_ => 0

theorem entry_eval (p q : ℕ) (hp : 0<p) (hq : 0<q) :
    (entry (p+q+1) (p+2):ℤ)=pair (2*p) (2*q) (signedFact (p+q)) :=
  fiber_eval _ _ hp hq

theorem reflection {n k : ℕ} (hk : 3≤k) (hn : k≤n) :
    entry n k=entry n (n+3-k) := by
  let p := k-2
  let q := n-k+1
  have hp : 0<p := by dsimp [p]; omega
  have hq : 0<q := by dsimp [q]; omega
  have hl := entry_eval p q hp hq
  have hr := entry_eval q p hq hp
  have e₁ : p+q+1=n := by dsimp [p,q]; omega
  have e₂ : p+2=k := by dsimp [p]; omega
  have e₃ : q+2=n+3-k := by dsimp [q]; omega
  rw [e₁,e₂,pair_swap] at hl
  rw [Nat.add_comm q p,e₁,e₃] at hr
  exact_mod_cast hl.trans hr.symm

theorem transfer (a d : ℕ) (f : ℕ → ℤ) :
    pair (a+2) (a+d+1) f-pair a (a+d+3) f=
      (-1:ℤ)^(a+1)*eval d (fun j => f (j+(a+1))) := by
  rw [pair_left,show a+d+3=(a+d+1)+2 by omega,pair_right a (a+d+1)]
  linear_combination cassini a d f

def auxiliary (d : ℕ) := eval (2*d+1) (signedFact (d+1))

theorem difference_param (t d : ℕ) :
    (entry (2*t+5+d) (t+4):ℤ)-entry (2*t+5+d) (t+3)=auxiliary d := by
  let a := 2*t+2
  let b := 2*d+1
  let N := 2*t+4+d
  have h := transfer a b (signedFact N)
  have odd : (-1:ℤ)^(a+1) = -1 := by
    change (-1:ℤ)^(2*t+2+1)=_
    rw [pow_succ,pow_add,pow_mul]
    norm_num
  have shiftEq (j : ℕ) : signedFact N (j+(a+1))= -signedFact (d+1) j := by
    simp only [signedFact,pow_add,odd]
    rw [show N-(j+(a+1))=d+1-j by dsimp [N,a]; omega]
    ring
  rw [odd] at h
  simp only [shiftEq,eval,Finset.sum_neg_distrib,neg_mul,one_mul,neg_neg] at h
  have h₁ := entry_eval (t+2) (t+2+d) (by omega) (by omega)
  have h₂ := entry_eval (t+1) (t+3+d) (by omega) (by omega)
  rw [show (t+2)+(t+2+d)=N by dsimp [N]; omega,
    show 2*(t+2)=a+2 by dsimp [a]; omega,
    show 2*(t+2+d)=a+b+1 by dsimp [a,b]; omega] at h₁
  rw [show (t+1)+(t+3+d)=N by dsimp [N]; omega,
    show 2*(t+1)=a by dsimp [a]; omega,
    show 2*(t+3+d)=a+b+3 by dsimp [a,b]; omega] at h₂
  rw [show N+1=2*t+5+d by dsimp [N]; omega] at h₁ h₂
  rw [h₁,h₂]
  exact h

theorem difference {n k : ℕ} (hk : 4≤k) (hn : 2*k-3≤n) :
    (entry n k:ℤ)-entry n (k-1)=auxiliary (n-(2*k-3)) := by
  have h := difference_param (k-4) (n-(2*k-3))
  rw [show 2*(k-4)+5+(n-(2*k-3))=n by omega,
    show k-4+4=k by omega,show k-4+3=k-1 by omega] at h
  exact h

theorem increasing {n i : ℕ} (hi : 3 ≤ i) (h : i < (n+3)/2) :
    entry n i ≤ entry n (i+1) := by
  have e := difference (k := i+1) (by omega) (n := n) (by omega)
  have hpos := odd_path_nonneg (n-(2*(i+1)-3))
  change 0 ≤ auxiliary _ at hpos
  simp only [Nat.add_sub_cancel] at e
  omega

theorem unimodal (n : ℕ) (hn : 3 ≤ n) :
    ∃ p : ℕ, 3 ≤ p ∧ p ≤ n ∧ (∀ i : ℕ, 3 ≤ i → i < p → entry n i ≤ entry n (i+1)) ∧
      (∀ i : ℕ, p ≤ i → i < n → entry n (i+1) ≤ entry n i) := by
  refine ⟨(n+3)/2,by omega,by omega,fun _ => increasing,?_⟩
  intro i hi hin
  have h₁ := reflection (k := i+1) (n := n) (by omega) (by omega)
  have h₂ := reflection (k := i) (n := n) (by omega) (by omega)
  by_cases he : n+3-(i+1) = i
  · rw [h₁,he]
  · rw [h₁,h₂]
    have h := increasing (n := n) (i := n+3-(i+1)) (by omega) (by omega)
    rwa [show n+3-(i+1)+1 = n+3-i by omega] at h

#print axioms difference
#print axioms unimodal
end
end Conjectures.Menage
