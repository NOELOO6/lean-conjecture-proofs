import Conjectures.DottedEBase
namespace Conjectures.DottedEmbedding
open Function Set Finset
noncomputable section
open Classical

theorem draw_card (X Y : Type*) [LinearOrder X] [LinearOrder Y] [Fintype X] [Fintype Y] :
    Fintype.card (Draw X Y) = total (Fintype.card X) (Fintype.card Y) := by
  exact Fintype.card_congr (moveEquiv (Fintype.orderIsoFinOfCardEq X rfl).symm
    (Fintype.orderIsoFinOfCardEq Y rfl).symm)

theorem left_card {N : ℕ} (c : Fin N) : Fintype.card (Left c) = c.val := by
  rw [Fintype.card_of_subtype (Finset.Iio c) (by simp)]
  exact Fin.card_Iio _

theorem right_card {N : ℕ} (c : Fin N) : Fintype.card (Right c) = N-1-c.val := by
  rw [Fintype.card_of_subtype (Finset.Ioi c) (by simp)]
  exact Fin.card_Ioi _

theorem free_card {A B : Type*} [Fintype A] [Fintype B] (r : A ↪ B) :
    Fintype.card (Free r) = Fintype.card B - Fintype.card A := by
  change Fintype.card {y : B // y ∉ Set.range r}=_
  rw [Fintype.card_subtype_compl,Fintype.card_range]

theorem nat_free_card {A B : Type*} [Fintype A] [Fintype B] (r : A ↪ B) :
    Nat.card (Free r) = Fintype.card B - Fintype.card A := by
  rw [Nat.card_eq_fintype_card]
  exact free_card r

set_option maxHeartbeats 1900000 in
theorem sum_cut (N m : ℕ) (h : m < N) :
    total N m = ∑ c : Fin N, total m (N-1-c.val) * total c.val (m-(N-1-c.val)) := by
  have eq := Fintype.card_congr (Equiv.ofBijective (glue (X:=Fin N) (Y:=Fin m))
    ⟨glue_inj,glue_surj (by simpa using h)⟩)
  change Fintype.card (Packs (Fin N) (Fin m)) = total N m at eq
  rw [←eq]
  unfold Packs
  rw [Fintype.card_sigma]
  apply sum_congr rfl
  intro c _
  rw [Fintype.card_sigma]
  have a (r : Draw (Fin m)ᵒᵈ (Right c)ᵒᵈ) :
      Fintype.card (Draw (Left c) (Free (B:=Fin m) r.val)) = total c.val (m-(N-1-c.val)) := by
    rw [draw_card,left_card]
    congr 1
    let rr : Right c ↪ Fin m := r.val
    calc
      _ = Nat.card (Free rr) := (Nat.card_eq_fintype_card (α:=Free rr)).symm
      _ = Fintype.card (Fin m) - Fintype.card (Right c) := nat_free_card rr
      _ = _ := congrArg₂ Nat.sub (Fintype.card_fin m) (right_card c)
  simp_rw [a]
  simp only [sum_const,card_univ,nsmul_eq_mul]
  congr 1
  rw [draw_card,Fintype.card_orderDual,Fintype.card_orderDual,Fintype.card_fin,right_card]
  rfl

theorem total_impossible {N m : ℕ} (h : N < m) : total N m = 0 := by
  classical
  have : IsEmpty (Draw (Fin N) (Fin m)) :=
    ⟨fun q => by have := Fintype.card_le_of_embedding q.val; simp only [Fintype.card_fin] at this; omega⟩
  exact Fintype.card_eq_zero

theorem convolution (m k : ℕ) :
    count m (k+1) = ∑ j ∈ range (m+1), count (m-j) j * count j k := by
  unfold count
  rw [sum_cut _ _ (by omega)]
  rw [Fin.sum_univ_eq_sum_range (fun c => total m (m+(k+1)-1-c) * total c (m-(m+(k+1)-1-c)))]
  rw [show m+(k+1)=k+(m+1) by omega,Finset.sum_range_add]
  have zero : ∑ x ∈ range k, total m (k+(m+1)-1-x) * total x (m-(k+(m+1)-1-x)) = 0 := by
    apply sum_eq_zero
    intro x hx
    rw [total_impossible (by have := mem_range.mp hx; omega),zero_mul]
  rw [zero,zero_add]
  apply sum_congr rfl
  intro j hj
  have hj' := mem_range.mp hj
  simp only [show k+(m+1)-1-(k+j)=m-j by omega,show m-(m-j)=j by omega,
    show m-j+j=m by omega,Nat.add_comm j k]

end
end Conjectures.DottedEmbedding
