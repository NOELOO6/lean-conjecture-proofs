module

public import Mathlib.Data.Nat.Find
public import Mathlib.Tactic

/-! # Filling the k-th empty slot of an infinite row

Positions and letters are zero-based. The vacancy map lists the
remaining slots in increasing order. A letter k selects the slot of
rank k, then removes it from this increasing enumeration.
-/

@[expose] public section
namespace Conjectures.ColumnDeletion
open Classical
abbrev Word := ℕ → ℕ

def skip (j x : ℕ) := if x<j then x else x+1
def vacancy (w : Word) : ℕ → ℕ → ℕ
  | 0,x => x
  | t+1,x => vacancy w t (skip (w t) x)
def address (w : Word) (t : ℕ) := vacancy w t (w t)
noncomputable def place (w : Word) (j : ℕ) :=
  if h : ∃ t,address w t=j then w (Nat.find h) else 0

theorem skip_strict (j : ℕ) : StrictMono (skip j) := by
  intro a b h;unfold skip;split_ifs <;> omega
theorem skip_ne (j x : ℕ) : skip j x≠j := by unfold skip;split_ifs <;> omega
theorem skip_le (j x : ℕ) : x≤skip j x ∧ skip j x≤x+1 := by unfold skip;split_ifs <;> omega
theorem vacancy_strict (w : Word) (t : ℕ) : StrictMono (vacancy w t) := by
  induction t with
  | zero => exact strictMono_id
  | succ t ih => exact ih.comp (skip_strict _)

theorem vacancy_bounds (w : Word) (t x : ℕ) : x≤vacancy w t x ∧ vacancy w t x≤t+x := by
  induction t generalizing x with
  | zero => simp [vacancy]
  | succ t ih =>
    rw [vacancy];have a:=ih (skip (w t) x);have b:=skip_le (w t) x;omega

theorem vacancy_later (w : Word) {t u : ℕ} (h : t≤u) (x : ℕ) :
    vacancy w t x≤vacancy w u x := by
  induction u,h using Nat.le_induction with
  | base => rfl
  | succ u _ ih => exact ih.trans ((vacancy_strict w u).monotone (skip_le _ _).1)

theorem vacancy_sub {w : Word} {t u : ℕ} (h : t≤u) (x : ℕ) :
    ∃ y,vacancy w u x=vacancy w t y := by
  induction u,h using Nat.le_induction generalizing x with
  | base => exact ⟨x,rfl⟩
  | succ u _ ih => exact ih (skip (w u) x)

theorem assigned_away (w : Word) {t u : ℕ} (h : t<u) (x : ℕ) :
    address w t≠vacancy w u x := by
  obtain ⟨y,e⟩:=vacancy_sub (w:=w) (show t+1≤u by omega) x
  rw [e,vacancy,address];exact fun bad => (skip_ne (w t) y) ((vacancy_strict w t).injective bad).symm

theorem address_injective (w : Word) : Function.Injective (address w) := by
  intro t u e
  rcases lt_trichotomy t u with h|h|h
  · exact ((assigned_away w h (w u)) e).elim
  · exact h
  · exact ((assigned_away w h (w t)) e.symm).elim

theorem place_at (w : Word) (t : ℕ) : place w (address w t)=w t := by
  have h : ∃ u,address w u=address w t := ⟨t,rfl⟩
  rw [place,dif_pos h,(address_injective w) (Nat.find_spec h)]

theorem place_missing {w : Word} {j : ℕ} (h : ¬∃ t,address w t=j) : place w j=0 := by
  rw [place,dif_neg h]

theorem slot_status (w : Word) (t j : ℕ) :
    (∃ u,u<t ∧ address w u=j) ∨ ∃ x,vacancy w t x=j := by
  induction t with
  | zero => exact Or.inr ⟨j,rfl⟩
  | succ t ih =>
    rcases ih with ⟨u,lt,e⟩|⟨x,e⟩
    · exact Or.inl ⟨u,by omega,e⟩
    · rcases lt_trichotomy x (w t) with h|h|h
      · exact Or.inr ⟨x,by simpa [vacancy,skip,h] using e⟩
      · exact Or.inl ⟨t,by omega,by simpa only [address,←h] using e⟩
      · exact Or.inr ⟨x-1,by rwa [vacancy,skip,if_neg (by omega),Nat.sub_add_cancel (by omega)]⟩

theorem vacancy_tail {w : Word} {t b : ℕ} (h : ∀ s<t,w s≤b) :
    ∀ x,b≤x → vacancy w t x=t+x := by
  induction t with
  | zero => intro x _;simp [vacancy]
  | succ t ih =>
    intro x hx
    rw [vacancy,skip,if_neg (by have:=h t (by omega);omega),
      ih (fun s hs => h s (by omega)) _ (by omega)]
    omega

end Conjectures.ColumnDeletion
