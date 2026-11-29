import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring

/-!
# The largest skewness of an n-vertex graph (OEIS A294224)

Source: https://oeis.org/A294224, Eric W. Weisstein, OEIS Foundation, CC BY-SA 4.0.

Skewness is the minimum number of edges whose removal makes a graph planar.
For n ≥ 4, a simple graph is planar exactly when it is a spanning subgraph
of the one-skeleton of a triangulated 2-sphere on the same vertices.
We encode the sphere by the ordinary two-dimensional Pachner moves on the
tetrahedral sphere: splitting a face, flipping a diagonal, and their inverses.
Pachner's theorem identifies this combinatorial description with triangulations
of the PL 2-sphere. See Burton, Datta, Singh and Spreer,
https://arxiv.org/abs/1403.5862, for the characterization by these moves. Graphs may have isolated vertices.

The length of the row starting at skewness zero is one plus the greatest
attained skewness. The central polygonal number A000124(t) is 1 + t(t+1)/2.
-/

namespace OMA.S_oeis_a294224

abbrev Face := Finset ℕ
structure Mesh where
  vertices : Finset ℕ
  edges : Finset Face
  faces : Finset Face

def tetrahedron (v : Finset ℕ) : Mesh := ⟨v, v.powersetCard 2, v.powersetCard 3⟩

def spokes (f : Face) (z : ℕ) : Finset Face := f.image (fun x => {z,x})
def cone (f : Face) (z : ℕ) : Finset Face := (f.powersetCard 2).image (insert z)
def splitFace (K : Mesh) (f : Face) (z : ℕ) : Mesh :=
  ⟨insert z K.vertices, K.edges ∪ spokes f z, K.faces.erase f ∪ cone f z⟩

def sides (diag opp : Face) : Finset Face := opp.image (fun z => insert z diag)
def flipEdge (K : Mesh) (diag opp : Face) : Mesh :=
  ⟨K.vertices, insert opp (K.edges.erase diag), (K.faces \ sides diag opp) ∪ sides opp diag⟩

inductive Move : Mesh → Mesh → Prop
  | split (K : Mesh) (f : Face) (z : ℕ) (hf : f ∈ K.faces) (h3 : f.card = 3)
      (hv : f ⊆ K.vertices) (hz : z ∉ K.vertices)
      (fresh : Disjoint K.edges (spokes f z)) : Move K (splitFace K f z)
  | flip (K : Mesh) (d e : Face) (hd : d ∈ K.edges) (he : e ∉ K.edges)
      (hs : d.card = 2) (ht : e.card = 2) (disj : Disjoint d e)
      (adjacent : K.faces.filter (fun f => d ⊆ f) = sides d e) : Move K (flipEdge K d e)

def consistent (K : Mesh) : Prop :=
  (∀ f ∈ K.faces, f.card=3) ∧
  (∀ e, e ∈ K.edges ↔ e.card=2 ∧ ∃ f ∈ K.faces, e ⊆ f) ∧
  (∀ z, z ∈ K.vertices ↔ ∃ f ∈ K.faces, z ∈ f)

inductive Sphere : Mesh → Prop
  | tetra (v : Finset ℕ) (hv : v.card = 4) : Sphere (tetrahedron v)
  | forward {K L : Mesh} (h : Sphere K) (step : Move K L) : Sphere L
  | backward {K L : Mesh} (h : Sphere L) (step : Move K L) (valid : consistent K) : Sphere K

def planar (v : Finset ℕ) (e : Finset Face) : Prop :=
  ∃ K, Sphere K ∧ K.vertices=v ∧ e ⊆ K.edges

def deletionCounts (v : Finset ℕ) (g : Finset Face) : Set ℕ :=
  {s | ∃ e ⊆ g, planar v e ∧ (g \ e).card=s}

private lemma spoke_count (f : Face) (z : ℕ) : (spokes f z).card=f.card := by
  apply Finset.card_image_of_injOn
  intro a ha b hb e
  change ({z,a}:Face)={z,b} at e
  have ha' : a ∈ ({z,b}:Face) := by rw [←e];simp
  have hb' : b ∈ ({z,a}:Face) := by rw [e];simp
  simp only [Finset.mem_insert,Finset.mem_singleton] at ha' hb'
  aesop

private lemma move_count {K L : Mesh} (h : Move K L) :
    (K.edges.card+6=3*K.vertices.card) ↔ (L.edges.card+6=3*L.vertices.card) := by
  cases h with
  | split f z hf h3 hv hz fresh =>
    simp only [splitFace,Finset.card_union_of_disjoint fresh,spoke_count,h3,
      Finset.card_insert_of_notMem hz]
    omega
  | flip d e hd he hs ht disj adjacent =>
    rename_i K
    have out : e ∉ K.edges.erase d := fun h => he (Finset.mem_of_mem_erase h)
    simp only [flipEdge,Finset.card_insert_of_notMem out,Finset.card_erase_of_mem hd]
    have := Finset.card_pos.mpr ⟨d,hd⟩
    omega

private lemma sphere_count {K : Mesh} (h : Sphere K) : K.edges.card+6=3*K.vertices.card := by
  induction h with
  | tetra v hv => simp [tetrahedron,Finset.card_powersetCard,hv] <;> decide
  | forward h step ih => exact (move_count step).mp ih
  | backward h step valid ih => exact (move_count step).mpr ih

