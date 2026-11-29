/-
Improper two-colorings of odd cycles under dihedral equivalence

Every binary edge coloring of an odd cycle is improper. A bound on orbit
sizes and an exact Burnside calculation on thirteen edges disprove both
proposed formulas under this convention.

Solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A131649.md
-/

module
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.Data.Fintype.Card
public import Mathlib.RingTheory.PowerSeries.Basic
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
@[expose] public section
namespace Conjectures.OddCycleColorings
open Finset DihedralGroup

/-- Index an edge by its initial vertex when traveling clockwise. -/
abbrev Color (n : ℕ) := ZMod n → Bool

def position {n : ℕ} : DihedralGroup n → ZMod n → ZMod n
  | r a, i => i+a
  | sr a, i => a-i

private lemma position_mul {n : ℕ} (g h : DihedralGroup n) (i : ZMod n) :
    position (g*h) i = position h (position g i) := by
  cases g <;> cases h <;> simp only [r_mul_r, r_mul_sr, sr_mul_r, sr_mul_sr, position] <;> abel

instance (n : ℕ) : MulAction (DihedralGroup n) (Color n) where
  smul g f i := f (position g i)
  one_smul f := by funext i;change f (i+0) = f i;rw [add_zero]
  mul_smul g h f := by funext i;change f (position (g*h) i) = f (position h (position g i));rw [position_mul]

abbrev Classes (n : ℕ) := Quotient (MulAction.orbitRel (DihedralGroup n) (Color n))
def Imp {n : ℕ} (f : Color n) : Prop := ∃ i, f i = f (i+1)

