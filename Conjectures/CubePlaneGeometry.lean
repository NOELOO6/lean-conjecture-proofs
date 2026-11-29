module

public import Conjectures.CubePlaneCharts

/-! # Real planes through vertices of a row of cubes

Every real affine plane in three dimensions has a unique expression as
a graph of x over (y,z), a graph of y over z, or a level of z. The graph
parameters here are its values at the first three corners of the unit
square. A cut must have vertices strictly on both sides. Three vertices
determine a plane precisely when their two difference vectors are
linearly independent, tested by their three two-by-two minors.
-/

@[expose] public section
namespace Conjectures.CubePlanes
abbrev Point := ℝ × ℝ × ℝ
abbrev Vertex (n : ℕ) := Fin (n+1) × Corner

def cy : Corner → ℝ | 0 => 0 | 1 => 1 | 2 => 0 | 3 => 1
def cz : Corner → ℝ | 0 => 0 | 1 => 0 | 2 => 1 | 3 => 1

def point {n : ℕ} (u : Vertex n) : Point := (u.1.val,cy u.2,cz u.2)

inductive Plane
  | graph (a b c : ℝ)
  | slant (a b : ℝ)
  | level (a : ℝ)

def affine (a b c y z : ℝ) := a+(b-a)*y+(c-a)*z

def eval : Plane → Point → ℝ
  | .graph a b c,(x,y,z) => x-affine a b c y z
  | .slant a b,(_,y,z) => y-(a+b*z)
  | .level a,(_,_,z) => z-a

def carrier (p : Plane) : Set Point := {q | eval p q=0}

theorem normalize (a b c d : ℝ) (hn : a≠0 ∨ b≠0 ∨ c≠0) :
    ∃ p : Plane, ∀ x y z : ℝ, (x,y,z)∈carrier p ↔ a*x+b*y+c*z=d := by
  by_cases ha : a=0
  · subst a
    by_cases hb : b=0
    · subst b
      have hc : c≠0 := by simpa using hn
      refine ⟨.level (d/c),?_⟩
      intro x y z; change z-d/c=0 ↔ _
      field_simp; constructor <;> intro h <;> linarith
    · refine ⟨.slant (d/b) (-c/b),?_⟩
      intro x y z; change y-(d/b+(-c/b)*z)=0 ↔ _
      field_simp; constructor <;> intro h <;> linarith
  · refine ⟨.graph (d/a) ((d-b)/a) ((d-c)/a),?_⟩
    intro x y z; change x-affine _ _ _ _ _=0 ↔ _
    unfold affine; field_simp; constructor <;> intro h <;> linarith

theorem eval_iff {p q : Plane} (h : carrier p=carrier q) (x y z : ℝ) :
    eval p (x,y,z)=0 ↔ eval q (x,y,z)=0 := Set.ext_iff.mp h _

theorem carrier_inj : Function.Injective carrier := by
  intro p q h
  cases p with
  | graph a b c =>
    have e0:=(eval_iff h a 0 0).mp (by simp [eval,affine])
    have e1:=(eval_iff h b 1 0).mp (by simp [eval,affine])
    have e2:=(eval_iff h c 0 1).mp (by simp [eval,affine])
    cases q with
    | graph A B C =>
      simp [eval,affine] at e0 e1 e2
      congr 1 <;> linarith
    | slant A B => simp [eval] at e0 e1; linarith
    | level A => simp [eval] at e0 e2; linarith
  | slant a b =>
    have e0:=(eval_iff h 0 a 0).mp (by simp [eval])
    have e1:=(eval_iff h 1 a 0).mp (by simp [eval])
    have e2:=(eval_iff h 0 (a+b) 1).mp (by simp [eval])
    cases q with
    | graph A B C => simp only [eval] at e0 e1; linarith
    | slant A B => simp [eval] at e0 e2; congr 1 <;> linarith
    | level A => simp [eval] at e0 e2; linarith
  | level a =>
    have e0:=(eval_iff h 0 0 a).mp (by simp [eval])
    have e1:=(eval_iff h 1 0 a).mp (by simp [eval])
    have e2:=(eval_iff h 0 1 a).mp (by simp [eval])
    cases q with
    | graph A B C => simp only [eval] at e0 e1; linarith
    | slant A B => simp only [eval] at e0 e2; linarith
    | level A => simp [eval] at e0; congr 1 <;> linarith

