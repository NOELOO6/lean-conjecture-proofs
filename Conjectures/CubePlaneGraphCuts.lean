module

public import Conjectures.CubePlaneGeometry

/-! # Which affine graphs meet three independent vertex rails? -/

@[expose] public section
namespace Conjectures.CubePlanes

def sample (a b c : ℝ) (i : Corner) := affine a b c (cy i) (cz i)
def Located (n : ℕ) (a b c : ℝ) (i : Corner) := ∃ x : Fin (n+1),sample a b c i=x.val

def graphPlane (h : Heights) : Plane := .graph h.1 h.2.1 h.2.2

theorem graphPlane_inj : Function.Injective graphPlane := by
  rintro ⟨a,b,c⟩ ⟨A,B,C⟩ eq
  obtain ⟨e,f,g⟩:=Plane.graph.inj eq
  have ea : a=A := by exact_mod_cast e
  have eb : b=B := by exact_mod_cast f
  have ec : c=C := by exact_mod_cast g
  simp [ea,eb,ec]

theorem sample_int (h : Heights) (i : Corner) :
    sample h.1 h.2.1 h.2.2 i=(height h i:ℝ) := by
  fin_cases i <;> simp [sample,affine,height,cy,cz] <;> ring

theorem located_inside (n : ℕ) (h : Heights) (i : Corner) :
    Located n h.1 h.2.1 h.2.2 i ↔ inside n (height h i) := by
  rw [Located,sample_int]
  constructor
  · rintro ⟨x,hx⟩
    have e : height h i=(x.val:ℤ) := by exact_mod_cast hx
    rw [e]; exact ⟨by positivity,by exact_mod_cast (show x.val≤n by omega)⟩
  · intro hx
    refine ⟨boundFin _ hx,?_⟩
    exact_mod_cast (Int.toNat_of_nonneg hx.1).symm

private theorem hits : ∀ u v w i j : Corner, u≠v → u≠w → v≠w → i≠j →
    i=u ∨ i=v ∨ i=w ∨ j=u ∨ j=v ∨ j=w := by decide +kernel

theorem choose_three {P : Corner → Prop} (en : ∀ i j, i≠j → P i ∨ P j) :
    ∃ i j k : Corner,i≠j ∧ i≠k ∧ j≠k ∧ P i ∧ P j ∧ P k := by
  by_cases a : P 0
  · by_cases b : P 1
    · by_cases c : P 2
      · exact ⟨0,1,2,by decide,by decide,by decide,a,b,c⟩
      · exact ⟨0,1,3,by decide,by decide,by decide,a,b,(en 2 3 (by decide)).resolve_left c⟩
    · have pc := fun (i : Corner) (h : 1≠i) => (en 1 i h).resolve_left b
      exact ⟨0,2,3,by decide,by decide,by decide,a,pc _ (by decide),pc _ (by decide)⟩
  · have pc := fun (i : Corner) (h : 0≠i) => (en 0 i h).resolve_left a
    exact ⟨1,2,3,by decide,by decide,by decide,pc _ (by decide),pc _ (by decide),pc _ (by decide)⟩

theorem through_graph (n : ℕ) (a b c : ℝ) :
    Through n (.graph a b c) ↔ ∀ i j : Corner,i≠j → Located n a b c i ∨ Located n a b c j := by
  constructor
  · rintro ⟨u,v,w,hu,hv,hw,hn⟩ i j hij
    obtain ⟨uv,uw,vw⟩:=distinct_corners hu hv hw hn
    have yes (s : Vertex n) (h : eval (.graph a b c) (point s)=0) : Located n a b c s.2 :=
      ⟨s.1,(sub_eq_zero.mp h).symm⟩
    rcases hits _ _ _ _ _ uv uw vw hij with e|e|e|e|e|e
    · exact Or.inl (e ▸ yes u hu)
    · exact Or.inl (e ▸ yes v hv)
    · exact Or.inl (e ▸ yes w hw)
    · exact Or.inr (e ▸ yes u hu)
    · exact Or.inr (e ▸ yes v hv)
    · exact Or.inr (e ▸ yes w hw)
  · intro en
    obtain ⟨i,j,k,ij,ik,jk,⟨x,hx⟩,⟨y,hy⟩,⟨z,hz⟩⟩:=choose_three en
    exact ⟨(x,i),(y,j),(z,k),sub_eq_zero.mpr hx.symm,sub_eq_zero.mpr hy.symm,
      sub_eq_zero.mpr hz.symm,three_corners _ _ _ ⟨ij,ik,jk⟩⟩

