import Conjectures.DottedEToggle
import Conjectures.DottedEBase
import Mathlib.Algebra.BigOperators.Intervals

namespace Conjectures.DottedEmbedding
open Set Function Finset
noncomputable section
open Classical

abbrev F (N m : ℕ) := {p : Draw (Fin N) (Fin m) // Front p.val}
abbrev B (N m : ℕ) := {p : Draw (Fin N) (Fin (m+1)) // Back p.val}

def erase (N m : ℕ) (q : B N m) : F N m := by
  let e := q.val.val
  have h := back_last e q.property
  have ve : Valid e := q.val.property
  have v := (toggle_valid e h ve)
  exact ⟨⟨drop e,v.1⟩,(front_covered _ h).mpr v.2⟩
where
  toggle_valid (e : Fin (m+1) ↪ Fin N) (h : Last (drop e) (e (Fin.last m))) (he : Valid e) :
      Valid (drop e) ∧ Covered (drop e) (e (Fin.last m)) :=
    (valid_add (drop e) h).mp (by rw [add_drop]; exact he)

theorem erase_inj (N m : ℕ) : Injective (erase N m) := by
  rintro ⟨⟨e,ve⟩,be⟩ ⟨⟨f,vf⟩,bf⟩ eq
  have h : drop e=drop f := congrArg (fun p : F N m => p.val.val) eq
  have pos : e (Fin.last m)=f (Fin.last m) :=
    Last.unique (p:=drop f) (h ▸ back_last e be) (back_last f bf)
  apply Subtype.ext; apply Subtype.ext
  change e = f
  apply DFunLike.ext
  intro i
  induction i using Fin.lastCases with
  | last => exact pos
  | cast i => exact congrArg (fun p : Fin m ↪ Fin N => p i) h

theorem erase_surj (N m : ℕ) (h : m < N) : Surjective (erase N m) := by
  rintro ⟨⟨p,v⟩,f⟩
  obtain ⟨c,hc⟩ := exists_last p (by simpa using h)
  let q := add p c hc.1
  have vq : Valid q := (valid_add p hc).mpr ⟨v,(front_covered p hc).mp f⟩
  have bq : Back q := by
    intro x hx
    obtain ⟨i,rfl⟩ := hc.2 x (by simpa [q] using hx)
    exact ⟨_,add_old p i⟩
  refine ⟨⟨⟨q,vq⟩,bq⟩,?_⟩
  apply Subtype.ext; apply Subtype.ext
  change drop (add p c hc.1) = p
  exact drop_add p (hc:=hc.1)

def frontCount (N m : ℕ) := Fintype.card (F N m)

theorem successive (N m : ℕ) (hm : m < N) :
    total N (m+1) = frontCount N (m+1) + frontCount N m := by
  let halves : Draw (Fin N) (Fin (m+1)) ≃ B N m ⊕ F N (m+1) :=
    (Equiv.sumCompl (fun p : Draw (Fin N) (Fin (m+1)) => Back p.val)).symm
  have eq : Fintype.card (B N m) = frontCount N m :=
    Fintype.card_congr (Equiv.ofBijective (erase N m) ⟨erase_inj N m,erase_surj N m hm⟩)
  calc
    _ = Fintype.card (B N m ⊕ F N (m+1)) := Fintype.card_congr halves
    _ = Fintype.card (B N m) + Fintype.card (F N (m+1)) := by rw [Fintype.card_sum]
    _ = _ := by rw [eq,Nat.add_comm]; rfl

theorem front_start (N : ℕ) : total N 0=frontCount N 0 := by
  apply Fintype.card_congr
  exact { toFun := fun p => ⟨p,True.intro⟩,invFun:=Subtype.val,left_inv:=fun _=>rfl,right_inv:=fun _=>rfl }

theorem front_finish (n : ℕ) : frontCount (n+1) (n+1) = 0 := by
  have : IsEmpty (F (n+1) (n+1)) := ⟨fun p => p.property
    (fun x _ => Finite.surjective_of_injective p.val.val.injective x)⟩
  exact Fintype.card_eq_zero

theorem partial_alt (N t : ℕ) (ht : t ≤ N) :
    ∑ m ∈ range (t+1), (-1:ℤ)^m * total N m = (-1:ℤ)^t * frontCount N t := by
  induction t with
  | zero => simp [front_start]
  | succ t ih =>
    rw [sum_range_succ,ih (by omega),successive _ _ (by omega),Nat.cast_add,pow_succ]
    ring

theorem boundary (n : ℕ) :
    ∑ j ∈ range (n+2), (-1:ℤ)^(n+1-j) * count (n+1-j) j = 0 := by
  calc
    _ = ∑ j ∈ range (n+2), (-1:ℤ)^(n+1-j) * total (n+1) (n+1-j) := by
      apply sum_congr rfl
      intro j hj
      unfold count
      rw [Nat.sub_add_cancel (by have := mem_range.mp hj; omega)]
    _ = ∑ j ∈ range (n+2), (-1:ℤ)^j * total (n+1) j := by
      exact sum_range_reflect (fun j => (-1:ℤ)^j * total (n+1) j) (n+2)
    _ = 0 := by rw [partial_alt _ _ le_rfl,front_finish]; simp

end
end Conjectures.DottedEmbedding
