import Conjectures.CubePathLinear

namespace Conjectures.CubePath

abbrev QPt := Triple ℚ
abbrev RPt := Triple ℝ
def subQ (a b : QPt) : QPt := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def castP (a : QPt) : RPt := ⟨a.x,a.y,a.z⟩
def plusP (a b : RPt) : RPt := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def minusP (a b : RPt) : RPt := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def cross (a b : QPt) : QPt := ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩
def inverse (r : Rows) : Rows :=
  let c := transpose r
  let den := dotQ c.x (cross c.y c.z)
  (⟨cross c.y c.z,cross c.z c.x,cross c.x c.y⟩ : Rows).map (fun v => v.map (fun x => x/den))
def detGram (r : Rows) : ℚ :=
  let g := gram r
  g.x.x*g.y.y*g.z.z + 2*g.x.y*g.x.z*g.y.z - g.x.x*g.y.z^2-g.y.y*g.x.z^2-g.z.z*g.x.y^2

structure Quad where
  a : QPt
  b : QPt
  c : QPt
  d : QPt
  deriving Repr, Inhabited

def Quad.rows (v : Quad) : Rows := transpose ⟨subQ v.b v.a,subQ v.b v.c,subQ v.d v.c⟩
def affineMapOf (inv r : Rows) (offset : QPt) : Triple Aff :=
  let coeffs := timesQ inv r
  ⟨⟨dotQ inv.x offset,coeffs.x⟩,⟨dotQ inv.y offset,coeffs.y⟩,⟨dotQ inv.z offset,coeffs.z⟩⟩
def quadConfig (v w : Quad) : Configuration :=
  ⟨v.rows,w.rows,affineMapOf (inverse w.rows) v.rows (subQ v.d w.d)⟩
def pointTip (v : Quad) (p : RPt) := plusP (castP v.d) (timesR v.rows p)

lemma affine_change (inv r : Rows) (d h : QPt) (p : RPt) :
    imageR (affineMapOf inv r (subQ d h)) p =
      timesR inv (minusP (plusP (castP d) (timesR r p)) (castP h)) := by
  apply Triple.ext <;> simp [imageR,affineMapOf,timesQ,transpose,Triple.map,dotQ,affine,linear,
    subQ,minusP,plusP,castP,timesR] <;> ring
lemma change_from_tip (v w : Quad) (p q : RPt) (hi : timesQ (inverse w.rows) w.rows=eye)
    (h : pointTip v p=pointTip w q) :
    imageR (quadConfig v w).change p=q := by
  change imageR (affineMapOf _ _ _) p=_
  rw [affine_change]
  change timesR _ (minusP (pointTip v p) (castP w.d))=_
  rw [h]
  have drop : minusP (pointTip w q) (castP w.d) = timesR w.rows q := by
    apply Triple.ext <;> simp [minusP,pointTip,plusP]
  rw [drop,←timesR_mul,hi,timesR_eye]

abbrev Point := EuclideanSpace ℝ (Fin 3)
noncomputable def epoint (v : QPt) : Point := (WithLp.equiv 2 (Fin 3 → ℝ)).symm ![(v.x:ℝ),(v.y:ℝ),(v.z:ℝ)]
def unpack (v : Point) : RPt := ⟨v 0,v 1,v 2⟩
def dimension (p : RPt) : ℝ := p.x^2+p.y^2+p.z^2

lemma norm_unpacked (v : Point) : ‖v‖^2=dimension (unpack v) := by
  rw [EuclideanSpace.norm_eq,Real.sq_sqrt (by positivity)]
  simp [dimension,unpack,Fin.sum_univ_succ,Real.norm_eq_abs,sq_abs]
  <;> ring
lemma norm_from_components {r : Rows} {p : RPt} {v : Point} (h : unpack v=timesR r p) :
    ‖v‖=length3 r p := by
  apply (sq_eq_sq₀ (norm_nonneg _) (length3_nonneg ..)).mp
  rw [norm_unpacked,h,length3_sq]
  rfl

noncomputable def edge1 (v : Quad) := epoint v.b-epoint v.a
noncomputable def edge2 (v : Quad) := epoint v.c-epoint v.b
noncomputable def edge3 (v : Quad) := epoint v.d-epoint v.c

lemma comb_components (w : Quad) (x y z : ℝ) :
    unpack (x • edge1 w - y • edge2 w + z • edge3 w) = timesR w.rows ⟨x,y,z⟩ := by
  apply Triple.ext <;> simp [unpack,edge1,edge2,edge3,epoint,Quad.rows,transpose,subQ,timesR,
    Triple.map,linear,PiLp.add_apply,PiLp.sub_apply,PiLp.smul_apply,smul_eq_mul] <;> ring

lemma edge_cost (w : Quad) (s t u : ℝ) :
    (1+s)*‖edge1 w‖+(1+t)*‖edge2 w - s • edge1 w‖+
      (1+u)*‖edge3 w-t • (edge2 w-s • edge1 w)‖ = halfCost w.rows s t u := by
  have a := norm_from_components (comb_components w 1 0 0)
  have b := norm_from_components (comb_components w s 1 0)
  have d := norm_from_components (comb_components w (s*t) t 1)
  have ne : edge2 w-s • edge1 w = -(s • edge1 w-edge2 w) := by abel
  have eq : edge3 w-t • (edge2 w-s • edge1 w) = (s*t) • edge1 w-t • edge2 w+edge3 w := by
    rw [smul_sub,smul_smul,mul_comm t s]; abel
  simp only [one_smul,zero_smul,sub_zero,add_zero] at a b d
  unfold halfCost
  change _=(1+s)*length3 w.rows ⟨1,0,0⟩+_+_
  rw [eq,ne,norm_neg,a,b,d]

lemma actual_tip (w : Quad) (s t u : ℝ) :
    unpack (epoint w.d+(s*t*u) • edge1 w + (t*u) • (epoint w.b-epoint w.c)+u • edge3 w) =
      pointTip w (coords s t u) := by
  apply Triple.ext <;> simp [unpack,pointTip,coords,epoint,edge1,edge3,Quad.rows,transpose,subQ,
    timesR,Triple.map,linear,castP,plusP,PiLp.add_apply,PiLp.sub_apply,PiLp.smul_apply,smul_eq_mul] <;> ring

lemma vec_inner (v w : Point) :
    inner ℝ v w = (unpack v).x*(unpack w).x+(unpack v).y*(unpack w).y+(unpack v).z*(unpack w).z := by
  simp [PiLp.inner_apply,unpack,Fin.sum_univ_succ,real_inner_comm,Real.inner_apply]
  <;> ring

lemma gram_determinant (w : Quad) :
    ‖edge1 w‖^2*‖edge2 w‖^2*‖edge3 w‖^2+
    2*inner ℝ (edge1 w) (edge2 w)*inner ℝ (edge1 w) (edge3 w)*inner ℝ (edge2 w) (edge3 w)-
    ‖edge1 w‖^2*(inner ℝ (edge2 w) (edge3 w))^2-
    ‖edge2 w‖^2*(inner ℝ (edge1 w) (edge3 w))^2-
    ‖edge3 w‖^2*(inner ℝ (edge1 w) (edge2 w))^2 = (detGram w.rows:ℝ) := by
  simp only [norm_unpacked,vec_inner]
  simp [detGram,gram,timesQ,transpose,Quad.rows,subQ,dotQ,Triple.map,dimension,unpack,edge1,edge2,edge3,
    epoint,PiLp.sub_apply]
  <;> ring

end Conjectures.CubePath
