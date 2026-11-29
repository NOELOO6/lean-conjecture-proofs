module

public import Conjectures.QueenGame

/-! # Direct certification of the first three rounds -/

@[expose] public section
namespace Conjectures.QueenSpiral
open Finset

instance (p q : Point) : Decidable (attacks p q) := inferInstanceAs
  (Decidable (p.1=q.1 ∨ p.2=q.2 ∨ p.1-p.2=q.1-q.2 ∨ p.1+p.2=q.1+q.2))

instance (occ enemy : Finset ℕ) (c : ℕ) : Decidable (legal occ enemy c) :=
  inferInstanceAs (Decidable (c∉occ ∧ ∀ e∈enemy,¬attacks (spiral c) (spiral e)))
def allowed (occ enemy : Finset ℕ) (c : ℕ) : Bool := decide (legal occ enemy c)

theorem allowed_iff {occ enemy : Finset ℕ} {c : ℕ} :
    allowed occ enemy c=true ↔ legal occ enemy c := by simp [allowed]

theorem next_check {occ enemy : Finset ℕ} (c : ℕ)
    (h : (allowed occ enemy c && (List.range c).all (fun i => !allowed occ enemy i))=true) :
    nextCell occ enemy=c := by
  simp only [Bool.and_eq_true,List.all_eq_true,List.mem_range,Bool.not_eq_true'] at h
  apply next_eq (allowed_iff.mp h.1)
  intro i hi g;simpa [allowed_iff.mpr g] using h.2 i hi

noncomputable section
def b0 : State := ⟨∅,∅⟩
def b1 : State := ⟨{0},{9}⟩
def b2 : State := ⟨{2,0},{15,9}⟩
def b3 : State := ⟨{18,2,0},{21,15,9}⟩

theorem m0 : blackMove b0=0 := next_check _ (by decide +kernel)
theorem m1 : redMove (afterBlack b0)=9 := by
  simp only [redMove,afterBlack,m0];apply next_check;decide +kernel
theorem m2 : blackMove b1=2 := next_check _ (by decide +kernel)
theorem m3 : redMove (afterBlack b1)=15 := by
  simp only [redMove,afterBlack,m2];apply next_check;decide +kernel
theorem m4 : blackMove b2=18 := next_check _ (by decide +kernel)
theorem m5 : redMove (afterBlack b2)=21 := by
  simp only [redMove,afterBlack,m4];apply next_check;decide +kernel

theorem state_zero : state 0=b0 := rfl
theorem state_one : state 1=b1 := by
  change afterRed (afterBlack b0)=b1
  rw [afterRed,m1];simp only [afterBlack,m0];rfl
theorem state_two : state 2=b2 := by
  rw [state,state_one];rw [afterRed,m3];simp only [afterBlack,m2];rfl
theorem state_three : state 3=b3 := by
  rw [state,state_two];rw [afterRed,m5];simp only [afterBlack,m4];rfl

theorem base_board : Board (state 3) (-2) 2 (-2) 2 := by
  rw [state_three];constructor
  · intro p
    have h0 : spiral 0=bPoint 0 := by decide +kernel
    have h2 : spiral 2=bPoint 1 := by decide +kernel
    have h18 : spiral 18=bPoint (-2) := by decide +kernel
    simp only [b3,contains,mem_insert,mem_singleton]
    constructor
    · rintro ⟨j,(rfl|rfl|rfl),h⟩
      · exact ⟨-2,by norm_num [Inside],by norm_num [goodB],h.symm.trans h18⟩
      · exact ⟨1,by norm_num [Inside],by norm_num [goodB],h.symm.trans h2⟩
      · exact ⟨0,by norm_num [Inside],by norm_num [goodB],h.symm.trans h0⟩
    · rintro ⟨x,box,g,rfl⟩
      unfold Inside at box;unfold goodB at g
      rcases (show x= -2 ∨ x=1 ∨ x=0 by omega) with rfl|rfl|rfl
      · exact ⟨18,by simp,h18⟩
      · exact ⟨2,by simp,h2⟩
      · exact ⟨0,by simp,h0⟩
  · intro p
    have h9 : spiral 9=rPoint (-1) := by decide +kernel
    have h15 : spiral 15=rPoint 2 := by decide +kernel
    have h21 : spiral 21=rPoint (-2) := by decide +kernel
    simp only [b3,contains,mem_insert,mem_singleton]
    constructor
    · rintro ⟨j,(rfl|rfl|rfl),h⟩
      · exact ⟨-2,by norm_num [Inside],by norm_num [goodR],h.symm.trans h21⟩
      · exact ⟨2,by norm_num [Inside],by norm_num [goodR],h.symm.trans h15⟩
      · exact ⟨-1,by norm_num [Inside],by norm_num [goodR],h.symm.trans h9⟩
    · rintro ⟨y,box,g,rfl⟩
      unfold Inside at box;unfold goodR at g
      rcases (show y= -2 ∨ y=2 ∨ y= -1 by omega) with rfl|rfl|rfl
      · exact ⟨21,by simp,h21⟩
      · exact ⟨15,by simp,h15⟩
      · exact ⟨9,by simp,h9⟩

end
end Conjectures.QueenSpiral