noncomputable def count (n : ℕ) : ℕ :=
  Set.ncard (Set.range fun f : {c : Color n // Imp c} => (Quotient.mk _ f.1 : Classes n))

/-- A cyclic binary word of odd length must contain equal neighboring colors. -/
theorem all_improper (n : ℕ) (hn : Odd n) (f : Color n) : Imp f := by
  by_contra h
  have step (i : ZMod n) : f (i+1) = !(f i) := by
    have he : f i ≠ f (i+1) := fun e => h ⟨i, e⟩
    cases a : f i <;> cases b : f (i+1) <;> simp_all
  have even (k : ℕ) : f ((2*k:ℕ):ZMod n) = f 0 := by
    induction k with
    | zero => simp
    | succ k ih => rw [show 2*(k+1) = 2*k+1+1 by omega];push_cast at ih ⊢;rw [step, step, Bool.not_not, ih]
  obtain ⟨k, e⟩ := hn
  have he : f ((n:ℕ):ZMod n) = !(f 0) := by
    have hc : ((n:ℕ):ZMod n) = ((2*k:ℕ):ZMod n)+1 := by
      exact_mod_cast congrArg (fun j : ℕ => (j:ZMod n)) e
    rw [hc, step, even]
  rw [ZMod.natCast_self] at he;cases hh : f 0 <;> simp [hh] at he

private lemma odd_count (n : ℕ) (hn : Odd n) : count n = Nat.card (Classes n) := by
  have e : Set.range (fun f : {c : Color n // Imp c} => (Quotient.mk _ f.1 : Classes n)) = Set.univ := by
    apply Set.eq_univ_of_forall;intro q;refine Quotient.inductionOn q ?_
    intro f;exact ⟨⟨f, all_improper n hn f⟩, rfl⟩
  rw [count, e, Set.ncard_univ]

private lemma size_bound (n : ℕ) [NeZero n] :
    2^n ≤ Nat.card (Classes n)*(2*n) := by
  classical
  let send (v : Classes n × DihedralGroup n) : Color n := v.2 • v.1.out
  have surj : Function.Surjective send := by
    intro f;let q : Classes n := Quotient.mk _ f
    have he : Quotient.mk _ f = Quotient.mk _ q.out := q.out_eq.symm
    obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.mp (Quotient.exact he)
    exact ⟨(q, g), hg⟩
  have h := Nat.card_le_card_of_surjective send surj
  simpa [Nat.card_prod, DihedralGroup.nat_card, DihedralGroup.card, Nat.card_eq_fintype_card, Color, ZMod.card] using h

noncomputable def seq (i : ℕ) := count (2*i+3)

theorem lower_bound (i : ℕ) : 2^(2*i+3) ≤ seq i*(2*(2*i+3)) := by
  have odd : Odd (2*i+3) := ⟨i+1, by omega⟩
  rw [seq, odd_count _ odd];exact size_bound _

theorem witness : 316 ≤ seq 5 ∧ (3*(8:ℤ)^2-17*8+26) = 82 := by
  have h := lower_bound 5;norm_num at h ⊢;omega

theorem quadratic_false : ¬∀ n : ℕ, 4 < n → (seq (n-3):ℤ) = 3*(n:ℤ)^2-17*n+26 := by
  intro h;have v := h 8 (by decide);have low := witness.1;norm_num at v;omega

open PowerSeries
abbrev S := PowerSeries ℤ
noncomputable def series : S := PowerSeries.mk fun i => (seq i:ℤ)

/-- The generating function displayed with the first data value as its constant term. -/
theorem gf_false : ¬(series*(X-1)^3 = 4*(X-1)^3+2*X*((X-2)^2*X-4)) := by
  intro h
  have d : series*(X-1)^3 = series*X^3-(series*X^2+series*X^2+series*X^2)+
      (series*X^1+series*X^1+series*X^1)-series := by ring
  have p : (4*(X-1)^3+2*X*((X-2)^2*X-4):S) =
      C (2:ℤ)*X^4-C (4:ℤ)*X^3-C (4:ℤ)*X^2+C (4:ℤ)*X^1-C (4:ℤ) := by norm_num;ring
  rw [d, p] at h
  have c (j : ℕ) := congrArg (coeff j) h
  simp only [map_add, map_sub, coeff_mul_X_pow', coeff_C_mul, coeff_X_pow, coeff_C, series, coeff_mk] at c
  have h0 := c 0;have h1 := c 1;have h2 := c 2;have h3 := c 3;have h4 := c 4;have h5 := c 5
  norm_num at h0 h1 h2 h3 h4 h5
  have := witness.1;omega

abbrev Z := ZMod 13

private def representative (a i : Z) : Z :=
  if i.val ≤ (a-i).val then i else a-i

private abbrev Axis (a : Z) := {i : Z // representative a i = i}

private theorem rep_id (a i : Z) : representative a (representative a i) = representative a i := by
  revert i a;decide

private theorem rep_flip (a i : Z) : representative a (a-i) = representative a i := by
  revert i a;decide

private theorem rep_card (a : Z) : Fintype.card (Axis a) = 7 := by
  revert a;decide

private def reflectionFixed (a : Z) :
    MulAction.fixedBy (Color 13) (sr a) ≃ (Axis a → Bool) where
  toFun f i := f.1 i.1
  invFun g := ⟨fun i => g ⟨representative a i, rep_id a i⟩, by
    funext i;change g ⟨representative a (a-i), _⟩ = g ⟨representative a i, _⟩
    congr 1;exact Subtype.ext (rep_flip a i)⟩
  left_inv f := by
    apply Subtype.ext;funext i;change f.1 (representative a i) = f.1 i
    have h := congrFun f.2 i
    change f.1 (a-i) = f.1 i at h
    unfold representative;split <;> first | rfl | exact h
  right_inv g := by
    funext i;change g ⟨representative a i.1, _⟩ = g i
    congr 1;exact Subtype.ext i.2

private def rotationFixed (a : Z) (ha : a ≠ 0) :
    MulAction.fixedBy (Color 13) (r a) ≃ Bool where
  toFun f := f.1 0
  invFun v := ⟨fun _ => v, rfl⟩
  left_inv f := by
    apply Subtype.ext;funext i
    have all (k : ℕ) : f.1 ((k:Z)*a) = f.1 0 := by
      induction k with
      | zero => simp
      | succ k ih =>
        rw [Nat.cast_succ, add_mul, one_mul]
        exact (congrFun f.2 ((k:Z)*a)).trans ih
    have generates : ∀ a : Z, a ≠ 0 → ∀ i : Z, ∃ k : Fin 13, (k.val:Z)*a = i := by decide
    obtain ⟨k, hk⟩ := generates a ha i
    exact (hk ▸ all k.val).symm
  right_inv _ := rfl

private def splitGroup : DihedralGroup 13 ≃ (Z ⊕ Z) where
  toFun | r a => .inl a | sr a => .inr a
  invFun | .inl a => r a | .inr a => sr a
  left_inv g := by cases g <;> rfl
  right_inv g := by cases g <;> rfl

/-- Burnside's lemma gives the exact sixth data value under dihedral symmetry. -/
theorem thirteen : seq 5 = 380 := by
  classical
  letI : Fintype (Classes 13) := Fintype.ofFinite _
  letI (g : DihedralGroup 13) : Fintype (MulAction.fixedBy (Color 13) g) := Fintype.ofFinite _
  let F (g : DihedralGroup 13) := Fintype.card (MulAction.fixedBy (Color 13) g)
  have idEq : MulAction.fixedBy (Color 13) (r (0:Z)) ≃ Color 13 :=
    { toFun := Subtype.val, invFun := fun f => ⟨f, one_smul _ _⟩, left_inv := fun _ => rfl, right_inv := fun _ => rfl }
  have rot (a : Z) : F (r a) = if a = 0 then 8192 else 2 := by
    by_cases h : a = 0
    · subst a;rw [if_pos rfl];change Fintype.card _ = _
      rw [Fintype.card_congr idEq];norm_num [Color, ZMod.card]
    · rw [if_neg h];exact (Fintype.card_congr (rotationFixed a h)).trans (by decide)
  have ref (a : Z) : F (sr a) = 128 := by
    change Fintype.card _ = _
    rw [Fintype.card_congr (reflectionFixed a), Fintype.card_fun, rep_card];decide
  have burn := MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group (DihedralGroup 13) (Color 13)
  change ∑ g, F g = Fintype.card (Classes 13)*Fintype.card (DihedralGroup 13) at burn
  have split : ∑ g, F g = (∑ a : Z, F (r a))+(∑ a : Z, F (sr a)) := by
    calc _ = ∑ z : Z ⊕ Z, F (splitGroup.symm z) := Fintype.sum_equiv splitGroup _ _ (fun _ => by simp)
         _ = _ := Fintype.sum_sum_type _
  rw [split] at burn
  simp_rw [rot, ref] at burn
  have rr : ∑ a : Z, (if a = 0 then 8192 else 2 : ℕ) = 8216 := by decide
  rw [rr] at burn
  simp [DihedralGroup.card, ZMod.card, Z] at burn
  change count 13 = 380
  rw [odd_count 13 (by decide), Nat.card_eq_fintype_card];omega

/-- A295089, the value of the three digits 3, 1, 3 in base n. -/
def palindrome (n : ℕ) : ℤ := 3*(n:ℤ)^2+n+3

/-- The two proposed polynomials would imply the cross-reference by algebra. -/
theorem shift_polynomials (n : ℕ) :
    palindrome n = (3*((n:ℤ)+3)^2-17*((n:ℤ)+3)+26)+1 := by
  unfold palindrome;ring

/-- At base 5 the quadratic is 83, whereas the dihedral count plus one is 381. -/
theorem shifted_counts : palindrome 5 = 83 ∧ (seq 5:ℤ)+1 = 381 := by
  rw [thirteen];norm_num [palindrome]

theorem shift_false : ¬∀ n : ℕ, 2 ≤ n → palindrome n = (seq n:ℤ)+1 := by
  intro h;have he := h 5 (by decide);rw [shifted_counts.1, shifted_counts.2] at he;norm_num at he

theorem palindrome_recurrence (n : ℕ) :
    palindrome (n+3) = 3*palindrome (n+2)-3*palindrome (n+1)+palindrome n := by
  unfold palindrome;push_cast;ring

noncomputable def palindromeSeries : S := PowerSeries.mk palindrome

theorem palindrome_gf : palindromeSeries*(1-X)^3 = 3-2*X+5*X^2 := by
  rw [show palindromeSeries*(1-X)^3 = palindromeSeries-
    (palindromeSeries*X^1+palindromeSeries*X^1+palindromeSeries*X^1)+
    (palindromeSeries*X^2+palindromeSeries*X^2+palindromeSeries*X^2)-palindromeSeries*X^3 by ring,
    show (3-2*X+5*X^2:S) = C (3:ℤ)-C (2:ℤ)*X^1+C (5:ℤ)*X^2 by norm_num]
  ext n
  simp only [map_add, map_sub, coeff_mul_X_pow', coeff_C_mul, coeff_X_pow, coeff_C, palindromeSeries, coeff_mk]
  by_cases h : n<3
  · interval_cases n <;> norm_num [palindrome]
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (by omega : 3 ≤ n)
    simp [show 1 ≤ 3+m by omega, show 2 ≤ 3+m by omega, show 3 ≤ 3+m by omega,
      show 3+m ≠ 0 by omega, show 3+m-1 ≠ 0 by omega, show 3+m-2 ≠ 0 by omega,
      show 3+m-1 = m+2 by omega, show 3+m-2 = m+1 by omega, show 3+m-3 = m by omega,
      palindrome];push_cast;ring

end Conjectures.OddCycleColorings
