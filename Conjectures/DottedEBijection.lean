import Conjectures.DottedECut

namespace Conjectures.DottedEmbedding
open Function Set Finset
noncomputable section
open Classical
variable {X Y : Type*} [LinearOrder X] [LinearOrder Y]

def Last (p : Y ↪ X) (c : X) : Prop := c ∉ Set.range p ∧ ∀ x, c < x → x ∈ Set.range p

theorem Last.unique {p : Y ↪ X} {c d : X} (h : Last p c) (g : Last p d) : c = d := by
  apply le_antisymm <;> apply le_of_not_gt
  · exact fun t => h.1 (g.2 _ t)
  · exact fun t => g.1 (h.2 _ t)

theorem last_join {c : X} (r : Right c ↪ Y) (l : Free r ↪ Left c) : Last (join r l) c :=
  ⟨(join_gap ..).mpr (Or.inl rfl),fun x hx => ⟨_,join_r r l ⟨x,hx⟩⟩⟩

def rightOf (p : Y ↪ X) {c} (h : Last p c) : Right c ↪ Y where
  toFun t := (h.2 _ t.2).choose
  inj' := by
    intro x y e
    apply Subtype.ext
    exact (h.2 _ x.2).choose_spec.symm.trans ((congrArg p e).trans (h.2 _ y.2).choose_spec)

@[simp] theorem rightOf_pos (p : Y ↪ X) {c} (h : Last p c) (t : Right c) :
    p (rightOf p h t)=t.val := (h.2 _ t.2).choose_spec

def leftOf (p : Y ↪ X) {c} (h : Last p c) : Free (rightOf p h) ↪ Left c where
  toFun y := ⟨p y.val,by
    rcases lt_trichotomy (p y.val) c with hl|he|hr
    · exact hl
    · exact False.elim (h.1 ⟨_,he⟩)
    · exact False.elim (y.2 ⟨⟨_,hr⟩,p.injective (rightOf_pos p h ⟨_,hr⟩)⟩)⟩
  inj' := fun _ _ e => Subtype.ext (p.injective (congrArg Subtype.val e))

theorem reassemble (p : Y ↪ X) {c} (h : Last p c) :
    join (rightOf p h) (leftOf p h) = p := by
  ext y
  rcases split_rank (rightOf p h) y with ⟨a,rfl⟩|⟨b,rfl⟩
  · rw [join_l]; rfl
  · rw [join_r,rightOf_pos]

abbrev Packs (X Y : Type*) [LinearOrder X] [LinearOrder Y] :=
  Σ c : X, Σ r : Draw Yᵒᵈ (Right c)ᵒᵈ, Draw (Left c) (Free (B:=Y) r.1)

def glue (w : Packs X Y) : Draw X Y :=
  ⟨join w.2.1.val w.2.2.val,(join_valid ..).mpr ⟨w.2.2.2,w.2.1.2⟩⟩

theorem glue_inj : Injective (glue (X:=X) (Y:=Y)) := by
  rintro ⟨c,⟨r,hr⟩,⟨l,hl⟩⟩ ⟨d,⟨s,hs⟩,⟨k,hk⟩⟩ e
  have eq : join r l=join s k := congrArg Subtype.val e
  obtain rfl : c=d := Last.unique (p:=join s k) (eq ▸ last_join r l) (last_join s k)
  obtain rfl : r=s := by
    ext x
    apply (join s k).injective
    exact ((congrArg (fun q : Y ↪ X => q (r x)) eq).symm.trans (join_r r l x)).trans (join_r s k x).symm
  obtain rfl : l=k := by
    ext x
    exact ((join_l r l x).symm.trans (congrArg (fun (p : Y ↪ X) => p x.val) eq)).trans (join_l r k x)
  rfl

theorem exists_last [Fintype X] [Fintype Y] (p : Y ↪ X) (hlt : Fintype.card Y < Fintype.card X) :
    ∃ c, Last p c := by
  have nh : ∃ x, x ∉ Set.range p := by
    by_contra! he
    exact (not_le.mpr hlt) (Fintype.card_le_of_surjective _ he)
  let f := univ.filter fun x => x ∉ Set.range p
  have hf : f.Nonempty := by
    obtain ⟨x,hx⟩ := nh
    exact ⟨x,mem_filter.mpr ⟨mem_univ _,hx⟩⟩
  refine ⟨f.max' hf, (mem_filter.mp (f.max'_mem hf)).2,?_⟩
  intro x hx
  by_contra h
  exact (not_le.mpr hx) (le_max' f x (mem_filter.mpr ⟨mem_univ _,h⟩))

theorem glue_surj [Fintype X] [Fintype Y] (hlt : Fintype.card Y < Fintype.card X) :
    Surjective (glue (X:=X) (Y:=Y)) := by
  rintro ⟨p,hp⟩
  obtain ⟨c,hc⟩ := exists_last p hlt
  have vv := (join_valid (rightOf p hc) (leftOf p hc)).mp (by simpa only [reassemble] using hp)
  exact ⟨⟨c,⟨rightOf p hc,vv.2⟩,⟨leftOf p hc,vv.1⟩⟩,Subtype.ext (reassemble p hc)⟩

end
end Conjectures.DottedEmbedding
