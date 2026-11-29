import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
namespace Conjectures.KurkovRooks
open Finset
variable {α : Type*} [Fintype α] [DecidableEq α]

def Uses {t : ℕ} (f : Fin t → Option α) (x : α) : Prop := ∃ i, f i=some x
structure Valid {t : ℕ} (U : Finset α) (locked : Bool) (v : Fin t→α) (f : Fin t→Option α) : Prop where
  allowed : ∀ i x, f i=some x → x∈U ∨ ∃ j, j < i ∧ v j=x
  unique : ∀ i j x, f i=some x → f j=some x → i=j
  cover : ∀ x∈U, Uses f x
  maximal : ∀ i, f i=none → locked=false ∧ ∀ j, j < i → Uses f (v j)

def rest (U : Finset α) (z : Option α) := z.elim U (fun x => U.erase x)
def avail (U : Finset α) (z : Option α) (s : α) (out : Bool) :=
  if out then insert s (rest U z) else rest U z
def HeadOK (U : Finset α) (locked : Bool) (z : Option α) :=
  (z=none → locked=false) ∧ ∀ x, z=some x → x∈U

theorem mem_rest (U : Finset α) (z : Option α) (x : α) :
    x∈rest U z ↔ x∈U ∧ z≠some x := by cases z <;> simp [rest,ne_comm,and_comm]
theorem mem_avail (U : Finset α) (z : Option α) (s : α) (out : Bool) (x : α) :
    x∈avail U z s out ↔ (x∈U ∧ z≠some x) ∨ (x=s ∧ out=true) := by
  cases out <;> simp [avail,mem_rest,or_comm]
theorem uses_cons {t : ℕ} (z : Option α) (g : Fin t→Option α) (x : α) :
    Uses (Fin.cons z g) x ↔ z=some x ∨ Uses g x := by
  constructor
  · rintro ⟨i,h⟩
    cases i using Fin.cases with
    | zero => exact Or.inl h
    | succ i => exact Or.inr ⟨i,h⟩
  · rintro (h|⟨i,h⟩)
    · exact ⟨0,h⟩
    · exact ⟨i.succ,h⟩

/-- A source at the new vertex belongs to the remaining available set
exactly when a later row takes it. -/
theorem out_iff {t : ℕ} {U : Finset α} {z : Option α} {s : α} {b locked : Bool}
    {v : Fin t→α} {g : Fin t→Option α}
    (h : Valid (avail U z s b) locked v g) (hs : s∉U) (hd : ∀ i, v i≠s) :
    Uses g s ↔ b=true := by
  constructor
  · rintro ⟨i,hi⟩
    rcases h.allowed i s hi with h|⟨j,_,hh⟩
    · rcases (mem_avail ..).mp h with ⟨h,_⟩|⟨_,h⟩
      · contradiction
      · exact h
    · exact (hd j hh).elim
  · intro he; exact h.cover s ((mem_avail ..).mpr (.inr ⟨rfl,he⟩))

