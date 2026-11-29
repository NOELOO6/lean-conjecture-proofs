module

public import Conjectures.Rule262Initial

/-! # The half-axis of rule 262 after step 30

A width-four strip at the right edge agrees after eight generations
and a translation by eight. Its backward dependencies stay inside the
earlier strip. In the interior the two vertical neighbours agree by
reflection, so three consecutive dark axial cells keep the middle one
dark. The two facts determine the entire half-axis at every late step.
-/

@[expose] public section
namespace Conjectures.Rule262
open OuterTotalistic
def pattern (t d : ℕ) : Bool := decide (d=0 ∨ t%2=1 ∧ d≤2)

private theorem seed : ∀ i : Fin 5,∀ j : Fin 39,
    read 38 (26+i.val+8) j=read 30 (26+i.val) j := by decide +kernel

theorem strip : ∀ t : ℕ,30≤t → ∀ x y : ℤ,(t:ℤ)-4≤x →
    cell 262 (t+8) (x+8) y=cell 262 t x y := by
  apply propagate 262 30 8 4
  intro x y hx
  rw [finite_correct (by decide),finite_correct (by decide)]
  by_cases h : x≤30 ∧ y.natAbs≤38
  · have h₁ : ((x+8).natAbs:ℕ)=26+(x-26).toNat+8 := by omega
    have h₂ : x.natAbs=26+(x-26).toNat := by omega
    change read 38 (x+8).natAbs y.natAbs=read 30 x.natAbs y.natAbs
    rw [h₁,h₂]
    have hi : (x-26).toNat<5 := by omega
    have hj : y.natAbs<39 := by omega
    exact seed ⟨(x-26).toNat,hi⟩ ⟨y.natAbs,hj⟩
  · simp only [read];split_ifs <;> (try rfl) <;> omega

private theorem edge_seeds : ∀ s : Fin 8,∀ d : Fin 5,
    read (30+s.val) (30+s.val-d.val) 0=pattern (30+s.val) d.val := by decide +kernel

theorem edge {t d : ℕ} (ht : 30≤t) (hd : d≤4) :
    cell 262 t ((t:ℤ)-d) 0=pattern t d := by
  induction t using Nat.strong_induction_on with | _ t ih
  by_cases h : t<38
  · rw [finite_correct (by omega)]
    simp only [Int.natAbs_zero]
    have e : ((t:ℤ)-d).natAbs=t-d := by omega
    rw [e]
    simpa only [show 30+(t-30)=t by omega] using edge_seeds ⟨t-30,by omega⟩ ⟨d,by omega⟩
  · have st:=strip (t-8) (by omega) (((t-8:ℕ):ℤ)-d) 0 (by omega)
    rw [show t-8+8=t by omega,show (((t-8:ℕ):ℤ)-d)+8=(t:ℤ)-d by omega] at st
    rw [st,ih _ (by omega) (by omega)]
    simp only [pattern,show (t-8)%2=t%2 by omega]

private theorem empty_axis (v : Bool) : step 262 false false false v v=false := by cases v <;> decide

theorem interior (t : ℕ) (ht : 30≤t) : ∀ x : ℤ,x.natAbs+3≤t → cell 262 t x 0=false := by
  induction t,ht using Nat.le_induction with
  | base =>
    intro x hx
    rw [finite_correct (by decide)]
    exact (by decide +kernel : ∀ i : Fin 28,read 30 i 0=false) ⟨x.natAbs,by omega⟩
  | succ t ht ih =>
    intro x hx
    rw [quadrant 262 (t+1) x 0]
    generalize he : x.natAbs=i at *
    change cell 262 (t+1) (i:ℤ) 0=false
    by_cases h : i+4≤t
    · rw [cell,ih _ (by omega),ih _ (by omega),ih _ (by omega)]
      have v:=reflect_y 262 t (i:ℤ) 1
      change step 262 false false false (cell 262 t i 1) (cell 262 t i (-1))=false
      rw [v,empty_axis]
    · have e:=edge (t:=t+1) (d:=t+1-i) (by omega) (by omega)
      rw [show ((t+1:ℕ):ℤ)-((t+1-i:ℕ):ℤ)=(i:ℤ) by omega] at e
      rw [e];simp only [pattern,decide_eq_false_iff_not];omega

theorem half_axis {t x : ℕ} (ht : 30≤t) (hx : x≤t) :
    cell 262 t (x:ℤ) 0=pattern t (t-x) := by
  by_cases h : t-x≤4
  · simpa only [show (t:ℤ)-((t-x:ℕ):ℤ)=(x:ℤ) by omega] using edge ht h
  · rw [interior t ht _ (by omega)]
    simp [pattern,show t-x≠0 by omega,show ¬t-x≤2 by omega]

end Conjectures.Rule262
