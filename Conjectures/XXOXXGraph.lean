module

public import Mathlib.Combinatorics.SimpleGraph.Metric
public import Conjectures.XXOXXCoordinates

/-! # Physical tiles and their edge neighbours

In Sigrist's coordinates the two period vectors are (4,−1) and (0,6).
The four horizontal and two vertical tiles in a period each contain four
unit squares. Adjacency means edge contact between squares in distinct
tiles. The finite move table below is checked against that definition.
-/

@[expose] public section
namespace Conjectures.XXOXX

abbrev Kind := Fin 6
abbrev Vertex := Kind × Point
abbrev Edge := Kind × Fin 3 × Fin 3

def cell : Kind → Fin 4 → Point := ![
  ![(0,0),(1,0),(3,0),(4,0)],
  ![(-1,2),(0,2),(2,2),(3,2)],
  ![(0,3),(1,3),(3,3),(4,3)],
  ![(-1,5),(0,5),(2,5),(3,5)],
  ![(1,1),(1,2),(1,4),(1,5)],
  ![(2,0),(2,1),(2,3),(2,4)]]

def physical (v : Vertex) (i : Fin 4) : Point :=
  let a := cell v.1 i
  (a.1+4*v.2.1,a.2-v.2.1+6*v.2.2)

def touch (p q : Point) : Prop :=
  ((p.1+1=q.1 ∨ q.1+1=p.1) ∧ p.2=q.2) ∨
  (p.1=q.1 ∧ (p.2+1=q.2 ∨ q.2+1=p.2))

instance (p q : Point) : Decidable (touch p q) := by unfold touch; infer_instance

def graph : SimpleGraph Vertex where
  Adj u v := u≠v ∧ ∃ i j : Fin 4, touch (physical u i) (physical v j)
  symm := by
    constructor
    rintro u v ⟨hn,i,j,h⟩
    exact ⟨hn.symm,j,i,by unfold touch at *; omega⟩
  loopless := by constructor; rintro u ⟨h,_⟩; exact h rfl

def origin (t : Kind) : Vertex := (t,(0,0))

def offset (i : Fin 3) : ℤ := (i.val:ℤ)-1

def moves : Kind → List Edge := ![
  [(0,0,1),(0,2,1),(1,2,1),(3,0,0),(3,1,0),(4,1,0),(4,1,1),(4,2,1),(5,1,1)],
  [(0,0,1),(1,0,1),(1,2,1),(2,1,1),(2,2,1),(4,1,1),(5,0,1),(5,1,1)],
  [(1,0,1),(1,1,1),(2,0,1),(2,2,1),(3,2,1),(4,1,1),(4,2,1),(5,1,1)],
  [(0,1,2),(0,2,2),(2,0,1),(3,0,1),(3,2,1),(4,1,1),(5,0,1),(5,1,1),(5,1,2)],
  [(0,0,1),(0,1,1),(0,1,2),(1,1,1),(2,0,1),(2,1,1),(3,1,1),(5,1,1)],
  [(0,1,1),(1,1,1),(1,2,1),(2,1,1),(3,1,0),(3,1,1),(3,2,1),(4,1,1)]]

def move (v : Vertex) (e : Edge) : Vertex :=
  (e.1,(v.2.1+offset e.2.1,v.2.2+offset e.2.2))

private theorem bounds : ∀ (t : Kind) (i : Fin 4), -1 ≤ (cell t i).1 ∧ (cell t i).1 ≤ 4 ∧
    0 ≤ (cell t i).2 ∧ (cell t i).2 ≤ 5 := by decide

theorem offset_bounds {v w : Vertex} (h : graph.Adj v w) :
    -1 ≤ w.2.1-v.2.1 ∧ w.2.1-v.2.1 ≤ 1 ∧ -1 ≤ w.2.2-v.2.2 ∧ w.2.2-v.2.2 ≤ 1 := by
  obtain ⟨_,i,j,h⟩ := h
  have hi:=bounds v.1 i
  have hj:=bounds w.1 j
  dsimp only [touch,physical] at h
  omega

private def contact (t s : Kind) (a b : Fin 3) : Prop :=
  (t ≠ s ∨ offset a ≠ 0 ∨ offset b ≠ 0) ∧
    ∃ i j : Fin 4, touch (cell t i) (physical (s,(offset a,offset b)) j)

private instance (t s : Kind) (a b : Fin 3) : Decidable (contact t s a b) := by
  unfold contact; infer_instance

private theorem listed : ∀ (t s : Kind) (a b : Fin 3),
    contact t s a b ↔ (s,a,b) ∈ moves t := by decide

theorem adj_move (v : Vertex) (e : Edge) : graph.Adj v (move v e) ↔ e∈moves v.1 := by
  obtain ⟨t,x,y⟩ := v
  obtain ⟨s,a,b⟩ := e
  rw [← listed]
  change ((t,x,y)≠move (t,x,y) (s,a,b) ∧ _) ↔ _
  unfold contact
  apply and_congr
  · simp [move,Prod.ext_iff]; tauto
  · apply exists_congr; intro i
    apply exists_congr; intro j
    dsimp only [move,touch,physical]
    omega

theorem adj_iff (v w : Vertex) :
    graph.Adj v w ↔ ∃ e∈moves v.1,move v e=w := by
  constructor
  · intro h
    obtain ⟨hx,hx',hy,hy'⟩:=offset_bounds h
    let a : Fin 3 := ⟨(w.2.1-v.2.1+1).toNat,by omega⟩
    let b : Fin 3 := ⟨(w.2.2-v.2.2+1).toNat,by omega⟩
    have eq : move v (w.1,a,b)=w := by
      apply Prod.ext
      · rfl
      · apply Prod.ext <;> dsimp [move,offset,a,b] <;> omega
    exact ⟨_,(adj_move v _).mp (eq.symm ▸ h),eq⟩
  · rintro ⟨e,he,rfl⟩
    exact (adj_move _ _).mpr he

end Conjectures.XXOXX
