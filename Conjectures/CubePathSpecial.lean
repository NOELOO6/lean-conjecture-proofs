import Conjectures.CubePathSearch
import Conjectures.CubePathPrior

namespace Conjectures.CubePath

/-- The only unimodular pair whose optimum approaches 11.105 to three decimals. -/
def tight : Configuration := ⟨⟨⟨1,0,-1⟩,⟨0,-1,0⟩,⟨0,0,1⟩⟩,⟨⟨1,0,-1⟩,⟨0,1,0⟩,⟨1,0,0⟩⟩,
  ⟨⟨0,⟨0,0,1⟩⟩,⟨1,⟨0,-1,0⟩⟩,⟨0,⟨-1,0,2⟩⟩⟩⟩

lemma sqrt_shift (a d c : ℝ) (hd : 0≤ d) (hc : 0≤ c) :
    Real.sqrt (a^2+c) ≤ Real.sqrt ((a-d)^2+c)+d := by
  let W := Real.sqrt ((a-d)^2+c)
  have hw : W^2=(a-d)^2+c := Real.sq_sqrt (by positivity)
  have hW : 0≤ W := Real.sqrt_nonneg _
  have hle : a-d≤ W := (le_abs_self _).trans ((sq_le_sq₀ (abs_nonneg _) hW).1 (by rw [sq_abs,hw]; linarith))
  change _≤ W+d
  apply (Real.sqrt_le_left (by linarith)).2
  nlinarith [mul_nonneg hd (sub_nonneg.mpr hle)]

lemma tight_bounds {s t u S T U : ℝ} (k : Small s t u) (K : Small S T U)
    (ht : t≤1/2) (hu : u≤1/2) (X : S*T*U=u) (Y : T*U=1-t*u) (Z : U=2*u-s*t*u) :
    (threshold:ℝ) ≤ halfCost tight.left s t u+halfCost tight.right S T U := by
  have up : 0<u := lt_of_le_of_ne k.hu (by rintro rfl; simp_all)
  have htu : t*u≤1/4 := by nlinarith [mul_nonneg (sub_nonneg.mpr ht) k.hu]
  let w := 1/(2*u)
  let v := (1-t*u)/(2*u)
  have hw : u*w=1/2 := by dsimp [w]; field_simp <;> ring
  have hv : 2*u*v=1-t*u := by dsimp [v]; field_simp
  have wp : 0≤ w := by dsimp [w]; positivity
  have vp : 0≤ v := by dsimp [v]; apply div_nonneg <;> linarith
  have wv : w-t/2=v := by dsimp [w,v]; field_simp <;> ring
  have hSv : S*v=1/2 := by
    apply (mul_left_cancel₀ (show 2*u≠0 by positivity))
    calc
      2*u*(S*v) = S*(2*u*v) := by ring
      _ = S*(T*U) := by rw [hv,Y]
      _ = 2*u*(1/2) := by linarith only [X]
  have leT : v≤ T := by
    apply le_of_mul_le_mul_left (a:=2*u) _ (by positivity)
    rw [hv,←Y]
    nlinarith only [mul_nonneg K.ht (show 0≤ s*t*u by exact mul_nonneg (mul_nonneg k.hs k.ht) k.hu),Z,
      congrArg (fun x => T*x) Z]
  let d := Real.sqrt (1/2+v^2)
  let D := Real.sqrt (1/2+w^2)
  let E := Real.sqrt (1+2*S^2)
  have dpos : 0≤ d := Real.sqrt_nonneg _
  have Dpos : 0≤ D := Real.sqrt_nonneg _
  have Epos : 0≤ E := Real.sqrt_nonneg _
  have dsq : d^2=1/2+v^2 := Real.sq_sqrt (by positivity)
  have Dsq : D^2=1/2+w^2 := Real.sq_sqrt (by positivity)
  have Esq : E^2=1+2*S^2 := Real.sq_sqrt (by positivity)
  have lip : D≤ d+t/2 := by
    have d0 := sqrt_shift w (t/2) (1/2) (by linarith [k.ht]) (by norm_num)
    rw [wv] at d0
    simpa [d,D,add_comm] using d0
  have tipLip : (1+2*u)*D ≤ (1+2*u)*d+t := by
    nlinarith only [mul_nonneg (show 0≤1+2*u by linarith [k.hu]) (sub_nonneg.mpr lip),
      mul_nonneg (sub_nonneg.mpr hu) k.ht]
  have rounded : (1+w)*Real.sqrt (1+2*u^2)=(1+2*u)*D := by
    have DW : D=w*Real.sqrt (1+2*u^2) := by
      apply (sq_eq_sq₀ Dpos (mul_nonneg wp (Real.sqrt_nonneg _))).mp
      rw [Dsq,mul_pow,Real.sq_sqrt (by positivity)]
      have := congrArg (fun x : ℝ => x^2) hw
      nlinarith only [this]
    rw [DW]
    linear_combination (-2*Real.sqrt (1+2*u^2))*hw
  have L1 : length3 tight.left axis=1 := by norm_num [tight,axis,length3,sqLength,linear]
  have L2 : 1≤ length3 tight.left ⟨s,1,0⟩ := by
    apply (sq_le_sq₀ (by norm_num) (length3_nonneg ..)).1
    rw [length3_sq]; simp [tight,sqLength,linear]; positivity
  have L3 : Real.sqrt 2≤ length3 tight.left ⟨s*t,t,1⟩+s*t := by
    have dr := sqrt_shift 1 (s*t) 1 (mul_nonneg k.hs k.ht) (by norm_num)
    norm_num only [one_pow,one_add_one_eq_two] at dr
    refine dr.trans (add_le_add_left ?_ _)
    apply (sq_le_sq₀ (Real.sqrt_nonneg _) (length3_nonneg ..)).1
    rw [Real.sq_sqrt (by positivity),length3_sq]
    simp [tight,sqLength,linear]
    nlinarith only [sq_nonneg t]
  have R1 : length3 tight.right axis=Real.sqrt 2 := by norm_num [tight,axis,length3,sqLength,linear]
  have R2 : length3 tight.right ⟨S,1,0⟩=E := by
    apply (sq_eq_sq₀ (length3_nonneg ..) Epos).mp
    rw [length3_sq,Esq]; simp [tight,sqLength,linear]; ring
  have R3 : d≤ length3 tight.right ⟨S*T,T,1⟩ := by
    apply (sq_le_sq₀ dpos (length3_nonneg ..)).1
    rw [dsq,length3_sq]; simp [tight,sqLength,linear]
    nlinarith only [sq_nonneg (S*T-1/2),pow_le_pow_left₀ vp leT 2]
  have Rtip : 2*u*d≤ length3 tight.right (coords S T U)+u*(s*t) := by
    have c : 0≤ (1-t*u)^2+u^2 := by positivity
    have A : 2*u*d=Real.sqrt (u^2+((1-t*u)^2+u^2)) := by
      apply (sq_eq_sq₀ (by positivity) (Real.sqrt_nonneg _)).mp
      rw [Real.sq_sqrt (by positivity),mul_pow,dsq,←hv]; ring
    rw [A]
    have B := sqrt_shift u (u*(s*t)) ((1-t*u)^2+u^2)
      (mul_nonneg k.hu (mul_nonneg k.hs k.ht)) c
    refine B.trans (add_le_add_left ?_ _)
    apply (sq_le_sq₀ (Real.sqrt_nonneg _) (length3_nonneg ..)).1
    rw [Real.sq_sqrt (by positivity),length3_sq]
    simp only [tight,coords,sqLength,linear]
    rw [X,Y,Z]
    norm_num; nlinarith
  rw [norm_tip _ _ _ _ K.hu] at Rtip
  have cancel : (1+2*u)*s*t≤ s := by
    have h : (1+2*u)*t≤1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hu) k.ht]
    nlinarith only [mul_nonneg k.hs (sub_nonneg.mpr h)]
  have m₁ := Conjectures.CubePathPrior.rectangle_min k.hu wp hw
  have m₂ := Conjectures.CubePathPrior.rectangle_min K.hs vp hSv
  rw [rounded] at m₁
  change 5.5525≤1+(1+S)*Real.sqrt 2+(1+v)*E at m₂
  unfold halfCost
  rw [L1,R1,R2]
  norm_num [threshold]
  nlinarith only [m₁,m₂,cancel,tipLip,R3,Rtip,
    mul_nonneg (show 0≤1+t by linarith [k.ht]) (sub_nonneg.mpr L2),
    mul_nonneg (show 0≤1+u by linarith [k.hu]) (sub_nonneg.mpr L3),
    mul_nonneg (sub_nonneg.mpr leT) Epos]

