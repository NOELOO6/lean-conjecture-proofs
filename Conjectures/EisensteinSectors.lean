module

public import Conjectures.EisensteinMetric
public import Conjectures.EisensteinInterior

/-! # Axis and interior contributions to a coordination shell -/

@[expose] public section
namespace Conjectures.Eisenstein
open Finset

def raw (n : ℕ) (p : ℕ×ℕ) := sortedRad n (min p.1 p.2) (max p.1 p.2)
def shell (n k : ℕ) := ((range n) ×ˢ (range n)).filter fun p => raw n p=k
def axis (n k : ℕ) := (Ico 1 n).filter fun t => min t (n-t)=k
def which (p : ℕ×ℕ) := if p.1=0 then 0 else if p.2=0 then 1 else if p.1=p.2 then 2
    else if p.1<p.2 then 3 else 4
def sector (n k i : ℕ) := (shell n k).filter fun p => which p=i

private theorem raw_left {n t : ℕ} (h : t≤n) : raw n (0,t)=min t (n-t) := by
  simp only [raw,sortedRad,Nat.zero_min,Nat.zero_max,Nat.sub_zero]
  omega
private theorem raw_swap (n a b : ℕ) : raw n (a,b)=raw n (b,a) := by simp [raw,min_comm,max_comm]
private theorem raw_diag {n t : ℕ} (h : t≤n) : raw n (t,t)=min t (n-t) := by
  simp only [raw,sortedRad,min_self,max_self,Nat.sub_self,Nat.zero_max]
  omega

private theorem member (n k a b i : ℕ) :
    (a,b)∈sector n k i ↔ a<n ∧ b<n ∧ raw n (a,b)=k ∧ which (a,b)=i := by
  simp only [sector,shell,mem_filter,mem_product,mem_range]; tauto

private theorem left_axis {n k a b : ℕ} (hk : 0<k) :
    (a,b)∈sector n k 0 ↔ a=0 ∧ b∈axis n k := by
  rw [member]
  simp only [axis,mem_filter,mem_Ico,which]
  by_cases ha : a=0
  · subst a
    simp only [if_true,true_and]
    by_cases h : b<n
    · rw [raw_left h.le]; simp_all <;> omega
    · omega
  · split_ifs <;> simp_all <;> omega

private theorem right_axis {n k a b : ℕ} (hk : 0<k) :
    (a,b)∈sector n k 1 ↔ b=0 ∧ a∈axis n k := by
  rw [member]
  simp only [axis,mem_filter,mem_Ico,which]
  by_cases hb : b=0
  · subst b
    rw [raw_swap]
    by_cases h : a<n
    · rw [raw_left h.le]; split_ifs <;> simp_all <;> omega
    · omega
  · split_ifs <;> simp_all <;> omega

private theorem diag_axis {n k a b : ℕ} (hk : 0<k) :
    (a,b)∈sector n k 2 ↔ a=b ∧ a∈axis n k := by
  rw [member]
  simp only [axis,mem_filter,mem_Ico,which]
  by_cases e : a=b
  · subst b
    by_cases h : a<n
    · rw [raw_diag h.le]; split_ifs <;> simp_all <;> omega
    · omega
  · split_ifs <;> simp_all <;> omega

private theorem incl_inside {k h a b : ℕ} (hh : 0<h) :
    (a,b)∈sector (k+h) k 3 ↔ (a,b)∈inside (k+h) h := by
  rw [member]
  simp only [inside,mem_filter,mem_product,mem_range,which]
  by_cases ab : a<b
  · simp only [raw,sortedRad,min_eq_left ab.le,max_eq_right ab.le]
    split_ifs <;> simp_all <;> omega
  · split_ifs <;> simp_all <;> omega

private theorem rev_inside {k h a b : ℕ} (hh : 0<h) :
    (a,b)∈sector (k+h) k 4 ↔ (b,a)∈inside (k+h) h := by
  rw [member,raw_swap]
  simp only [inside,mem_filter,mem_product,mem_range,which]
  by_cases ab : b<a
  · simp only [raw,sortedRad,min_eq_left ab.le,max_eq_right ab.le]
    split_ifs <;> simp_all <;> omega
  · split_ifs <;> simp_all <;> omega

theorem regions {k h : ℕ} (hk : 0<k) (hh : 0<h) :
    (shell (k+h) k).card=3*(axis (k+h) k).card+2*(inside (k+h) h).card := by
  let n := k+h
  have c₀ : (sector n k 0).card=(axis n k).card := by
    apply card_nbij' Prod.snd (fun t => (0,t))
    · rintro ⟨a,b⟩ hp; exact ((left_axis hk).mp hp).2
    · intro t ht; exact (left_axis hk).mpr ⟨rfl,ht⟩
    · rintro ⟨a,b⟩ hp; obtain ⟨rfl,_⟩ := (left_axis hk).mp hp; rfl
    · intro t _; rfl
  have c₁ : (sector n k 1).card=(axis n k).card := by
    apply card_nbij' Prod.fst (fun t => (t,0))
    · rintro ⟨a,b⟩ hp; exact ((right_axis hk).mp hp).2
    · intro t ht; exact (right_axis hk).mpr ⟨rfl,ht⟩
    · rintro ⟨a,b⟩ hp; obtain ⟨rfl,_⟩ := (right_axis hk).mp hp; rfl
    · intro t _; rfl
  have c₂ : (sector n k 2).card=(axis n k).card := by
    apply card_nbij' Prod.fst (fun t => (t,t))
    · rintro ⟨a,b⟩ hp; exact ((diag_axis hk).mp hp).2
    · intro t ht; exact (diag_axis hk).mpr ⟨rfl,ht⟩
    · rintro ⟨a,b⟩ hp; obtain ⟨rfl,_⟩ := (diag_axis hk).mp hp; rfl
    · intro t _; rfl
  have c₃ : (sector n k 3).card=(inside n h).card := by
    congr 1
    ext ⟨a,b⟩
    exact incl_inside hh
  have c₄ : (sector n k 4).card=(inside n h).card := by
    apply card_nbij' Prod.swap Prod.swap
    · rintro ⟨a,b⟩ hp; exact (rev_inside hh).mp hp
    · rintro ⟨a,b⟩ hp; exact (rev_inside hh).mpr hp
    · intro p _; rfl
    · intro p _; rfl
  have eq := card_eq_sum_card_fiberwise (s:=shell n k) (t:=range 5) (f:=which)
    (fun p _ => by apply mem_range.mpr; unfold which; split_ifs <;> decide)
  simp only [sum_range_succ,sum_range_zero,zero_add] at eq
  change (shell n k).card= (sector n k 0).card+(sector n k 1).card+(sector n k 2).card+
    (sector n k 3).card+(sector n k 4).card at eq
  rw [c₀,c₁,c₂,c₃,c₄] at eq
  change (shell n k).card=3*(axis n k).card+2*(inside n h).card
  omega

end Conjectures.Eisenstein