theorem strip_head {t : ℕ} {U : Finset α} {locked b : Bool} {s : α} {v : Fin t→α}
    {z : Option α} {g : Fin t→Option α} (h : Valid U locked (Fin.cons s v) (Fin.cons z g))
    (hv : ∀ i, v i∉U) (hs : s∉U) (hb : Uses g s ↔ b=true) :
    HeadOK U locked z ∧ Valid (avail U z s b) (locked || !b) v g := by
  have hz : ∀ x, z=some x → x∈U := by
    intro x he
    rcases h.allowed 0 x he with h|⟨j,hj,_⟩
    · exact h
    · exact (Fin.not_lt_zero j hj).elim
  have hzv (j : Fin t) : z≠some (v j) := fun h => hv j (hz _ h)
  have hzs : z≠some s := fun h => hs (hz _ h)
  refine ⟨⟨fun he => (h.maximal 0 he).1,hz⟩,?_⟩
  constructor
  · intro i x hi
    have hn : z≠some x := by
      intro hz'; have hh := h.unique 0 i.succ x hz' hi
      exact (Fin.succ_ne_zero _ hh.symm)
    rcases h.allowed i.succ x hi with hh|⟨j,hj,hh⟩
    · exact Or.inl ((mem_avail ..).mpr (.inl ⟨hh,hn⟩))
    · cases j using Fin.cases with
      | zero =>
        change s=x at hh
        exact Or.inl ((mem_avail ..).mpr (.inr ⟨hh.symm,hb.mp (hh ▸ ⟨i,hi⟩)⟩))
      | succ j => exact Or.inr ⟨j,Fin.succ_lt_succ_iff.mp hj,hh⟩
  · intro i j x hi hj
    exact Fin.succ_inj.mp (h.unique i.succ j.succ x hi hj)
  · intro x hx
    rcases (mem_avail ..).mp hx with ⟨hu,hz'⟩|⟨rfl,hb'⟩
    · exact ((uses_cons ..).mp (h.cover _ hu)).resolve_left hz'
    · exact hb.mpr hb'
  · intro i hi
    obtain ⟨hl,hh⟩ := h.maximal i.succ hi
    have hb' := hb.mp (((uses_cons ..).mp (hh 0 (show 0 < i.succ from Nat.zero_lt_succ _))).resolve_left hzs)
    exact ⟨by simp [hl,hb'],fun j hj => ((uses_cons ..).mp (hh j.succ (Fin.succ_lt_succ_iff.mpr hj))).resolve_left (hzv j)⟩

theorem add_head {t : ℕ} {U : Finset α} {locked b : Bool} {s : α} {v : Fin t→α}
    {z : Option α} {g : Fin t→Option α} (hz : HeadOK U locked z)
    (h : Valid (avail U z s b) (locked || !b) v g)
    (hv : ∀ i, v i∉U) (hs : s∉U) (hd : ∀ i, v i≠s) :
    Valid U locked (Fin.cons s v) (Fin.cons z g) := by
  have hb := out_iff h hs hd
  have hn (i : Fin t) (x : α) (he : z=some x) : g i≠some x := by
    intro hi
    have hx:=hz.2 x he
    rcases h.allowed i x hi with H|⟨j,_,rfl⟩
    · rcases (mem_avail ..).mp H with ⟨_,hne⟩|⟨rfl,_⟩
      · exact hne he
      · contradiction
    · exact hv _ hx
  constructor
  · intro i x hi
    cases i using Fin.cases with
    | zero => exact Or.inl (hz.2 _ hi)
    | succ i =>
      rcases h.allowed i x hi with H|⟨j,hj,he⟩
      · rcases (mem_avail ..).mp H with ⟨hx,_⟩|⟨rfl,_⟩
        · exact Or.inl hx
        · exact Or.inr ⟨0,(show 0 < i.succ from Nat.zero_lt_succ _),rfl⟩
      · exact Or.inr ⟨j.succ,Fin.succ_lt_succ_iff.mpr hj,he⟩
  · intro i j x hi hj
    cases i using Fin.cases with
    | zero =>
      cases j using Fin.cases with
      | zero => rfl
      | succ j => exact (hn j x hi hj).elim
    | succ i =>
      cases j using Fin.cases with
      | zero => exact (hn i x hj hi).elim
      | succ j => exact congrArg Fin.succ (h.unique _ _ _ hi hj)
  · intro x hx
    by_cases H : z=some x
    · exact ⟨0,H⟩
    · exact (uses_cons ..).mpr (.inr (h.cover _ ((mem_avail ..).mpr (.inl ⟨hx,H⟩))))
  · intro i hi
    cases i using Fin.cases with
    | zero => exact ⟨hz.1 hi,fun j hj => (Fin.not_lt_zero j hj).elim⟩
    | succ i =>
      obtain ⟨hl,hh⟩ := h.maximal i hi
      have hlock : locked=false ∧ b=true := by cases locked <;> cases b <;> simp_all
      refine ⟨hlock.1,?_⟩
      intro j hj
      cases j using Fin.cases with
      | zero => exact (uses_cons ..).mpr (.inr (hb.mpr hlock.2))
      | succ j => exact (uses_cons ..).mpr (.inr (hh j (Fin.succ_lt_succ_iff.mp hj)))
end Conjectures.KurkovRooks
