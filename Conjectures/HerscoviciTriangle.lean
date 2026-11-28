module

public import Conjectures.A336633

/-! # Identification with the numerical OEIS triangle

The indices in this file start at word length one. The insertion
histogram proves Herscovici's triangle recurrence. Grouping decorated
words by ascent count gives the OEIS row polynomials.
-/

@[expose] public section
namespace Conjectures.Herscovici
open Finset
noncomputable section

def frequency (n k : ℕ) := ∑ h : History n, if (ascents n h).card=k then 1 else 0

theorem histogram (n : ℕ) (f : ℕ → ℕ) :
    (∑ h : History (n+1), f (ascents (n+1) h).card)=
    ∑ h : History n, ((n+2+(ascents n h).card)*f (ascents n h).card+
      (2*n+2-(ascents n h).card)*f ((ascents n h).card+1)) := by
  change (∑ p : History n × Slot n, f (extend (ascents n p.1) p.2).card)=_
  rw [Fintype.sum_prod_type]
  simp_rw [insertion_sum _ f,nsmul_eq_mul,Nat.cast_id]

theorem frequency_base (k : ℕ) : frequency 0 k=(if k=0 then 1 else 0) := by
  change (∑ _ : Unit, (if (0 : ℕ)=k then 1 else 0))=_
  simp [eq_comm]

theorem frequency_zero (n : ℕ) : frequency (n+1) 0=(n+2)*frequency n 0 := by
  unfold frequency
  rw [histogram n (fun k => if k=0 then 1 else 0),mul_sum]
  apply sum_congr rfl
  intro h _
  by_cases e : (ascents n h).card=0 <;> simp [e]

theorem frequency_succ (n k : ℕ) : frequency (n+1) (k+1)=
    (n+3+k)*frequency n (k+1)+(2*n+2-k)*frequency n k := by
  unfold frequency
  rw [histogram n (fun j => if j=k+1 then 1 else 0),mul_sum,mul_sum,← sum_add_distrib]
  apply sum_congr rfl
  intro h _
  by_cases e : (ascents n h).card=k+1
  · simp [e]; omega
  · by_cases u : (ascents n h).card=k <;> simp [e,u]

theorem row_triangle (n : ℕ) :
    row n=∑ k ∈ range (n+1), (frequency n k : R)*parameter^k := by
  rw [← eval_state (RingHom.id R) parameter 0 rfl rfl n]
  simp only [RingHom.id_apply,stateSum,monomial,mul_zero,add_zero,one_pow,one_mul]
  simp only [frequency,Nat.cast_sum,Finset.sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro h _
  have hb : (ascents n h).card < n+1 := Nat.lt_succ_of_le (by simpa using (ascents n h).card_le_univ)
  simp [ite_mul,mem_range,hb]

#print axioms row_triangle
end
end Conjectures.Herscovici
