module

public import Conjectures.DivisorColumnPeriods

/-! # Classifying the two-part partitions in OEIS A337976 -/
@[expose] public section
namespace Conjectures.DivisorColumns
open Finset
noncomputable section

def admissible (n s : ℕ) := 0<s ∧ s<n-s ∧ s∣n-s ∧ (n-s-s)∣n ∧ n/(n-s-s)≤s

instance (n s : ℕ) : Decidable (admissible n s) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

def twoParts (n : ℕ) := (range (n+1)).filter fun s => admissible n s

theorem classify {n s : ℕ} (hn : 10≤n) :
    admissible n s ↔ (3∣n ∧ s=n/3) ∨ (4∣n ∧ s=n/4) := by
  constructor
  · rintro ⟨hs,hlt,⟨q,hq⟩,dv,_⟩
    have h1 : s*1<s*q := by simpa [←hq] using hlt
    have hq2 : 1<q := Nat.lt_of_mul_lt_mul_left h1
    have eqn : n=s*(q+1) := by rw [Nat.mul_succ,←hq];omega
    have diff : n-s-s=s*(q-1) := by rw [hq,Nat.mul_sub,Nat.mul_one]
    rw [diff,eqn] at dv
    have div := (Nat.mul_dvd_mul_iff_left hs).mp dv
    have two : q-1∣2 := (Nat.dvd_add_right (dvd_refl (q-1))).mp
      (show q-1∣q-1+2 by rwa [show q-1+2=q+1 by omega])
    have := Nat.le_of_dvd (by decide : 0<2) two
    rcases (show q=2 ∨ q=3 by omega) with e|e <;> subst q <;> rw [eqn]
    · left;exact ⟨dvd_mul_left _ _,(Nat.mul_div_cancel _ (by decide : 0<3)).symm⟩
    · right;exact ⟨dvd_mul_left _ _,(Nat.mul_div_cancel _ (by decide : 0<4)).symm⟩
  · rintro (⟨⟨r,hr⟩,es⟩|⟨⟨r,hr⟩,es⟩)
    · rw [hr,Nat.mul_div_cancel_left _ (by decide : 0<3)] at es
      subst s;rw [hr];have hp : 0<r := by omega
      refine ⟨by omega,by omega,⟨2,by omega⟩,?_,?_⟩
      · rw [show 3*r-r-r=r by omega];exact dvd_mul_left .. 
      · rw [show 3*r-r-r=r by omega,Nat.mul_div_cancel _ hp];omega
    · rw [hr,Nat.mul_div_cancel_left _ (by decide : 0<4)] at es
      subst s;rw [hr];have hp : 0<r := by omega
      refine ⟨by omega,by omega,⟨3,by omega⟩,?_,?_⟩
      · exact ⟨2,by omega⟩
      · rw [show 4*r-r-r=2*r by omega,show 4*r=2*(2*r) by omega,Nat.mul_div_cancel _ (by omega)];omega

theorem partition_count (n : ℕ) (hn : 10≤n) : ((twoParts n).card:ℤ)=ind n 3+ind n 4 := by
  classical
  have e : twoParts n=((if 3∣n then {n/3} else ∅) ∪ (if 4∣n then {n/4} else ∅) : Finset ℕ) := by
    ext s;unfold twoParts;rw [mem_filter,classify hn]
    split_ifs <;> simp_all <;> omega
  rw [e];unfold ind
  by_cases h3 : 3∣n <;> by_cases h4 : 4∣n <;> simp [h3,h4,show n/3≠n/4 by omega]

end
end Conjectures.DivisorColumns
