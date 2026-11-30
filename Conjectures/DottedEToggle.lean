import Conjectures.DottedEBijection
import Mathlib.Data.Fin.Tuple.Basic

namespace Conjectures.DottedEmbedding
open Function Set
noncomputable section
open Classical
variable {X : Type*} [LinearOrder X] {m : ℕ}

def add (p : Fin m ↪ X) (c : X) (hc : c ∉ range p) : Fin (m+1) ↪ X where
  toFun := Fin.snoc p c
  inj' a b h := by
    induction a using Fin.lastCases <;> induction b using Fin.lastCases
    · rfl
    · rename_i j; simp only [Fin.snoc_last,Fin.snoc_castSucc] at h; exact False.elim (hc ⟨j,h.symm⟩)
    · rename_i i; simp only [Fin.snoc_last,Fin.snoc_castSucc] at h; exact False.elim (hc ⟨i,h⟩)
    · simp only [Fin.snoc_castSucc] at h; exact congrArg Fin.castSucc (p.injective h)

@[simp] theorem add_old (p : Fin m ↪ X) {c hc} (i : Fin m) :
    add p c hc i.castSucc=p i := by change Fin.snoc (α:=fun _ => X) p c i.castSucc = _; rw [Fin.snoc_castSucc]
@[simp] theorem add_top (p : Fin m ↪ X) {c hc} : add p c hc (Fin.last m)=c := by change Fin.snoc (α:=fun _ => X) p c (Fin.last m) = _; rw [Fin.snoc_last]

theorem gap_add (p : Fin m ↪ X) {c hc} (x : X) :
    x ∉ range (add p c hc) ↔ x ∉ range p ∧ x≠c := by
  constructor
  · intro h
    constructor
    · rintro ⟨i,rfl⟩; exact h ⟨_,add_old p i⟩
    · rintro rfl; exact h ⟨_,add_top p⟩
  · rintro ⟨h,hn⟩ ⟨i,rfl⟩
    induction i using Fin.lastCases with
    | last => exact hn (add_top p)
    | cast i => exact h ⟨i,(add_old p i).symm⟩

def Covered (p : Fin m ↪ X) (c : X) : Prop :=
  ∀ y : Fin m, c < p y → ∃ z : Fin m, p z < c ∧ y < z

theorem valid_add (p : Fin m ↪ X) {c} (h : Last p c) :
    Valid (add p c h.1) ↔ Valid p ∧ Covered p c := by
  constructor
  · intro v
    constructor
    · intro a b hx hy
      have w := v a.castSucc b.castSucc (by simpa only [add_old] using hx) (Fin.castSucc_lt_castSucc_iff.mpr hy)
      rcases w with ⟨x,hx,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
      · exact Or.inl ⟨x,((gap_add p x).mp hx).1,by simpa using h₁,by simpa using h₂⟩
      · induction z using Fin.lastCases with
        | last => exact False.elim (by have := Fin.castSucc_lt_last a; omega)
        | cast z => exact Or.inr <| Or.inl ⟨z,by simpa using h₁,by simpa using h₂,by simpa using h₃⟩
      · induction z using Fin.lastCases with
        | last => exact Or.inl ⟨c,h.1,by simpa using h₂,by simpa using h₃⟩
        | cast z => exact Or.inr <| Or.inr ⟨z,by simpa using h₁,by simpa using h₂,by simpa using h₃⟩
    · intro y hy
      have w := v (Fin.last m) y.castSucc (by simpa only [add_top,add_old] using hy) (Fin.castSucc_lt_last y)
      rcases w with ⟨x,hx,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,_,_⟩
      · exact False.elim (((gap_add p x).mp hx).1 (h.2 _ (by simpa using h₁)))
      · induction z using Fin.lastCases with
        | last => exact False.elim (lt_irrefl _ h₂)
        | cast z => exact ⟨z,by simpa using h₃,by simpa using h₁⟩
      · exact False.elim ((not_lt_of_ge (Fin.le_last _)) h₁)
  · rintro ⟨v,cv⟩ a b
    induction a using Fin.lastCases with
    | last =>
      induction b using Fin.lastCases with
      | last => intro hx; exact False.elim (lt_irrefl _ hx)
      | cast b =>
        intro hx _
        obtain ⟨z,hz,hr⟩ := cv b (by simpa using hx)
        exact Or.inr <| Or.inl ⟨z.castSucc,by simpa using hr,Fin.castSucc_lt_last _,by simpa using hz⟩
    | cast a =>
      induction b using Fin.lastCases with
      | last => intro _ hy; exact False.elim ((not_lt_of_ge (Fin.le_last _)) hy)
      | cast b =>
        intro hx hy
        rcases v a b (by simpa using hx) (by simpa using hy) with ⟨x,hx,h₁,h₂⟩|⟨z,h₁,h₂,h₃⟩|⟨z,h₁,h₂,h₃⟩
        · by_cases e : x=c
          · subst x
            exact Or.inr <| Or.inr ⟨Fin.last m,Fin.castSucc_lt_last _,by simpa using h₁,by simpa using h₂⟩
          · exact Or.inl ⟨x,(gap_add p x).mpr ⟨hx,e⟩,by simpa using h₁,by simpa using h₂⟩
        · exact Or.inr <| Or.inl ⟨z.castSucc,by simpa using h₁,by simpa using h₂,by simpa using h₃⟩
        · exact Or.inr <| Or.inr ⟨z.castSucc,by simpa using h₁,by simpa using h₂,by simpa using h₃⟩