def noncollinear (u v w : Point) : Prop :=
  (v.2.1-u.2.1)*(w.2.2-u.2.2)≠(w.2.1-u.2.1)*(v.2.2-u.2.2) ∨
  (v.1-u.1)*(w.2.1-u.2.1)≠(w.1-u.1)*(v.2.1-u.2.1) ∨
  (v.1-u.1)*(w.2.2-u.2.2)≠(w.1-u.1)*(v.2.2-u.2.2)

def Through (n : ℕ) (p : Plane) := ∃ u v w : Vertex n,
  eval p (point u)=0 ∧ eval p (point v)=0 ∧ eval p (point w)=0 ∧
  noncollinear (point u) (point v) (point w)

def Splits (n : ℕ) (p : Plane) := (∃ u : Vertex n,eval p (point u)<0) ∧
  ∃ v : Vertex n,0<eval p (point v)

def Cuts (n : ℕ) (p : Plane) := Through n p ∧ Splits n p

def RealCuts (n : ℕ) := {P : Set Point // ∃ p,Cuts n p ∧ P=carrier p}

theorem real_count (n : ℕ) : Nat.card (RealCuts n)=Nat.card {p : Plane // Cuts n p} := by
  let toSet (p : {p : Plane // Cuts n p}) : RealCuts n := ⟨carrier p.val,p.val,p.2,rfl⟩
  have bij : Function.Bijective toSet := by
    constructor
    · intro p q eq
      exact Subtype.ext (carrier_inj (congrArg Subtype.val eq))
    · rintro ⟨_,p,h,rfl⟩
      exact ⟨⟨p,h⟩,rfl⟩
  exact (Nat.card_congr (Equiv.ofBijective toSet bij)).symm

theorem distinct_corners {n : ℕ} {a b c : ℝ} {u v w : Vertex n}
    (hu : eval (.graph a b c) (point u)=0) (hv : eval (.graph a b c) (point v)=0)
    (hw : eval (.graph a b c) (point w)=0) (h : noncollinear (point u) (point v) (point w)) :
    u.2≠v.2 ∧ u.2≠w.2 ∧ v.2≠w.2 := by
  have uniq (i j : Vertex n) (h₁ : eval (.graph a b c) (point i)=0)
      (h₂ : eval (.graph a b c) (point j)=0) (eq : i.2=j.2) : point i=point j := by
    simp only [point,eval,eq] at h₁ h₂ ⊢
    have hx : (i.1.val:ℝ)=j.1.val := by linarith
    rw [hx]
  refine ⟨fun e => ?_,fun e => ?_,fun e => ?_⟩
  · rw [uniq _ _ hu hv e] at h; simpa [noncollinear] using h
  · rw [uniq _ _ hu hw e] at h; simpa [noncollinear] using h
  · rw [uniq _ _ hv hw e] at h; simpa [noncollinear] using h

theorem three_corners {n : ℕ} (u v w : Vertex n)
    (hn : u.2≠v.2 ∧ u.2≠w.2 ∧ v.2≠w.2) : noncollinear (point u) (point v) (point w) := by
  left
  obtain ⟨i,a⟩:=u; obtain ⟨j,b⟩:=v; obtain ⟨k,c⟩:=w
  change a≠b ∧ a≠c ∧ b≠c at hn
  fin_cases a <;> fin_cases b <;> fin_cases c <;> norm_num [point,cy,cz] at *

end Conjectures.CubePlanes
