module

public import Mathlib.Data.Int.Interval
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic

/-! # Counting multiples in contiguous integer slices

An interval contains its length divided by d multiples of d, up to one
rounding error. Summing this estimate in the two coordinate directions
controls the number of points of a lattice-convex region in dℤ × dℤ.
-/

@[expose] public section
namespace Conjectures.LatticeSlices
open Finset Classical
noncomputable section

def line (u : Finset ℤ) : Prop :=
  ∀ a ∈ u, ∀ b ∈ u, ∀ z : ℤ, a ≤ z → z ≤ b → z ∈ u

def multiples (d : ℤ) (u : Finset ℤ) := u.filter (d ∣ ·)

theorem interval_multiples (d a b : ℤ) (hd : 0<d) :
    (multiples d (Ioc a b)).card=(Ioc (a/d) (b/d)).card := by
  apply card_bij' (fun x _ => x/d) (fun y _ => y*d)
  · intro x hx
    obtain ⟨hx,dv⟩ := mem_filter.mp hx
    have m := mem_Ioc.mp hx
    have e := Int.ediv_mul_cancel dv
    exact mem_Ioc.mpr ⟨(Int.ediv_lt_iff_lt_mul hd).mpr (by simpa [e] using m.1),
      (Int.le_ediv_iff_mul_le hd).mpr (by simpa [e] using m.2)⟩
  · intro y hy
    have m:=mem_Ioc.mp hy
    exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨(Int.ediv_lt_iff_lt_mul hd).mp m.1,
      (Int.le_ediv_iff_mul_le hd).mp m.2⟩,dvd_mul_left d y⟩
  · intro x hx;exact Int.ediv_mul_cancel (mem_filter.mp hx).2
  · intro y _;exact Int.mul_ediv_cancel _ hd.ne'

theorem line_error (u : Finset ℤ) (hu : line u) (d : ℤ) (hd : 0<d) :
    |d*((multiples d u).card:ℤ)-(u.card:ℤ)| ≤ d := by
  by_cases ne : u.Nonempty
  · let a := u.min' ne-1
    let b := u.max' ne
    have ab : a<b := by dsimp [a,b];have:=u.min'_le _ (u.max'_mem ne);omega
    have e : u=Ioc a b := by
      ext x
      constructor
      · intro hx
        exact mem_Ioc.mpr ⟨by dsimp [a];have:=u.min'_le x hx;omega,u.le_max' x hx⟩
      · intro hx
        have m:=mem_Ioc.mp hx
        apply hu _ (u.min'_mem ne) _ (u.max'_mem ne) x _ m.2
        dsimp [a] at m;omega
    rw [e,interval_multiples _ _ _ hd,Int.card_Ioc_of_le _ _ ab.le,Int.card_Ioc_of_le _ _ (Int.ediv_le_ediv hd ab.le)]
    have ea:=Int.mul_ediv_add_emod a d
    have eb:=Int.mul_ediv_add_emod b d
    have ra:=Int.emod_nonneg a hd.ne'
    have rb:=Int.emod_nonneg b hd.ne'
    have ta:=Int.emod_lt_of_pos a hd
    have tb:=Int.emod_lt_of_pos b hd
    rw [mul_sub,abs_le];omega
  · simp [not_nonempty_iff_eq_empty.mp ne,multiples,hd.le]

def box (K : ℕ) : Finset ℤ := Icc (-(K:ℤ)) K

theorem box_line (K : ℕ) : line (box K) := by
  intro a ha b hb z az zb
  exact mem_Icc.mpr ⟨(mem_Icc.mp ha).1.trans az,zb.trans (mem_Icc.mp hb).2⟩

theorem box_card (K : ℕ) : ((box K).card:ℤ)=2*K+1 := by
  rw [box,Int.card_Icc_of_le _ _ (by omega)];ring

def gridCount (xs ys : Finset ℤ) (P : ℤ → ℤ → Prop) : ℤ := by
  classical exact ∑ x∈xs,∑ y∈ys,if P x y then 1 else 0

theorem transpose (xs ys : Finset ℤ) (P : ℤ → ℤ → Prop) :
    gridCount xs ys P=gridCount ys xs (fun y x => P x y) := by
  classical exact sum_comm

theorem one_coordinate (xs ys : Finset ℤ) (P : ℤ → ℤ → Prop) (d : ℤ) (hd : 0<d)
    (h : ∀ x ∈ xs, line (ys.filter (P x))) :
    |d*gridCount xs (multiples d ys) P-gridCount xs ys P| ≤ (xs.card:ℤ)*d := by
  classical
  unfold gridCount
  rw [mul_sum,← sum_sub_distrib]
  calc
    _ ≤ ∑ x∈xs, |d*(∑ y∈multiples d ys,if P x y then (1:ℤ) else 0)-
      (∑ y∈ys,if P x y then (1:ℤ) else 0)| := abs_sum_le_sum_abs ..
    _ ≤ ∑ _x∈xs,d := by
      apply sum_le_sum
      intro x hx
      have e : (multiples d ys).filter (P x)=multiples d (ys.filter (P x)) := by
        ext y;simp [multiples,and_comm,and_assoc,and_left_comm]
      simp only [sum_boole,e]
      exact line_error (ys.filter (P x)) (h x hx) d hd
    _ = _ := by simp

theorem grid_error (K : ℕ) (P : ℤ → ℤ → Prop) (d : ℤ) (hd : 0<d)
    (cols : ∀ x, line ((box K).filter (P x)))
    (rows : ∀ y, line ((box K).filter (fun x => P x y))) :
    |d^2*gridCount (multiples d (box K)) (multiples d (box K)) P-
        gridCount (box K) (box K) P| ≤ d*(4*K+2+d) := by
  let B := box K
  let D := multiples d B
  have col := one_coordinate D B P d hd (fun x _ => cols x)
  have row := one_coordinate B B (fun y x => P x y) d hd (fun y _ => rows y)
  rw [← transpose D B P,← transpose B B P] at row
  have boxerr := (abs_le.mp (line_error B (box_line K) d hd)).2
  have bc : (B.card:ℤ)=2*K+1 := box_card K
  have dc : d*(D.card:ℤ) ≤ 2*K+1+d := by dsimp [D];linarith
  calc
    _ = |d*(d*gridCount D D P-gridCount D B P)+(d*gridCount D B P-gridCount B B P)| := by
      congr 1;dsimp only [D,B];ring
    _ ≤ |d*(d*gridCount D D P-gridCount D B P)|+|d*gridCount D B P-gridCount B B P| := abs_add_le ..
    _ ≤ _ := by
      rw [abs_mul,abs_of_pos hd]
      have c := mul_le_mul_of_nonneg_left col hd.le
      have e := mul_le_mul_of_nonneg_left dc hd.le
      rw [bc] at row
      dsimp only [D,B] at c e row ⊢
      nlinarith only [c,e,row]

end
end Conjectures.LatticeSlices
