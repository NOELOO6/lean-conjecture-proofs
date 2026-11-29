module

public import Conjectures.KimberlingSubstitution

/-! # Matching occurrences under the substitution -/

@[expose] public section
namespace Conjectures.KimberlingWord
open List

theorem same_split (b : Bool) (a c : List Bool) {u v : List Bool}
    (e : a ++ b::u = c ++ b::v) (h : a.count b = c.count b) : a = c := by
  induction a generalizing c with
  | nil =>
    cases c with
    | nil => rfl
    | cons d c =>
      have bd : b = d := (List.cons.inj e).1
      subst d
      simp at h
  | cons d a ih =>
    cases c with
    | nil =>
      have db : d=b := (List.cons.inj e).1
      subst d
      simp at h
    | cons k c =>
      obtain ⟨rfl,tail⟩:=List.cons.inj e
      simp only [List.count_cons] at h
      exact congrArg (List.cons d) (ih c tail (by omega))

theorem occurs_unique (b : Bool) {j p q : ℕ} (hp : occurs b j p) (hq : occurs b j q) : p=q := by
  obtain ⟨t,a,u,e,h,len⟩:=hp
  obtain ⟨s,c,v,f,g,len'⟩:=hq
  obtain ⟨z,hz⟩:=nested (Nat.le_max_left t s)
  obtain ⟨y,hy⟩:=nested (Nat.le_max_right t s)
  have eq := hz.trans hy.symm
  rw [e,f] at eq
  simp only [List.append_assoc,List.cons_append] at eq
  have := same_split b a c eq (by omega)
  subst c
  omega

theorem match_positions {j v : ℕ} (h : occurs true j v) :
    occurs false j (v+3*j-1) := by
  obtain ⟨t,a,z,e,one,len⟩:=h
  refine ⟨t+1,morph a ++ [true,true],true :: morph z,?_,?_,?_⟩
  · rw [iter,e]
    simp [morph,tile,List.append_assoc]
  · simp [image_zeros,one]
  · simp [image_length]; omega

end Conjectures.KimberlingWord
