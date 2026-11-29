import Mathlib.Data.Set.Operations
import Mathlib.Tactic

/-! # Geometry of the dotted 231 pattern

The dots are points of a permutation diagram. A vertical or horizontal separator
can also protect a decreasing pair. With no separators this is precisely
Baril's dotted pattern with the dot on its smallest entry.
-/
namespace Conjectures.DottedPermutation.Diagram
abbrev Pt := ℤ × ℤ
abbrev Points := Set Pt
abbrev Bars := Set ℤ

def protectedPair (s : Points) (v h : Bars) (a b : Pt) : Prop :=
  (∃ u ∈ v, a.1 < u ∧ u < b.1) ∨
  (∃ t ∈ h, b.2 < t ∧ t < a.2) ∨
  (∃ z ∈ s, z.1 < a.1 ∧ b.2 < z.2 ∧ z.2 < a.2) ∨
  (∃ z ∈ s, a.1 < z.1 ∧ z.1 < b.1 ∧ a.2 < z.2)

def Good (s : Points) (v h : Bars) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, a.1 < b.1 → b.2 < a.2 → protectedPair s v h a b

/-- Standardizing either coordinate preserves extensions and separator tests.
This applies as well when the increasing coordinate maps have gaps. -/
theorem reindex {s : Points} {v h : Bars} {f g : ℤ → ℤ}
    (hf : StrictMono f) (hg : StrictMono g) :
    Good ((fun a : Pt => (f a.1,g a.2)) '' s) (f '' v) (g '' h) ↔ Good s v h := by
  constructor
  · intro good a ha b hb hx hy
    rcases good _ ⟨a,ha,rfl⟩ _ ⟨b,hb,rfl⟩ (hf hx) (hg hy) with
      ⟨_,⟨i,hi,rfl⟩,h₁,h₂⟩|⟨_,⟨i,hi,rfl⟩,h₁,h₂⟩|
      ⟨_,⟨z,hz,rfl⟩,h₁,h₂,h₃⟩|⟨_,⟨z,hz,rfl⟩,h₁,h₂,h₃⟩
    · exact Or.inl ⟨i,hi,hf.lt_iff_lt.mp h₁,hf.lt_iff_lt.mp h₂⟩
    · exact Or.inr <| Or.inl ⟨i,hi,hg.lt_iff_lt.mp h₁,hg.lt_iff_lt.mp h₂⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨z,hz,hf.lt_iff_lt.mp h₁,hg.lt_iff_lt.mp h₂,hg.lt_iff_lt.mp h₃⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨z,hz,hf.lt_iff_lt.mp h₁,hf.lt_iff_lt.mp h₂,hg.lt_iff_lt.mp h₃⟩
  · rintro good _ ⟨a,ha,rfl⟩ _ ⟨b,hb,rfl⟩ hx hy
    rcases good a ha b hb (hf.lt_iff_lt.mp hx) (hg.lt_iff_lt.mp hy) with
      ⟨i,hi,h₁,h₂⟩|⟨i,hi,h₁,h₂⟩|⟨z,hz,h₁,h₂,h₃⟩|⟨z,hz,h₁,h₂,h₃⟩
    · exact Or.inl ⟨_,⟨i,hi,rfl⟩,hf h₁,hf h₂⟩
    · exact Or.inr <| Or.inl ⟨_,⟨i,hi,rfl⟩,hg h₁,hg h₂⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨_,⟨z,hz,rfl⟩,hf h₁,hg h₂,hg h₃⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨_,⟨z,hz,rfl⟩,hf h₁,hf h₂,hg h₃⟩

def reflect (p : Pt) : Pt := (-p.2,-p.1)
def reverseBars (b : Bars) : Bars := (fun i => -i) '' b

theorem reflect_protected {s : Points} {v h : Bars} {a b : Pt}
    (hp : protectedPair s v h a b) :
    protectedPair (reflect '' s) (reverseBars h) (reverseBars v) (reflect a) (reflect b) := by
  rcases hp with ⟨i,hi,ha,hb⟩|⟨i,hi,hb,ha⟩|⟨z,hz,hx,hy,hy'⟩|⟨z,hz,hx,hx',hy⟩
  · exact Or.inr <| Or.inl ⟨-i,⟨i,hi,rfl⟩,neg_lt_neg hb,neg_lt_neg ha⟩
  · exact Or.inl ⟨-i,⟨i,hi,rfl⟩,neg_lt_neg ha,neg_lt_neg hb⟩
  · exact Or.inr <| Or.inr <| Or.inr ⟨reflect z,⟨z,hz,rfl⟩,neg_lt_neg hy',neg_lt_neg hy,neg_lt_neg hx⟩
  · exact Or.inr <| Or.inr <| Or.inl ⟨reflect z,⟨z,hz,rfl⟩,neg_lt_neg hy,neg_lt_neg hx',neg_lt_neg hx⟩

