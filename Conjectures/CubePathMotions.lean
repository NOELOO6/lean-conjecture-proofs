import Conjectures.CubePathOrders

namespace Conjectures.CubePath

inductive MotionStep where | flip | xy | yz
  deriving DecidableEq,Inhabited

def MotionStep.move {α : Type} [Ring α] (g : MotionStep) (p : Triple α) : Triple α :=
  match g with
  | .flip => ⟨1-p.x,p.y,p.z⟩
  | .xy => ⟨p.y,p.x,p.z⟩
  | .yz => ⟨p.x,p.z,p.y⟩

def MotionStep.vertexMap (g : MotionStep) : Fin 8 → Fin 8 :=
  match g with
  | .flip => ![1,0,3,2,5,4,7,6]
  | .xy => ![0,2,1,3,4,6,5,7]
  | .yz => ![0,1,4,5,2,3,6,7]

def MotionStep.onQuad (g : MotionStep) (v : Quad) : Quad :=
  ⟨g.move v.a,g.move v.b,g.move v.c,g.move v.d⟩

lemma step_vertex (g : MotionStep) (i : Fin 8) : vertex (g.vertexMap i)=g.move (vertex i) := by
  cases g <;> fin_cases i <;> norm_num [vertex,MotionStep.vertexMap,MotionStep.move] <;> rfl

lemma step_gram (g : MotionStep) (v : Quad) : gram (g.onQuad v).rows=gram v.rows := by
  cases g <;> apply Triple.ext <;> apply Triple.ext <;>
    simp [MotionStep.onQuad,MotionStep.move,Quad.rows,subQ,gram,timesQ,transpose,Triple.map,dotQ] <;> ring

lemma step_tip (g : MotionStep) (v : Quad) (p : RPt) : pointTip (g.onQuad v) p=g.move (pointTip v p) := by
  cases g <;> apply Triple.ext <;>
    simp [MotionStep.onQuad,MotionStep.move,pointTip,Quad.rows,subQ,timesR,transpose,Triple.map,
      plusP,linear,castP] <;> ring

def Obligation (v w : Quad) := detGram v.rows=1 → PairConclusion v w

lemma step_back (g : MotionStep) (v w : Quad) (h : Obligation (g.onQuad v) (g.onQuad w)) :
    Obligation v w := by
  intro unit s t u S T U hs ht hu hS hT hU eq
  have gu : detGram (g.onQuad v).rows=1 := by simpa only [detGram, step_gram] using unit
  have same : pointTip (g.onQuad v) (coords s t u)=pointTip (g.onQuad w) (coords S T U) := by
    rw [step_tip,step_tip,eq]
  have out := h gu s t u S T U hs ht hu hS hT hU same
  simpa only [half_gram (step_gram g v),half_gram (step_gram g w)] using out

def moveVertex : List MotionStep → Fin 8 → Fin 8
  | [],i => i
  | g::gs,i => moveVertex gs (g.vertexMap i)

lemma step_quad (g : MotionStep) (a b c d : Fin 8) :
    quad (g.vertexMap a) (g.vertexMap b) (g.vertexMap c) (g.vertexMap d)=g.onQuad (quad a b c d) := by
  simp [quad,MotionStep.onQuad,step_vertex]

lemma word_back (gs : List MotionStep) (a b c d e f g h : Fin 8)
    (verified : Obligation (quad (moveVertex gs a) (moveVertex gs b) (moveVertex gs c) (moveVertex gs d))
      (quad (moveVertex gs e) (moveVertex gs f) (moveVertex gs g) (moveVertex gs h))) :
    Obligation (quad a b c d) (quad e f g h) := by
  induction gs generalizing a b c d e f g h with
  | nil => exact verified
  | cons m ms ih =>
    apply step_back m
    rw [←step_quad,←step_quad]
    exact ih _ _ _ _ _ _ _ _ verified

lemma word_perm (gs : List MotionStep) : ((List.finRange 8).map (moveVertex gs)).Perm (List.finRange 8) := by
  induction gs with
  | nil => simp [moveVertex]
  | cons g gs ih =>
    have h : ((List.finRange 8).map g.vertexMap).Perm (List.finRange 8) := by
      cases g <;> decide
    have hm := h.map (moveVertex gs)
    simpa only [List.map_map, Function.comp_def, moveVertex] using hm.trans ih

end Conjectures.CubePath
