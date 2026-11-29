module

public import Conjectures.StaircaseLevels
public import Mathlib.Algebra.GCDMonoid.Finset

/-! # Alternating sums of consecutive-part partition indicators -/
@[expose] public section
namespace Conjectures.DivisorColumns
open Finset
open Conjectures.DivisorStaircase (tri base tri_mono)
noncomputable section

/-- A partition of n into j consecutive positive integers has first part a
and total ja+j(j-1)/2. The first part determines the whole partition. -/
def occurs (n j : ℕ) := ∃ a : ℕ,0<a ∧ n=j*a+base j

def term (n j : ℕ) : ℤ := by classical exact if occurs n j then 1 else 0

def column (n : ℕ) : ℕ → ℤ
  | 0 => 0
  | k+1 => column n k + if (k+1)%2=1 then term n (k+1) else -term n (k+1)

def ind (n j : ℕ) : ℤ := if j∣n then 1 else 0

def tally (n k : ℕ) := ∑ i∈range k,ind n (i+1)

theorem base_odd (m : ℕ) : base (2*m+1)=(2*m+1)*m := by
  unfold base;rw [show 2*m+1-1=2*m by omega,Nat.mul_left_comm _ 2 m,Nat.mul_div_cancel_left _ (by decide)]

theorem base_even (m : ℕ) : base (2*m)=m*(2*m-1) := by
  unfold base;rw [Nat.mul_assoc,Nat.mul_div_cancel_left _ (by decide)]

theorem odd_term (n m : ℕ) (h : tri (2*m+1)≤n) : term n (2*m+1)=ind n (2*m+1) := by
  classical
  have iff : occurs n (2*m+1) ↔ (2*m+1)∣n := by
    constructor
    · rintro ⟨a,_,e⟩;exact ⟨a+m,by rw [e,base_odd,Nat.mul_add]⟩
    · rintro ⟨q,e⟩
      have bound : (2*m+1)*(m+1)≤n := by
        rwa [tri,show 2*m+1+1=2*(m+1) by omega,Nat.mul_left_comm _ 2 _,Nat.mul_div_cancel_left _ (by decide)] at h
      rw [e] at bound
      have le := Nat.le_of_mul_le_mul_left bound (by omega : 0<2*m+1)
      exact ⟨q-m,by omega,by rw [e,base_odd,←Nat.mul_add,show q-m+m=q by omega]⟩
  simp [term,ind,iff]

theorem even_term (n m : ℕ) (hm : 0<m) (h : tri (2*m)≤n) :
    term n (2*m)=ind n m-ind n (2*m) := by
  classical
  have iff : occurs n (2*m) ↔ m∣n ∧ ¬2*m∣n := by
    constructor
    · rintro ⟨a,_,e⟩
      have en : n=m*(2*a+(2*m-1)) := by rw [e,base_even];ring
      refine ⟨⟨_,en⟩,?_⟩
      rintro ⟨q,eqn⟩;rw [en,Nat.mul_comm 2 m,Nat.mul_assoc] at eqn
      have := Nat.eq_of_mul_eq_mul_left hm eqn;omega
    · rintro ⟨⟨q,e⟩,nd⟩
      have qo : ¬2∣q := fun ⟨r,hr⟩ => nd ⟨r,by rw [e,hr];ring⟩
      rw [tri,Nat.mul_assoc,Nat.mul_div_cancel_left _ (by decide),e] at h
      have le := Nat.le_of_mul_le_mul_left h hm
      refine ⟨q/2+1-m,by omega,?_⟩
      rw [e,base_even,Nat.mul_comm 2 m,Nat.mul_assoc,←Nat.mul_add];congr 1;omega
  by_cases h1 : m∣n
  · by_cases h2 : 2*m∣n <;> simp [term,ind,iff,h1,h2]
  · have h2 : ¬2*m∣n := fun hp => h1 ((dvd_mul_left m 2).trans hp)
    simp [term,ind,iff,h1,h2]

theorem column_eq (n k : ℕ) (h : tri k≤n) : column n k=tally n k-tally n (k/2) := by
  induction k with
  | zero => simp [column,tally]
  | succ k ih =>
    have ih' := ih ((tri_mono (Nat.le_succ k)).trans h)
    have step (i : ℕ) : tally n (i+1)=tally n i+ind n (i+1) := sum_range_succ ..
    rw [column,ih',step]
    by_cases he : k%2=0
    · have eqn : k+1=2*(k/2)+1 := by omega
      rw [if_pos (by omega),show (k+1)/2=k/2 by omega,eqn,odd_term _ _ (eqn ▸ h)];ring
    · have eqn : k+1=2*(k/2+1) := by omega
      rw [if_neg (by omega),show (k+1)/2=k/2+1 by omega,step,eqn,even_term _ _ (by omega) (eqn ▸ h)];ring

end
end Conjectures.DivisorColumns
