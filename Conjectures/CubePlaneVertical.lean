module

public import Conjectures.CubePlaneGraphCuts

/-! # The two internal planes parallel to the cube row

Projection to the unit square sends such a plane to a line through
two corners. Exactly the two diagonals leave vertices on both sides.
-/

@[expose] public section
namespace Conjectures.CubePlanes

theorem cy_bounds (i : Corner) : 0≤cy i ∧ cy i≤1 := by fin_cases i <;> norm_num [cy]
theorem cz_values (i : Corner) : cz i=0 ∨ cz i=1 := by fin_cases i <;> norm_num [cz]

private theorem slant_types (i j : Corner) (ne : i≠j) (a b : ℝ)
    (e : cy i=a+b*cz i) (f : cy j=a+b*cz j) :
    (a=0 ∧ b=0) ∨ (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) ∨ (a=1 ∧ b= -1) := by
  fin_cases i <;> fin_cases j <;> norm_num [cy,cz] at * <;> grind

theorem level_impossible (n : ℕ) (a : ℝ) : ¬Cuts n (.level a) := by
  rintro ⟨⟨u,_,_,hu,_,_,_⟩,⟨v,hv⟩,⟨w,hw⟩⟩
  change cz u.2-a=0 at hu
  change cz v.2-a<0 at hv
  change 0<cz w.2-a at hw
  rcases cz_values u.2 with h|h <;> rcases cz_values v.2 with g|g <;>
    rcases cz_values w.2 with e|e <;> linarith

theorem only_diagonals (n : ℕ) {a b : ℝ} (h : Cuts n (.slant a b)) :
    (a=0 ∧ b=1) ∨ (a=1 ∧ b= -1) := by
  obtain ⟨⟨u,v,w,hu,hv,hw,hn⟩,⟨p,hp⟩,⟨q,hq⟩⟩:=h
  have eu : cy u.2=a+b*cz u.2 := sub_eq_zero.mp hu
  have ev : cy v.2=a+b*cz v.2 := sub_eq_zero.mp hv
  have ew : cy w.2=a+b*cz w.2 := sub_eq_zero.mp hw
  have types : (a=0 ∧ b=0) ∨ (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) ∨ (a=1 ∧ b= -1) := by
    by_cases uv : u.2=v.2
    · by_cases uw : u.2=w.2
      · simp [noncollinear,point,← uv,← uw] at hn
      · exact slant_types _ _ uw a b eu ew
    · exact slant_types _ _ uv a b eu ev
  change cy p.2-(a+b*cz p.2)<0 at hp
  change 0<cy q.2-(a+b*cz q.2) at hq
  rcases types with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|rest
  · have := (cy_bounds p.2).1; linarith
  · have := (cy_bounds q.2).2; linarith
  · exact rest

theorem rising_cut (n : ℕ) (hn : 0<n) : Cuts n (.slant 0 1) := by
  let u : Vertex n := (0,0)
  let v : Vertex n := (Fin.last n,0)
  let w : Vertex n := (0,3)
  refine ⟨⟨u,v,w,?_,?_,?_,?_⟩,⟨(0,2),?_⟩,⟨(0,1),?_⟩⟩ <;>
    norm_num [u,v,w,point,eval,cy,cz,noncollinear,hn.ne']

theorem falling_cut (n : ℕ) (hn : 0<n) : Cuts n (.slant 1 (-1)) := by
  let u : Vertex n := (0,1)
  let v : Vertex n := (Fin.last n,1)
  let w : Vertex n := (0,2)
  refine ⟨⟨u,v,w,?_,?_,?_,?_⟩,⟨(0,0),?_⟩,⟨(0,3),?_⟩⟩ <;>
    norm_num [u,v,w,point,eval,cy,cz,noncollinear,hn.ne']

end Conjectures.CubePlanes