def drop (q : Fin (m+1) ↪ X) : Fin m ↪ X := Fin.castSuccEmb.trans q

@[simp] theorem drop_pos (q : Fin (m+1) ↪ X) (i : Fin m) : drop q i=q i.castSucc := rfl

def Back (q : Fin (m+1) ↪ X) : Prop := ∀ x, q (Fin.last m) < x → x ∈ range q

def Front : {m : ℕ} → (Fin m ↪ X) → Prop
  | 0, _ => True
  | _+1, p => ¬Back p

theorem top_gap (q : Fin (m+1) ↪ X) : q (Fin.last m) ∉ range (drop q) := by
  rintro ⟨y,h⟩
  exact (Fin.castSucc_lt_last y).ne (q.injective h)

theorem add_drop (q : Fin (m+1) ↪ X) : add (drop q) _ (top_gap q) = q := by
  ext i
  induction i using Fin.lastCases <;> simp

theorem drop_add (p : Fin m ↪ X) {c hc} : drop (add p c hc) = p := by ext i; simp

theorem back_last (q : Fin (m+1) ↪ X) (b : Back q) : Last (drop q) (q (Fin.last m)) := by
  refine ⟨top_gap q,?_⟩
  intro x hx
  obtain ⟨i,rfl⟩ := b _ hx
  induction i using Fin.lastCases with
  | last => exact False.elim (lt_irrefl _ hx)
  | cast j => exact ⟨j,rfl⟩

theorem front_covered (p : Fin m ↪ X) {c} (h : Last p c) :
    Front p ↔ Covered p c := by
  cases m with
  | zero => exact ⟨fun _ y => Fin.elim0 y,fun _ => True.intro⟩
  | succ n =>
    change (¬∀ x, p (Fin.last n) < x → x ∈ range p) ↔ _
    constructor
    · intro hn
      push_neg at hn
      obtain ⟨x,hx,hg⟩ := hn
      have xc : x ≤ c := le_of_not_gt fun hc => hg (h.2 _ hc)
      have hc := hx.trans_le xc
      intro y hy
      refine ⟨Fin.last n,hc,lt_of_le_of_ne (Fin.le_last _) ?_⟩
      rintro rfl; exact hy.asymm hc
    · intro cov hall
      have hc : p (Fin.last n) < c := by
        rcases lt_trichotomy (p (Fin.last n)) c with t|e|t
        · exact t
        · exact False.elim (h.1 ⟨_,e⟩)
        · obtain ⟨z,_,hz⟩ := cov _ t
          exact False.elim ((not_lt_of_ge (Fin.le_last _)) hz)
      exact h.1 (hall c hc)

end
end Conjectures.DottedEmbedding