theorem reflect_good {s : Points} {v h : Bars} (hg : Good s v h) :
    Good (reflect '' s) (reverseBars h) (reverseBars v) := by
  rintro _ ⟨a,ha,rfl⟩ _ ⟨b,hb,rfl⟩ h₁ h₂
  exact reflect_protected (hg _ ha _ hb (neg_lt_neg_iff.mp h₂) (neg_lt_neg_iff.mp h₁))

theorem cut_last {l r : Points} {v : Bars} {c : ℤ}
    (hl : ∀ a ∈ l, a.1 < c) (hr : ∀ a ∈ r, c < a.1) (hv : ∀ i ∈ v, i < c) :
    Good (l ∪ r) (insert c v) ∅ ↔ Good l v ∅ ∧ Good r ∅ (Prod.snd '' l) := by
  constructor
  · intro hg
    constructor
    · intro a ha b hb hx hy
      have := hg a (Or.inl ha) b (Or.inl hb) hx hy
      rcases this with ⟨i,hi,hai,hib⟩|⟨t,ht,_,_⟩|⟨z,hz,z₁,z₂,z₃⟩|⟨z,hz,z₁,z₂,z₃⟩
      · rcases hi with rfl|hi
        · exact False.elim ((not_lt_of_ge (hl b hb).le) hib)
        · exact Or.inl ⟨i,hi,hai,hib⟩
      · exact False.elim ht
      · rcases hz with hz|hz
        · exact Or.inr <| Or.inr <| Or.inl ⟨z,hz,z₁,z₂,z₃⟩
        · exact False.elim ((hr z hz).asymm (z₁.trans (hl a ha)))
      · rcases hz with hz|hz
        · exact Or.inr <| Or.inr <| Or.inr ⟨z,hz,z₁,z₂,z₃⟩
        · exact False.elim ((hr z hz).asymm (z₂.trans (hl b hb)))
    · intro a ha b hb hx hy
      have := hg a (Or.inr ha) b (Or.inr hb) hx hy
      rcases this with ⟨i,hi,hai,hib⟩|⟨t,ht,_,_⟩|⟨z,hz,z₁,z₂,z₃⟩|⟨z,hz,z₁,z₂,z₃⟩
      · rcases hi with rfl|hi
        · exact False.elim ((hr a ha).asymm hai)
        · exact False.elim ((hv i hi).asymm ((hr a ha).trans hai))
      · exact False.elim ht
      · rcases hz with hz|hz
        · exact Or.inr <| Or.inl ⟨z.2,⟨z,hz,rfl⟩,z₂,z₃⟩
        · exact Or.inr <| Or.inr <| Or.inl ⟨z,hz,z₁,z₂,z₃⟩
      · rcases hz with hz|hz
        · exact False.elim ((hl z hz).asymm ((hr a ha).trans z₁))
        · exact Or.inr <| Or.inr <| Or.inr ⟨z,hz,z₁,z₂,z₃⟩
  · rintro ⟨left,right⟩ a (ha|ha) b (hb|hb) hx hy
    · rcases left a ha b hb hx hy with ⟨i,hi,h₁,h₂⟩|⟨_,ht,_,_⟩|⟨z,hz,h₁,h₂,h₃⟩|⟨z,hz,h₁,h₂,h₃⟩
      · exact Or.inl ⟨i,Or.inr hi,h₁,h₂⟩
      · exact False.elim ht
      · exact Or.inr <| Or.inr <| Or.inl ⟨z,Or.inl hz,h₁,h₂,h₃⟩
      · exact Or.inr <| Or.inr <| Or.inr ⟨z,Or.inl hz,h₁,h₂,h₃⟩
    · exact Or.inl ⟨c,Or.inl rfl,hl a ha,hr b hb⟩
    · exact False.elim ((hr a ha).asymm (hx.trans (hl b hb)))
    · rcases right a ha b hb hx hy with ⟨_,hi,_,_⟩|⟨_,⟨z,hz,rfl⟩,h₁,h₂⟩|⟨z,hz,h₁,h₂,h₃⟩|⟨z,hz,h₁,h₂,h₃⟩
      · exact False.elim hi
      · exact Or.inr <| Or.inr <| Or.inl ⟨z,Or.inl hz,(hl z hz).trans (hr a ha),h₁,h₂⟩
      · exact Or.inr <| Or.inr <| Or.inl ⟨z,Or.inr hz,h₁,h₂,h₃⟩
      · exact Or.inr <| Or.inr <| Or.inr ⟨z,Or.inr hz,h₁,h₂,h₃⟩



