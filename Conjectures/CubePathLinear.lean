import Conjectures.CubePathSearch

namespace Conjectures.CubePath

def transpose (r : Rows) : Rows :=
  ⟨⟨r.x.x,r.y.x,r.z.x⟩,⟨r.x.y,r.y.y,r.z.y⟩,⟨r.x.z,r.y.z,r.z.z⟩⟩
def dotQ (a b : Triple ℚ) : ℚ := a.x*b.x+a.y*b.y+a.z*b.z
def timesQ (a b : Rows) : Rows := a.map (fun v => (transpose b).map (dotQ v))
def gram (r : Rows) : Rows := timesQ (transpose r) r
def timesR (a : Rows) (v : Triple ℝ) : Triple ℝ := a.map (fun r => linear r v)
def eye : Rows := ⟨⟨1,0,0⟩,⟨0,1,0⟩,⟨0,0,1⟩⟩

lemma timesR_mul (a b : Rows) (v : Triple ℝ) : timesR (timesQ a b) v = timesR a (timesR b v) := by
  apply Triple.ext <;> simp [timesR,timesQ,transpose,dotQ,linear,Triple.map] <;> ring
lemma timesR_eye (v : Triple ℝ) : timesR eye v=v := by
  cases v; simp [timesR,eye,linear,Triple.map]

lemma sqLength_gram (r : Rows) (v : Triple ℝ) :
    sqLength r v = v.x*linear (gram r).x v + v.y*linear (gram r).y v + v.z*linear (gram r).z v := by
  simp [sqLength,gram,timesQ,transpose,Triple.map,linear,dotQ]
  ring
lemma length_gram {a b : Rows} (h : gram a=gram b) (v : Triple ℝ) : length3 a v=length3 b v := by
  unfold length3; congr 1
  rw [sqLength_gram,sqLength_gram,h]
lemma half_gram {a b : Rows} (h : gram a=gram b) (s t u : ℝ) : halfCost a s t u=halfCost b s t u := by
  simp only [halfCost,length_gram h]

def properRows (r : Rows) : Prop := 1≤ (gram r).x.x ∧ 1≤ (gram r).y.y ∧ 0≤ (gram r).x.y
instance (r : Rows) : Decidable (properRows r) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

lemma first_ge_one {r : Rows} (w : properRows r) : 1≤ length3 r axis := by
  have h := length3_sq r axis
  rw [sqLength_gram] at h
  simp [axis,linear] at h
  have v : (1:ℝ)≤ (gram r).x.x := by exact_mod_cast w.1
  change length3 r axis ^ 2 = (↑(gram r).x.x : ℝ) at h
  nlinarith [length3_nonneg r axis,sq_nonneg (length3 r axis - 1)]
lemma second_ge_one {r : Rows} (w : properRows r) {s : ℝ} (hs : 0≤ s) :
    1≤ length3 r ⟨s,1,0⟩ := by
  have h := length3_sq r ⟨s,1,0⟩
  rw [sqLength_gram] at h
  have comm : (gram r).y.x = (gram r).x.y := by simp [gram,timesQ,transpose,Triple.map,dotQ]; ring
  simp [linear,comm] at h
  have aa : (1:ℝ)≤ (gram r).x.x := by exact_mod_cast w.1
  have bb : (1:ℝ)≤ (gram r).y.y := by exact_mod_cast w.2.1
  have ab : (0:ℝ)≤ (gram r).x.y := by exact_mod_cast w.2.2
  nlinarith [length3_nonneg r ⟨s,1,0⟩,mul_nonneg (sq_nonneg s) (zero_le_one.trans aa),mul_nonneg hs ab]

lemma length_budget {r : Rows} (w : properRows r) {s t u : ℝ} (hs : 0≤ s) (ht : 0≤ t) (hu : 0≤ u) :
    2+s+t+length3 r (coords s t u) ≤ halfCost r s t u := by
  rw [norm_tip r s t u hu]
  unfold halfCost
  have a := first_ge_one w
  have b := second_ge_one w hs
  nlinarith only [length3_nonneg r ⟨s*t,t,1⟩,
    mul_nonneg (show 0≤1+s by linarith) (sub_nonneg.mpr a),
    mul_nonneg (show 0≤1+t by linarith) (sub_nonneg.mpr b)]

def rowSize (a : Triple ℚ) := |a.x|+|a.y|+|a.z|
def goodInverse (r inv : Rows) : Prop := timesQ inv r = eye ∧ inv.All (fun row => rowSize row≤4)
instance (r inv : Rows) : Decidable (goodInverse r inv) :=
  inferInstanceAs (Decidable (timesQ inv r = eye ∧ rowSize inv.x≤4 ∧ rowSize inv.y≤4 ∧ rowSize inv.z≤4))

