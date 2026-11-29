/-
Internal cutting planes in a row of cubes

How many different planes through vertices cut a row of adjacent cubes?

Scott Shannon conjectured that the vertices of a row of n adjacent cubes determine
(n+1)(2(n+1)²−1) distinct planes that cut the row. Lean counts sets of real points. Each
plane must contain three noncollinear vertices and have row vertices strictly on both
sides.

An affine graph over the end square is determined by its integer heights at three of the
four corners. For t = n+1 there are t³ triples at the first three corners. Each choice of
a different missing corner contributes another 2 binom(t+1,3) triples. Two constant
graphs are boundary faces. The two internal diagonal planes parallel to the row complete
the count.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A347753.md
-/

module

public import Conjectures.CubePlaneVertical
public import Conjectures.CubePlaneCount

/-! # Scott Shannon’s internal planes through the vertices of a row of cubes

Two boundary graphs do not cut the row. Replacing them by the two
diagonal planes parallel to the row gives a bijection between the
integer graph charts and the actual internal cutting planes.
-/

@[expose] public section
namespace Conjectures.CubePlanes
open scoped Classical
noncomputable section

def lowEnd (n : ℕ) : Graphs n := ⟨liftTriple (0,0,0),lift_enough _⟩
def highEnd (n : ℕ) : Graphs n :=
  ⟨liftTriple (Fin.last n,Fin.last n,Fin.last n),lift_enough _⟩

theorem end_ne (n : ℕ) (hn : 0<n) : lowEnd n≠highEnd n := by
  intro h
  have eq:=congrArg (fun t : Graphs n => t.val.1) h
  change (0:ℤ)=(n:ℤ) at eq
  omega

theorem low_graph (n : ℕ) : graphPlane (lowEnd n).val=.graph 0 0 0 := by simp [lowEnd,liftTriple,graphPlane]
theorem high_graph (n : ℕ) : graphPlane (highEnd n).val=.graph n n n := by simp [highEnd,liftTriple,graphPlane]

def cutPlane (n : ℕ) (g : Graphs n) : Plane :=
  if g=lowEnd n then .slant 0 1 else if g=highEnd n then .slant 1 (-1) else graphPlane g.val

theorem cutPlane_valid (n : ℕ) (hn : 0<n) (g : Graphs n) : Cuts n (cutPlane n g) := by
  classical
  unfold cutPlane
  split_ifs with lo hi
  · exact rising_cut n hn
  · exact falling_cut n hn
  · have h:=integral_through n g
    refine ⟨h,(graph_splits h).mpr ⟨?_,?_⟩⟩
    · intro eq
      exact lo (Subtype.ext (graphPlane_inj (eq.trans (low_graph n).symm)))
    · intro eq
      exact hi (Subtype.ext (graphPlane_inj (eq.trans (high_graph n).symm)))

theorem cutPlane_inj (n : ℕ) : Function.Injective (cutPlane n) := by
  classical
  intro u v h
  unfold cutPlane at h
  split_ifs at h with a b c d e f
  all_goals first
    | solve_by_elim [Eq.symm,Eq.trans]
    | exact Subtype.ext (graphPlane_inj h)
    | simp [graphPlane] at h

