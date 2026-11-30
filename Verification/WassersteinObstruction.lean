import Mathlib

/-! At sample size 2^m the holomorphic test sums can differ by at most two,
while every pairing of the samples has displacement at least 1/(4(m+1)). -/
namespace WassersteinObstruction
open Metric Set
private def points : ℕ → Bool → List ℕ
  | 0, b => [b.toNat]
  | m+1, b => points m b ++ (points m (!b)).map (·+1)

private theorem size (m : ℕ) (b : Bool) : (points m b).length = 2^m := by
  induction m generalizing b with
  | zero => simp [points]
  | succ m ih => simp [points,ih,pow_succ];omega

private theorem entries (m : ℕ) (b : Bool) (k : ℕ) (hk : k ∈ points m b) :
    k ≤ m+1 ∧ k%2=b.toNat := by
  induction m generalizing b k with
  | zero => simp only [points,List.mem_singleton] at hk;subst k;cases b <;> decide
  | succ m ih =>
    simp only [points,List.mem_append,List.mem_map] at hk
    rcases hk with h|⟨j,h,rfl⟩
    · exact ⟨(ih b k h).1.trans (by omega),(ih b k h).2⟩
    · obtain ⟨lo,par⟩:=ih (!b) j h;cases b <;> simp only [Bool.not_false,Bool.not_true,Bool.toNat_false,Bool.toNat_true] at par ⊢ <;> omega

private def total (L : List ℕ) (f : ℕ → ℂ) : ℂ := (L.map f).sum
private def signedTotal (m : ℕ) (f : ℕ → ℂ) : ℂ :=
  total (points m false) f - total (points m true) f
private lemma total_sub (L : List ℕ) (f g : ℕ → ℂ) :
    total L (fun k=>f k-g k) = total L f-total L g := by
  induction L with
  | nil => simp [total]
  | cons k ks ih => simp only [total,List.map_cons,List.sum_cons] at ih ⊢;rw [ih];ring

private lemma step (m : ℕ) (g : ℕ → ℂ) :
    signedTotal (m+1) g = signedTotal m (fun k=>g k-g (k+1)) := by
  unfold signedTotal
  rw [total_sub (points m false) g (fun k=>g (k+1)),total_sub (points m true) g (fun k=>g (k+1))]
  simp only [total,points,Bool.not_true,Bool.not_false,
    List.map_append,List.map_map,List.sum_append,Function.comp_def]
  ring

private theorem estimate (m : ℕ) (h : ℝ) (hh : 0<h) (f : ℂ → ℂ)
    (hd : DifferentiableOn ℂ f (ball 0 (((m:ℝ)+1)*4*h)))
    (hb : ∀ z ∈ ball (0:ℂ) (((m:ℝ)+1)*4*h), ‖f z‖≤1) :
    ‖signedTotal m (fun k=>f ((k:ℂ)*(h:ℂ)))‖≤2 := by
  induction m generalizing f with
  | zero =>
    simp only [signedTotal,points,Bool.toNat_false,Bool.toNat_true,total,List.map_cons,
      List.map_nil,List.sum_cons,List.sum_nil,add_zero,Nat.cast_zero,Nat.cast_one,zero_mul,one_mul]
    apply (norm_sub_le _ _).trans
    have A:=hb 0 (by simpa using (show (0:ℝ)<(0+1)*4*h by linarith))
    have B:=hb (h:ℂ) (by simpa [Complex.norm_real,Real.norm_eq_abs,abs_of_pos hh] using
      (show h<(0+1)*4*h by linarith))
    linarith
  | succ m ih =>
    let R:ℝ:=((m:ℝ)+1)*4*h
    have rad : (((m+1:ℕ):ℝ)+1)*4*h=R+4*h := by dsimp [R];push_cast;ring
    rw [rad] at hd hb
    have normh : ‖(h:ℂ)‖=h := by simp [Complex.norm_real,abs_of_pos hh]
    have inc : ball (0:ℂ) R ⊆ ball 0 (R+4*h) :=
      Metric.ball_subset_ball (by linarith)
    have shifted : MapsTo (fun z:ℂ=>z+(h:ℂ)) (ball 0 R) (ball 0 (R+4*h)) := by
      intro z hz;rw [mem_ball_zero_iff] at hz ⊢
      linarith [norm_add_le z (h:ℂ)]
    let g : ℂ→ℂ := fun z=>f z-f (z+(h:ℂ))
    have gd : DifferentiableOn ℂ g (ball 0 R) :=
      (hd.mono inc).sub (hd.comp (differentiable_id.add_const (h:ℂ)).differentiableOn shifted)
    have gb (z : ℂ) (hz : z∈ball (0:ℂ) R) : ‖g z‖≤1 := by
      have disk : ball z (3*h) ⊆ ball (0:ℂ) (R+4*h) := by
        intro y hy;rw [mem_ball_zero_iff] at hz ⊢
        have hy' : dist y z < 3*h := hy
        have tri:=dist_triangle y z (0:ℂ)
        simp only [dist_zero_right] at tri
        linarith
      have image : MapsTo f (ball z (3*h)) (closedBall (f z) 3) := by
        intro y hy
        have hy':=hb y (disk hy);have hz':=hb z (inc hz)
        rw [mem_closedBall,dist_eq_norm];linarith [norm_sub_le (f y) (f z)]
      have atH : z+(h:ℂ) ∈ ball z (3*h) := by
        rw [mem_ball,dist_eq_norm];simp only [add_sub_cancel_left,normh];linarith
      have HS:=Complex.dist_le_div_mul_dist_of_mapsTo_ball (hd.mono disk) image atH
      rw [dist_eq_norm,dist_eq_norm,add_sub_cancel_left,normh] at HS
      dsimp [g];rw [norm_sub_rev]
      exact HS.trans_eq (by field_simp <;> ring)
    rw [step]
    have conclusion:=ih g gd gb
    simpa [g,Nat.cast_add,Nat.cast_one,add_mul] using conclusion

