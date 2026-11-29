module

public import Mathlib.Data.List.Pairwise
public import Mathlib.Tactic

/-! # Feasible partitions on a two-pan balance

Each piece can be put on the left pan, left aside, or put on the right
pan. Adding the total mass changes these coefficients from −1,0,1 to
0,1,2. For a sorted list, its ternary digit sums fill the whole interval
exactly when each next piece weighs at most twice the preceding sum
plus one.
-/

@[expose] public section
namespace Conjectures.Balance

inductive Placement : List ℕ → ℤ → Prop
  | nil : Placement [] 0
  | cons {L : List ℕ} {z : ℤ} (w : ℕ) (d : Fin 3) (h : Placement L z) :
      Placement (w::L) (((d.val:ℤ)-1)*w+z)

inductive Load : List ℕ → ℕ → Prop
  | nil : Load [] 0
  | cons {L : List ℕ} {z : ℕ} (w : ℕ) (d : Fin 3) (h : Load L z) :
      Load (w::L) (d.val*w+z)

def Balanced (L : List ℕ) : Prop := ∀ z : ℤ,
  -(L.sum:ℤ) ≤ z → z ≤ L.sum → Placement L z

theorem load_place {L : List ℕ} {z : ℕ} (h : Load L z) : Placement L ((z:ℤ)-L.sum) := by
  induction h with
  | nil => simpa using Placement.nil
  | @cons L z w d h ih =>
    convert Placement.cons w d ih using 1 <;> simp [List.sum_cons] <;> ring

theorem place_load {L : List ℕ} {z : ℤ} (h : Placement L z) :
    ∃ n,Load L n ∧ z=(n:ℤ)-L.sum := by
  induction h with
  | nil => exact ⟨0,Load.nil,by simp⟩
  | @cons L z w d h ih =>
    obtain ⟨n,hn,hz⟩ := ih
    exact ⟨d.val*w+n,Load.cons w d hn,by push_cast; simp [hz]; ring⟩

def Filled (s : ℕ) (L : List ℕ) : Prop := ∀ n, n ≤ 2*(s+L.sum) →
    ∃ a b, a ≤ 2*s ∧ Load L b ∧ a+b=n

theorem balanced_filled (L : List ℕ) : Balanced L ↔ Filled 0 L := by
  constructor
  · intro h n hn
    obtain ⟨b,hb,he⟩ := place_load (h ((n:ℤ)-L.sum) (by omega) (by omega))
    exact ⟨0,b,by omega,hb,by omega⟩
  · intro h z hl hu
    obtain ⟨a,b,ha,hb,he⟩ := h (z+L.sum).toNat (by omega)
    exact (show (b:ℤ)-L.sum=z by omega) ▸ load_place hb

def Good : ℕ → List ℕ → Prop
  | _,[] => True
  | s,w::L => w ≤ 2*s+1 ∧ Good (s+w) L

theorem load_min {L : List ℕ} {n : ℕ} (h : Load L n) (w : ℕ)
    (hw : ∀ x∈L,w ≤ x) : n=0 ∨ w ≤ n := by
  induction h with
  | nil => exact Or.inl rfl
  | @cons L n a d h ih =>
    have ha := hw a (by simp)
    obtain hn|hn := ih (fun x hx => hw x (by simp [hx]))
    · subst n
      by_cases hd : d.val=0
      · simp [hd]
      · right
        simpa using (ha.trans (Nat.le_mul_of_pos_left a (by omega : 0<d.val)))
    · omega

private theorem digit_split {s w k : ℕ} (hw : w ≤ 2*s+1) (hk : k ≤ 2*(s+w)) :
    ∃ (a : ℕ) (d : Fin 3), a ≤ 2*s ∧ a+d.val*w=k := by
  by_cases h : k ≤ 2*s
  · exact ⟨k,0,h,by simp⟩
  by_cases g : k ≤ 2*s+w
  · exact ⟨k-w,1,by omega,by simp; omega⟩
  exact ⟨k-2*w,2,by omega,by change k-2*w+2*w=k; omega⟩

theorem filled_tail {s w : ℕ} {L : List ℕ} (h : Filled s (w::L)) : Filled (s+w) L := by
  intro n hn
  obtain ⟨a,b,ha,hb,hab⟩ := h n (by simpa only [List.sum_cons,Nat.add_assoc] using hn)
  cases hb with
  | @cons _ z _ d hz =>
    have hd:=Nat.mul_le_mul_right w (show d.val ≤ 2 by omega)
    exact ⟨a+d.val*w,z,by omega,hz,by omega⟩

theorem filled_cons {s w : ℕ} {L : List ℕ} (hw : w ≤ 2*s+1) (h : Filled (s+w) L) :
    Filled s (w::L) := by
  intro n hn
  obtain ⟨b,z,hb,hz,hbz⟩ := h n (by simpa only [List.sum_cons,Nat.add_assoc] using hn)
  obtain ⟨a,d,ha,he⟩ := digit_split hw hb
  exact ⟨a,d.val*w+z,ha,Load.cons w d hz,by omega⟩

theorem filled_iff (L : List ℕ) (s : ℕ) (ordered : L.Pairwise (· ≤ ·)) :
    Filled s L ↔ Good s L := by
  induction L generalizing s with
  | nil =>
    constructor
    · exact fun _ => trivial
    · intro _ n hn
      exact ⟨n,0,by simpa using hn,Load.nil,by simp⟩
  | cons w L ih =>
    obtain ⟨hle,ht⟩ := List.pairwise_cons.mp ordered
    constructor
    · intro h
      constructor
      · by_contra! bad
        obtain ⟨a,b,ha,hb,hab⟩ := h (2*s+1) (by simp only [List.sum_cons]; omega)
        have eb:=load_min hb w (by simpa using hle)
        omega
      · exact (ih (s+w) ht).mp (filled_tail h)
    · rintro ⟨hw,h⟩
      exact filled_cons hw ((ih (s+w) ht).mpr h)

theorem growth {L : List ℕ} {s : ℕ} (h : Good s L) :
    2*(s+L.sum)+1 ≤ 3^L.length*(2*s+1) := by
  induction L generalizing s with
  | nil => simp
  | cons w L ih =>
    obtain ⟨hw,ht⟩ := h
    have g := ih ht
    have e := Nat.mul_le_mul_left (3^L.length) (show 2*(s+w)+1 ≤ 3*(2*s+1) by omega)
    simp only [List.sum_cons,List.length_cons,pow_succ]
    rw [← Nat.add_assoc,Nat.mul_assoc]
    exact g.trans e

end Conjectures.Balance
