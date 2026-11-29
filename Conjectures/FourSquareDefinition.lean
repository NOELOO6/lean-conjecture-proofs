module

public import Conjectures.FourSquareChains
public import Mathlib.Order.Lattice.Nat

/-! # Comparing the proof's integer statistic with the published definition

A122921 takes the least largest part of a sum of four nonnegative
squares written in decreasing order. The gap subtracts the natural
ceiling of the real square root of n/4.
-/

@[expose] public section
namespace Conjectures.FourSquareBalance
noncomputable section

def sorted (n x : ℕ) := ∃ y z w : ℕ,x≥y ∧ y≥z ∧ z≥w ∧ x^2+y^2+z^2+w^2=n
def sourceLargest (n : ℕ) := sInf {x : ℕ | sorted n x}
def sourceGap (n : ℕ) := sourceLargest n-⌈Real.sqrt ((n:ℝ)/4)⌉₊

theorem sort_bound {n m : ℕ} (h : rep n m) : ∃ x≤m,sorted n x := by
  obtain ⟨a,b,c,d,e,ha,hb,hc,hd⟩:=h
  have pair (u v : ℕ) : (max u v)^2+(min u v)^2=u^2+v^2 := by
    rcases le_total u v with h|h
    · rw [min_eq_left h,max_eq_right h,add_comm]
    · rw [min_eq_right h,max_eq_left h]
  let p:=max a b;let q:=min a b;let r:=max c d;let s:=min c d
  have qp : q≤p := min_le_max
  have sr : s≤r := min_le_max
  let o:=min p r;let i:=max q s
  have midlo : min q s≤min o i := by dsimp [o,i];omega
  have midhi : max o i≤max p r := by dsimp [o,i];omega
  refine ⟨max p r,by dsimp [p,r];omega,max o i,min o i,min q s,midhi,min_le_max,midlo,?_⟩
  have ab : p^2+q^2=a^2+b^2 := pair a b
  have cd : r^2+s^2=c^2+d^2 := pair c d
  have pr : (max p r)^2+o^2=p^2+r^2 := pair p r
  have qs : i^2+(min q s)^2=q^2+s^2 := pair q s
  have oi:=pair o i
  omega

theorem source_minimum (n : ℕ) : sourceLargest n=minimum n := by
  obtain ⟨x,hx,g⟩:=sort_bound (min_rep n)
  apply le_antisymm
  · exact (Nat.sInf_le (s:={y : ℕ | sorted n y}) g).trans hx
  · have h : sorted n (sourceLargest n) := Nat.sInf_mem (s:={y : ℕ | sorted n y}) ⟨x,g⟩
    obtain ⟨y,z,w,hy,hz,hw,e⟩:=h
    exact min_le ⟨_,y,z,w,e,le_rfl,hy,by omega,by omega⟩

theorem source_ceiling (n : ℕ) : ⌈Real.sqrt ((n:ℝ)/4)⌉₊=ceiling n := by
  rw [Real.sqrt_div (Nat.cast_nonneg _)]
  norm_num
  obtain ⟨l,u⟩:=ceiling_spec n
  apply le_antisymm (Nat.ceil_le.mpr l)
  by_contra! h
  have b:=Nat.le_ceil (Real.sqrt (n:ℝ)/2)
  have i : (⌈Real.sqrt (n:ℝ)/2⌉₊:ℝ)+1≤(ceiling n:ℝ) := by exact_mod_cast h
  linarith

theorem original_gap (n : ℕ) : sourceGap n=gap n := by rw [sourceGap,gap,source_minimum,source_ceiling]

end
end Conjectures.FourSquareBalance