/-- Uniform sample weights give analytic error at most 2/2^m. Every point
of one sample is at least 1/(4(m+1)) from every point of the other. -/
theorem samples (m : ℕ) : ∃ A B : List ℝ,
    A.length=2^m ∧ B.length=2^m ∧ (∀ x∈A, x∈Icc (0:ℝ) 1) ∧
    (∀ y∈B, y∈Icc (0:ℝ) 1) ∧
    (∀ x∈A, ∀ y∈B, 1/(4*((m:ℝ)+1)) ≤ |x-y|) ∧
    (∀ f : ℂ→ℂ, DifferentiableOn ℂ f (ball 0 2) →
      (∀ z∈ball (0:ℂ) 2, ‖f z‖≤1) →
      ‖(A.map (fun (x:ℝ)=>f (x:ℂ))).sum-(B.map (fun (y:ℝ)=>f (y:ℂ))).sum‖≤2) := by
  let h:ℝ:=1/(4*((m:ℝ)+1))
  have hh : 0<h := by dsimp [h];positivity
  have scale : ((m:ℝ)+1)*4*h=1 := by dsimp [h];field_simp <;> ring
  let coord : ℕ→ℝ := fun k=>(k:ℝ)*h
  let cloud := fun b => (points m b).map coord
  have unit (b : Bool) : ∀ x∈cloud b, x∈Icc (0:ℝ) 1 := by
    intro x hx;obtain ⟨k,hk,rfl⟩:=List.mem_map.mp hx
    have bd : (k:ℝ)≤(m:ℝ)+1 := by exact_mod_cast (entries m b k hk).1
    have := mul_le_mul_of_nonneg_right bd hh.le
    change 0≤(k:ℝ)*h ∧ (k:ℝ)*h≤1
    exact ⟨by positivity,by nlinarith⟩
  refine ⟨cloud false,cloud true,by simp [cloud,size],by simp [cloud,size],
    unit _,unit _,?_,?_⟩
  · intro x hx y hy
    obtain ⟨i,hi,rfl⟩:=List.mem_map.mp hx
    obtain ⟨j,hj,rfl⟩:=List.mem_map.mp hy
    have P:=(entries m false i hi).2;have Q:=(entries m true j hj).2
    have ne:i≠j := by simp only [Bool.toNat_true,Bool.toNat_false] at P Q;omega
    change h≤|(i:ℝ)*h-(j:ℝ)*h|
    rcases lt_or_gt_of_ne ne with lt|gt
    · have ij : (i:ℝ)+1 ≤ (j:ℝ) := by exact_mod_cast Nat.succ_le_of_lt lt
      exact (by nlinarith [mul_le_mul_of_nonneg_right ij hh.le,neg_le_abs ((i:ℝ)*h-j*h)])
    · have ji : (j:ℝ)+1 ≤ (i:ℝ) := by exact_mod_cast Nat.succ_le_of_lt gt
      exact (by nlinarith [mul_le_mul_of_nonneg_right ji hh.le,le_abs_self ((i:ℝ)*h-j*h)])
  · intro f hd hb
    have inc : ball (0:ℂ) (((m:ℝ)+1)*4*h) ⊆ ball 0 2 := ball_subset_ball (by linarith)
    have E:=estimate m h hh f (hd.mono inc) (fun z hz=>hb z (inc hz))
    simpa [cloud,coord,signedTotal,total,List.map_map,Function.comp_def] using E
end WassersteinObstruction
