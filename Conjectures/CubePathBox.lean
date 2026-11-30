import Conjectures.CubePathInterval

namespace Conjectures.CubePath

structure Triple (α : Type) where
  x : α
  y : α
  z : α
  deriving DecidableEq, Repr, Inhabited

theorem Triple.ext {α : Type} {a b : Triple α} (hx : a.x=b.x) (hy : a.y=b.y) (hz : a.z=b.z) : a=b := by
  cases a
  cases b
  simp_all

abbrev Box := Triple Interval
abbrev Rows := Triple (Triple ℚ)
def Triple.map {α β : Type} (f : α → β) (v : Triple α) : Triple β := ⟨f v.x,f v.y,f v.z⟩
def Triple.All {α : Type} (p : α → Prop) (v : Triple α) := p v.x ∧ p v.y ∧ p v.z

def BoxHolds (b : Box) (p : Triple ℝ) := b.x.Holds p.x ∧ b.y.Holds p.y ∧ b.z.Holds p.z

structure Aff where
  constant : ℚ
  coef : Triple ℚ
  deriving DecidableEq, Repr, Inhabited

def linear (r : Triple ℚ) (v : Triple ℝ) : ℝ := r.x*v.x+r.y*v.y+r.z*v.z
def linearI (r : Triple ℚ) (v : Box) : Interval :=
  addI (addI (scaleI r.x v.x) (scaleI r.y v.y)) (scaleI r.z v.z)
def affineI (a : Aff) (v : Box) : Interval := addI (single a.constant) (linearI a.coef v)
def affine (a : Aff) (v : Triple ℝ) : ℝ := a.constant + linear a.coef v
def imageI (m : Triple Aff) (b : Box) : Box := m.map (fun a => affineI a b)
def imageR (m : Triple Aff) (v : Triple ℝ) := m.map (fun a => affine a v)

lemma holds_linear {b : Box} {p : Triple ℝ} (h : BoxHolds b p) (r : Triple ℚ) :
    (linearI r b).Holds (linear r p) :=
  holds_add (holds_add (holds_scale r.x h.1) (holds_scale r.y h.2.1)) (holds_scale r.z h.2.2)
lemma holds_affine {b : Box} {p : Triple ℝ} (h : BoxHolds b p) (a : Aff) :
    (affineI a b).Holds (affine a p) := holds_add (holds_single _) (holds_linear h a.coef)
lemma holds_image {b : Box} {p : Triple ℝ} (h : BoxHolds b p) (m : Triple Aff) :
    BoxHolds (imageI m b) (imageR m p) :=
  ⟨holds_affine h _,holds_affine h _,holds_affine h _⟩

def sqLength (rows : Rows) (v : Triple ℝ) :=
  (linear rows.x v)^2+(linear rows.y v)^2+(linear rows.z v)^2
noncomputable def length3 (rows : Rows) (v : Triple ℝ) := Real.sqrt (sqLength rows v)
lemma sqLength_nonneg (rows : Rows) (v : Triple ℝ) : 0≤ sqLength rows v := by unfold sqLength; positivity
lemma length3_nonneg (rows : Rows) (v : Triple ℝ) : 0≤ length3 rows v := Real.sqrt_nonneg _
lemma length3_sq (rows : Rows) (v : Triple ℝ) : (length3 rows v)^2=sqLength rows v :=
  Real.sq_sqrt (sqLength_nonneg ..)

def normLower (rows : Rows) (b : Box) : ℚ :=
  rootLo (sqMin (linearI rows.x b) + sqMin (linearI rows.y b) + sqMin (linearI rows.z b))
lemma normLower_nonneg (rows : Rows) (b : Box) : 0≤ normLower rows b := rootLo_nonneg _
lemma normLower_le {b : Box} {p : Triple ℝ} (hb : BoxHolds b p) (rows : Rows) :
    (normLower rows b:ℝ) ≤ length3 rows p := by
  apply rootLo_le (q := sqMin (linearI rows.x b) + sqMin (linearI rows.y b) + sqMin (linearI rows.z b))
  · unfold sqMin; positivity
  · exact length3_nonneg ..
  · rw [length3_sq]
    push_cast
    exact add_le_add (add_le_add (sqMin_le (holds_linear hb _)) (sqMin_le (holds_linear hb _)))
      (sqMin_le (holds_linear hb _))

def coords (s t u : ℝ) : Triple ℝ := ⟨s*t*u,t*u,u⟩
def axis : Triple ℝ := ⟨1,0,0⟩
def axisBox : Box := ⟨single 1,single 0,single 0⟩
lemma axis_holds : BoxHolds axisBox axis := by norm_num [BoxHolds,axisBox,axis,Interval.Holds,single]
noncomputable def halfCost (r : Rows) (s t u : ℝ) :=
  (1+s)*length3 r axis+(1+t)*length3 r ⟨s,1,0⟩+(1+u)*length3 r ⟨s*t,t,1⟩
lemma norm_tip (r : Rows) (s t u : ℝ) (hu : 0≤ u) :
    length3 r (coords s t u)=u*length3 r ⟨s*t,t,1⟩ := by
  apply (sq_eq_sq₀ (length3_nonneg ..) (mul_nonneg hu (length3_nonneg ..))).mp
  rw [mul_pow,length3_sq,length3_sq]
  simp only [sqLength,linear,coords]
  ring

end Conjectures.CubePath
