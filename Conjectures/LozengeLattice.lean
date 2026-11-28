module

public import Conjectures.MatchingDeletion

/-! # Lozenges in a triangle in barycentric coordinates

For side length m+2, downward unit triangles have nonnegative integer
coordinates adding to m. Upward triangles have coordinate sum m+1.
A lozenge joins a downward triangle to the upward triangle obtained by
increasing one coordinate. A matching of such pairs specifies a unique
tiling, with all remaining unit triangles used singly.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching
abbrev Pos := ℤ × ℤ × ℤ
inductive Facing | down | up deriving DecidableEq, Repr
abbrev Vtx := Facing × Pos

def nonneg (p : Pos) := 0 ≤ p.1 ∧ 0 ≤ p.2.1 ∧ 0 ≤ p.2.2
instance (p : Pos) : Decidable (nonneg p) := by unfold nonneg; infer_instance
def total (p : Pos) := p.1+p.2.1+p.2.2

def dir : Fin 3 → Pos
  | 0 => (1,0,0)
  | 1 => (0,1,0)
  | 2 => (0,0,1)

theorem dir_total (i : Fin 3) : total (dir i)=1 := by fin_cases i <;> rfl
theorem dir_nonneg (i : Fin 3) : nonneg (dir i) := by fin_cases i <;> decide +revert
theorem dir_inj : Function.Injective dir := by decide +revert

theorem total_add (p q : Pos) : total (p+q)=total p+total q := by dsimp [total]; ring
theorem total_sub (p q : Pos) : total (p-q)=total p-total q := by dsimp [total]; ring

theorem nonneg_add {p q : Pos} (hp : nonneg p) (hq : nonneg q) : nonneg (p+q) := by
  dsimp [nonneg] at *
  omega

def step : Vtx → Fin 3 → Vtx
  | (.down,p),i => (.up,p+dir i)
  | (.up,p),i => (.down,p-dir i)

def edge (p : Pos) (i : Fin 3) : Edge Vtx := ((.down,p),(.up,p+dir i))

def around : Vtx → Fin 3 → Edge Vtx
  | (.down,p),i => edge p i
  | (.up,p),i => edge (p-dir i) i

def coords (a b c : ℕ) : Pos := ((a : ℤ),(b : ℤ),(c : ℤ))

def bases (m : ℕ) : Finset Pos := (range (m+1)).biUnion fun a =>
  (range (m-a+1)).image fun b => coords a b (m-a-b)

theorem mem_bases {m : ℕ} {p : Pos} : p∈bases m ↔ nonneg p ∧ total p=m := by
  rcases p with ⟨a,b,c⟩
  simp only [bases,mem_biUnion,mem_image,mem_range,coords,Prod.mk.injEq,nonneg,total]
  constructor
  · rintro ⟨i,hi,j,hj,ha,hb,hc⟩
    omega
  · rintro ⟨hp,h⟩
    exact ⟨a.toNat,by omega,b.toNat,by omega,by omega,by omega,by omega⟩

theorem sum_bases {A : Type*} [AddCommMonoid A] (m : ℕ) (f : Pos → A) :
    ∑ p∈bases m, f p=∑ a∈range (m+1), ∑ b∈range (m-a+1), f (coords a b (m-a-b)) := by
  rw [bases,sum_biUnion]
  · apply sum_congr rfl
    intro a _
    rw [sum_image]
    intro i _ j _ eq
    have h : (i:ℤ)=(j:ℤ) := congrArg (fun p : Pos => p.2.1) eq
    exact_mod_cast h
  · intro a _ b _ h
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨j,_,eq⟩ := mem_image.mp hy
    have e : (a:ℤ)=(b:ℤ) := (congrArg (fun p : Pos => p.1) eq).symm
    exact h (by exact_mod_cast e)

def board (m : ℕ) := (bases m).biUnion fun p => univ.image (edge p)

