module

public import Mathlib.Combinatorics.SimpleGraph.Metric
public import Mathlib.Tactic

/-! # Distances in the tetrastix graph

The first coordinate is relative to the base vertex (1,0,0). Among the
vertices on its first coordinate axis only the even displacements are
allowed, and reaching any nonzero one requires a detour of two edges.
-/

@[expose] public section
namespace Conjectures.Tetrastix
abbrev Point := ℤ × ℤ × ℤ

def allowed (p : Point) : Prop :=
  ¬ ((p.1+1)%2=p.2.1%2 ∧ p.2.1%2=p.2.2%2)

abbrev Vertex := {p : Point // allowed p}

def unitStep (x y : ℤ) : Prop := x+1=y ∨ y+1=x

def near (p q : Point) : Prop :=
  (unitStep p.1 q.1 ∧ p.2.1=q.2.1 ∧ p.2.2=q.2.2) ∨
  (p.1=q.1 ∧ unitStep p.2.1 q.2.1 ∧ p.2.2=q.2.2) ∨
  (p.1=q.1 ∧ p.2.1=q.2.1 ∧ unitStep p.2.2 q.2.2)

def graph : SimpleGraph Vertex where
  Adj p q := near p.val q.val
  symm := by constructor; intro p q h; unfold near unitStep at *; omega
  loopless := by constructor; intro p; unfold near unitStep; omega

def origin : Vertex := ⟨(0,0,0),by unfold allowed; decide⟩

def norm (p : Point) := p.1.natAbs+p.2.1.natAbs+p.2.2.natAbs

def onAxis (p : Point) : Prop := p.1≠0 ∧ p.2.1=0 ∧ p.2.2=0

instance (p : Point) : Decidable (onAxis p) := by unfold onAxis; infer_instance

def length (p : Point) := norm p + if onAxis p then 2 else 0

theorem lipschitz (u v : Vertex) (h : graph.Adj u v) : length u.val ≤ length v.val+1 := by
  rcases u with ⟨⟨a,b,c⟩,hu⟩
  rcases v with ⟨⟨x,y,z⟩,hv⟩
  change near _ _ at h
  dsimp only [near,unitStep] at h
  dsimp only [allowed] at hu hv
  by_cases h₁ : onAxis (a,b,c) <;> by_cases h₂ : onAxis (x,y,z) <;>
    simp only [length,h₁,h₂,if_true,if_false] <;>
    dsimp only [norm,onAxis] at * <;>
    rcases h with ⟨h,rfl,rfl⟩ | ⟨rfl,h,rfl⟩ | ⟨rfl,rfl,h⟩ <;>
    rcases h with h|h <;> omega

def toward (s : ℤ) := if 0 < s then s-1 else s+1

theorem toward_step (s : ℤ) : unitStep s (toward s) := by
  unfold toward unitStep
  split <;> omega

theorem toward_norm {s : ℤ} (hs : s≠0) : (toward s).natAbs+1=s.natAbs := by
  unfold toward
  split <;> omega

theorem toward_zero {s : ℤ} (hz : toward s=0) : s%2=1 := by
  unfold toward at hz
  split at hz <;> omega

theorem precursor {a b c : ℤ} (hv : allowed (a,b,c)) (hne : (a,b,c) ≠ ((0,0,0) : Point)) :
    ∃ q : Point, allowed q ∧ near (a,b,c) q ∧ length q+1=length (a,b,c) := by
  dsimp only [allowed] at hv
  have nz : a≠0 ∨ b≠0 ∨ c≠0 := by
    by_contra! h
    exact hne (by simp [h])
  by_cases ax : b=0 ∧ c=0
  · obtain ⟨rfl,rfl⟩ := ax
    have ha : a≠0 := by omega
    refine ⟨(a,1,0),by dsimp only [allowed]; omega,Or.inr (Or.inl ⟨rfl,Or.inl rfl,rfl⟩),?_⟩
    simp [length,norm,onAxis,ha]
  have vOff : ¬onAxis (a,b,c) := fun h => ax h.2
  by_cases hx : a≠0 ∧ b%2≠c%2
  · refine ⟨(toward a,b,c),by dsimp only [allowed]; omega,
      Or.inl ⟨toward_step a,rfl,rfl⟩,?_⟩
    have h := toward_norm hx.1
    have off : ¬onAxis (toward a,b,c) := fun hh => ax hh.2
    simp only [length,if_neg vOff,if_neg off,add_zero,norm]
    omega
  by_cases hy : b≠0 ∧ (a+1)%2≠c%2
  · refine ⟨(a,toward b,c),by dsimp only [allowed]; omega,
      Or.inr (Or.inl ⟨rfl,toward_step b,rfl⟩),?_⟩
    have h := toward_norm hy.1
    have ht := @toward_zero b
    have off : ¬onAxis (a,toward b,c) := by
      rintro ⟨ha,hb,hc⟩
      have := ht hb
      dsimp at ha hc
      omega
    simp only [length,if_neg vOff,if_neg off,add_zero,norm]
    omega
  have hc : c≠0 ∧ (a+1)%2≠b%2 := by omega
  refine ⟨(a,b,toward c),by dsimp only [allowed]; omega,
    Or.inr (Or.inr ⟨rfl,rfl,toward_step c⟩),?_⟩
  have h := toward_norm hc.1
  have ht := @toward_zero c
  have off : ¬onAxis (a,b,toward c) := by
    rintro ⟨ha,hb,hc⟩
    have := ht hc
    dsimp at ha hb
    omega
  simp only [length,if_neg vOff,if_neg off,add_zero,norm]
  omega

theorem walking (v : Vertex) : ∃ w : graph.Walk v origin, w.length=length v.val := by
  generalize he : length v.val=n
  induction n using Nat.strong_induction_on generalizing v with
  | h n ih =>
    by_cases hv : v=origin
    · subst v
      exact ⟨.nil,he⟩
    rcases v with ⟨⟨a,b,c⟩,hv'⟩
    have hn : (a,b,c) ≠ ((0,0,0) : Point) := fun e => hv (Subtype.ext e)
    obtain ⟨q,hq,ha,hl⟩ := precursor hv' hn
    change length (a,b,c)=n at he
    have adj : graph.Adj (⟨(a,b,c),hv'⟩ : Vertex) ⟨q,hq⟩ := ha
    have hlt : length q < n := by omega
    obtain ⟨w,hw⟩ := ih _ hlt (⟨q,hq⟩ : Vertex) rfl
    exact ⟨.cons adj w,by simp only [SimpleGraph.Walk.length_cons,hw]; exact hl.trans he⟩

theorem walk_bound {u v : Vertex} (w : graph.Walk u v) :
    length u.val ≤ w.length+length v.val := by
  induction w with
  | nil => simp
  | cons ha w ih =>
    have h := lipschitz _ _ ha
    simp only [SimpleGraph.Walk.length_cons]
    omega

theorem distance (v : Vertex) : graph.dist origin v=length v.val := by
  rw [SimpleGraph.dist_comm]
  obtain ⟨w,hw⟩ := walking v
  apply le_antisymm (hw ▸ graph.dist_le w)
  obtain ⟨u,hu⟩ := SimpleGraph.Reachable.exists_walk_length_eq_dist
    (show graph.Reachable v origin from ⟨w⟩)
  simpa only [hu,show length origin.val=0 from rfl,add_zero] using walk_bound u

#print axioms distance
end Conjectures.Tetrastix