/-- Turning the greatest ordinary rank into the last separator preserves every
old inversion. The extra condition describes exactly when the inverse insertion
of a new greatest rank forms an admissible diagram. -/
theorem toggle_last {s : Points} {v : Bars} {m : Pt}
    (top : ∀ z ∈ s, z.2 < m.2) (lastBar : ∀ i ∈ v, i < m.1) :
    Good (insert m s) v ∅ ↔ Good s (insert m.1 v) ∅ ∧
      ∀ y ∈ s, m.1 < y.1 → ∃ z ∈ s, z.1 < m.1 ∧ y.2 < z.2 := by
  constructor
  · intro hg
    constructor
    · intro a ha b hb hx hy
      rcases hg a (Or.inr ha) b (Or.inr hb) hx hy with ⟨i,hi,h₁,h₂⟩|⟨_,hi,_,_⟩|⟨z,hz,h₁,h₂,h₃⟩|⟨z,hz,h₁,h₂,h₃⟩
      · exact Or.inl ⟨i,Or.inr hi,h₁,h₂⟩
      · exact False.elim hi
      · rcases hz with rfl|hz
        · exact False.elim ((top a ha).asymm h₃)
        · exact Or.inr <| Or.inr <| Or.inl ⟨z,hz,h₁,h₂,h₃⟩
      · rcases hz with rfl|hz
        · exact Or.inl ⟨_,Or.inl rfl,h₁,h₂⟩
        · exact Or.inr <| Or.inr <| Or.inr ⟨z,hz,h₁,h₂,h₃⟩
    · intro y hy hmy
      rcases hg m (Or.inl rfl) y (Or.inr hy) hmy (top y hy) with ⟨i,hi,h₁,_⟩|⟨_,hi,_,_⟩|⟨z,hz,h₁,h₂,h₃⟩|⟨z,hz,_,_,h₃⟩
      · exact False.elim ((lastBar i hi).asymm h₁)
      · exact False.elim hi
      · rcases hz with rfl|hz
        · exact False.elim (lt_irrefl _ h₁)
        · exact ⟨z,hz,h₁,h₂⟩
      · rcases hz with rfl|hz
        · exact False.elim (lt_irrefl _ h₃)
        · exact False.elim ((top z hz).asymm h₃)
  · rintro ⟨old,covered⟩ a (rfl|ha) b (rfl|hb) hx hy
    · exact False.elim (lt_irrefl _ hx)
    · obtain ⟨z,hz,h₁,h₂⟩ := covered b hb hx
      exact Or.inr <| Or.inr <| Or.inl ⟨z,Or.inr hz,h₁,h₂,top z hz⟩
    · exact False.elim ((top a ha).asymm hy)
    · rcases old a ha b hb hx hy with ⟨i,hi,h₁,h₂⟩|⟨_,hi,_,_⟩|⟨z,hz,h₁,h₂,h₃⟩|⟨z,hz,h₁,h₂,h₃⟩
      · rcases hi with rfl|hi
        · exact Or.inr <| Or.inr <| Or.inr ⟨m,Or.inl rfl,h₁,h₂,top a ha⟩
        · exact Or.inl ⟨i,hi,h₁,h₂⟩
      · exact False.elim hi
      · exact Or.inr <| Or.inr <| Or.inl ⟨z,Or.inr hz,h₁,h₂,h₃⟩
      · exact Or.inr <| Or.inr <| Or.inr ⟨z,Or.inr hz,h₁,h₂,h₃⟩

end Conjectures.DottedPermutation.Diagram