lemma coord_le_length (r : Rows) (p : Triple ℝ) :
    (timesR r p).All (fun x => |x|≤ length3 r p) := by
  have e := length3_sq r p
  simp only [sqLength] at e
  have h := length3_nonneg r p
  change |linear r.x p|≤ length3 r p ∧ |linear r.y p|≤ length3 r p ∧ |linear r.z p|≤ length3 r p
  constructor
  · apply (sq_le_sq₀ (abs_nonneg _) h).1; rw [sq_abs]; nlinarith [sq_nonneg (linear r.y p),sq_nonneg (linear r.z p)]
  constructor
  · apply (sq_le_sq₀ (abs_nonneg _) h).1; rw [sq_abs]; nlinarith [sq_nonneg (linear r.x p),sq_nonneg (linear r.z p)]
  · apply (sq_le_sq₀ (abs_nonneg _) h).1; rw [sq_abs]; nlinarith [sq_nonneg (linear r.x p),sq_nonneg (linear r.y p)]

lemma linear_upper (v : Triple ℝ) (a : Triple ℚ) {N : ℝ} (h : v.All (fun x => |x|≤ N)) :
    linear a v ≤ (rowSize a:ℝ)*N := by
  unfold linear rowSize
  push_cast
  have each (q x : ℝ) (hx : |x|≤ N) : q*x≤|q| * N :=
    (le_abs_self (q*x)).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_left hx (abs_nonneg _))
  linarith only [each a.x v.x h.1,each a.y v.y h.2.1,each a.z v.z h.2.2]

lemma inside_initial {r inv : Rows} (hi : goodInverse r inv) {s t u : ℝ}
    (hs : 0≤ s) (ht : 0≤ t) (hu : 0≤ u) (hr : length3 r (coords s t u)≤8) :
    BoxHolds initial (coords s t u) := by
  let p := coords s t u
  have eq : timesR inv (timesR r p)=p := by rw [←timesR_mul,hi.1,timesR_eye]
  have row (a : Triple ℚ) (h : rowSize a≤4) : linear a (timesR r p)≤32 := by
    have h' : (rowSize a:ℝ)≤4 := by exact_mod_cast h
    have nn := length3_nonneg r p
    have b := linear_upper (timesR r p) a (coord_le_length r p)
    exact b.trans (by nlinarith [mul_nonneg (sub_nonneg.mpr h') nn])
  have px := row inv.x hi.2.1
  have py := row inv.y hi.2.2.1
  have pz := row inv.z hi.2.2.2
  change (timesR inv (timesR r p)).x≤32 at px
  change (timesR inv (timesR r p)).y≤32 at py
  change (timesR inv (timesR r p)).z≤32 at pz
  rw [eq] at px py pz
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩
  · simpa [initial,coords] using mul_nonneg (mul_nonneg hs ht) hu
  · simpa [initial,coords,p] using px
  · simpa [initial,coords] using mul_nonneg ht hu
  · simpa [initial,coords,p] using py
  · simpa [initial,coords] using hu
  · simpa [initial,coords,p] using pz

def Matched (a b : Configuration) : Prop :=
  gram a.left=gram b.left ∧ gram a.right=gram b.right ∧ a.change=b.change
instance (a b : Configuration) : Decidable (Matched a b) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

lemma certified_transfer {a b : Configuration} (h : Matched a b) (good : Certified b) : Certified a := by
  intro s t u S T U k K box eq
  rw [h.2.2] at eq
  rw [half_gram h.1,half_gram h.2.1]
  exact good s t u S T U k K box eq

lemma total_bound (c : Configuration) (inv : Rows) (good : Certified c) (hL : properRows c.left)
    (hR : properRows c.right) (hi : goodInverse c.left inv)
    (s t u S T U : ℝ) (hs : 0≤ s) (ht : 0≤ t) (hu : 0≤ u) (hS : 0≤ S) (hT : 0≤ T) (hU : 0≤ U)
    (eq : imageR c.change (coords s t u)=coords S T U) :
    (threshold:ℝ)≤ halfCost c.left s t u + halfCost c.right S T U := by
  by_contra! small
  have th : (threshold:ℝ)=11.105 := by norm_num [threshold]
  rw [th] at small
  have b := length_budget hL hs ht hu
  have B := length_budget hR hS hT hU
  have z := length3_nonneg c.left (coords s t u)
  have Z := length3_nonneg c.right (coords S T U)
  have low : length3 c.left (coords s t u)≤8 := by linarith
  have k : Small s t u := ⟨hs,ht,hu,by linarith,by linarith⟩
  have K : Small S T U := ⟨hS,hT,hU,by linarith,by linarith⟩
  have result := good s t u S T U k K (inside_initial hi hs ht hu low) eq
  linarith
end Conjectures.CubePath