theorem through_integral (n : ℕ) (a b c : ℝ) (h : Through n (.graph a b c)) :
    ∃ t : Graphs n,graphPlane t.val=.graph a b c := by
  have en:=(through_graph ..).mp h
  have ss (i : Corner) (hi : Located n a b c i) : ∃ z : ℤ,sample a b c i=z := by
    obtain ⟨x,hx⟩:=hi
    exact ⟨x.val,by exact_mod_cast hx⟩
  have loc (i : Corner) : ∃ z : ℤ,sample a b c i=z := by
    by_cases hi : Located n a b c i
    · exact ss i hi
    have other (j : Corner) (ne : i≠j) := ss j ((en i j ne).resolve_left hi)
    fin_cases i
    · obtain ⟨s,hs⟩:=other 1 (by decide); obtain ⟨t,ht⟩:=other 2 (by decide); obtain ⟨u,hu⟩:=other 3 (by decide)
      refine ⟨s+t-u,?_⟩; simp [sample,affine,cy,cz] at *; push_cast; linarith
    · obtain ⟨s,hs⟩:=other 0 (by decide); obtain ⟨t,ht⟩:=other 2 (by decide); obtain ⟨u,hu⟩:=other 3 (by decide)
      refine ⟨s+u-t,?_⟩; simp [sample,affine,cy,cz] at *; push_cast; linarith
    · obtain ⟨s,hs⟩:=other 0 (by decide); obtain ⟨t,ht⟩:=other 1 (by decide); obtain ⟨u,hu⟩:=other 3 (by decide)
      refine ⟨s+u-t,?_⟩; simp [sample,affine,cy,cz] at *; push_cast; linarith
    · obtain ⟨s,hs⟩:=other 0 (by decide); obtain ⟨t,ht⟩:=other 1 (by decide); obtain ⟨u,hu⟩:=other 2 (by decide)
      refine ⟨t+u-s,?_⟩; simp [sample,affine,cy,cz] at *; push_cast; linarith
  obtain ⟨A,hA⟩:=loc 0; obtain ⟨B,hB⟩:=loc 1; obtain ⟨C,hC⟩:=loc 2
  simp [sample,affine,cy,cz] at hA hB hC
  subst a; subst b; subst c
  let t : Heights := (A,B,C)
  refine ⟨⟨t,?_⟩,rfl⟩
  intro i j ne
  exact (en i j ne).imp ((located_inside n t i).mp) ((located_inside n t j).mp)

theorem integral_through (n : ℕ) (h : Graphs n) : Through n (graphPlane h.val) := by
  apply (through_graph ..).mpr
  intro i j ne
  exact (h.2 i j ne).imp ((located_inside n h.val i).mpr) ((located_inside n h.val j).mpr)

theorem three_determine_constant (a b c r : ℝ) (i j k : Corner)
    (ij : i≠j) (ik : i≠k) (jk : j≠k) (hi : sample a b c i=r)
    (hj : sample a b c j=r) (hk : sample a b c k=r) :
    Plane.graph a b c=Plane.graph r r r := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp_all [sample,affine,cy,cz] <;> congr 1 <;> linarith

theorem graph_splits {n : ℕ} {a b c : ℝ} (h : Through n (.graph a b c)) :
    Splits n (.graph a b c) ↔ Plane.graph a b c≠.graph 0 0 0 ∧
      Plane.graph a b c≠.graph n n n := by
  constructor
  · rintro ⟨⟨u,un⟩,⟨v,vp⟩⟩
    constructor
    · rintro he
      rw [he] at un; simp [eval,point,affine] at un; exact (not_lt_of_ge (Nat.cast_nonneg _)) un
    · rintro he
      rw [he] at vp
      simp [eval,point,affine] at vp
      have hx : v.1.val≤n := by omega
      exact (not_lt_of_ge (by exact_mod_cast hx : (v.1.val:ℝ)≤n)) (by linarith)
  · rintro ⟨nonzero,nonend⟩
    obtain ⟨i,j,k,ij,ik,jk,⟨x,hx⟩,⟨y,hy⟩,⟨z,hz⟩⟩:=choose_three ((through_graph ..).mp h)
    constructor
    · by_contra! fail
      have e (s : Corner) (l : Fin (n+1)) (eq : sample a b c s=l.val) : sample a b c s=0 := by
        have t:=fail ((0:Fin (n+1)),s)
        change 0≤((0:Fin (n+1)).val:ℝ)-sample a b c s at t
        simp only [Fin.val_zero,Nat.cast_zero,zero_sub] at t
        have hp : (0:ℝ)≤l.val := by positivity
        linarith
      exact nonzero (three_determine_constant a b c 0 _ _ _ ij ik jk (e i x hx) (e j y hy) (e k z hz))
    · by_contra! fail
      have e (s : Corner) (l : Fin (n+1)) (eq : sample a b c s=l.val) : sample a b c s=n := by
        have t:=fail (Fin.last n,s)
        change ((Fin.last n).val:ℝ)-sample a b c s≤0 at t
        have le : (l.val:ℝ)≤n := by exact_mod_cast (show l.val≤n by omega)
        simp only [Fin.val_last] at t
        linarith
      exact nonend (three_determine_constant a b c n _ _ _ ij ik jk (e i x hx) (e j y hy) (e k z hz))

end Conjectures.CubePlanes
