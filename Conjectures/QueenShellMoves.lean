module

public import Conjectures.QueenLines

/-! # Four prescribed moves on each shell of radius at least three -/

@[expose] public section
namespace Conjectures.QueenSpiral
inductive Side | right | top | left | bottom deriving DecidableEq, Repr

def offset (r : ℤ) : Side → ℤ
  | .right => r-1+r%2
  | .top => 3*r-1-rCol r
  | .left => 5*r-1-(-r)%2
  | .bottom => 7*r-1+rCol (-r)
def site (r : ℤ) : Side → Point
  | .right => bPoint r
  | .top => rPoint r
  | .left => bPoint (-r)
  | .bottom => rPoint (-r)
def index (r : ℕ) (s : Side) := start r+(offset r s).toNat

def prefixBox (r : ℤ) (p : Point) : Side → Prop
  | .right => Inside (1-r) r p.1 ∧ Inside (1-r) (r-1) p.2
  | .top => Inside (1-r) r p.1 ∧ Inside (1-r) r p.2
  | .left => Inside (-r) r p.1 ∧ Inside (1-r) r p.2
  | .bottom => Inside (-r) r p.1 ∧ Inside (-r) r p.2

theorem offset_bounds {r : ℤ} (hr : 3≤r) (s : Side) :
    0≤offset r s ∧ offset r s<8*r := by
  cases s <;> simp only [offset,rCol] <;> (try split_ifs) <;> omega

theorem edge_site {r : ℤ} (hr : 3≤r) (s : Side) : edge r (offset r s)=site r s := by
  have hb (y : ℤ) : -1≤rCol y ∧ rCol y≤2 := by unfold rCol;split <;> omega
  have h:=hb r;have g:=hb (-r)
  cases s with
  | right =>
    simp only [offset,edge,site,bPoint]
    erw [if_pos (show r-1+r%2<2*r by omega)]
    congr 1 <;> omega
  | top =>
    simp only [offset,edge,site,rPoint]
    erw [if_neg (show ¬(3*r-1-rCol r<2*r) by omega),if_pos (show 3*r-1-rCol r<4*r by omega)]
    congr 1 <;> omega
  | left =>
    simp only [offset,edge,site,bPoint]
    erw [if_neg (show ¬(5*r-1-(-r)%2<2*r) by omega),if_neg (show ¬(5*r-1-(-r)%2<4*r) by omega),if_pos (show 5*r-1-(-r)%2<6*r by omega)]
    congr 1 <;> omega
  | bottom =>
    simp only [offset,edge,site,rPoint]
    erw [if_neg (show ¬(7*r-1+rCol (-r)<2*r) by omega),if_neg (show ¬(7*r-1+rCol (-r)<4*r) by omega),if_neg (show ¬(7*r-1+rCol (-r)<6*r) by omega)]
    congr 1 <;> omega

theorem at_index {r : ℕ} (hr : 3≤r) (s : Side) : spiral (index r s)=site r s := by
  have h:=offset_bounds (r:=(r:ℤ)) (by exact_mod_cast hr) s
  rw [index,shell_value (by omega) (by omega),Int.toNat_of_nonneg h.1]
  exact edge_site (by exact_mod_cast hr) s

theorem earlier_edge {r t : ℤ} {s : Side} (hr : 3≤r) (lo : 0≤t) (hi : t<offset r s) :
    prefixBox r (edge r t) s := by
  cases s <;> simp only [offset,rCol] at hi <;>
    simp only [prefixBox,edge,Inside] <;> split_ifs at * <;> dsimp <;> omega

theorem earlier_box {r i : ℕ} (hr : 3≤r) {s : Side} (hi : i < index r s) :
    prefixBox r (spiral i) s := by
  by_cases old : i < start r
  · have small:=small_radius old
    obtain ⟨h,_⟩:=spiral_bounds i
    unfold InSquare at h
    cases s <;> simp only [prefixBox,Inside] <;> omega
  · let t:=i-start r
    have e : i=start r+t := by dsimp [t];omega
    have h:=offset_bounds (r:=(r:ℤ)) (by exact_mod_cast hr) s
    unfold index at hi
    have u : (t:ℤ)<offset r s := by omega
    rw [e,shell_value (by omega) (by omega)]
    exact earlier_edge (by exact_mod_cast hr) (by positivity) u

theorem earlier_ne {r i : ℕ} (hr : 3≤r) {s : Side} (hi : i < index r s) :
    spiral i≠site r s := by
  rw [←at_index hr s]
  exact fun eq => Nat.ne_of_lt hi (spiral_injective eq)

end Conjectures.QueenSpiral
