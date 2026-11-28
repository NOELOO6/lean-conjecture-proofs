module

public import Conjectures.InvolutionExtensions

/-! # Counting involutions by the partner of a distinguished point -/

@[expose] public section
namespace Conjectures.Involution
open Finset Equiv
noncomputable section
open scoped Classical

def identical (α : Type*) : Inv α := ⟨Equiv.refl _,fun _ => rfl⟩
def flip : Inv Bool := ⟨⟨Bool.not,Bool.not,Bool.not_not,Bool.not_not⟩,Bool.not_not⟩

def point {α : Type*} (x : α) : Unit ↪ α := ⟨fun _ => x,fun _ _ _ => Subsingleton.elim ..⟩
def pair {α : Type*} (x y : α) (h : x≠y) : Bool ↪ α :=
  ⟨fun b => if b then y else x,by rintro (_|_) (_|_) <;> simp_all [Ne.symm h]⟩

def fiber {α : Type*} (x y : α) := {σ : Inv α // σ.1 x=y}
instance {α : Type*} [Finite α] (x y : α) : Finite (fiber x y) :=
  inferInstanceAs (Finite {σ : Inv α // σ.1 x=y})

theorem fiber_fixed {α : Type*} [Fintype α] (x : α) :
    Nat.card (fiber x x)=number (Fintype.card α-1) := by
  have e : fiber x x ≃ Extends (point x) (identical Unit) :=
    Equiv.subtypeEquivRight (fun σ => ⟨fun h _ => h,fun h => h ()⟩)
  rw [Nat.card_congr e,count_extensions,Fintype.card_unit]

theorem fiber_pair {α : Type*} [Fintype α] (x y : α) (h : x≠y) :
    Nat.card (fiber x y)=number (Fintype.card α-2) := by
  have e : fiber x y ≃ Extends (pair x y h) flip := by
    apply Equiv.subtypeEquivRight
    intro σ
    constructor
    · intro he b
      cases b with
      | false => exact he
      | true => change σ.1 y=x; rw [←he,σ.2]
    · intro he
      exact he false
  rw [Nat.card_congr e,count_extensions,Fintype.card_bool]

theorem number_rec (n : ℕ) : number (n+2)=number (n+1)+(n+1)*number n := by
  let x : Fin (n+2) := 0
  have e := Equiv.sigmaFiberEquiv (fun σ : Inv (Fin (n+2)) => σ.1 x)
  have hh : number (n+2)=∑ y, Nat.card (fiber x y) := (Nat.card_congr e).symm.trans (by
    rw [Nat.card_sigma]; rfl)
  rw [hh,←add_sum_erase _ _ (mem_univ x),fiber_fixed,Fintype.card_fin]
  change number (n+1)+(∑ y∈univ.erase x, Nat.card (fiber x y))=_
  congr 1
  calc
    _ = ∑ _y∈univ.erase x, number n := by
      apply sum_congr rfl
      intro y hy
      rw [fiber_pair x y (Ne.symm (ne_of_mem_erase hy)),Fintype.card_fin,Nat.add_sub_cancel]
    _ = _ := by simp [card_erase_of_mem,card_univ,Fintype.card_fin]

theorem number_small (α : Type*) [Finite α] [Subsingleton α] :
    Nat.card (Inv α)=1 := by
  letI : Nonempty (Inv α) := ⟨identical α⟩
  haveI : Subsingleton (Inv α) := inferInstance
  exact Nat.card_unique

theorem number_zero : number 0=1 := number_small (Fin 0)
theorem number_one : number 1=1 := number_small (Fin 1)

theorem number_pos (n : ℕ) : 0<number n := by
  letI : Nonempty (Inv (Fin n)) := ⟨identical _⟩
  exact Nat.card_pos

end
end Conjectures.Involution
