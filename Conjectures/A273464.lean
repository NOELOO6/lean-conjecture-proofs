/-
Counting lozenge tilings of a triangle

How many tilings of a triangular region use exactly five or six lozenges and otherwise
unit triangles?

Mathar’s 2019 paper conjectured explicit polynomials for the number of tilings of an
equilateral triangle with exactly five or six lozenges, with unit triangles filling all
remaining cells. Lean verifies both formulas, including their binomial forms, for every
side length n ≥ 3. For example, at n = 4 there are 630 tilings with five lozenges and 187
with six. The proof also recovers the four-lozenge formula previously proved by Dresden
and Sijaric.

Hadjicostas predicted that the difference of order 2k+1 vanishes and the difference of
order 2k equals the product of 6i+3 for i from 0 to k−1. Both identities hold eventually
in every column. The proposed starting indices fail for k = 3. At n = 8 the seventh
difference is 2. At n = 7 the sixth difference is 403, two below the predicted 405. The
polynomial for column k has degree 2k and leading coefficient (3/2)ᵏ/k!.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A273464.md
-/

module

public import Conjectures.LozengeEventual
public import Conjectures.LozengePaper

/-! # OEIS A273464 — lozenge tilings of an equilateral triangle

The fifth- and sixth-column formulas are Conjectures 1 and 2 of
R. J. Mathar, "Lozenge tilings of the equilateral triangle" (2019).
The fourth-column formula was previously proved by Dresden and Sijaric.
Hadjicostas's two universal difference formulas fail at their first
permitted board sizes for column three. Both formulas hold eventually
in every column, with the predicted sextuple-factorial constant.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching Polynomial
noncomputable section

def sideBoard : ℕ → Finset (Edge Vtx)
  | 0 => ∅
  | 1 => ∅
  | m+2 => board m

def tilings (n k : ℕ) : ℚ := (count (sideBoard n) k : ℤ)

theorem tilings_card (n k : ℕ) :
    tilings n k=(((family (sideBoard n)).filter fun s => s.card=k).card:ℚ) := by
  classical
  unfold tilings count
  rw [←sum_filter]
  simp

theorem tilings_shift (m k : ℕ) : tilings (m+2) k=qcount m k := rfl

theorem four (n : ℕ) (h : 2≤n) : tilings n 4=poly4 n := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le' h
  simpa only [tilings_shift,Nat.cast_add,Nat.cast_ofNat] using qcount4 m

theorem five (n : ℕ) (h : 3≤n) : tilings n 5=poly5 n := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le' (by omega : 2≤n)
  simpa only [tilings_shift,Nat.cast_add,Nat.cast_ofNat] using qcount5 m (by omega)

theorem six (n : ℕ) (h : 3≤n) : tilings n 6=poly6 n := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le' (by omega : 2≤n)
  simpa only [tilings_shift,Nat.cast_add,Nat.cast_ofNat] using qcount6 m (by omega)

def backDiff (k d n : ℕ) : ℚ := ∑ s∈range (d+1), (-1:ℚ)^s*d.choose s*tilings (n-s) k

def sextuple (k : ℕ) : ℚ := ∏ i∈range k, (6*(i:ℚ)+3)

theorem top_factorial (k : ℕ) : topCoeff k*((2*k).factorial:ℚ)=sextuple k := by
  induction k with
  | zero => simp [topCoeff,sextuple]
  | succ k ih =>
    rw [←top_succ,show 2*(k+1)=2*k+1+1 by omega,Nat.factorial_succ,Nat.factorial_succ]
    simp only [Nat.cast_mul,Nat.cast_succ,Nat.cast_ofNat,sextuple,prod_range_succ] at *
    rw [← ih]
    have h : (k:ℚ)+1≠0 := by positivity
    field_simp
    <;> ring

theorem polynomial_column (k : ℕ) : ∃ (P : ℚ[X]) (N : ℕ),
    P.natDegree=2*k ∧ P.leadingCoeff=topCoeff k ∧ ∀ n≥N, tilings n k=P.eval (n:ℚ) := by
  obtain ⟨P,M,deg,cf,ev⟩ := eventual_column k
  have nz : topCoeff k≠0 := by unfold topCoeff; positivity
  have exactDeg : P.natDegree=2*k := le_antisymm deg (by
    by_contra! lt
    exact nz (cf.symm.trans (coeff_eq_zero_of_natDegree_lt lt)))
  refine ⟨P,M+2,exactDeg,?_,?_⟩
  · simpa only [←exactDeg,coeff_natDegree] using cf
  · intro n hn
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le' (by omega : 2≤n)
    simpa only [tilings_shift,Nat.cast_add,Nat.cast_ofNat] using ev m (by omega)