lemma tight_region (b : Box) (hU : b.z.hi≤1/2) (hT : b.y.hi≤ b.z.lo/2) : GoodBox tight b := by
  intro s t u S T U k K box eq
  have X := congrArg Triple.x eq
  have Y := congrArg Triple.y eq
  have Z := congrArg Triple.z eq
  simp [tight,imageR,affine,linear,coords,Triple.map] at X Y Z
  have X' : S*T*U=u := by linarith
  have Y' : T*U=1-t*u := by linarith
  have Z' : U=2*u-s*t*u := by linarith
  have up : 0<u := by
    apply lt_of_le_of_ne k.hu
    rintro rfl
    have U0 : U=0 := by simpa using Z'
    rw [U0] at Y'
    norm_num at Y'
  have a : t*u≤ (b.y.hi:ℝ) := box.2.1.2
  have b₁ : (b.z.lo:ℝ)≤ u := box.2.2.1
  have b₂ : u≤ (b.z.hi:ℝ) := box.2.2.2
  have A : (b.y.hi:ℝ)≤ (b.z.lo:ℝ)/2 := by exact_mod_cast hT
  have B : (b.z.hi:ℝ)≤1/2 := by
    have h := (Rat.cast_le (K:=ℝ)).mpr hU
    norm_num at h ⊢
    exact h
  have ht : t≤1/2 := by apply le_of_mul_le_mul_right (a:=u) _ up; linarith
  exact tight_bounds k K ht (b₂.trans B) X' Y' Z'
end Conjectures.CubePath
