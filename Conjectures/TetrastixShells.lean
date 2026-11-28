module

public import Conjectures.TetrastixOrthants

/-! # Enumeration of the Manhattan spheres in the admissible parity classes -/

@[expose] public section
namespace Conjectures.Tetrastix
open Finset
noncomputable section

def simplex (n : ℕ) := {u : Triple // total u=n}

def simplexEquiv (n : ℕ) : simplex n ≃ (Σ i : Fin (n+1), Fin (n-i.val+1)) where
  toFun u := by
    rcases u with ⟨⟨a,b,c⟩,h⟩
    change a+b+c=n at h
    exact ⟨⟨a,by omega⟩,⟨b,by dsimp; omega⟩⟩
  invFun p := ⟨(p.1.val,p.2.val,n-p.1.val-p.2.val),by
    have h₁ := p.1.isLt
    have h₂ := p.2.isLt
    dsimp only [total]
    omega⟩
  left_inv := by
    rintro ⟨⟨a,b,c⟩,h⟩
    apply Subtype.ext
    change (a,b,n-a-b)=(a,b,c)
    change a+b+c=n at h
    simp only [Prod.mk.injEq,true_and]
    omega
  right_inv := by rintro ⟨⟨i,hi⟩,⟨j,hj⟩⟩; rfl

theorem simplex_count (n : ℕ) : 2*Nat.card (simplex n)=(n+1)*(n+2) := by
  rw [Nat.card_congr (simplexEquiv n),Nat.card_sigma]
  simp only [Nat.card_fin]
  rw [Fin.sum_univ_eq_sum_range (fun i => n-i+1)]
  have hr := sum_range_reflect (fun i => i+1) (n+1)
  simp only [Nat.add_sub_cancel] at hr
  rw [hr,sum_add_distrib]
  simp only [sum_const,card_range,nsmul_eq_mul,mul_one]
  have h := sum_range_id_mul_two (n+1)
  simp only [Nat.add_sub_cancel] at h
  nlinarith

instance (B : Box) : Decidable (valid B) := by unfold valid; infer_instance

def weight (n r : ℕ) := if r ≤ n ∧ (n-r)%2=0 then ((n-r)/2+1)*((n-r)/2+2) else 0

theorem cell_count (n : ℕ) (B : Box) : 2*Nat.card (Cell n B)=
    if valid B then weight n (base B) else 0 := by
  classical
  by_cases hv : valid B
  · rw [if_pos hv]
    unfold weight
    by_cases h : base B ≤ n ∧ (n-base B)%2=0
    · rw [if_pos h]
      let e : Cell n B ≃ simplex ((n-base B)/2) :=
        Equiv.subtypeEquivProp (funext fun x => propext (by
          simp only [hv,true_and]
          omega))
      rw [Nat.card_congr e,simplex_count]
    · rw [if_neg h]
      have : IsEmpty (Cell n B) := ⟨fun x => by have := x.property.2; omega⟩
      simp
  · rw [if_neg hv]
    have : IsEmpty (Cell n B) := ⟨fun x => hv x.property.1⟩
    simp

theorem sum_weights (f : ℕ → ℕ) :
    (∑ B : Box, if valid B then f (base B) else 0)=
      f 0+4*f 1+11*f 2+16*f 3+11*f 4+4*f 5+f 6 := by
  classical
  simp [Fintype.sum_prod_type,Fin.sum_univ_four,valid,base,offset]
  ring

theorem count_twice (n : ℕ) : 2*Nat.card (manhattan n)=
    weight n 0+4*weight n 1+11*weight n 2+16*weight n 3+
    11*weight n 4+4*weight n 5+weight n 6 := by
  classical
  rw [manhattan_count,mul_sum]
  simp_rw [cell_count]
  exact sum_weights (weight n)

theorem manhattan_even (m : ℕ) : Nat.card (manhattan (2*m+6))=3*(2*m+6)^2+2 := by
  have h := count_twice (2*m+6)
  have h0 : weight (2*m+6) 0=(m+3+1)*(m+3+2) := by
    unfold weight
    rw [if_pos (by omega),show (2*m+6-0)/2=m+3 by omega]
  have h1 : weight (2*m+6) 1=0 := if_neg (by omega)
  have h2 : weight (2*m+6) 2=(m+2+1)*(m+2+2) := by
    unfold weight
    rw [if_pos (by omega),show (2*m+6-2)/2=m+2 by omega]
  have h3 : weight (2*m+6) 3=0 := if_neg (by omega)
  have h4 : weight (2*m+6) 4=(m+1+1)*(m+1+2) := by
    unfold weight
    rw [if_pos (by omega),show (2*m+6-4)/2=m+1 by omega]
  have h5 : weight (2*m+6) 5=0 := if_neg (by omega)
  have h6 : weight (2*m+6) 6=(m+0+1)*(m+0+2) := by
    unfold weight
    rw [if_pos (by omega),show (2*m+6-6)/2=m+0 by omega]
  rw [h0,h1,h2,h3,h4,h5,h6] at h
  nlinarith

theorem manhattan_odd (m : ℕ) : Nat.card (manhattan (2*m+7))=3*(2*m+7)^2+1 := by
  have h := count_twice (2*m+7)
  have h0 : weight (2*m+7) 0=0 := if_neg (by omega)
  have h1 : weight (2*m+7) 1=(m+3+1)*(m+3+2) := by
    unfold weight
    rw [if_pos (by omega),show (2*m+7-1)/2=m+3 by omega]
  have h2 : weight (2*m+7) 2=0 := if_neg (by omega)
  have h3 : weight (2*m+7) 3=(m+2+1)*(m+2+2) := by
    unfold weight
    rw [if_pos (by omega),show (2*m+7-3)/2=m+2 by omega]
  have h4 : weight (2*m+7) 4=0 := if_neg (by omega)
  have h5 : weight (2*m+7) 5=(m+1+1)*(m+1+2) := by
    unfold weight
    rw [if_pos (by omega),show (2*m+7-5)/2=m+1 by omega]
  have h6 : weight (2*m+7) 6=0 := if_neg (by omega)
  rw [h0,h1,h2,h3,h4,h5,h6] at h
  nlinarith

theorem manhattan_formula (n : ℕ) : Nat.card (manhattan n)=
    if n=0 then 1 else if n%2=0 then 3*n^2+2 else 3*n^2+1 := by
  by_cases h : n < 6
  · have h₁ := count_twice n
    interval_cases n <;> norm_num [weight] at * <;> omega
  · by_cases e : n%2=0
    · rw [if_neg (by omega),if_pos e]
      obtain ⟨m,hm⟩ : ∃ m, n=2*m+6 := ⟨(n-6)/2,by omega⟩
      simpa only [hm] using manhattan_even m
    · rw [if_neg (by omega),if_neg e]
      obtain ⟨m,hm⟩ : ∃ m, n=2*m+7 := ⟨(n-7)/2,by omega⟩
      simpa only [hm] using manhattan_odd m

end
end Conjectures.Tetrastix
