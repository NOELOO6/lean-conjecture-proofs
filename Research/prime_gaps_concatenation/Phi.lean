import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.NumberTheory.PrimeCounting
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A finite-set foundation for a prime-count certificate. The recurrence counts
positive integers up to an inclusive endpoint and does not enumerate them when used recursively. -/
namespace FiroozCount
open Finset

def rough (x w : ℕ) := (Icc 1 x).filter (fun n => n.Coprime w)

def phi (x w : ℕ) := (rough x w).card

theorem mem_rough {x w n : ℕ} : n ∈ rough x w ↔ 1 ≤ n ∧ n ≤ x ∧ n.Coprime w := by
  simp only [rough, mem_filter,mem_Icc,and_assoc]

theorem phi_one (x : ℕ) : phi x 1 = x := by simp [phi,rough]

theorem rough_split (x w p : ℕ) (hp : p.Prime) (hw : p.Coprime w) : (rough x (p*w)) ∪ ((rough (x/p) w).image (p*·)) = rough x w := by
  classical
  ext n
  simp only [mem_union,mem_image,mem_rough,Nat.coprime_mul_iff_right]
  constructor
  · rintro (⟨hl,hu,_,hc⟩ | ⟨k,⟨hl,hu,hc⟩,rfl⟩)
    · exact ⟨hl,hu,hc⟩
    · exact ⟨Nat.mul_pos hp.pos hl, (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hp.pos).1 hu),
        hw.mul_left hc⟩
  · rintro ⟨hl,hu,hc⟩
    by_cases d : p ∣ n
    · obtain ⟨k,rfl⟩ := d
      right
      refine ⟨k,⟨?_,?_,(Nat.coprime_mul_iff_left.mp hc).2⟩,rfl⟩
      · by_contra! h; have : k=0 := by omega
        simp [this] at hl
      · exact (Nat.le_div_iff_mul_le hp.pos).2 (by simpa [Nat.mul_comm] using hu)
    · exact Or.inl ⟨hl,hu,(hp.coprime_iff_not_dvd.mpr d).symm,hc⟩

theorem rough_disjoint (x w p : ℕ) (hp : p.Prime) : Disjoint (rough x (p*w)) ((rough (x/p) w).image (p*·)) := by
  classical
  rw [Finset.disjoint_left]
  intro n hn hbad
  obtain ⟨k,_,rfl⟩ := mem_image.mp hbad
  have hc := (Nat.coprime_mul_iff_right.mp (mem_rough.mp hn).2.2).1
  exact (hp.coprime_iff_not_dvd.mp hc.symm) (dvd_mul_right _ _)

theorem phi_step (x w p : ℕ) (hp : p.Prime) (hw : p.Coprime w) :
    phi x (p*w) + phi (x/p) w = phi x w := by
  classical
  have split := rough_split x w p hp hw
  have dis := rough_disjoint x w p hp
  have hc := congrArg Finset.card split
  rw [card_union_of_disjoint dis,card_image_of_injective _ (fun a b e => Nat.eq_of_mul_eq_mul_left hp.pos e)] at hc
  exact hc

end FiroozCount
#print axioms FiroozCount.phi_step
