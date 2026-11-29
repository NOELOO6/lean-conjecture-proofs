module

public import Conjectures.CubePlaneCharts

/-! # Counting the affine height charts

A missing fourth height lies below zero or above n. Complementing
each of the three input heights interchanges these cases. In the
lower case the input heights satisfy b+c<a, so their exact count is
the sum of the triangular numbers up to n.
-/

@[expose] public section
namespace Conjectures.CubePlanes
open Finset

def Lower (n : ℕ) := {t : Triple n // t.2.1.val+t.2.2.val<t.1.val}
def mirror {n : ℕ} (t : Triple n) : Triple n := (t.1.rev,t.2.1.rev,t.2.2.rev)

theorem mirror_twice {n : ℕ} (t : Triple n) : mirror (mirror t)=t := by simp [mirror]

theorem mirror_height {n : ℕ} (t : Triple n) :
    height (liftTriple (mirror t)) 3=(n:ℤ)-height (liftTriple t) 3 := by
  simp only [mirror,liftTriple,height,Fin.val_rev]
  have := t.1.isLt; have := t.2.1.isLt; have := t.2.2.isLt
  omega

theorem lower_iff {n : ℕ} (t : Triple n) :
    t.2.1.val+t.2.2.val<t.1.val ↔ height (liftTriple t) 3<0 := by
  simp only [height,liftTriple]; omega

def badCode (n : ℕ) : Bool × Lower n → BadTriple n
  | (false,t) => ⟨t.val,fun h => (not_lt_of_ge h.1) ((lower_iff _).mp t.2)⟩
  | (true,t) => ⟨mirror t.val,by
    have := (lower_iff _).mp t.2
    rw [mirror_height]
    intro h; obtain ⟨_,_⟩ := h; omega⟩

theorem bad_bijective (n : ℕ) : Function.Bijective (badCode n) := by
  constructor
  · rintro ⟨a,s⟩ ⟨b,t⟩ h
    have hv:=congrArg Subtype.val h
    cases a <;> cases b
    · exact Prod.ext rfl (Subtype.ext hv)
    · change s.val=mirror t.val at hv
      have hs:=(lower_iff _).mp s.2
      rw [hv,mirror_height] at hs
      have ht:=(lower_iff _).mp t.2
      omega
    · change mirror s.val=t.val at hv
      have ht:=(lower_iff _).mp t.2
      rw [← hv,mirror_height] at ht
      have hs:=(lower_iff _).mp s.2
      omega
    · change mirror s.val=mirror t.val at hv
      have hh:=congrArg mirror hv
      rw [mirror_twice,mirror_twice] at hh
      exact Prod.ext rfl (Subtype.ext hh)
  · rintro ⟨t,h⟩
    by_cases low : height (liftTriple t) 3<0
    · exact ⟨(false,⟨t,(lower_iff _).mpr low⟩),rfl⟩
    · have g : height (liftTriple (mirror t)) 3<0 := by
        rw [mirror_height]
        unfold inside at h
        omega
      exact ⟨(true,⟨mirror t,(lower_iff _).mpr g⟩),Subtype.ext (mirror_twice t)⟩

def LowerSlots (n : ℕ) := Σ a : Fin (n+1), Σ b : Fin a.val, Fin (a.val-b.val)

def lowerEquiv (n : ℕ) : Lower n ≃ LowerSlots n where
  toFun t := ⟨t.val.1,⟨t.val.2.1.val,by have := t.2; omega⟩,
    ⟨t.val.2.2.val,by change t.val.2.2.val<t.val.1.val-t.val.2.1.val; have := t.2; omega⟩⟩
  invFun s := ⟨(s.1,⟨s.2.1.val,by have := s.2.1.isLt; have := s.1.isLt; omega⟩,
    ⟨s.2.2.val,by have := s.2.2.isLt; have := s.1.isLt; omega⟩),
    by change s.2.1.val+s.2.2.val<s.1.val; have := s.2.2.isLt; have := s.2.1.isLt; omega⟩
  left_inv _ := rfl
  right_inv _ := rfl

def triangular (a : ℕ) := ∑ b∈range a,(a-b)
def tetrahedral (n : ℕ) := ∑ a∈range (n+1),triangular a

theorem twice_triangular (a : ℕ) : 2*triangular a=a*(a+1) := by
  induction a with
  | zero => simp [triangular]
  | succ a ih =>
    have recu : triangular (a+1)=triangular a+(a+1) := by
      unfold triangular
      rw [sum_range_succ']
      simp only [Nat.succ_sub_succ_eq_sub,Nat.sub_zero]
    rw [recu,Nat.mul_add,ih]; ring

theorem six_tetrahedral (n : ℕ) : 6*tetrahedral n=n*(n+1)*(n+2) := by
  induction n with
  | zero => simp [tetrahedral,triangular]
  | succ n ih =>
    have e:=twice_triangular (n+1)
    rw [tetrahedral,sum_range_succ,← tetrahedral,Nat.mul_add,ih]
    nlinarith

theorem lower_card (n : ℕ) : Nat.card (Lower n)=tetrahedral n := by
  rw [Nat.card_congr (lowerEquiv n)]
  change Nat.card (Σ a : Fin (n+1),Σ b : Fin a.val,Fin (a.val-b.val))=_
  rw [Nat.card_sigma]
  simp only [Nat.card_sigma,Nat.card_fin]
  unfold tetrahedral triangular
  rw [Fin.sum_univ_eq_sum_range (fun a => ∑ b : Fin a, (a-b.val))]
  apply sum_congr rfl
  intro a _
  exact Fin.sum_univ_eq_sum_range (fun b => a-b) _

theorem graph_count (n : ℕ) :
    Nat.card (Graphs n)=(n+1)*(2*(n+1)^2-1) := by
  rw [← Nat.card_congr (graphEquiv n)]
  change Nat.card (Triple n ⊕ Fin 3 × BadTriple n)=_
  have bc := Nat.card_congr (Equiv.ofBijective _ (bad_bijective n))
  have finiteLower : Finite (Lower n) := inferInstanceAs (Finite {t : Triple n // _})
  have finiteBad : Finite (BadTriple n) := inferInstanceAs (Finite {t : Triple n // _})
  rw [Nat.card_sum]
  have cb : Nat.card Bool=2 := by simp [Nat.card_eq_fintype_card]
  simp only [Triple,Nat.card_prod,← bc,lower_card,Nat.card_fin,cb]
  have h:=six_tetrahedral n
  have hp : 0<2*(n+1)^2 := by positivity
  have cut : 2*(n+1)^2-1+1=2*(n+1)^2 := by omega
  nlinarith only [h,congrArg (fun a : ℕ => (n+1)*a) cut,cut]

end Conjectures.CubePlanes
