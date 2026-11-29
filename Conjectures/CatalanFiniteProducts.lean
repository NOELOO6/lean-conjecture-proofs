module

public import Conjectures.CatalanDivisor
public import Conjectures.CatalanLogDerivative

/-! # Logarithmic derivatives of the finite positive-factor products

A term at k contributes k a(k)(H_k − 2H_{2k}), where H_k has
coefficient one in the positive multiples of k. Doubling cancels every
interior correction, leaving only terms beyond the truncation degree.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def product (a : ℕ → ℕ) : ℕ → Series
  | 0 => 1
  | k+1 => product a k*(1+X^(k+1))^(a (k+1))

def term (a : ℕ → ℕ) (k : ℕ) : Series := (k:Series)*(a k:ℕ)*harmonic k
def twiceTerm (k : ℕ) : Series := (2*k:ℕ)*(exponent k:ℕ)*harmonic (2*k)
def plusTerm (k : ℕ) : Series := (k:Series)*(exponent k:ℕ)*(harmonic k-2*harmonic (2*k))

def logPartial (n : ℕ) : Series := ∑ i∈range n,plusTerm (i+1)
def ordinary (n : ℕ) : Series := ∑ i∈range n,term necklace (i+1)
def extra (n : ℕ) : Series := ∑ i∈range n,twiceTerm (i+1)

theorem E_factor {k : ℕ} (hk : 0<k) : E ((1+(X:Series)^k)^(exponent k))=
    (1+X^k)^(exponent k)*plusTerm k := by
  have e : E (1+(X:Series)^k)=(k:Series)*X^k := by
    simpa [E,map_add,derivative_one] using E_Xpow k
  generalize h : exponent k=b
  unfold plusTerm
  rw [h]
  cases b with
  | zero => simp [E,derivative_one]
  | succ b =>
    rw [E_pow,e,Nat.succ_sub_one,pow_succ (1+X^k)]
    push_cast
    linear_combination -(k:Series)*(b+1)*(1+X^k)^b*plus_log hk

theorem product_diff (n : ℕ) : E (product exponent n)=product exponent n*logPartial n := by
  induction n with
  | zero => simp [product,logPartial,E,derivative_one]
  | succ n ih =>
    rw [product,E_mul,ih,E_factor (by omega),show logPartial (n+1)=logPartial n+plusTerm (n+1) by simp only [logPartial,sum_range_succ]]
    ring

theorem telescope (n : ℕ) : logPartial n+extra n=ordinary n+extra (n/2) := by
  induction n with
  | zero => simp [logPartial,extra,ordinary]
  | succ n ih =>
    rw [logPartial,extra,ordinary,sum_range_succ,sum_range_succ,sum_range_succ,← logPartial,
      ← extra,← ordinary]
    by_cases h : 2∣n+1
    · obtain ⟨j,hj⟩:=h
      have hj' : 0<j := by omega
      obtain ⟨i,rfl⟩:=Nat.exists_eq_succ_of_ne_zero hj'.ne'
      have h1 : (n+1)/2=i+1 := by omega
      have h0 : n/2=i := by omega
      rw [h0] at ih
      rw [h1,show extra (i+1)=extra i+twiceTerm (i+1) by simp only [extra,sum_range_succ],hj]
      unfold plusTerm term twiceTerm
      rw [exponent_twice (by omega : 0 < i+1)]
      push_cast
      linear_combination ih
    · have eq : (n+1)/2=n/2 := by omega
      rw [eq]
      unfold plusTerm term twiceTerm
      rw [exponent_odd h]
      push_cast
      linear_combination ih

theorem coeff_nat_mul (n k : ℕ) (f : Series) : coeff n ((k:Series)*f)=(k:ℚ)*coeff n f := by
  simpa only [map_natCast] using coeff_C_mul n f (k:ℚ)

theorem extra_coeff {n j : ℕ} (hj : j≤n) : coeff j (extra n)=coeff j (extra (n/2)) := by
  simp only [extra,map_sum]
  symm
  apply sum_subset (range_mono (Nat.div_le_self ..))
  intro i hi hni
  have H : j<2*(i+1) := by simp only [mem_range] at hi hni; omega
  unfold twiceTerm
  rw [mul_assoc,coeff_nat_mul,coeff_nat_mul,harmonic_coeff (by omega)]
  rw [if_neg (fun h => (Nat.not_dvd_of_pos_of_lt h.1 H) h.2)]
  ring

theorem term_coeff (a : ℕ → ℕ) (d n : ℕ) (hd : 0<d) (hn : 0<n) :
    coeff n (term a d)=if d∣n then ((d*a d:ℕ):ℚ) else 0 := by
  simp only [term,mul_assoc,coeff_nat_mul,harmonic_coeff hd,and_iff_right hn]
  split_ifs <;> push_cast <;> ring

theorem ordinary_coeff {j n : ℕ} (hj : 0<j) (hle : j≤n) :
    2*coeff j (ordinary n)=(j.centralBinom:ℚ) := by
  let f (d : ℕ) : ℚ := if d∣j then ((d*necklace d:ℕ):ℚ) else 0
  have q : (∑ i∈range n,f (i+1))=∑ i∈range (n+1),f i := by
    rw [sum_range_succ']; simp [f]
  have sub : j.divisors⊆range (n+1) := fun d h => mem_range.mpr (by
    have h':=Nat.le_of_dvd hj (Nat.dvd_of_mem_divisors h); omega)
  have sum : (∑ i∈range n,f (i+1))=∑ i∈j.divisors,((i*necklace i:ℕ):ℚ) := by
    rw [q,← sum_subset sub (f:=f) (fun d _ hd => if_neg (fun h => hd (Nat.mem_divisors.mpr ⟨h,hj.ne'⟩)))]
    exact sum_congr rfl fun d hd => if_pos (Nat.dvd_of_mem_divisors hd)
  simp only [ordinary,map_sum,term_coeff _ _ _ (Nat.succ_pos _) hj]
  rw [show (∑ i∈range n,if i+1∣j then (((i+1)*necklace (i+1):ℕ):ℚ) else 0)=_ from sum]
  exact_mod_cast necklace_sum hj

theorem log_coeff {j n : ℕ} (hle : j≤n) : 2*coeff j (logPartial n)=coeff j catLog := by
  have h:=congrArg (coeff j) (telescope n)
  simp only [map_add,extra_coeff hle] at h
  have eq:=add_right_cancel h
  rw [eq,catLog_coeff]
  by_cases h0 : j=0
  · subst j
    simp only [ordinary,map_sum,term,mul_assoc,coeff_nat_mul,harmonic_coeff (Nat.succ_pos _)]
    simp
  · rw [if_neg h0]
    exact ordinary_coeff (by omega) hle

end
end Conjectures.CatalanDivisibility