def realized (n : ℕ) (hn : 0<n) (g : Graphs n) : {p : Plane // Cuts n p} :=
  ⟨cutPlane n g,cutPlane_valid n hn g⟩

theorem realized_surj (n : ℕ) (hn : 0<n) : Function.Surjective (realized n hn) := by
  classical
  rintro ⟨p,h⟩
  cases p with
  | graph a b c =>
    obtain ⟨g,eq⟩:=through_integral n a b c h.1
    obtain ⟨lo,hi⟩:=(graph_splits h.1).mp h.2
    have l : g≠lowEnd n := by rintro rfl; exact lo (eq.symm.trans (low_graph n))
    have r : g≠highEnd n := by rintro rfl; exact hi (eq.symm.trans (high_graph n))
    exact ⟨g,Subtype.ext (by simpa [realized,cutPlane,l,r] using eq)⟩
  | slant a b =>
    rcases only_diagonals n h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact ⟨lowEnd n,Subtype.ext (by simp [realized,cutPlane])⟩
    · exact ⟨highEnd n,Subtype.ext (by simp [realized,cutPlane,(end_ne n hn).symm])⟩
  | level a => exact False.elim (level_impossible n a h)

theorem shannon (n : ℕ) (hn : 0<n) :
    Nat.card (RealCuts n)=(n+1)*(2*(n+1)^2-1) := by
  rw [real_count,← Nat.card_congr (Equiv.ofBijective (realized n hn)
    ⟨fun _ _ h => cutPlane_inj n (congrArg Subtype.val h),realized_surj n hn⟩)]
  exact graph_count n

def linearValue (a b c : ℝ) (q : Point) := a*q.1+b*q.2.1+c*q.2.2

def Cutting (n : ℕ) (P : Set Point) : Prop := ∃ a b c d : ℝ,
  (a≠0 ∨ b≠0 ∨ c≠0) ∧ P={q | linearValue a b c q=d} ∧
  (∃ u v w : Vertex n,point u∈P ∧ point v∈P ∧ point w∈P ∧
    noncollinear (point u) (point v) (point w)) ∧
  (∃ u v : Vertex n,linearValue a b c (point u)<d ∧ d<linearValue a b c (point v))

theorem scaled_normal (a b c d : ℝ) (hn : a≠0 ∨ b≠0 ∨ c≠0) :
    ∃ (p : Plane) (k : ℝ), k≠0 ∧ ∀ q : Point,
      k*eval p q=linearValue a b c q-d := by
  by_cases ha : a=0
  · subst a
    by_cases hb : b=0
    · subst b
      have hc : c≠0 := by simpa using hn
      refine ⟨.level (d/c),c,hc,?_⟩
      rintro ⟨x,y,z⟩; simp only [eval,linearValue]; field_simp; ring
    · refine ⟨.slant (d/b) (-c/b),b,hb,?_⟩
      rintro ⟨x,y,z⟩; simp only [eval,linearValue]; field_simp; ring
  · refine ⟨.graph (d/a) ((d-b)/a) ((d-c)/a),a,ha,?_⟩
    rintro ⟨x,y,z⟩; simp only [eval,linearValue,affine]; field_simp; ring

theorem linear_rep (p : Plane) : ∃ a b c d : ℝ, (a≠0 ∨ b≠0 ∨ c≠0) ∧
    ∀ q : Point,eval p q=linearValue a b c q-d := by
  cases p with
  | graph A B C =>
    refine ⟨1,A-B,A-C,A,by norm_num,?_⟩
    rintro ⟨x,y,z⟩; simp only [eval,linearValue,affine]; ring
  | slant A B =>
    refine ⟨0,1,-B,A,by norm_num,?_⟩
    rintro ⟨x,y,z⟩; simp only [eval,linearValue]; ring
  | level A =>
    refine ⟨0,0,1,A,by norm_num,?_⟩
    rintro ⟨x,y,z⟩; simp only [eval,linearValue]; ring

theorem cutting_iff (n : ℕ) (P : Set Point) :
    Cutting n P ↔ ∃ p,Cuts n p ∧ P=carrier p := by
  constructor
  · rintro ⟨a,b,c,d,hn,hP,⟨u,v,w,hu,hv,hw,nc⟩,⟨l,r,hl,hr⟩⟩
    obtain ⟨p,k,hk,eq⟩:=scaled_normal a b c d hn
    have ex : P=carrier p := by
      ext q; rw [hP]
      change linearValue a b c q=d ↔ eval p q=0
      rw [← sub_eq_zero,← eq,mul_eq_zero]
      simp [hk]
    rw [ex] at hu hv hw
    refine ⟨p,⟨⟨u,v,w,hu,hv,hw,nc⟩,?_⟩,ex⟩
    have lh : k*eval p (point l)<0 := by rw [eq]; linarith
    have rh : 0<k*eval p (point r) := by rw [eq]; linarith
    rcases lt_or_gt_of_ne hk with neg|pos
    · exact ⟨⟨r,neg_of_mul_pos_right rh neg.le⟩,⟨l,pos_of_mul_neg_right lh neg.le⟩⟩
    · exact ⟨⟨l,neg_of_mul_neg_right lh pos.le⟩,⟨r,pos_of_mul_pos_right rh pos.le⟩⟩
  · rintro ⟨p,⟨⟨u,v,w,hu,hv,hw,nc⟩,⟨l,hl⟩,⟨r,hr⟩⟩,rfl⟩
    obtain ⟨a,b,c,d,hn,eq⟩:=linear_rep p
    refine ⟨a,b,c,d,hn,?_,⟨u,v,w,hu,hv,hw,nc⟩,l,r,?_,?_⟩
    · ext q; change eval p q=0 ↔ _; rw [eq,sub_eq_zero]; rfl
    · rw [eq] at hl; linarith
    · rw [eq] at hr; linarith

theorem shannon_planes (n : ℕ) (hn : 0<n) :
    Nat.card {P : Set Point // Cutting n P}=(n+1)*(2*(n+1)^2-1) := by
  have e : {P : Set Point // Cutting n P} ≃ RealCuts n :=
    Equiv.subtypeEquivProp (funext fun P => propext (cutting_iff n P))
  exact (Nat.card_congr e).trans (shannon n hn)

#print axioms shannon_planes
end
end Conjectures.CubePlanes
