module

public import Conjectures.LozengeColumns
public import Mathlib.Algebra.Polynomial.BigOperators
public import Mathlib.Algebra.Group.ForwardDiff

/-! # Eventual polynomiality of every column

A translated orthant contributes a quadratic once the board contains
its corner. In the recurrence for column k+1 only the term from
column k can contribute to degree 2k+2. Its quadratic coefficient
is three, the number of orientations of the marked lozenge.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching Polynomial
noncomputable section

def quadPoly (s : ℕ) : ℚ[X] := (X-C ((s:ℚ)+1))*(X-C (s:ℚ))

def termsPoly : Terms → ℚ[X]
  | [] => 0
  | (a,c)::xs => C (c:ℚ)*quadPoly (boundSize a)+termsPoly xs

def threshold : Terms → ℕ
  | [] => 0
  | (a,_)::xs => max (boundSize a) (threshold xs)

theorem degree_quad (s : ℕ) : (quadPoly s).natDegree≤2 := by
  unfold quadPoly
  apply natDegree_mul_le.trans
  have h (c : ℚ) : (X-C c).natDegree≤1 := natDegree_sub_le .. |>.trans (by simp)
  exact Nat.add_le_add (h _) (h _)

theorem degree_terms (xs : Terms) : (termsPoly xs).natDegree≤2 := by
  induction xs with
  | nil => simp [termsPoly]
  | cons x xs ih =>
    rcases x with ⟨a,c⟩
    exact (natDegree_add_le ..).trans (max_le ((natDegree_C_mul_le ..).trans (degree_quad _)) ih)

theorem eval_terms (xs : Terms) (m : ℕ) (h : threshold xs≤m) :
    (termsPoly xs).eval ((m:ℚ)+2)=(termSum m xs:ℤ) := by
  induction xs with
  | nil => simp [termsPoly,termSum]
  | cons x xs ih =>
    rcases x with ⟨a,c⟩
    obtain ⟨ha,hh⟩ := max_le_iff.mp (show max (boundSize a) (threshold xs)≤m from h)
    simp only [termsPoly,termSum,eval_add,eval_mul,eval_C,ih hh,Int.cast_add,Int.cast_mul]
    rw [tri2_polynomial (by omega : boundSize a≤m+2)]
    simp only [quadPoly,eval_mul,eval_sub,eval_X,eval_C,Int.cast_mul,Int.cast_add,Int.cast_sub,Int.cast_natCast,Int.cast_ofNat,Int.cast_one]
    ring

theorem root_top : (termsPoly (rootTerms 0)).coeff 2=3 := by
  rw [FiveData.roots_0]
  simp [termsPoly,boundSize,quadPoly,sub_mul,mul_sub]

def topCoeff (k : ℕ) : ℚ := (3/2)^k/k.factorial

theorem top_succ (k : ℕ) : (2*((k+1:ℕ):ℚ))⁻¹*(3*topCoeff k)=topCoeff (k+1) := by
  have hk : (k.factorial:ℚ)≠0 := by positivity
  have hj : ((k:ℚ)+1)≠0 := by positivity
  simp only [topCoeff,Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ,pow_succ]
  field_simp

theorem qrecurrence (m k : ℕ) :
    2*((k+1:ℕ):ℚ)*qcount m (k+1)=
    ∑ j : Fin (k+1), (termSum m (rootTerms (k-j.val)):ℤ)*qcount m j.val := by
  rw [Fin.sum_univ_eq_sum_range (fun j => ((termSum m (rootTerms (k-j)):ℤ):ℚ)*qcount m j) (k+1)]
  unfold qcount
  exact_mod_cast doubled_count m k

theorem eventual_column (k : ℕ) : ∃ (P : ℚ[X]) (M : ℕ),
    P.natDegree≤2*k ∧ P.coeff (2*k)=topCoeff k ∧
    ∀ m≥M, qcount m k=P.eval ((m:ℚ)+2) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    cases k with
    | zero => exact ⟨1,0,by simp,by simp [topCoeff],fun m _ => by simp [qcount0]⟩
    | succ k =>
      have prev (j : Fin (k+1)) := ih j.val j.isLt
      choose P M deg coeff ev using prev
      let K (j : Fin (k+1)) := termsPoly (rootTerms (k-j.val))
      let B (j : Fin (k+1)) := max (M j) (threshold (rootTerms (k-j.val)))
      let top : Fin (k+1) := ⟨k,by omega⟩
      let s : ℚ := (2*((k+1:ℕ):ℚ))⁻¹
      let Q : ℚ[X] := ∑ j, K j*P j
      refine ⟨C s*Q, ∑ j, B j, ?_, ?_, ?_⟩
      · apply (natDegree_C_mul_le ..).trans
        apply natDegree_sum_le_of_forall_le
        intro j _
        have d := degree_terms (rootTerms (k-j.val))
        have hp := deg j
        have hj := j.isLt
        exact (natDegree_mul_le.trans (Nat.add_le_add d hp)).trans (by omega)
      · rw [coeff_C_mul]
        change s*(∑ j : Fin (k+1), K j*P j).coeff (2*(k+1))=_
        rw [finsetSum_coeff,sum_eq_single top]
        · have idx : 2*(k+1)=2+2*top.val := by dsimp [top]; omega
          rw [idx,coeff_mul_add_eq_of_natDegree_le (degree_terms _) (deg top),coeff]
          have ke : K top=termsPoly (rootTerms 0) := by simp [K,top]
          change s*((K top).coeff 2*topCoeff k)=_
          rw [ke,root_top]
          exact top_succ k
        · intro j _ jne
          have hj : j.val<k := by
            have hn : j.val≠top.val := fun h => jne (Fin.ext h)
            dsimp [top] at hn
            omega
          apply coeff_eq_zero_of_natDegree_lt
          exact (natDegree_mul_le.trans (Nat.add_le_add (degree_terms _) (deg j))).trans_lt (by omega)
        · simp
      · intro m hm
        have le (j : Fin (k+1)) : B j≤m := (single_le_sum (fun i _ => Nat.zero_le (B i)) (mem_univ j)).trans hm
        have ke (j : Fin (k+1)) : (K j).eval ((m:ℚ)+2)=(termSum m (rootTerms (k-j.val)):ℤ) :=
          eval_terms _ _ ((le_max_right ..).trans (le j))
        have pe (j : Fin (k+1)) : (P j).eval ((m:ℚ)+2)=qcount m j.val :=
          (ev j m ((le_max_left ..).trans (le j))).symm
        simp only [eval_mul,eval_C,Q,eval_finsetSum,ke,pe]
        rw [← qrecurrence]
        dsimp [s]
        have hn : (2*((k+1:ℕ):ℚ))≠0 := by positivity
        rw [←mul_assoc,inv_mul_cancel₀ hn,one_mul]

end
end Conjectures.Lozenge
