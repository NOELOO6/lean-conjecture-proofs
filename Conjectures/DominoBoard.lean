module

public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Tactic

/-! # Perfect matchings as local arrows

A domino points from each of its cells to the other. On a board with a prescribed
hole the center points to itself. Conversely, local arrows with opposite arrows
at their destinations determine a unique involutive partner map. -/
@[expose] public section
namespace Conjectures.Domino

inductive Dir | idle | west | east | down | up deriving DecidableEq, Repr

instance : Fintype Dir where
  elems := {.idle,.west,.east,.down,.up}
  complete d := by cases d <;> decide

def Dir.flip : Dir → Dir
  | .idle => .idle | .west => .east | .east => .west | .down => .up | .up => .down

abbrev Row := Fin 5
abbrev Board (w : ℕ) := Fin w × Row

def Moves {w : ℕ} (d : Dir) (p q : Board w) : Prop :=
  match d with
  | .idle => q=p
  | .west => q.2=p.2 ∧ q.1.val+1=p.1.val
  | .east => q.2=p.2 ∧ p.1.val+1=q.1.val
  | .down => q.1=p.1 ∧ q.2.val+1=p.2.val
  | .up => q.1=p.1 ∧ p.2.val+1=q.2.val

theorem moves_flip {w : ℕ} {d : Dir} {p q : Board w} (h : Moves d p q) :
    Moves d.flip q p := by cases d <;> simp_all [Moves,Dir.flip,eq_comm,and_comm]

theorem unique_direction {w : ℕ} {p q : Board w} {d e : Dir}
    (h : Moves d p q) (k : Moves e p q) : d=e := by
  cases d <;> cases e <;> simp_all [Moves,Prod.ext_iff,Fin.ext_iff] <;> omega

theorem unique_neighbor {w : ℕ} {p q r : Board w} {d : Dir}
    (h : Moves d p q) (k : Moves d p r) : q=r := by
  cases d <;> simp_all [Moves,Prod.ext_iff,Fin.ext_iff] <;> omega

def Adjacent {w : ℕ} (p q : Board w) : Prop :=
  (p.1=q.1 ∧ (p.2.val+1=q.2.val ∨ q.2.val+1=p.2.val)) ∨
  (p.2=q.2 ∧ (p.1.val+1=q.1.val ∨ q.1.val+1=p.1.val))

theorem adjacent_iff {w : ℕ} {p q : Board w} : Adjacent p q ↔ ∃ d, d≠.idle ∧ Moves d p q := by
  constructor
  · rintro (⟨h,h'|h'⟩|⟨h,h'|h'⟩)
    · exact ⟨.up,by decide,h.symm,h'⟩
    · exact ⟨.down,by decide,h.symm,h'⟩
    · exact ⟨.east,by decide,h.symm,h'⟩
    · exact ⟨.west,by decide,h.symm,h'⟩
  · rintro ⟨d,hn,h⟩
    cases d <;> simp_all [Adjacent,Moves,eq_comm]

def IsHole {w : ℕ} (mid : ℕ) (p : Board w) := p.1.val=mid ∧ p.2.val=2

def Tiling {w : ℕ} (mid : ℕ) (f : Board w → Board w) : Prop :=
  ∀ p, (IsHole mid p → f p=p) ∧ (¬IsHole mid p → Adjacent p (f p) ∧ f (f p)=p)

def Local {w : ℕ} (mid : ℕ) (v : Board w → Dir) : Prop :=
  ∀ p, (v p=.idle ↔ IsHole mid p) ∧ ∃ q, Moves (v p) p q ∧ v q=(v p).flip

noncomputable def readArrow {w : ℕ} (p q : Board w) : Dir := by
  classical
  exact if h : ∃ d, Moves d p q then h.choose else .idle

theorem read_moves {w : ℕ} {d : Dir} {p q : Board w} (h : Moves d p q) :
    readArrow p q=d := by
  unfold readArrow
  rw [dif_pos (show ∃ d, Moves d p q from ⟨d,h⟩)]
  exact unique_direction (p:=p) (q:=q) (Classical.choose_spec (show ∃ e, Moves e p q from ⟨d,h⟩)) h

theorem tiling_moves {w mid : ℕ} {f : Board w → Board w} (hf : Tiling mid f) (p : Board w) :
    Moves (readArrow p (f p)) p (f p) := by
  by_cases hp : IsHole mid p
  · rw [(hf p).1 hp,read_moves (d:=.idle) (p:=p) (q:=p) rfl]
    rfl
  · obtain ⟨d,_,hd⟩:=adjacent_iff.mp ((hf p).2 hp).1
    rwa [read_moves hd]

theorem tiling_local {w mid : ℕ} {f : Board w → Board w} (hf : Tiling mid f) :
    Local mid (fun p => readArrow p (f p)) := by
  intro p
  dsimp only
  have hm:=tiling_moves hf p
  refine ⟨⟨?_,?_⟩,f p,hm,?_⟩
  · intro he
    by_contra hn
    obtain ⟨d,hd,hm'⟩:=adjacent_iff.mp ((hf p).2 hn).1
    exact hd ((read_moves hm').symm.trans he)
  · intro hp
    rw [(hf p).1 hp]
    exact read_moves (d:=.idle) rfl
  · have inv : f (f p)=p := by
      by_cases hp : IsHole mid p
      · rw [(hf p).1 hp,(hf p).1 hp]
      · exact ((hf p).2 hp).2
    rw [inv]
    exact read_moves (moves_flip hm)

noncomputable def neighbor {w mid : ℕ} {v : Board w → Dir} (hv : Local mid v) (p : Board w) :=
  ((hv p).2).choose

theorem neighbor_spec {w mid : ℕ} {v : Board w → Dir} (hv : Local mid v) (p : Board w) :
    Moves (v p) p (neighbor hv p) ∧ v (neighbor hv p)=(v p).flip := ((hv p).2).choose_spec

theorem neighbor_tiling {w mid : ℕ} {v : Board w → Dir} (hv : Local mid v) :
    Tiling mid (neighbor hv) := by
  intro p
  have hp:=neighbor_spec hv p
  constructor
  · intro hh
    have h:=hp.1
    rwa [(hv p).1.mpr hh] at h
  · intro hh
    refine ⟨adjacent_iff.mpr ⟨_,fun h => hh ((hv p).1.mp h),hp.1⟩,?_⟩
    have h:=(neighbor_spec hv (neighbor hv p)).1
    rw [hp.2] at h
    exact unique_neighbor h (moves_flip hp.1)

noncomputable def tilingEquiv (w mid : ℕ) :
    {f : Board w → Board w // Tiling mid f} ≃ {v : Board w → Dir // Local mid v} where
  toFun f := ⟨_,tiling_local f.2⟩
  invFun v := ⟨_,neighbor_tiling v.2⟩
  left_inv f := by
    apply Subtype.ext; funext p
    exact unique_neighbor (neighbor_spec (tiling_local f.2) p).1 (tiling_moves f.2 p)
  right_inv v := by
    apply Subtype.ext; funext p
    exact read_moves (neighbor_spec v.2 p).1

end Conjectures.Domino
