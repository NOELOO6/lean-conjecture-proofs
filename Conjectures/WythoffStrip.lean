module

public import Conjectures.WythoffLatticeMap
public import Conjectures.LatticeSliceCounts

/-! The transformed points form the lattice points of a parallelogram.
A horizontal or vertical section contains every integer between its endpoints. -/

@[expose] public section
namespace Conjectures.Wythoff
open Finset Conjectures.LatticeSlices Classical
open scoped goldenRatio
noncomputable section

def fits (N : ℕ) (x y : ℝ) : Prop :=
  0 ≤ x ∧ x < N ∧ y ≤ (x+1)*φ ∧ (x+1)*φ < y+1

def region (N k : ℕ) (x y : ℤ) : Prop :=
  fits N ((backward^[k] (x,y)).1:ℝ) ((backward^[k] (x,y)).2:ℝ)

theorem fits_point (N t : ℕ) (ht : t<N) : fits N ((point t).1:ℝ) ((point t).2:ℝ) := by
  simp only [point,Int.cast_natCast,fits]
  refine ⟨by positivity,by exact_mod_cast ht,?_,?_⟩
  · simpa only [beat,Nat.cast_add,Nat.cast_one] using (Nat.floor_le (show 0 ≤ ((t+1:ℕ):ℝ)*φ by positivity [Real.goldenRatio_pos]))
  · simpa only [Nat.cast_add,Nat.cast_one,beat] using (Nat.lt_floor_add_one (((t+1:ℕ):ℝ)*φ))

theorem fits_iff (N : ℕ) (p : ℤ × ℤ) : fits N (p.1:ℝ) (p.2:ℝ) ↔
    ∃ t<N,point t=p := by
  constructor
  · rintro ⟨h₀,hN,lo,hi⟩
    have hp : 0≤p.1 := by exact_mod_cast h₀
    have hx := Int.toNat_of_nonneg hp
    have hR : (p.1.toNat:ℝ)=(p.1:ℝ) := by exact_mod_cast hx
    refine ⟨p.1.toNat,by exact_mod_cast hR.trans_lt hN,Prod.ext hx ?_⟩
    have hy : 0 ≤ p.2 := by
      by_contra! h
      have h' : (p.2:ℝ)+1 ≤ 0 := by exact_mod_cast (show p.2+1≤0 by omega)
      have := mul_pos (show 0 < (p.1:ℝ)+1 by linarith) Real.goldenRatio_pos
      linarith
    change ((beat (p.1.toNat+1)):ℤ)=p.2
    rw [← Int.toNat_of_nonneg hy]
    congr 1
    apply (Nat.floor_eq_iff (by positivity [Real.goldenRatio_pos])).mpr
    have hyR : (p.2.toNat:ℝ)=(p.2:ℝ) := by exact_mod_cast Int.toNat_of_nonneg hy
    push_cast
    simpa only [hR,hyR] using And.intro lo hi
  · rintro ⟨x,hx,rfl⟩;exact fits_point _ _ hx

private theorem back_linear (k : ℕ) (x y : ℤ) :
    backward^[k] (x,y)=
      (x*(backward^[k] (1,0)).1+y*(backward^[k] (0,1)).1,
       x*(backward^[k] (1,0)).2+y*(backward^[k] (0,1)).2) := by
  induction k with
  | zero => simp
  | succ k ih =>
    simp only [Function.iterate_succ_apply']
    rw [ih]
    simp only [backward]
    apply Prod.ext <;> dsimp <;> ring

private theorem interp {a z b : ℝ} (az : a≤z) (zb : z≤b) (c d : ℝ) :
    (0≤c*a+d → 0≤c*b+d → 0≤c*z+d) ∧ (0<c*a+d → 0<c*b+d → 0<c*z+d) := by
  by_cases hc : 0≤c
  · have h:=mul_le_mul_of_nonneg_left az hc
    constructor <;> intros <;> linarith
  · have h:=mul_le_mul_of_nonpos_left zb (le_of_not_ge hc)
    constructor <;> intros <;> linarith

private theorem fits_line {N : ℕ} (u v r s : ℝ) {a z b : ℝ} (az : a ≤ z) (zb : z ≤ b)
    (ha : fits N (u*a+v) (r*a+s)) (hb : fits N (u*b+v) (r*b+s)) :
    fits N (u*z+v) (r*z+s) := by
  obtain ⟨a₀,a₁,a₂,a₃⟩:=ha
  obtain ⟨b₀,b₁,b₂,b₃⟩:=hb
  refine ⟨(interp az zb u v).1 a₀ b₀,?_,?_,?_⟩
  · have e:=(interp az zb (-u) (N-v)).2 (by linarith) (by linarith)
    linarith
  · have e:=(interp az zb (u*φ-r) ((v+1)*φ-s)).1 (by linarith only [a₂]) (by linarith only [b₂])
    linarith only [e]
  · have e:=(interp az zb (r-u*φ) (s+1-(v+1)*φ)).2 (by linarith only [a₃]) (by linarith only [b₃])
    linarith only [e]

theorem region_vertical (N k K : ℕ) (x : ℤ) :
    line ((box K).filter (fun y => region N k x y)) := by
  classical
  intro a ha b hb z az zb
  obtain ⟨ha,hp⟩:=mem_filter.mp ha
  obtain ⟨hb,hq⟩:=mem_filter.mp hb
  refine mem_filter.mpr ⟨box_line K _ ha _ hb _ az zb,?_⟩
  simp only [region,back_linear k x,Int.cast_add,Int.cast_mul] at hp hq ⊢
  simp only [add_comm ((x:ℝ)*_),mul_comm (a:ℝ),mul_comm (b:ℝ),mul_comm (z:ℝ)] at hp hq ⊢
  exact fits_line _ _ _ _ (by exact_mod_cast az) (by exact_mod_cast zb) hp hq

theorem region_horizontal (N k K : ℕ) (y : ℤ) :
    line ((box K).filter (fun x => region N k x y)) := by
  classical
  intro a ha b hb z az zb
  obtain ⟨ha,hp⟩:=mem_filter.mp ha
  obtain ⟨hb,hq⟩:=mem_filter.mp hb
  refine mem_filter.mpr ⟨box_line K _ ha _ hb _ az zb,?_⟩
  simp only [region,back_linear k _ y,Int.cast_add,Int.cast_mul] at hp hq ⊢
  simp only [mul_comm (a:ℝ),mul_comm (b:ℝ),mul_comm (z:ℝ)] at hp hq ⊢
  exact fits_line _ _ _ _ (by exact_mod_cast az) (by exact_mod_cast zb) hp hq

end
end Conjectures.Wythoff
