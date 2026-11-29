import Conjectures.DottedEmbedding

namespace Conjectures.DottedEmbedding
open Set
noncomputable section
open Classical
variable {X Y : Type*} [LinearOrder X] [LinearOrder Y]

def reflected {c : X} (r : Right c ↪ Y) : (Right c)ᵒᵈ ↪ Yᵒᵈ := r

theorem join_valid {c : X} (r : Right c ↪ Y) (l : Free r ↪ Left c) :
    Valid (join r l) ↔ Valid l ∧ Valid (reflected r) := by
  constructor
  · intro h
    constructor
    · intro a b hx hy
      have H := h a.val b.val (by simpa only [join_l] using hx : join r l a.val < join r l b.val) hy
      rcases H with ⟨x,hg,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
      · rw [join_l] at h₁ h₂
        rcases (join_gap r l x).mp hg with rfl|⟨u,rfl,hu⟩
        · exact False.elim ((l b).2.asymm h₂)
        · exact Or.inl ⟨u,hu,h₁,h₂⟩
      · rcases split_rank r z with ⟨w,rfl⟩|⟨w,rfl⟩
        · rw [join_l,join_l] at h₃
          exact Or.inr <| Or.inl ⟨w,h₁,h₂,h₃⟩
        · rw [join_r,join_l] at h₃
          exact False.elim (w.2.asymm (h₃.trans (l a).2))
      · rcases split_rank r z with ⟨w,rfl⟩|⟨w,rfl⟩
        · rw [join_l,join_l] at h₂ h₃
          exact Or.inr <| Or.inr ⟨w,h₁,h₂,h₃⟩
        · rw [join_r,join_l] at h₃
          exact False.elim (w.2.asymm (h₃.trans (l b).2))
    · intro a b hx hy
      change r b < r a at hx
      change a.val < b.val at hy
      have H := h (r a) (r b) (by simpa only [join_r] using hy) hx
      rcases H with ⟨x,hg,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
      · rw [join_r] at h₁
        rcases (join_gap r l x).mp hg with rfl|⟨w,rfl,_⟩
        · exact False.elim (a.2.asymm h₁)
        · exact False.elim (w.2.asymm (a.2.trans h₁))
      · rcases split_rank r z with ⟨w,rfl⟩|⟨w,rfl⟩
        · exact Or.inl ⟨w.val,w.property,h₂,h₁⟩
        · rw [join_r,join_r] at h₃
          exact Or.inr <| Or.inr ⟨w,h₃,h₂,h₁⟩
      · rcases split_rank r z with ⟨w,rfl⟩|⟨w,rfl⟩
        · rw [join_r,join_l] at h₂
          exact False.elim ((l w).2.asymm (a.2.trans h₂))
        · rw [join_r,join_r] at h₂ h₃
          exact Or.inr <| Or.inl ⟨w,h₃,h₂,h₁⟩
  · rintro ⟨hl,hr⟩ a b hx hy
    rcases split_rank r a with ⟨a,rfl⟩|⟨a,rfl⟩ <;> rcases split_rank r b with ⟨b,rfl⟩|⟨b,rfl⟩
    · simp only [join_l] at hx ⊢
      rcases hl a b hx hy with ⟨x,hg,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
      · exact Or.inl ⟨x.val,(join_gap ..).mpr (Or.inr ⟨x,rfl,hg⟩),h₁,h₂⟩
      · exact Or.inr <| Or.inl ⟨z.val,h₁,h₂,by simpa only [join_l] using h₃⟩
      · exact Or.inr <| Or.inr ⟨z.val,h₁,by simpa only [join_l] using h₂,by simpa only [join_l] using h₃⟩
    · exact Or.inl ⟨c,(join_gap ..).mpr (Or.inl rfl),by simpa only [join_l] using (l a).2,by simpa only [join_r] using b.2⟩
    · simp only [join_l,join_r] at hx
      exact False.elim (a.2.asymm (hx.trans (l b).2))
    · simp only [join_r] at hx ⊢
      rcases hr a b hy hx with ⟨z,hg,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
      · refine Or.inr <| Or.inl ⟨z,h₂,h₁,?_⟩
        have hh := (join_l r l (⟨z,hg⟩ : Free r))
        exact hh.le.trans_lt ((l ⟨z,hg⟩).2.trans a.2)
      · exact Or.inr <| Or.inr ⟨r z,h₃,by simpa only [join_r] using h₂,by simpa only [join_r] using h₁⟩
      · exact Or.inr <| Or.inl ⟨r z,h₃,h₂,by simpa only [join_r] using h₁⟩

end
end Conjectures.DottedEmbedding
