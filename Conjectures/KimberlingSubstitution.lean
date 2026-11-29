module

public import Mathlib.Data.List.Infix
public import Mathlib.Tactic.IntervalCases

/-! # Finite prefixes of Kimberling's fixed word -/

@[expose] public section
namespace Conjectures.KimberlingWord
open List

def tile : Bool → List Bool
  | false => [true]
  | true => [true,true,false,true]

def morph (w : List Bool) := w.flatMap tile
def iter : ℕ → List Bool
  | 0 => [true]
  | k+1 => morph (iter k)

def prefixCount (b : Bool) (n : ℕ) := ((iter n).take n).count b
def occurs (b : Bool) (j p : ℕ) : Prop :=
  ∃ t a z, iter t = a ++ b :: z ∧ a.count b + 1 = j ∧ a.length + 1 = p

theorem image_length (l : List Bool) : (morph l).length = l.length + 3*l.count true := by
  induction l with
  | nil => rfl
  | cons b l ih => cases b <;> simp [morph,tile,List.count_cons] at * <;> omega

theorem image_ones (l : List Bool) : (morph l).count true = l.length + 2*l.count true := by
  induction l with
  | nil => rfl
  | cons b l ih => cases b <;> simp [morph,tile,List.count_cons] at * <;> omega

theorem image_zeros (l : List Bool) : (morph l).count false = l.count true := by
  induction l with
  | nil => rfl
  | cons b l ih => cases b <;> simp [morph,tile,List.count_cons] at * <;> omega

theorem increasing (t : ℕ) : iter t <+: iter (t+1) := by
  induction t with
  | zero => exact ⟨[true,false,true],rfl⟩
  | succ t ih => exact ih.flatMap tile

theorem nested {s t : ℕ} (h : s≤t) : iter s <+: iter t := by
  induction h with
  | refl => exact List.prefix_refl _
  | step _ ih => exact ih.trans (increasing _)

theorem many_ones (t : ℕ) : t+1 ≤ (iter t).count true := by
  induction t with
  | zero => decide
  | succ t ih => rw [iter,image_ones]; omega

theorem long_enough (t : ℕ) : t+1 ≤ (iter t).length :=
  (many_ones t).trans List.count_le_length

theorem count_stable {n t : ℕ} (h : n ≤ t) (b : Bool) :
    ((iter t).take n).count b = prefixCount b n := by
  obtain ⟨z,e⟩:=nested h
  rw [← e,List.take_append_of_le_length (by have := long_enough n; omega)]
  rfl

def fragment (l : List Bool) : Prop :=
  l = [] ∨ l = [true] ∨ l = [true,true] ∨ l = [true,true,false]

theorem cut (l : List Bool) (k : ℕ) :
    ∃ a r, a <+: l ∧ fragment r ∧ (morph l).take k = morph a ++ r := by
  induction l generalizing k with
  | nil => exact ⟨[],[],List.prefix_refl _,Or.inl rfl,by simp [morph]⟩
  | cons b l ih =>
    by_cases hk : (tile b).length ≤ k
    · obtain ⟨a,r,pa,fr,eq⟩:=ih (k-(tile b).length)
      refine ⟨b::a,r,?_,fr,?_⟩
      · obtain ⟨z,ez⟩:=pa
        exact ⟨z,by simp [ez]⟩
      · change ((tile b) ++ morph l).take k = (tile b ++ morph a) ++ r
        rw [List.take_append,List.take_of_length_le hk,eq,List.append_assoc]
    · refine ⟨[],(tile b).take k,⟨b::l,rfl⟩,?_,?_⟩
      · have bound : k < (tile b).length := by omega
        cases b
        · change k < 1 at bound
          have : k = 0 := by omega
          simp [this,fragment]
        · change k < 4 at bound
          interval_cases k <;> simp [fragment,tile]
      · change ((tile b) ++ morph l).take k = [] ++ (tile b).take k
        rw [List.take_append_of_le_length (by omega),List.nil_append]

theorem split_at_rank (b : Bool) (l : List Bool) (j : ℕ) (h : j < l.count b) :
    ∃ a z, l = a ++ b :: z ∧ a.count b = j := by
  induction l generalizing j with
  | nil => simp at h
  | cons c l ih =>
    by_cases eq : c = b
    · subst c
      by_cases hz : j=0
      · subst j; exact ⟨[],l,rfl,rfl⟩
      · have hj : j-1<l.count b := by simp [List.count_cons] at h;omega
        obtain ⟨a,z,h₁,h₂⟩:=ih (j-1) hj
        exact ⟨b::a,z,by simp [h₁],by simp [List.count_cons,h₂];omega⟩
    · have hj : j<l.count b := by simpa [List.count_cons,eq,Ne.symm eq] using h
      obtain ⟨a,z,h₁,h₂⟩:=ih j hj
      exact ⟨c::a,z,by simp [h₁],by simp [List.count_cons,eq,Ne.symm eq,h₂]⟩

theorem exists_occurs (b : Bool) {j : ℕ} (h : 1≤j) : ∃ p, occurs b j p := by
  have rich : j-1 < (iter (j+1)).count b := by
    cases b
    · rw [iter,image_zeros]; have := many_ones j; omega
    · have := many_ones (j+1);omega
  obtain ⟨a,z,h₁,h₂⟩:=split_at_rank b _ _ rich
  exact ⟨a.length+1,j+1,a,z,h₁,by omega,rfl⟩

end Conjectures.KimberlingWord