/-- A stacked sphere on the first n labels, with a distinguished face for the next subdivision. -/
private lemma stacked (n : ℕ) (hn : 4≤n) : ∃ K, Sphere K ∧ K.vertices=Finset.range n ∧
    K.edges ⊆ (Finset.range n).powersetCard 2 ∧ ({0,1,n-1}:Face) ∈ K.faces := by
  induction n,hn using Nat.le_induction with
  | base =>
    refine ⟨tetrahedron (Finset.range 4),Sphere.tetra _ (by decide),rfl,fun _ h => h,?_⟩
    decide
  | succ n hn ih =>
    obtain ⟨K,hK,V,E,F⟩ := ih
    let f : Face := {0,1,n-1}
    have h0 : 0≠n-1 := by omega
    have h1 : 1≠n-1 := by omega
    have c : f.card=3 := by simp [f,h0,h1]
    have sub : f ⊆ Finset.range n := by intro x hx;simp [f] at hx;rcases hx with rfl|rfl|rfl <;> simp <;> omega
    have fresh : Disjoint K.edges (spokes f n) := by
      apply Finset.disjoint_left.mpr
      intro e he hs
      obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hs
      have le := (Finset.mem_powersetCard.mp (E he)).1
      have bad := le (by simp : n ∈ ({n,x}:Face))
      simpa using bad
    have step := Move.split K f n F c (V ▸ sub) (by rw [V];simp) fresh
    refine ⟨splitFace K f n,Sphere.forward hK step,?_,?_,?_⟩
    · simp [splitFace,V,Finset.range_add_one]
    · intro e he
      rcases Finset.mem_union.mp he with old|new
      · obtain ⟨ss,cc⟩ := Finset.mem_powersetCard.mp (E old)
        exact Finset.mem_powersetCard.mpr ⟨ss.trans (Finset.range_mono (by omega)),cc⟩
      · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp new
        have hx' := Finset.mem_range.mp (sub hx)
        have hne : n≠x := by omega
        apply Finset.mem_powersetCard.mpr
        refine ⟨?_,by simp [hne]⟩
        intro v hv
        simp only [Finset.mem_insert,Finset.mem_singleton] at hv
        rcases hv with rfl|rfl <;> simp <;> omega
    · apply Finset.mem_union_right
      have e : ({0,1}:Face) ∈ f.powersetCard 2 := by
        apply Finset.mem_powersetCard.mpr
        exact ⟨by intro x hx;simp [f] at hx ⊢;aesop,by decide⟩
      have add := Finset.mem_image_of_mem (insert n) e
      change insert n ({0,1}:Face) ∈ cone f n at add
      have same : insert n ({0,1}:Face) = {0,1,n} := by ext x;simp;tauto
      rw [same] at add
      simpa using add

private lemma size_identity (n : ℕ) (hn : 4≤n) :
    n.choose 2-(3*n-6)=(n-4)*((n-4)+1)/2 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.choose_two_right]
  have h : (4+k)*(4+k-1)=k*(k+1)+2*(3*(4+k)-6) := by
    have e : 4+k-1=k+3 := by omega
    have f : 3*(4+k)-6=3*k+6 := by omega
    rw [e,f];ring
  rw [h,show 4+k-4=k by omega]
  omega

private lemma row_bound (n : ℕ) (hn : 3<n) :
    IsGreatest {len : ℕ | ∃ g ⊆ (Finset.range n).powersetCard 2,
      ∃ k, IsLeast (deletionCounts (Finset.range n) g) k ∧ len=k+1}
      (1+(n-4)*((n-4)+1)/2) := by
  let v := Finset.range n
  let allEdges := v.powersetCard 2
  obtain ⟨K,hK,V,E,_⟩ := stacked n (by omega)
  have sizeK := sphere_count hK
  rw [V,Finset.card_range] at sizeK
  have sizeAll : allEdges.card=n.choose 2 := by simp [allEdges,v,Finset.card_powersetCard]
  have size := size_identity n (by omega)
  have diff : (allEdges \ K.edges).card=(n-4)*((n-4)+1)/2 := by
    rw [Finset.card_sdiff_of_subset E,sizeAll];omega
  constructor
  · refine ⟨allEdges,Finset.Subset.rfl,(allEdges \ K.edges).card,⟨?_,?_⟩,by omega⟩
    · exact ⟨K.edges,E,⟨K,hK,V,Finset.Subset.rfl⟩,rfl⟩
    · rintro x ⟨e,es,⟨L,hl,lv,le⟩,rfl⟩
      have sc := sphere_count hl
      rw [lv,Finset.card_range] at sc
      have se := Finset.card_le_card le
      rw [Finset.card_sdiff_of_subset E,Finset.card_sdiff_of_subset es]
      change allEdges.card-K.edges.card ≤ allEdges.card-e.card
      exact Nat.sub_le_sub_left (by omega) _
  · rintro len ⟨g,hg,k,hk,rfl⟩
    let e := g ∩ K.edges
    have member : (g \ e).card ∈ deletionCounts v g :=
      ⟨e,Finset.inter_subset_left,⟨K,hK,V,Finset.inter_subset_right⟩,rfl⟩
    have le := hk.2 member
    have sub : g \ e ⊆ allEdges \ K.edges := by
      intro t ht
      obtain ⟨tg,te⟩ := Finset.mem_sdiff.mp ht
      exact Finset.mem_sdiff.mpr ⟨hg tg,fun tK => te (Finset.mem_inter.mpr ⟨tg,tK⟩)⟩
    have := Finset.card_le_card sub
    omega

/-- Skewness attains its greatest value at the last nonzero column. -/
theorem main : ∀ n : ℕ, 3<n →
    IsGreatest {len : ℕ | ∃ g ⊆ (Finset.range n).powersetCard 2,
      ∃ k, IsLeast (deletionCounts (Finset.range n) g) k ∧ len=k+1}
      (1+(n-4)*((n-4)+1)/2) := by
  exact row_bound

#print axioms main
end OMA.S_oeis_a294224
