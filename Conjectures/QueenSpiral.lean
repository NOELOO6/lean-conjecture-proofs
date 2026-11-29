module

public import Mathlib.Data.Nat.Sqrt
public import Mathlib.Tactic

/-! # Coordinates and order on the counterclockwise square spiral -/

@[expose] public section
namespace Conjectures.QueenSpiral
abbrev Point := ℤ × ℤ

def radius (n : ℕ) := (n.sqrt+1)/2
def start (r : ℕ) := (2*r-1)^2
def edge (r t : ℤ) : Point :=
  if t<2*r then (r,t-r+1) else if t<4*r then (3*r-1-t,r)
  else if t<6*r then (-r,5*r-1-t) else (t-7*r+1,-r)
def spiral (n : ℕ) : Point :=
  if n=0 then (0,0) else edge (radius n) (n-start (radius n) : ℕ)

theorem width {r : ℕ} (hr : 0<r) : start r+8*r=(2*r+1)^2 := by
  obtain ⟨s,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : r≠0)
  rw [start,show 2*s.succ-1=2*s+1 by omega]
  simp only [Nat.succ_eq_add_one];ring

theorem radius_pos {n : ℕ} (hn : 0<n) : 0<radius n := by
  have b : 1≤n.sqrt := Nat.le_sqrt'.mpr (by simp;omega)
  unfold radius;omega

theorem lower {n : ℕ} : start (radius n)≤n :=
  Nat.le_sqrt'.mp (by unfold radius;omega)

theorem upper (n : ℕ) : n<(2*radius n+1)^2 :=
  Nat.sqrt_lt'.mp (by unfold radius;omega)

theorem offset_lt {n : ℕ} (hn : 0<n) : n-start (radius n)<8*radius n := by
  have h:=upper n;rw [←width (radius_pos hn)] at h
  have:=lower (n:=n);omega

theorem small_radius {n r : ℕ} (h : n < start r) : radius n<r := by
  have q:=Nat.sqrt_lt'.mpr h
  change n.sqrt<2*r-1 at q;unfold radius;omega

theorem on_shell {r t : ℕ} (hr : 0<r) (ht : t<8*r) :
    radius (start r+t)=r := by
  have low := Nat.le_sqrt'.mpr (show (2*r-1)^2 ≤ start r+t by unfold start;omega)
  have high:=Nat.sqrt_lt'.mpr (show start r+t<(2*r+1)^2 by rw [←width hr];omega)
  unfold radius;omega

theorem shell_value {r t : ℕ} (hr : 0<r) (ht : t<8*r) :
    spiral (start r+t)=edge r t := by
  have p : 0<2*r-1 := by omega
  have q : 0 < start r := Nat.pow_pos p
  rw [spiral,if_neg (by omega),on_shell hr ht,Nat.add_sub_cancel_left]

def InSquare (r : ℤ) (p : Point) :=
  -r≤p.1 ∧ p.1≤r ∧ -r≤p.2 ∧ p.2≤r
def OnEdge (r : ℤ) (p : Point) :=
  p.1=r ∨ p.1=-r ∨ p.2=r ∨ p.2=-r

theorem bounded_edge {r t : ℤ} (hr : 0<r) (lo : 0≤t) (hi : t<8*r) :
    InSquare r (edge r t) ∧ OnEdge r (edge r t) := by
  unfold edge;split_ifs <;> simp [InSquare,OnEdge] <;> omega

theorem edge_inj {r t u : ℤ} (hr : 0<r) (ht : 0≤t) (ht' : t<8*r)
    (hu : 0≤u) (hu' : u<8*r) (h : edge r t=edge r u) : t=u := by
  unfold edge at h;split_ifs at h <;> simp only [Prod.mk.injEq] at h <;> omega

theorem spiral_bounds (n : ℕ) :
    InSquare (radius n) (spiral n) ∧ OnEdge (radius n) (spiral n) := by
  by_cases z : n=0
  · subst n;norm_num [InSquare,OnEdge,radius,spiral]
  · rw [spiral,if_neg z]
    apply bounded_edge <;> first | exact_mod_cast radius_pos (by omega : 0<n) | positivity | exact_mod_cast offset_lt (by omega : 0<n)

theorem spiral_injective : Function.Injective spiral := by
  intro n m e
  obtain ⟨ni,ne⟩:=spiral_bounds n
  obtain ⟨mi,me⟩:=spiral_bounds m
  rw [←e] at mi me
  have same : radius n=radius m := by
    unfold InSquare at ni mi;unfold OnEdge at ne me;omega
  by_cases nz : n=0
  · subst n;have : radius 0=0 := rfl
    by_contra h;have :=radius_pos (n:=m) (by omega);omega
  by_cases mz : m=0
  · subst m;have : radius 0=0 := rfl
    have :=radius_pos (n:=n) (by omega);omega
  rw [spiral,if_neg nz,spiral,if_neg mz,←same] at e
  have hr:=radius_pos (n:=n) (by omega)
  have a:=offset_lt (n:=n) (by omega)
  have b:=offset_lt (n:=m) (by omega)
  have c:=lower (n:=n);have d:=lower (n:=m)
  rw [←same] at b d
  have eq:=edge_inj (by exact_mod_cast hr) (by positivity) (by exact_mod_cast a)
    (by positivity) (by exact_mod_cast b) e
  omega

end Conjectures.QueenSpiral
