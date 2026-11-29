module
public import Mathlib.Analysis.Convex.Extreme
public import Mathlib.Data.Real.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

@[expose] public section
namespace Conjectures.SubstochasticVertices
open Finset Matrix

abbrev Mat (n : ℕ) := Matrix (Fin n) (Fin n) ℝ
noncomputable def row {n : ℕ} (M : Mat n) (i : Fin n) := ∑ j,M i j

def poly (n : ℕ) : Set (Mat n) := {M |
  (∀ i j,M i j=M j i) ∧ (∀ i j,0≤M i j) ∧ ∀ i,row M i≤1}

noncomputable def vertexCount (n : ℕ) : ℕ := ((poly n).extremePoints ℝ).ncard

abbrev Ix (n : ℕ) := (Fin n × Fin n) ⊕ Fin n
noncomputable def slack {n : ℕ} (M : Mat n) : Ix n → ℝ
  | .inl (i,j) => M i j
  | .inr i => 1-row M i

private lemma slack_nonneg {n : ℕ} {M : Mat n} (h : M∈poly n) (k : Ix n) : 0≤slack M k := by
  cases k with | inl p => exact h.2.1 _ _ | inr i => exact sub_nonneg.mpr (h.2.2 _)

private lemma small {ι : Type} (s : Finset ι) (a b : ι → ℝ)
    (ha : ∀ i,0≤a i) (h : ∀ i,0<b i → 0<a i) :
    ∃ t : ℝ,0<t ∧ t<1 ∧ ∀ i∈s,t*b i≤a i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨1/2,by norm_num,by norm_num,by simp⟩
  | @insert i s hi ih =>
    obtain ⟨t,ht,h1,e⟩ := ih
    by_cases hb : 0<b i
    · let u := min t (a i/b i)
      have hu : 0<u := lt_min ht (div_pos (h i hb) hb)
      have ut : u≤t := min_le_left ..
      refine ⟨u,hu,lt_of_le_of_lt ut h1,?_⟩
      intro j hj;rcases mem_insert.mp hj with rfl|hs
      · exact (le_div_iff₀ hb).mp (min_le_right ..)
      · by_cases bpos : 0≤b j
        · exact (mul_le_mul_of_nonneg_right ut bpos).trans (e _ hs)
        · exact (mul_nonpos_of_nonneg_of_nonpos hu.le (le_of_lt (lt_of_not_ge bpos))).trans (ha j)
    · refine ⟨t,ht,h1,?_⟩
      intro j hj;rcases mem_insert.mp hj with rfl|hs
      · exact (mul_nonpos_of_nonneg_of_nonpos ht.le (le_of_not_gt hb)).trans (ha j)
      · exact e j hs

/-- If all positive entries and row slacks of a feasible V stay positive in
an extreme M, then V and M coincide. -/
theorem supported_eq {n : ℕ} {M V : Mat n} (hm : M∈(poly n).extremePoints ℝ)
    (hv : V∈poly n) (hs : ∀ k,0<slack V k → 0<slack M k) : V=M := by
  obtain ⟨t,ht,h1,h⟩ := small (univ : Finset (Ix n)) (slack M) (slack V) (slack_nonneg hm.1) hs
  have bounds (k : Ix n) := h k (mem_univ _)
  let W : Mat n := fun i j => (M i j-t*V i j)/(1-t)
  have pos : 0<1-t := sub_pos.mpr h1
  have hw : W∈poly n := by
    refine ⟨fun i j => by simp [W,hm.1.1 i j,hv.1 i j],fun i j => div_nonneg
      (sub_nonneg.mpr (bounds (.inl (i,j)))) pos.le,?_⟩
    intro i
    have hh := bounds (.inr i);change t*(1-row V i)≤1-row M i at hh
    change ∑ j,(M i j-t*V i j)/(1-t)≤1
    simp only [div_eq_mul_inv]
    rw [←sum_mul,←div_eq_mul_inv,sum_sub_distrib,←mul_sum,div_le_iff₀ pos]
    change row M i-t*row V i≤_;linarith
  apply (mem_extremePoints_iff_left.mp hm).2 V hv W hw
  refine ⟨t,1-t,ht,pos,by ring,?_⟩
  ext i j;change t*V i j+(1-t)*((M i j-t*V i j)/(1-t))=M i j
  field_simp;ring

