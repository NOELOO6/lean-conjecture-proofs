import Conjectures.CubePathCoverage
import Conjectures.CubePathPrior

namespace Conjectures.CubePath

noncomputable def rawG (a b c d : Point) : ℝ :=
  let q:=b-a; let r:=c-b; let k:=d-c
  ‖q‖^2*‖r‖^2*‖k‖^2 + 2*inner ℝ q r*inner ℝ q k*inner ℝ r k -
    ‖q‖^2*(inner ℝ r k)^2 - ‖r‖^2*(inner ℝ q k)^2 - ‖k‖^2*(inner ℝ q r)^2
noncomputable def rawTip (a b c d : Point) (s t u : ℝ) :=
  d+(s*t*u) • (b-a)+(t*u) • (b-c)+u • (d-c)
noncomputable def rawCost (a b c d : Point) (s t u : ℝ) :=
  let q:=b-a; let r:=c-b; let k:=d-c
  (1+s)*‖q‖+(1+t)*‖r-s • q‖+(1+u)*‖k-t • (r-s • q)‖

def AllOrders (cases : Array Configuration) (ids : OrderCodes) : Prop :=
    ∀ a b c d, prefixCheck cases ids a b c d=true

lemma raw_bound (cases : Array Configuration) (ids : OrderCodes) (certs : Covered cases)
    (table : AllOrders cases ids) (a b c d e f g h : Point)
    (cover : ({a,b,c,d} ∪ {e,f,g,h} : Finset Point)=Finset.univ.image boolCorner)
    (unit : rawG a b c d=1)
    (s t u S T U : ℝ) (hs : 0≤ s) (ht : 0≤ t) (hu : 0≤ u) (hS : 0≤ S) (hT : 0≤ T) (hU : 0≤ U)
    (same : rawTip a b c d s t u=rawTip e f g h S T U) :
    (11.105:ℝ)≤ rawCost a b c d s t u+rawCost e f g h S T U := by
  classical
  have find (x : Point) (hx : x ∈ ({a,b,c,d} ∪ {e,f,g,h} : Finset Point)) :
      ∃ i : Fin 8, epoint (vertex i)=x := by
    rw [cover] at hx
    obtain ⟨v,_,rfl⟩ := Finset.mem_image.mp hx
    exact all_vertices v
  obtain ⟨aa,rfl⟩ := find a (by simp)
  obtain ⟨bb,rfl⟩ := find b (by simp)
  obtain ⟨cc,rfl⟩ := find c (by simp)
  obtain ⟨dd,rfl⟩ := find d (by simp)
  obtain ⟨ee,rfl⟩ := find e (by simp)
  obtain ⟨ff,rfl⟩ := find f (by simp)
  obtain ⟨gg,rfl⟩ := find g (by simp)
  obtain ⟨hh,rfl⟩ := find h (by simp)
  let l := [aa,bb,cc,dd,ee,ff,gg,hh]
  let v := quad aa bb cc dd
  let w := quad ee ff gg hh
  have hdet : detGram v.rows=1 := by
    have de := gram_determinant v
    change rawG _ _ _ _=(detGram v.rows:ℝ) at de
    exact_mod_cast de.symm.trans unit
  have hv : firstQuad l=v := rfl
  have hw : nextQuad l=w := rfl
  have valid := from_prefixes cases ids certs table aa bb cc dd ee ff gg hh
    (covered_order aa bb cc dd ee ff gg hh cover) hdet
  have et := congrArg unpack same
  change unpack (epoint v.d+(s*t*u) • edge1 v+(t*u) • (epoint v.b-epoint v.c)+u • edge3 v)=
    unpack (epoint w.d+(S*T*U) • edge1 w+(T*U) • (epoint w.b-epoint w.c)+U • edge3 w) at et
  rw [actual_tip,actual_tip] at et
  have result := valid s t u S T U hs ht hu hS hT hU et
  rw [←edge_cost,←edge_cost] at result
  change (threshold:ℝ)≤ rawCost _ _ _ _ s t u + rawCost _ _ _ _ S T U at result
  rw [show (threshold:ℝ)=(11.105:ℝ) by norm_num [threshold]] at result
  exact result

theorem full_from_certificates (cases : Array Configuration) (ids : OrderCodes)
    (certs : Covered cases) (table : AllOrders cases ids) : Conjectures.CubePathPriorStatement.Claim := by
  apply Conjectures.CubePathPrior.main
  all_goals
    dsimp only [Conjectures.CubePathPrior.H1,Conjectures.CubePathPrior.H2]
    intro a b c d e f g h cover unit _ s t u S T U hs ht hu hS hT hU eq
    exact raw_bound cases ids certs table a b c d e f g h cover unit s t u S T U hs ht hu hS hT hU eq

end Conjectures.CubePath
