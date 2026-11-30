import Conjectures.CubePathBox

namespace Conjectures.CubePath

def feasible (b : Box) : Bool := decide (0≤ b.x.hi ∧ 0≤ b.y.hi ∧ 0≤ b.z.hi ∧
    b.x.lo≤11*b.y.hi ∧ b.y.lo≤11*b.z.hi)
structure Small (s t u : ℝ) : Prop where
  hs : 0≤ s
  ht : 0≤ t
  hu : 0≤ u
  cs : s≤11
  ct : t≤11

lemma feasible_of {b : Box} {s t u : ℝ} (h : BoxHolds b (coords s t u)) (k : Small s t u) :
    feasible b = true := by
  obtain ⟨hx,hy,hz⟩ := h
  change b.x.Holds (s*t*u) at hx
  change b.y.Holds (t*u) at hy
  change b.z.Holds u at hz
  apply decide_eq_true
  have v := mul_nonneg k.ht k.hu
  have w : 0≤ s*t*u := mul_nonneg (mul_nonneg k.hs k.ht) k.hu
  have c₁ : s*t*u≤11*t*u := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right k.cs k.ht) k.hu
  have c₂ := mul_le_mul_of_nonneg_right k.ct k.hu
  refine ⟨?_,?_,?_,?_,?_⟩
  · exact_mod_cast w.trans hx.2
  · exact_mod_cast v.trans hy.2
  · exact_mod_cast k.hu.trans hz.2
  · have : (b.x.lo:ℝ)≤11*(b.y.hi:ℝ) := by linarith [hx.1,hy.2,c₁]
    exact_mod_cast this
  · have : (b.y.lo:ℝ)≤11*(b.z.hi:ℝ) := by linarith [hy.1,hz.2,c₂]
    exact_mod_cast this

def halfLower (r : Rows) (b : Box) : ℚ :=
  let p := positiveI b.x
  let q := positiveI b.y
  let u := positiveI b.z
  let s := ratioI p q 11
  let t := ratioI q u 11
  let st := meetI (ratioI p u 121) (mulPosI s t)
  let n₁ := normLower r axisBox
  let n₂ := normLower r ⟨s,single 1,single 0⟩
  let n₃ := normLower r ⟨st,t,single 1⟩
  (1+s.lo)*n₁+(1+t.lo)*n₂+max ((1+u.lo)*n₃) (n₃+normLower r ⟨p,q,u⟩)

lemma ratio_pos_lo (a b : Interval) (cap : ℚ) (ha : 0≤ a.lo) : 0≤ (ratioI a b cap).lo := by
  unfold ratioI; split_ifs <;> first | positivity | exact le_rfl

lemma halfLower_le {b : Box} {s t u : ℝ} (h : BoxHolds b (coords s t u)) (k : Small s t u)
    (r : Rows) : (halfLower r b:ℝ) ≤ halfCost r s t u := by
  let p := positiveI b.x
  let q := positiveI b.y
  let U := positiveI b.z
  let S := ratioI p q 11
  let T := ratioI q U 11
  let ST := meetI (ratioI p U 121) (mulPosI S T)
  have p0 : 0≤ p.lo := le_max_left .. 
  have q0 : 0≤ q.lo := le_max_left ..
  have U0 : 0≤ U.lo := le_max_left ..
  have hp : p.Holds (s*t*u) := holds_positive h.1 (mul_nonneg (mul_nonneg k.hs k.ht) k.hu)
  have hq : q.Holds (t*u) := holds_positive h.2.1 (mul_nonneg k.ht k.hu)
  have hu : U.Holds u := holds_positive h.2.2 k.hu
  have hs : S.Holds s := holds_ratio (by simpa [mul_assoc] using hp) hq k.hs (by simpa using k.cs)
  have ht : T.Holds t := holds_ratio hq hu k.ht (by simpa using k.ct)
  have sc : s*t≤121 := by nlinarith [mul_nonneg (sub_nonneg.mpr k.cs) k.ht,k.ct]
  have hst : ST.Holds (s*t) := holds_meet (holds_ratio hp hu (mul_nonneg k.hs k.ht) (by simpa using sc))
    (holds_mulPos hs ht (ratio_pos_lo _ _ _ p0) (ratio_pos_lo _ _ _ q0))
  have h2box : BoxHolds ⟨S,single 1,single 0⟩ ⟨s,1,0⟩ := ⟨hs, by norm_num [single,Interval.Holds],by norm_num [single,Interval.Holds]⟩
  have h3box : BoxHolds ⟨ST,T,single 1⟩ ⟨s*t,t,1⟩ := ⟨hst,ht,by norm_num [single,Interval.Holds]⟩
  have htip : BoxHolds ⟨p,q,U⟩ (coords s t u) := ⟨hp,hq,hu⟩
  have h₁ := normLower_le axis_holds r
  have h₂ := normLower_le h2box r
  have h₃ := normLower_le h3box r
  have h₄ := normLower_le htip r
  rw [norm_tip _ _ _ _ k.hu] at h₄
  have loS : (S.lo:ℝ)≤ s := hs.1
  have loT : (T.lo:ℝ)≤ t := ht.1
  have loU : (U.lo:ℝ)≤ u := hu.1
  unfold halfLower halfCost
  change (((1+S.lo)*normLower r axisBox+(1+T.lo)*normLower r ⟨S,single 1,single 0⟩+
    max ((1+U.lo)*normLower r ⟨ST,T,single 1⟩)
      (normLower r ⟨ST,T,single 1⟩+normLower r ⟨p,q,U⟩) : ℚ):ℝ) ≤ _
  push_cast
  refine add_le_add (add_le_add ?_ ?_) (max_le ?_ ?_)
  · exact mul_le_mul (by linarith) h₁ (by exact_mod_cast normLower_nonneg ..) (by linarith [k.hs])
  · exact mul_le_mul (by linarith) h₂ (by exact_mod_cast normLower_nonneg ..) (by linarith [k.ht])
  · exact mul_le_mul (by linarith) h₃ (by exact_mod_cast normLower_nonneg ..) (by linarith [k.hu])
  · nlinarith only [h₃,h₄]

end Conjectures.CubePath
