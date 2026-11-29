import SuffixBounds
namespace Conjectures.LucasOdd
open scoped goldenRatio
noncomputable def wordVal : List Bool → ℝ
  | [] => 0
  | b::l => (if b then 1 else 0)+ψ*wordVal l

def noNeighbors : List Bool → Prop
  | [] | [_] => True
  | a::b::l => (a=false ∨ b=false) ∧ noNeighbors (b::l)

/-- Least significant digit first. Padding by omitted leading zeros is implicit. -/
def extraSuffix : List Bool → Bool
  | false::true::false::true::_ => true
  | false::true::false::false::l => extraSuffix l
  | _ => false

noncomputable def threshold : ℝ := -(1+Real.sqrt 5)/(2*Real.sqrt 5)
private theorem small_sqrt : (2.236:ℝ) < Real.sqrt 5 ∧ Real.sqrt 5 < 2.237 := by
  constructor
  · exact Real.lt_sqrt_of_sq_lt (by norm_num)
  · apply (Real.sqrt_lt (by norm_num) (by norm_num)).2; norm_num

private theorem all_bounds (w : List Bool) : -1 < wordVal w ∧ wordVal w < φ := by
  induction w with
  | nil => exact ⟨by norm_num [wordVal],Real.goldenRatio_pos⟩
  | cons b w h =>
    have lo:=mul_lt_mul_of_neg_left h.2 Real.goldenConj_neg
    have hi:=mul_lt_mul_of_neg_left h.1 Real.goldenConj_neg
    cases b <;> simp only [wordVal,Bool.false_eq_true,ite_false,ite_true,zero_add]
    all_goals constructor <;> nlinarith [Real.goldenRatio_mul_goldenConj,Real.goldenRatio_add_goldenConj,Real.goldenRatio_pos]

private theorem identities :
    ψ^2=ψ+1 ∧ ψ^3=2*ψ+1 ∧ ψ^4=3*ψ+2 ∧ ψ^5=5*ψ+3 ∧
    threshold=(ψ-3)/5 ∧ threshold=ψ+ψ^4*threshold := by
  have h:=Real.goldenConj_sq
  have h₂ : ψ^3=2*ψ+1 := by calc
    _=ψ^2*ψ := by ring
    _=_ := by rw [h]; nlinarith [h]
  have h₃ : ψ^4=3*ψ+2 := by calc
    _=ψ^3*ψ := by ring
    _=_ := by rw [h₂]; nlinarith [h]
  have h₄ : ψ^5=5*ψ+3 := by calc
    _=ψ^4*ψ := by ring
    _=_ := by rw [h₃]; nlinarith [h]
  have hE : threshold=(ψ-3)/5 := by
    unfold threshold Real.goldenConj
    have h5:=Real.sq_sqrt (by norm_num : 0 ≤ (5:ℝ))
    have hpos : 0 < Real.sqrt 5 := by linarith [small_sqrt.1]
    field_simp; nlinarith
  exact ⟨h,h₂,h₃,h₄,hE,by rw [hE,h₃]; nlinarith [h]⟩

/-- The periodic threshold is crossed exactly by words ending in 1010(0010)*. -/
theorem words_below (w : List Bool) (h : noNeighbors w) :
    wordVal w < threshold ↔ extraSuffix w=true := by
  obtain ⟨h2,h3,h4,h5,hE,hfix⟩:=identities
  have hq : (-0.619:ℝ) < ψ ∧ ψ < -0.618 := by
    unfold Real.goldenConj; constructor <;> linarith [small_sqrt.1,small_sqrt.2]
  have neg5 : ψ^5 < 0 := by rw [h5]; linarith [hq.2]
  have pos4 : 0 < ψ^4 := by rw [show (4:ℕ)=2+2 by decide,pow_add]; exact mul_pos (sq_pos_of_neg Real.goldenConj_neg) (sq_pos_of_neg Real.goldenConj_neg)
  induction w using extraSuffix.induct with
  | case1 w =>
    simp only [extraSuffix,Bool.true_eq,iff_true]
    have val : wordVal (false::true::false::true::w)=ψ+ψ^3+ψ^4*wordVal w := by simp [wordVal]; ring
    rw [val]
    cases w with
    | nil => simp [wordVal,h3,hE]; linarith [hq.2]
    | cons b w =>
      have hb : b=false := by simpa [noNeighbors] using h |>.2.2.2.1
      subst b
      have hi:=mul_lt_mul_of_neg_left (all_bounds w).1 neg5
      have term : ψ^4*wordVal (false::w)=ψ^5*wordVal w := by simp [wordVal]; ring
      rw [term,h3,hE]
      calc
        _ < ψ+(2*ψ+1)+ψ^5*(-1) := by linarith
        _ < _ := by rw [h5]; linarith [hq.1,hq.2]
  | case2 w ih =>
    have hv : wordVal (false::true::false::false::w)=ψ+ψ^4*wordVal w := by simp [wordVal]; ring
    have hw : noNeighbors w := by
      cases w with
      | nil => trivial
      | cons a w => exact h.2.2.2.2
    change wordVal (false::true::false::false::w) < threshold ↔ extraSuffix w=true
    refine Iff.trans ?_ (ih hw)
    rw [hv]
    conv_lhs => rhs; rw [hfix]
    constructor
    · intro hh; by_contra! H; linarith [mul_le_mul_of_nonneg_left H pos4.le]
    · intro hh; linarith [mul_lt_mul_of_pos_left hh pos4]
  | case3 w hw1 hw2 =>
    have hb : ¬wordVal w < threshold := by
      cases w with
      | nil => simp [wordVal,hE]; linarith [hq.1]
      | cons a w =>
        cases a with
        | true =>
          have hlow:=mul_lt_mul_of_neg_left (all_bounds w).2 Real.goldenConj_neg
          simp [wordVal,hE]; nlinarith [Real.goldenRatio_mul_goldenConj,hq.1]
        | false =>
          cases w with
          | nil => simp [wordVal,hE]; linarith [hq.1]
          | cons b w =>
            cases b with
            | false =>
              have term : wordVal (false::false::w)=ψ^2*wordVal w := by change 0+ψ*(0+ψ*wordVal w)=_; ring
              have hpos := sq_pos_of_neg Real.goldenConj_neg
              have lo:=mul_lt_mul_of_pos_left (all_bounds w).1 hpos
              rw [term,hE]
              have e : ψ^2*(-1)= -(ψ+1) := by rw [h2]; ring
              rw [e] at lo; linarith [hq.1,hq.2]
            | true =>
              cases w with
              | nil => simp [wordVal,hE]; linarith [hq.1]
              | cons c w =>
                cases c with
                | true => simp [noNeighbors] at h
                | false =>
                  cases w with
                  | nil => simp [wordVal,hE]; linarith [hq.1]
                  | cons d w =>
                    cases d
                    · exact (hw2 w rfl).elim
                    · exact (hw1 w rfl).elim
    constructor
    · intro hh; exact (hb hh).elim
    · intro hh
      rw [extraSuffix] at hh
      split at hh
      · exact (hw1 _ rfl).elim
      · exact (hw2 _ rfl).elim
      · contradiction
end Conjectures.LucasOdd
