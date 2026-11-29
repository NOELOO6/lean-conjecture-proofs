module

public import Mathlib.Tactic

/-! # The four vertex rails of a row of cubes

An affine graph x = a + by + cz is determined by its heights at
three corners of the unit yz square. The fourth height is determined
by the parallelogram identity. A graph through three vertex rails
has at most one corner height outside the allowed interval.
-/

@[expose] public section
namespace Conjectures.CubePlanes
abbrev Corner := Fin 4
abbrev Heights := ℤ × ℤ × ℤ
abbrev Triple (n : ℕ) := Fin (n+1) × Fin (n+1) × Fin (n+1)

def height (h : Heights) : Corner → ℤ
  | 0 => h.1
  | 1 => h.2.1
  | 2 => h.2.2
  | 3 => h.2.1+h.2.2-h.1

def inside (n : ℕ) (x : ℤ) := 0≤x ∧ x≤n

def Enough (n : ℕ) (h : Heights) := ∀ i j : Corner, i≠j →
  inside n (height h i) ∨ inside n (height h j)

def liftTriple {n : ℕ} (t : Triple n) : Heights := (t.1.val,t.2.1.val,t.2.2.val)

def lift_inside {n : ℕ} (t : Triple n) (i : Fin 3) : inside n (height (liftTriple t) i.castSucc) := by
  fin_cases i <;> simp [inside,height,liftTriple] <;> omega

theorem lift_enough {n : ℕ} (t : Triple n) : Enough n (liftTriple t) := by
  intro i j h
  by_cases hi : i.val<3
  · exact Or.inl (lift_inside t ⟨_,hi⟩)
  · have hj : j.val<3 := by
      by_contra! bad
      exact h (Fin.ext (by omega))
    exact Or.inr (lift_inside t ⟨j.val,hj⟩)

def boundFin {n : ℕ} (x : ℤ) (h : inside n x) : Fin (n+1) :=
  ⟨x.toNat,by obtain ⟨_,_⟩ := h; omega⟩

theorem lift_exists {n : ℕ} (h : Heights) (e : ∀ i : Fin 3,inside n (height h i.castSucc)) :
    ∃ t : Triple n,liftTriple t=h := by
  obtain ⟨a,b,c⟩ := h
  have ha:=e 0; have hb:=e 1; have hc:=e 2
  let t : Triple n := (boundFin a ha,boundFin b hb,boundFin c hc)
  refine ⟨t,?_⟩
  have h0 (x : ℤ) (hx : inside n x) : ((boundFin x hx).val:ℤ)=x := Int.toNat_of_nonneg hx.1
  exact Prod.ext (h0 _ ha) (Prod.ext (h0 _ hb) (h0 _ hc))

theorem lift_inj {n : ℕ} : Function.Injective (@liftTriple n) := by
  rintro ⟨a,b,c⟩ ⟨d,e,f⟩ h
  simpa [liftTriple,Prod.mk.injEq,Fin.ext_iff] using h

def flip (i : Corner) (h : Heights) : Heights :=
  match i with
  | 0 => (height h 3,height h 2,height h 1)
  | 1 => (height h 2,height h 3,height h 0)
  | 2 => (height h 1,height h 0,height h 3)
  | 3 => h

def perm (i j : Corner) : Corner :=
  ⟨(j.val ^^^ (3-i.val)),by
    fin_cases i <;> fin_cases j <;> decide⟩

theorem flip_height (h : Heights) (i j : Corner) :
    height (flip i h) j=height h (perm i j) := by
  fin_cases i <;> fin_cases j <;> simp [perm,flip,height] <;> ring

theorem flip_twice (i : Corner) (h : Heights) : flip i (flip i h)=h := by
  obtain ⟨a,b,c⟩ := h
  fin_cases i <;> simp [flip,height] <;> ring

theorem perm_three (i : Corner) : perm i 3=i := by fin_cases i <;> rfl
theorem perm_self (i : Corner) : perm i i=3 := by fin_cases i <;> rfl
theorem perm_inj (i : Corner) : Function.Injective (perm i) := by
  intro j k h
  have inv (u : Corner) : perm i (perm i u)=u := by fin_cases i <;> fin_cases u <;> rfl
  simpa only [inv] using congrArg (perm i) h

