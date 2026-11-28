import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Ring

/-! # The two polynomial arrays of Peter Bala

The spacing d of the powers gives A340880 for d=1 and A340882 for d=2.
All identities before the finite-state argument hold over every commutative ring.
-/

namespace Conjectures.Bala
open Finset
variable {K : Type*} [CommRing K]

def height (d n : ℕ) := ∑ i ∈ range n, (d*i+1)

theorem height_succ (d n : ℕ) : height d (n+1)=height d n+(d*n+1) := sum_range_succ ..

theorem height_one (n : ℕ) : height 1 n = n*(n+1)/2 := by
  have h (m : ℕ) : 2*height 1 m=m*(m+1) := by
    induction m with
    | zero => simp [height]
    | succ m ih => rw [height_succ,Nat.mul_add,ih];ring
  rw [← h n, Nat.mul_div_cancel_left _ (by decide : 0<2)]

theorem height_two (n : ℕ) : height 2 n=n^2 := by
  induction n with
  | zero => simp [height]
  | succ n ih => rw [height_succ,ih];ring

def row (d : ℕ) (x : K) : ℕ → K
  | 0 => 0
  | n+1 => x^(height d n)+(x^(d*n)-1)*row d x n

def finiteRow (d : ℕ) (x : K) (n : ℕ) : K :=
  ∑ k ∈ range n, x^(height d k)*∏ j ∈ Ico (k+1) n, (x^(d*j)-1)

theorem finite_eq_row (d : ℕ) (x : K) (n : ℕ) : finiteRow d x n = row d x n := by
  induction n with
  | zero => simp [finiteRow,row]
  | succ n ih =>
    rw [finiteRow,sum_range_succ,Finset.Ico_self,prod_empty,mul_one,row,← ih,finiteRow,mul_sum,add_comm]
    congr 1
    apply sum_congr rfl
    intro k hk
    rw [prod_Ico_succ_top (mem_range.mp hk)]
    ring

theorem cast_row (d n : ℕ) (x : ℤ) (N : ℕ) :
    ((row d x n : ℤ) : ZMod N)=row d (x:ZMod N) n := by
  induction n with
  | zero => simp [row]
  | succ n ih => simp [row,ih]

private def state (d : ℕ) (x : K) (n : ℕ) : K × K × K :=
  (x^(d*n),x^(height d n),row d x n)

private def step (d : ℕ) (x : K) (s : K × K × K) : K × K × K :=
  (s.1*x^d,s.2.1*(s.1*x),s.2.1+(s.1-1)*s.2.2)

private theorem state_succ (d : ℕ) (x : K) (n : ℕ) :
    state d x (n+1)=step d x (state d x n) := by
  simp [state,step,row,height_succ,Nat.mul_succ,pow_add,pow_succ]

/-- There are only finitely many triples in a finite residue ring. Equal
triples produce the same future row values. -/
theorem eventually_periodic (d : ℕ) (q : ℤ) (N : ℕ) (hN : 0<N) :
    ∃ B P : ℕ, 0<P ∧ ∀ n≥B, row d (1+q) (n+P) ≡ row d (1+q) n [ZMOD (N:ℤ)] := by
  let : NeZero N := ⟨hN.ne'⟩
  let x : ZMod N := ((1+q:ℤ):ZMod N)
  obtain ⟨i,j,hne,he⟩ := Finite.exists_ne_map_eq_of_infinite (state d x)
  have extend {i j : ℕ} (he : state d x i=state d x j) (a : ℕ) :
      state d x (i+a)=state d x (j+a) := by
    induction a with
    | zero => simpa using he
    | succ a ih => rw [← Nat.add_assoc,← Nat.add_assoc,state_succ,state_succ,ih]
  have from_pair {i j : ℕ} (hij : i<j) (he : state d x i=state d x j) :
      ∃ B P : ℕ, 0<P ∧ ∀ n≥B, row d (1+q) (n+P) ≡ row d (1+q) n [ZMOD (N:ℤ)] := by
    refine ⟨i,j-i,by omega,?_⟩
    intro n hn
    have ht := congrArg (fun s : ZMod N × ZMod N × ZMod N => s.2.2) (extend he (n-i))
    simp only [state] at ht
    rw [show i+(n-i)=n by omega,show j+(n-i)=n+(j-i) by omega] at ht
    apply (ZMod.intCast_eq_intCast_iff ..).mp
    simpa only [cast_row] using ht.symm
  rcases lt_or_gt_of_ne hne with hij | hji
  · exact from_pair hij he
  · exact from_pair hji he.symm

end Conjectures.Bala
