module

public import Conjectures.XXOXXGraph

/-! # The tiling and its three base-tile classes

The 24 squares in a period have distinct residues modulo the lattice and
cover it. Period translations and the half-turn about (3/2,5/2) preserve
edge adjacency. The half-turn exchanges the two kinds of each colour.
-/

@[expose] public section
namespace Conjectures.XXOXX

def phase (p : Point) : Point := (p.1%4,(p.2+p.1/4)%6)

private theorem phase_physical (v : Vertex) (i : Fin 4) : phase (physical v i)=phase (cell v.1 i) := by
  apply Prod.ext <;> dsimp only [phase,physical] <;> omega

private theorem phase_unique : ∀ (t u : Kind) (i j : Fin 4),
    phase (cell t i)=phase (cell u j) → t=u ∧ i=j := by decide +kernel

private theorem phase_all : ∀ (x : Fin 4) (y : Fin 6), ∃ (t : Kind) (i : Fin 4),
    phase (cell t i)=((x.val:ℤ),(y.val:ℤ)) := by decide +kernel

theorem covers_once (p : Point) : ∃! z : Vertex × Fin 4, physical z.1 z.2=p := by
  obtain ⟨x,y⟩ := p
  let a : Fin 4 := ⟨(x%4).toNat,by omega⟩
  let b : Fin 6 := ⟨((y+x/4)%6).toNat,by omega⟩
  obtain ⟨t,i,hi⟩ := phase_all a b
  let u := (x-(cell t i).1)/4
  let v := (y-(cell t i).2+u)/6
  have hxy : physical (t,u,v) i=(x,y) := by
    simp only [phase,Prod.mk.injEq] at hi
    dsimp only [a,b] at hi
    apply Prod.ext <;> dsimp only [physical,u,v] <;> omega
  refine ⟨((t,u,v),i),hxy,?_⟩
  rintro ⟨⟨s,m,n⟩,j⟩ hj
  have eq : physical (s,m,n) j=physical (t,u,v) i := hj.trans hxy.symm
  have hph := congrArg phase eq
  rw [phase_physical,phase_physical] at hph
  obtain ⟨rfl,rfl⟩ := phase_unique _ _ _ _ hph
  simp only [physical,Prod.mk.injEq] at eq
  simp only [Prod.mk.injEq,true_and,and_true]
  omega

def mate : Kind → Kind := ![3,2,1,0,5,4]
theorem mate_mate : ∀ t : Kind, mate (mate t)=t := by decide

private theorem mate_cell : ∀ (t : Kind) (i : Fin 4),
    cell (mate t) i.rev=(3-(cell t i).1,5-(cell t i).2) := by decide

def flipV (v : Vertex) : Vertex := (mate v.1,(-v.2.1,-v.2.2))
theorem flip_flip (v : Vertex) : flipV (flipV v)=v := by simp [flipV,mate_mate]

theorem flip_physical (v : Vertex) (i : Fin 4) :
    physical (flipV v) i.rev=(3-(physical v i).1,5-(physical v i).2) := by
  simp only [physical,flipV,mate_cell]
  apply Prod.ext <;> dsimp <;> ring

theorem flip_adj {u v : Vertex} (h : graph.Adj u v) : graph.Adj (flipV u) (flipV v) := by
  obtain ⟨hn,i,j,h⟩ := h
  refine ⟨fun eq => hn (by simpa only [flip_flip] using congrArg flipV eq),i.rev,j.rev,?_⟩
  rw [flip_physical,flip_physical]
  dsimp only [touch] at *
  omega

def flipIso : SimpleGraph.Iso graph graph where
  toFun := flipV
  invFun := flipV
  left_inv := flip_flip
  right_inv := flip_flip
  map_rel_iff' := by
    intro v w
    change graph.Adj (flipV v) (flipV w) ↔ graph.Adj v w
    exact ⟨fun h => by simpa only [flip_flip] using flip_adj h,flip_adj⟩

def translate (z : Point) : Vertex ≃ Vertex where
  toFun v := (v.1,v.2+z)
  invFun v := (v.1,v.2-z)
  left_inv _ := by simp
  right_inv _ := by simp

theorem move_translate (z : Point) (v : Vertex) (e : Edge) :
    move (translate z v) e=translate z (move v e) := by
  apply Prod.ext
  · rfl
  · apply Prod.ext <;> dsimp [move,translate] <;> ring

def translateIso (z : Point) : SimpleGraph.Iso graph graph where
  toEquiv := translate z
  map_rel_iff' := by
    intro v w
    rw [adj_iff,adj_iff]
    change (∃ e∈moves v.1, move (translate z v) e=translate z w) ↔ _
    simp_rw [move_translate,Equiv.apply_eq_iff_eq]

theorem iso_dist (e : SimpleGraph.Iso graph graph) (v w : Vertex) :
    graph.dist (e v) (e w)=graph.dist v w := by
  rw [SimpleGraph.dist_eq_sInf,SimpleGraph.dist_eq_sInf]
  congr 1
  ext n
  constructor
  · rintro ⟨p,rfl⟩
    exact ⟨(p.map e.symm.toHom).copy (e.symm_apply_apply v) (e.symm_apply_apply w),
      by simp only [SimpleGraph.Walk.length_copy,SimpleGraph.Walk.length_map]⟩
  · rintro ⟨p,rfl⟩
    exact ⟨p.map e.toHom,SimpleGraph.Walk.length_map ..⟩

end Conjectures.XXOXX