theorem backDiff_eq_poly (k d n N : ℕ) (P : ℚ[X]) (hn : N+d≤n)
    (h : ∀ i≥N, tilings i k=P.eval (i:ℚ)) :
    backDiff k d n=(fwdDiff (1:ℚ))^[d] P.eval ((n-d:ℕ):ℚ) := by
  rw [fwdDiff_iter_eq_sum_shift,backDiff,←sum_range_reflect
    (fun s => (-1:ℚ)^s*d.choose s*tilings (n-s) k) (d+1)]
  simp only [Nat.add_sub_cancel]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  have he : n-(d-i)=n-d+i := by omega
  rw [he,h _ (by omega),Nat.choose_symm (by omega : i≤d)]
  push_cast
  simp [zsmul_eq_mul]

theorem eventual_differences (k : ℕ) : ∃ N, ∀ n≥N,
    backDiff k (2*k+1) n=0 ∧ backDiff k (2*k) n=sextuple k := by
  obtain ⟨P,M,hd,hl,h⟩ := polynomial_column k
  refine ⟨M+2*k+1,fun n hn => ⟨?_,?_⟩⟩
  · rw [backDiff_eq_poly k _ n M P (by omega) h,←hd,P.fwdDiff_iter_degree_add_one_eq_zero]
    rfl
  · rw [backDiff_eq_poly k _ n M P (by omega) h,←hd,P.fwdDiff_iter_degree_eq_factorial]
    change P.leadingCoeff*(P.natDegree.factorial:ℚ)=_
    rw [hl,hd,top_factorial]

theorem unit_triangle (k : ℕ) : tilings 1 k=if k=0 then 1 else 0 := by
  classical
  have hb : family (∅ : Finset (Edge Vtx))={∅} := by
    ext s
    simp only [mem_family,subset_empty,mem_singleton]
    exact ⟨And.left,fun eq => ⟨eq,eq ▸ (by simp [legal])⟩⟩
  rw [tilings]
  change ((count (∅ : Finset (Edge Vtx)) k:ℤ):ℚ)=_
  unfold count
  rw [hb,sum_singleton,card_empty]
  by_cases h : k=0 <;> simp [h,eq_comm]

theorem col3_literal (m : ℕ) : tilings (m+2) 3=poly3 ((m:ℚ)+2) := qcount3 m

theorem third_column_exceptions : backDiff 3 7 8=2 ∧ backDiff 3 6 7=403 ∧ sextuple 3=405 := by
  have tab (n : ℕ) (hn : 2≤n) : tilings n 3=poly3 n := by
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le' hn
    simpa only [Nat.cast_add,Nat.cast_ofNat] using col3_literal m
  norm_num [backDiff,sextuple,sum_range_succ,prod_range_succ,Nat.choose,unit_triangle,
    tab 2 (by decide),tab 3 (by decide),tab 4 (by decide),tab 5 (by decide),
    tab 6 (by decide),tab 7 (by decide),tab 8 (by decide),poly3]

theorem maximum_bound (m : ℕ) {s : Finset (Edge Vtx)} (hs : s∈family (board m)) :
    s.card≤(bases m).card := by
  obtain ⟨sub,leg⟩ := mem_family.mp hs
  apply card_le_card_of_injOn (fun e : Edge Vtx => e.1.2)
  · intro e he
    obtain ⟨p,hp,i,rfl⟩ := mem_board.mp (sub he)
    exact hp
  · intro e he f hf eq
    by_contra ne
    obtain ⟨p,_,i,rfl⟩ := mem_board.mp (sub he)
    obtain ⟨q,_,j,rfl⟩ := mem_board.mp (sub hf)
    exact (leg _ he _ hf ne).1 (Or.inl (Prod.ext rfl eq.symm))

theorem maximum_attained (m : ℕ) : ∃ s∈family (board m), s.card=(bases m).card := by
  let f (p : Pos) := edge p 0
  have inj : Function.Injective f := fun _ _ h => congrArg (fun e : Edge Vtx => e.1.2) h
  refine ⟨(bases m).image f,mem_family.mpr ⟨?_,?_⟩,card_image_of_injective _ inj⟩
  · intro e he
    obtain ⟨p,hp,rfl⟩ := mem_image.mp he
    exact mem_board.mpr ⟨p,hp,0,rfl⟩
  · rintro e he g hg ne
    obtain ⟨p,_,rfl⟩ := mem_image.mp he
    obtain ⟨q,_,rfl⟩ := mem_image.mp hg
    have h : p≠q := fun e => ne (congrArg f e)
    simp [f,edge,apart,touches,h,Ne.symm h]

end
end Conjectures.Lozenge