/-- Twice the entry of one of 15 patterns, so the encoding uses integers. -/
abbrev Pattern := (Fin 3 → Bool) ⊕ ((Fin 3 × Bool) ⊕ Unit)
def twice : Pattern → Fin 3 → Fin 3 → ℕ
  | .inl b,i,j => if i=j ∧ b i then 2 else 0
  | .inr (.inl (k,b)),i,j =>
      if (i≠j ∧ i≠k ∧ j≠k) ∨ (i=k ∧ j=k ∧ b) then 2 else 0
  | .inr (.inr _),i,j => if i=j then 0 else 1

noncomputable def model (p : Pattern) : Mat 3 := fun i j => (twice p i j:ℝ)/2

private lemma model_feasible (p : Pattern) : model p∈poly 3 := by
  have symm : ∀ (p : Pattern) i j,twice p i j=twice p j i := by decide
  have sums : ∀ (p : Pattern) i,twice p i 0+twice p i 1+twice p i 2≤2 := by decide
  refine ⟨fun i j => by simp [model,symm p i j],fun i j => by dsimp [model];positivity,?_⟩
  intro i;change ∑ j,(twice p i j:ℝ)/2≤1
  rw [Fin.sum_univ_three];have h : (twice p i 0:ℝ)+twice p i 1+twice p i 2≤2 := by exact_mod_cast sums p i
  linarith

