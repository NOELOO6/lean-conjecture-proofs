import Mathlib.Tactic
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Fintype.Perm

namespace Conjectures.DottedEmbedding
open Function Set
noncomputable section
open Classical
variable {X Y X' Y' : Type*} [LinearOrder X] [LinearOrder Y] [LinearOrder X'] [LinearOrder Y']

def Valid (p : Y ↪ X) : Prop := ∀ a b, p a < p b → b < a →
    (∃ x, x ∉ range p ∧ p a < x ∧ x < p b) ∨
    (∃ z, b < z ∧ z < a ∧ p z < p a) ∨
    (∃ z, a < z ∧ p a < p z ∧ p z < p b)

abbrev Draw (X Y : Type*) [LinearOrder X] [LinearOrder Y] := {p : Y ↪ X // Valid p}

def move (u : X ≃o X') (v : Y ≃o Y') (p : Y ↪ X) : Y' ↪ X' :=
  (v.symm.toOrderEmbedding.toEmbedding.trans p).trans u.toOrderEmbedding.toEmbedding

theorem move_valid (u : X ≃o X') (v : Y ≃o Y') (p : Y ↪ X) (h : Valid p) : Valid (move u v p) := by
  intro a b hx hy
  have hfun : ∀ z, move u v p z = u (p (v.symm z)) := fun _ => rfl
  simp only [hfun,u.lt_iff_lt] at hx
  rcases h _ _ hx (v.symm.strictMono hy) with ⟨x,hx,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
  · refine Or.inl ⟨u x,?_,u.strictMono h₁,u.strictMono h₂⟩
    rintro ⟨z,hz⟩
    exact hx ⟨_,u.injective hz⟩
  · exact Or.inr <| Or.inl ⟨v z,by simpa using v.strictMono h₁,by simpa using v.strictMono h₂,by simpa [hfun] using h₃⟩
  · exact Or.inr <| Or.inr ⟨v z,by simpa using v.strictMono h₁,by simpa [hfun] using h₂,by simpa [hfun] using h₃⟩

def moveEquiv (u : X ≃o X') (v : Y ≃o Y') : Draw X Y ≃ Draw X' Y' where
  toFun p := ⟨_,move_valid u v p.1 p.2⟩
  invFun p := ⟨_,move_valid u.symm v.symm p.1 p.2⟩
  left_inv p := by ext z; simp [move]
  right_inv p := by ext z; simp [move]

abbrev Left (c : X) := {x : X // x < c}
abbrev Right (c : X) := {x : X // c < x}
abbrev Free {A B : Type*} (r : A ↪ B) := {y : B // y ∉ range r}

def join {c : X} (r : Right c ↪ Y) (l : Free r ↪ Left c) : Y ↪ X where
  toFun y := if h : ∃ t, r t = y then (Classical.choose h).1 else (l ⟨y,h⟩).1
  inj' := by
    intro a b h
    dsimp only at h
    split_ifs at h with ha hb hb
    · have e : Classical.choose ha = Classical.choose hb := Subtype.ext h
      exact (Classical.choose_spec ha).symm.trans ((congrArg r e).trans (Classical.choose_spec hb))
    · have h₁ := (Classical.choose ha).2
      have h₂ := (l ⟨b,hb⟩).2
      exact False.elim ((h ▸ h₁).asymm h₂)
    · have h₁ := (Classical.choose hb).2
      have h₂ := (l ⟨a,ha⟩).2
      exact False.elim ((h ▸ h₂).asymm h₁)
    · exact congrArg Subtype.val (l.injective (Subtype.ext h))

@[simp] theorem join_r {c : X} (r : Right c ↪ Y) (l : Free r ↪ Left c) (t : Right c) :
    join r l (r t) = t.val := by
  change dite _ _ _ = _
  rw [dif_pos (show ∃ z, r z = r t from ⟨t,rfl⟩)]
  apply congrArg Subtype.val
  apply r.injective
  exact Classical.choose_spec (show ∃ z, r z = r t from ⟨t,rfl⟩)

@[simp] theorem join_l {c : X} (r : Right c ↪ Y) (l : Free r ↪ Left c) (y : Free r) :
    join r l y.val = (l y).val := by
  change dite _ _ _ = _
  rw [dif_neg (show ¬ ∃ t, r t = y.val from y.2)]

theorem split_rank {c : X} (r : Right c ↪ Y) (y : Y) :
    (∃ a : Free r, a.val=y) ∨ ∃ b, r b=y := by
  by_cases h : y ∈ range r
  · exact Or.inr h
  · exact Or.inl ⟨⟨y,h⟩,rfl⟩

theorem split_slot {c : X} (x : X) : (∃ z : Left c, z.val=x) ∨ x=c ∨ ∃ z : Right c, z.val=x := by
  rcases lt_trichotomy x c with h|h|h
  · exact Or.inl ⟨⟨x,h⟩,rfl⟩
  · exact Or.inr <| Or.inl h
  · exact Or.inr <| Or.inr ⟨⟨x,h⟩,rfl⟩

theorem join_gap {c : X} (r : Right c ↪ Y) (l : Free r ↪ Left c) (x : X) :
    x ∉ range (join r l) ↔ x = c ∨ ∃ u : Left c, u.val=x ∧ u ∉ range l := by
  constructor
  · intro hn
    rcases split_slot (c:=c) x with ⟨u,rfl⟩|rfl|⟨u,rfl⟩
    · refine Or.inr ⟨u,rfl,?_⟩
      rintro ⟨a,rfl⟩
      exact hn ⟨_,join_l r l a⟩
    · exact Or.inl rfl
    · exact False.elim (hn ⟨_,join_r r l u⟩)
  · rintro (rfl|⟨u,rfl,hu⟩) ⟨y,hy⟩
    · rcases split_rank r y with ⟨a,rfl⟩|⟨a,rfl⟩
      · rw [join_l] at hy; exact (l a).2.ne hy
      · rw [join_r] at hy; exact a.2.ne' hy
    · rcases split_rank r y with ⟨a,rfl⟩|⟨a,rfl⟩
      · rw [join_l] at hy; exact hu ⟨a,Subtype.ext hy⟩
      · rw [join_r] at hy; exact ((hy ▸ a.2).asymm u.2)

end
end Conjectures.DottedEmbedding