theorem edge_inj (p : Pos) : Function.Injective (edge p) := by
  intro i j h
  have hh := congrArg (fun e : Edge Vtx => e.2.2) h
  exact dir_inj (add_left_cancel hh)

theorem sum_board {A : Type*} [AddCommMonoid A] (m : ℕ) (f : Edge Vtx → A) :
    ∑ e∈board m, f e=∑ p∈bases m, ∑ i : Fin 3, f (edge p i) := by
  rw [board,sum_biUnion]
  · exact sum_congr rfl fun p _ => sum_image (edge_inj p).injOn
  · intro p _ q _ hp
    apply disjoint_left.mpr
    intro e he he'
    obtain ⟨i,_,rfl⟩ := mem_image.mp he
    obtain ⟨j,_,eq⟩ := mem_image.mp he'
    exact hp (congrArg (fun e : Edge Vtx => e.1.2) eq).symm

theorem mem_board {m : ℕ} {e : Edge Vtx} : e∈board m ↔
    ∃ p∈bases m, ∃ i : Fin 3, edge p i=e := by simp [board]

def level (m : ℕ) (v : Vtx) := total v.2=(m : ℤ)+if v.1=.up then 1 else 0
def inside (m : ℕ) (v : Vtx) := nonneg v.2 ∧ level m v

theorem step_level {m : ℕ} {v : Vtx} (h : level m v) (i : Fin 3) : level m (step v i) := by
  rcases v with ⟨_ | _,p⟩ <;> simp [level,step,total_add,total_sub,dir_total] at * <;> omega

theorem around_incident (v : Vtx) (i : Fin 3) : touches (around v i) v := by
  rcases v with ⟨_ | _,p⟩ <;> simp [touches,around,edge]

theorem around_vertices (v x : Vtx) (i : Fin 3) :
    touches (around v i) x ↔ x=v ∨ x=step v i := by
  rcases v with ⟨_ | _,p⟩ <;> simp only [touches,around,edge,step,sub_add_cancel] <;> grind

theorem around_inj (v : Vtx) : Function.Injective (around v) := by
  rcases v with ⟨_ | _,p⟩
  · exact edge_inj p
  · intro i j h
    have e := congrArg (fun e : Edge Vtx => e.1.2) h
    exact dir_inj (sub_right_injective e)

theorem around_mem {m : ℕ} (v : Vtx) (i : Fin 3) :
    around v i∈board m ↔ inside m v ∧ inside m (step v i) := by
  have ed (p : Pos) : edge p i∈board m ↔ p∈bases m := by
    rw [mem_board]
    constructor
    · rintro ⟨q,hq,j,h⟩
      have e : q=p := congrArg (fun e : Edge Vtx => e.1.2) h
      exact e ▸ hq
    · exact fun h => ⟨p,h,i,rfl⟩
  rcases v with ⟨_ | _,p⟩
  · change edge p i∈board m ↔ _
    rw [ed,mem_bases]
    simp only [inside,level,step,reduceCtorEq,if_false,add_zero,if_true,total_add,dir_total]
    exact ⟨fun ⟨h,e⟩ => ⟨⟨h,e⟩,nonneg_add h (dir_nonneg i),by omega⟩,fun h => h.1⟩
  · change edge (p-dir i) i∈board m ↔ _
    rw [ed,mem_bases]
    simp only [inside,level,step,reduceCtorEq,if_false,add_zero,if_true,total_sub,dir_total]
    refine ⟨fun ⟨h,e⟩ => ⟨⟨?_,by omega⟩,h,e⟩,fun h => h.2⟩
    exact sub_add_cancel p (dir i) ▸ nonneg_add h (dir_nonneg i)

theorem covers {m : ℕ} {e : Edge Vtx} (he : e∈board m) {v : Vtx} (hv : touches e v) :
    ∃ i, around v i=e := by
  obtain ⟨p,_,i,rfl⟩ := mem_board.mp he
  rcases hv with rfl|rfl <;> exact ⟨i,by simp [around,edge]⟩

end Conjectures.Lozenge