private lemma choice (z₀ z₁ z₂ a b c : ℝ) (z0 : 0≤z₀) (z1 : 0≤z₁) (z2 : 0≤z₂)
    (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (h0 : z₀+a+b=1) (h1 : z₁+a+c=1) (h2 : z₂+b+c=1) :
    (0<z₀ ∧ 0<z₁ ∧ 0<z₂) ∨ (0<a ∧ 0<z₂) ∨ (0<b ∧ 0<z₁) ∨
      (0<c ∧ 0<z₀) ∨ (0<a ∧ 0<b ∧ 0<c) := by grind

private def used (p : Pattern) (i : Fin 3) := twice p i 0+twice p i 1+twice p i 2
private def weight (p : Pattern) : Ix 3 → ℕ
  | .inl (i,j) => twice p i j
  | .inr i => 2-used p i

private lemma scaled (p : Pattern) (k : Ix 3) : slack (model p) k=(weight p k:ℝ)/2 := by
  have bound : ∀ (p : Pattern) i,used p i≤2 := by decide
  cases k with
  | inl x => rfl
  | inr i =>
    change 1-row (model p) i=((2-used p i:ℕ):ℝ)/2
    rw [Nat.cast_sub (bound p i)]
    simp only [row,model,Fin.sum_univ_three,used,Nat.cast_add]
    norm_num;ring

private theorem three_cases : ∀ i : Fin 3,i=0 ∨ i=1 ∨ i=2 := by decide

private lemma match_pattern {M : Mat 3} (hm : M∈poly 3) :
    ∃ p : Pattern,∀ k,0<slack (model p) k → 0<slack M k := by
  classical
  let s (i : Fin 3) := 1-row M i
  let z (i : Fin 3) := M i i+s i
  let bits (i : Fin 3) := decide (0<M i i)
  have z0 (i : Fin 3) : 0≤z i := add_nonneg (hm.2.1 ..) (sub_nonneg.mpr (hm.2.2 ..))
  have pick (i : Fin 3) (h : 0<z i) : if bits i then 0<M i i else 0<s i := by
    dsimp [z] at h;simp only [bits,decide_eq_true_eq];split <;> linarith
  have bitpos (i : Fin 3) (e : bits i=true) : 0<M i i := of_decide_eq_true e
  have slackpos (i : Fin 3) (e : bits i=false) (h : 0<z i) : 0<s i := by simpa [e] using pick i h
  have diagwt : ∀ (b : Fin 3 → Bool) (i : Fin 3),weight (.inl b) (.inr i)=if b i then 0 else 2 := by decide
  have edgewt : ∀ (i j : Fin 3) (b : Bool),weight (.inr (.inl (i,b))) (.inr j)=
      if i=j ∧ b=false then 2 else 0 := by decide
  have triwt : ∀ i : Fin 3,weight (.inr (.inr ())) (.inr i)=0 := by decide
  have heq (i : Fin 3) : z i+((∑ j,if j=i then 0 else M i j))=1 := by
    fin_cases i <;> simp [z,s,row,Fin.sum_univ_three] <;> ring
  have h0 : z 0+M 0 1+M 0 2=1 := by simpa [Fin.sum_univ_three,add_assoc] using heq 0
  have h1 : z 1+M 0 1+M 1 2=1 := by simpa [Fin.sum_univ_three,add_assoc,hm.1 1 0] using heq 1
  have h2 : z 2+M 0 2+M 1 2=1 := by simpa [Fin.sum_univ_three,add_assoc,hm.1 2 0,hm.1 2 1] using heq 2
  have edge (i : Fin 3) (hz : 0<z i)
      (h : ∀ a b : Fin 3,a≠b → a≠i → b≠i → 0<M a b) :
      ∃ p : Pattern,∀ k,0<slack (model p) k → 0<slack M k := by
    refine ⟨.inr (.inl (i,bits i)),?_⟩
    intro k hk;rw [scaled] at hk
    cases k with
    | inl t =>
      obtain ⟨a,b⟩ := t
      simp only [weight,twice] at hk
      split at hk
      · rename_i hg;rcases hg with ⟨hne,ha,hb⟩|⟨rfl,rfl,hb⟩
        · exact h _ _ hne ha hb
        · exact bitpos _ hb
      · norm_num at hk
    | inr a =>
      rw [edgewt] at hk;split at hk
      · rename_i e;obtain ⟨rfl,hf⟩ := e;exact slackpos _ hf hz
      · norm_num at hk
  rcases choice _ _ _ _ _ _ (z0 0) (z0 1) (z0 2) (hm.2.1 0 1) (hm.2.1 0 2) (hm.2.1 1 2)
    h0 h1 h2 with hd|⟨ha,hz⟩|⟨hb,hz⟩|⟨hc,hz⟩|⟨ha,hb,hc⟩
  · have hz (i : Fin 3) : 0<z i := by fin_cases i <;> tauto
    refine ⟨.inl bits,?_⟩;intro k hk;rw [scaled] at hk
    cases k with
    | inl t =>
      obtain ⟨a,b⟩ := t
      simp only [weight,twice] at hk
      split at hk
      · rename_i e;obtain ⟨rfl,hb⟩ := e;exact bitpos _ hb
      · norm_num at hk
    | inr i =>
      rw [diagwt] at hk;cases hbit : bits i
      · exact slackpos i hbit (hz i)
      · simp [hbit] at hk
  · apply edge 2 hz;intro i j hi hj hk
    rcases three_cases i with rfl|rfl|rfl <;> rcases three_cases j with rfl|rfl|rfl <;> first | exact False.elim (hi rfl) | exact False.elim (hj rfl) | exact False.elim (hk rfl) | exact ha | exact ha.trans_eq (hm.1 0 1)
  · apply edge 1 hz;intro i j hi hj hk
    rcases three_cases i with rfl|rfl|rfl <;> rcases three_cases j with rfl|rfl|rfl <;> first | exact False.elim (hi rfl) | exact False.elim (hj rfl) | exact False.elim (hk rfl) | exact hb | exact hb.trans_eq (hm.1 0 2)
  · apply edge 0 hz;intro i j hi hj hk
    rcases three_cases i with rfl|rfl|rfl <;> rcases three_cases j with rfl|rfl|rfl <;> first | exact False.elim (hi rfl) | exact False.elim (hj rfl) | exact False.elim (hk rfl) | exact hc | exact hc.trans_eq (hm.1 1 2)
  · refine ⟨.inr (.inr ()),?_⟩;intro k hk;rw [scaled] at hk
    cases k with
    | inl t =>
      rcases t with ⟨i,j⟩;simp only [weight,twice] at hk
      rcases three_cases i with rfl|rfl|rfl <;> rcases three_cases j with rfl|rfl|rfl <;> norm_num (config := {decide := true}) at hk <;>
        first | exact ha | exact hb | exact hc | (exact ha.trans_eq (hm.1 0 1)) | (exact hb.trans_eq (hm.1 0 2)) | (exact hc.trans_eq (hm.1 1 2))
    | inr i => rw [triwt] at hk;norm_num at hk

/-- Every extreme 3 by 3 symmetric substochastic matrix is one of the
eight diagonal, six single-edge, or one half-triangle patterns. -/
theorem classified {M : Mat 3} (h : M∈(poly 3).extremePoints ℝ) :
    ∃ p : Pattern,M=model p := by
  obtain ⟨p,hp⟩ := match_pattern h.1
  exact ⟨p,(supported_eq h (model_feasible p) hp).symm⟩


private lemma bounded {n : ℕ} {M : Mat n} (h : M∈poly n) (i j) : M i j≤1 := by
  calc M i j ≤ row M i := single_le_sum (fun k _ => h.2.1 i k) (mem_univ j)
       _ ≤ 1 := h.2.2 i

private lemma endpoint (x y t u c : ℝ) (hx : 0≤x) (hX : x≤1) (hy : 0≤y) (hY : y≤1)
    (ht : 0<t) (hu : 0<u) (hs : t+u=1) (eq : t*x+u*y=c) (h : c=0 ∨ c=1) : x=c := by
  rcases h with rfl|rfl
  · have := mul_nonneg hu.le hy
    by_contra hn;have := mul_pos ht (lt_of_le_of_ne hx (Ne.symm hn));linarith
  · have := mul_nonneg hu.le (sub_nonneg.mpr hY)
    by_contra hn;have := mul_pos ht (sub_pos.mpr (lt_of_le_of_ne hX hn));nlinarith

private lemma integral_extreme {M : Mat 3} (hm : M∈poly 3) (int : ∀ i j,M i j=0 ∨ M i j=1) :
    M∈(poly 3).extremePoints ℝ := by
  refine mem_extremePoints_iff_left.mpr ⟨hm,?_⟩
  rintro A hA B hB ⟨t,u,ht,hu,hs,e⟩
  ext i j;have h := congrArg (fun m : Mat 3 => m i j) e
  exact endpoint _ _ _ _ _ (hA.2.1 ..) (bounded hA ..) (hB.2.1 ..) (bounded hB ..) ht hu hs h (int i j)

private lemma triangle_extreme : model (.inr (.inr ()))∈(poly 3).extremePoints ℝ := by
  let V := model (.inr (.inr ()))
  refine mem_extremePoints_iff_left.mpr ⟨model_feasible _,?_⟩
  rintro A hA B hB ⟨t,u,ht,hu,hs,e⟩
  have eq (i j : Fin 3) : t*A i j+u*B i j=V i j := congrArg (fun m : Mat 3 => m i j) e
  have diag (i : Fin 3) : A i i=0 := by
    have v : V i i=0 := by simp [V,model,twice]
    exact (endpoint _ _ _ _ _ (hA.2.1 ..) (bounded hA ..) (hB.2.1 ..) (bounded hB ..)
      ht hu hs (eq i i) (Or.inl v)).trans v
  have rows (i : Fin 3) : row A i=1 := by
    have hh := Finset.sum_congr (s₁:= (univ : Finset (Fin 3))) rfl (fun j _ => eq i j)
    rw [sum_add_distrib,←mul_sum,←mul_sum] at hh
    have vr : row V i=1 := by rcases three_cases i with rfl|rfl|rfl <;> norm_num (config := {decide := true}) [row,Fin.sum_univ_three,V,model,twice]
    change t*row A i+u*row B i=row V i at hh;rw [vr] at hh
    exact endpoint _ _ _ _ _ (sum_nonneg (fun _ _ => hA.2.1 ..)) (hA.2.2 _)
      (sum_nonneg (fun _ _ => hB.2.1 ..)) (hB.2.2 _) ht hu hs hh (Or.inr rfl)
  have h0 := rows 0;have h1 := rows 1;have h2 := rows 2
  simp only [row,Fin.sum_univ_three,diag,hA.1 1 0,hA.1 2 0,hA.1 2 1] at h0 h1 h2
  ext i j;rcases three_cases i with rfl|rfl|rfl <;> rcases three_cases j with rfl|rfl|rfl <;> norm_num (config := {decide := true}) [model,twice] <;>
    first | apply diag | linarith [hA.1 1 0,hA.1 2 0,hA.1 2 1]

private lemma model_extreme (p : Pattern) : model p∈(poly 3).extremePoints ℝ := by
  rcases p with b|⟨e|u⟩
  · apply integral_extreme (model_feasible _)
    intro i j;dsimp [model,twice];split <;> norm_num
  · apply integral_extreme (model_feasible _)
    obtain ⟨k,b⟩ := e;intro i j;dsimp [model,twice];split <;> norm_num
  · cases u;exact triangle_extreme

theorem exact_three : vertexCount 3=15 := by
  have inj : Function.Injective model := by
    intro p q eq
    have test : ∀ p q : Pattern,(∀ i j,twice p i j=twice q i j) → p=q := by decide
    apply test;intro i j;have e := congrArg (fun m : Mat 3 => m i j) eq
    change (twice p i j:ℝ)/2=(twice q i j:ℝ)/2 at e
    exact_mod_cast (show (twice p i j:ℝ)=twice q i j by linarith)
  have e : (poly 3).extremePoints ℝ=Set.range model := by
    ext M;constructor
    · intro h;obtain ⟨p,rfl⟩ := classified h;exact ⟨p,rfl⟩
    · rintro ⟨p,rfl⟩;exact model_extreme p
  rw [vertexCount,e,Set.ncard_range_of_injective inj]
  simp [Pattern,Nat.card_eq_fintype_card,Fintype.card_sum,Fintype.card_prod]

private lemma zero_count : vertexCount 0=1 := by
  have h : (poly 0).extremePoints ℝ=Set.univ := by
    apply Set.eq_univ_of_forall;intro x
    refine mem_extremePoints_iff_left.mpr ⟨⟨fun i => i.elim0,fun i => i.elim0,fun i => i.elim0⟩,?_⟩
    intros;exact Subsingleton.elim _ _
  simp [vertexCount,h,Mat]

open PowerSeries
abbrev S := PowerSeries ℚ
noncomputable def egf : S := PowerSeries.mk fun n => (vertexCount n:ℚ)/n.factorial

/-- Plouffe's proposed logarithmic derivative, clearing its unit denominator,
would force 18 vertices already in dimension three. -/
theorem log_derivative_false :
    ¬(d⁄dX ℚ egf*(X-1)^2*(X+1)^2=(2+X+X^4+X^5-2*X^3-2*X^2)*egf) := by
  intro h
  let D := d⁄dX ℚ egf
  change D*(X-1)^2*(X+1)^2=(2+X+X^4+X^5-2*X^3-2*X^2)*egf at h
  rw [show D*(X-1)^2*(X+1)^2=D*X^4-(D*X^2+D*X^2)+D by ring,
    show (2+X+X^4+X^5-2*X^3-2*X^2)*egf=(egf+egf)+egf*X^1+egf*X^4+egf*X^5-
      (egf*X^3+egf*X^3)-(egf*X^2+egf*X^2) by ring] at h
  have c (n : ℕ) := congrArg (coeff n) h
  simp only [map_add,map_sub,coeff_mul_X_pow',D,coeff_derivative,egf,coeff_mk] at c
  have c0 := c 0;have c1 := c 1;have c2 := c 2
  norm_num [zero_count,exact_three,Nat.factorial] at c0 c1 c2
  linarith

end Conjectures.SubstochasticVertices