theorem flip_enough {n : ℕ} {h : Heights} (e : Enough n h) (i : Corner) :
    Enough n (flip i h) := by
  intro u v h
  simpa only [flip_height] using e _ _ (fun eq => h (perm_inj i eq))

def BadTriple (n : ℕ) := {t : Triple n // ¬inside n (height (liftTriple t) 3)}

def Graphs (n : ℕ) := {h : Heights // Enough n h}

def graphCode (n : ℕ) : Triple n ⊕ (Fin 3 × BadTriple n) → Graphs n
  | .inl t => ⟨liftTriple t,lift_enough t⟩
  | .inr (i,t) => ⟨flip i.castSucc (liftTriple t.val),flip_enough (lift_enough _) _⟩

theorem omitted {n : ℕ} (i : Fin 3) (t : BadTriple n) :
    ¬inside n (height (flip i.castSucc (liftTriple t.val)) i.castSucc) := by
  rw [flip_height,perm_self]; exact t.2

theorem omitted_unique {n : ℕ} {h : Heights} (en : Enough n h) {i j : Corner}
    (hi : ¬inside n (height h i)) (hj : ¬inside n (height h j)) : i=j := by
  by_contra ne
  exact (en _ _ ne).elim hi hj

theorem graphCode_inj (n : ℕ) : Function.Injective (graphCode n) := by
  intro a b eq
  have h:=congrArg Subtype.val eq
  cases a with
  | inl s =>
    cases b with
    | inl t => exact congrArg Sum.inl (lift_inj h)
    | inr b =>
      obtain ⟨i,t⟩:=b
      change liftTriple s=flip i.castSucc (liftTriple t.val) at h
      exact False.elim (omitted i t (by rw [← h]; exact lift_inside s i))
  | inr a =>
    obtain ⟨i,s⟩:=a
    cases b with
    | inl t =>
      change flip i.castSucc (liftTriple s.val)=liftTriple t at h
      exact False.elim (omitted i s (by rw [h]; exact lift_inside t i))
    | inr b =>
      obtain ⟨j,t⟩:=b
      change flip i.castSucc (liftTriple s.val)=flip j.castSucc (liftTriple t.val) at h
      have hi:=omitted i s
      rw [h] at hi
      have e:=omitted_unique (flip_enough (lift_enough t.val) j.castSucc) hi (omitted j t)
      have ij : i=j := Fin.ext (congrArg (fun u : Corner => u.val) e)
      subst j
      have eq' := congrArg (flip i.castSucc) h
      rw [flip_twice,flip_twice] at eq'
      have st : s=t := Subtype.ext (lift_inj eq')
      rw [st]

theorem graphCode_surj (n : ℕ) : Function.Surjective (graphCode n) := by
  classical
  rintro ⟨h,en⟩
  by_cases ok : ∀ i : Fin 3,inside n (height h i.castSucc)
  · obtain ⟨t,rfl⟩:=lift_exists h ok
    exact ⟨.inl t,rfl⟩
  push_neg at ok
  obtain ⟨i,hi⟩:=ok
  have e (j : Fin 3) : inside n (height (flip i.castSucc h) j.castSucc) := by
    rw [flip_height]
    have ne : i.castSucc≠perm i.castSucc j.castSucc := by
      intro hj
      have ce:=perm_inj _ ((perm_three i.castSucc).trans hj)
      have hv : (3:Corner).val=j.val := congrArg Fin.val ce
      change 3=j.val at hv
      omega
    exact (en _ _ ne).resolve_left hi
  obtain ⟨t,ht⟩:=lift_exists _ e
  have bad : ¬inside n (height (liftTriple t) 3) := by rwa [ht,flip_height,perm_three]
  exact ⟨.inr (i,⟨t,bad⟩),Subtype.ext (by change flip i.castSucc (liftTriple t)=h; rw [ht,flip_twice])⟩

noncomputable def graphEquiv (n : ℕ) := Equiv.ofBijective (graphCode n) ⟨graphCode_inj n,graphCode_surj n⟩

end Conjectures.CubePlanes
