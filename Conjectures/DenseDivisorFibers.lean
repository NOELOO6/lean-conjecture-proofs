module

public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Tactic

/-! # Dyadic fibers lie wholly in a single two-dense divisor block -/
@[expose] public section
namespace Conjectures.DenseDivisors
open Finset

/-- A gap is an adjacent pair of divisors with ratio strictly greater than two. -/
def cuts (n : ℕ) := (n.divisors ×ˢ n.divisors).filter fun p =>
  2*p.1<p.2 ∧ ∀ e∈n.divisors, e≤p.1 ∨ p.2≤e

def rank (n x : ℕ) := 1+((cuts n).filter (fun p => p.2≤x)).card

def oddDiv (n : ℕ) := n.divisors.filter fun d => ¬2∣d

def scale (n : ℕ) := 2^(n.factorization 2+1)-1

theorem rank_double (n d : ℕ) (hd : d∈n.divisors) : rank n (2*d)=rank n d := by
  unfold rank;congr 2;ext p
  simp only [mem_filter]
  constructor
  · rintro ⟨hp,h⟩
    have hc := (mem_filter.mp hp).2
    rcases hc.2 d hd with hle|hge
    · exact ⟨hp,by omega⟩
    · exact ⟨hp,hge⟩
  · rintro ⟨hp,h⟩;exact ⟨hp,by omega⟩

theorem scaled_mem (n d j : ℕ) (hd : d∈oddDiv n) (hj : j≤n.factorization 2) :
    2^j*d∈n.divisors := by
  have h := mem_filter.mp hd
  have hm := Nat.mem_divisors.mp h.1
  exact Nat.mem_divisors.mpr ⟨(Nat.ordProj_mul_ordCompl_eq_self n 2) ▸
    Nat.mul_dvd_mul (pow_dvd_pow 2 hj) (Nat.dvd_ordCompl_of_dvd_not_dvd hm.1 h.2),hm.2⟩

theorem rank_pow (n d j : ℕ) (hd : d∈oddDiv n) (hj : j≤n.factorization 2) :
    rank n (2^j*d)=rank n d := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ',Nat.mul_assoc,rank_double n _ (scaled_mem n d j hd (by omega)),ih (by omega)]

theorem split_divisors (n : ℕ) (hn : n≠0) (f : ℕ → ℕ) :
    (∑ x∈n.divisors,f x)=∑ d∈oddDiv n,∑ j∈range (n.factorization 2+1),f (2^j*d) := by
  rw [←sum_product']
  refine sum_bij' (fun x _ => (x/2^(x.factorization 2),x.factorization 2))
    (fun p _ => 2^p.2*p.1) ?_ ?_ ?_ ?_ ?_
  · intro x hx
    have hd := (Nat.mem_divisors.mp hx).1
    have hp := Nat.pos_of_mem_divisors hx
    change (x/2^(x.factorization 2),x.factorization 2)∈oddDiv n ×ˢ range (n.factorization 2+1)
    unfold oddDiv
    refine mem_product.mpr ⟨mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨(Nat.ordCompl_dvd x 2).trans hd,hn⟩,
      Nat.not_dvd_ordCompl Nat.prime_two hp.ne'⟩,mem_range.mpr ?_⟩
    exact Nat.lt_succ_of_le ((Nat.factorization_le_iff_dvd hp.ne' hn).mpr hd 2)
  · rintro ⟨d,j⟩ h;exact scaled_mem n d j (mem_product.mp h).1
      (Nat.le_of_lt_succ (mem_range.mp (mem_product.mp h).2))
  · intro x _;exact Nat.ordProj_mul_ordCompl_eq_self x 2
  · rintro ⟨d,j⟩ h
    have hd := mem_filter.mp (mem_product.mp h).1
    have hp := Nat.pos_of_mem_divisors hd.1
    have ex : (2^j*d).factorization 2=j := by
      rw [Nat.factorization_mul (by positivity) hp.ne',Finsupp.add_apply,Nat.prime_two.factorization_pow,
        Finsupp.single_eq_same,Nat.factorization_eq_zero_of_not_dvd hd.2,Nat.add_zero]
    exact Prod.ext (Nat.ordCompl_pow_mul_of_not_dvd j Nat.prime_two hd.2) ex
  · intro x _;exact congrArg f (Nat.ordProj_mul_ordCompl_eq_self x 2).symm

theorem sum_powers (a : ℕ) : (∑ j∈range (a+1),2^j)=2^(a+1)-1 := by
  induction a with
  | zero => decide
  | succ a ih =>
    rw [sum_range_succ,ih,pow_succ (n:=a+1)]
    have hp : 0<2^(a+1) := by positivity
    omega

theorem block_weight (n : ℕ) (hn : n≠0) (P : ℕ → Prop) [DecidablePred P] :
    (∑ d∈n.divisors,if P (rank n d) then d else 0)=
    scale n*∑ d∈oddDiv n,if P (rank n d) then d else 0 := by
  rw [split_divisors n hn,mul_sum]
  apply sum_congr rfl;intro d hd
  have eqn (j : ℕ) (hj : j∈range (n.factorization 2+1)) : (if P (rank n (2^j*d)) then 2^j*d else 0)=(if P (rank n d) then 2^j*d else 0) := by
    rw [rank_pow n d j hd (Nat.le_of_lt_succ (mem_range.mp hj))]
  rw [sum_congr rfl eqn]
  by_cases h : P (rank n d) <;> simp [h,←sum_mul,sum_powers,scale]

end Conjectures.DenseDivisors
