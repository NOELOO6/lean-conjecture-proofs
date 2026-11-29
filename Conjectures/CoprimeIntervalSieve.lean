module

public import Mathlib.Data.Nat.Squarefree
public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! # An elementary uniform bound for gaps between residues coprime to a modulus -/
@[expose] public section
namespace Conjectures.CoprimeGaps
open Finset
noncomputable section

def mark (p : Prop) [Decidable p] : ℝ := if p then 1 else 0

def block (s t l : ℕ) : ℝ := ∑ i∈range l,mark ((t+i+1).Coprime s)

def rad (T : Finset ℕ) : ℕ := ∏ p∈T,p

private theorem prime_prod_test {S T : Finset ℕ} (hs : ∀ p∈S,Nat.Prime p) (ht : T ⊆ S)
    (n : ℕ) (hn : n≠0) : rad T ∣ n ↔ ∀ p∈T,p ∣ n := by
  constructor
  · intro h p hp
    exact (dvd_prod_of_mem id hp).trans h
  · intro h
    have inc : T⊆n.primeFactors := fun p hp => Nat.mem_primeFactors.mpr ⟨hs p (ht hp),h p hp,hn⟩
    exact (prod_dvd_prod_of_subset _ _ _ inc).trans n.prod_primeFactors_dvd

theorem indicator (s n : ℕ) (hs : s≠0) (hn : n≠0) :
    mark (n.Coprime s)=∑ T∈s.primeFactors.powerset,(-1:ℝ)^T.card * mark (rad T ∣ n) := by
  classical
  have e : mark (n.Coprime s)=∏ p∈s.primeFactors,(1 + - mark (p∣n)) := by
    by_cases h : n.Coprime s
    · have each (p : ℕ) (hp : p∈s.primeFactors) : ¬p∣n := fun hd =>
        Nat.Prime.not_coprime_iff_dvd.mpr ⟨p,Nat.prime_of_mem_primeFactors hp,hd,Nat.dvd_of_mem_primeFactors hp⟩ h
      simp [mark,h,prod_congr rfl (fun p hp => by rw [if_neg (each p hp)];ring : ∀ p∈s.primeFactors,(1+ -(if p∣n then (1:ℝ) else 0))=1)]
    · obtain ⟨p,hp,hd,hsd⟩ := Nat.Prime.not_coprime_iff_dvd.mp h
      rw [mark,if_neg h,eq_comm]
      apply prod_eq_zero (Nat.mem_primeFactors.mpr ⟨hp,hsd,hs⟩)
      simp [mark,hd]
  rw [e,prod_one_add]
  apply sum_congr rfl
  intro T hT
  have test := prime_prod_test (S:=s.primeFactors) (fun _ => Nat.prime_of_mem_primeFactors)
    (mem_powerset.mp hT) n hn
  rw [prod_neg]
  by_cases d : rad T ∣ n
  · rw [show (∏ p∈T,mark (p∣n))=1 from prod_eq_one (fun p hp => by simp [mark,(test.mp d) p hp])]
    simp [mark,d]
  · obtain ⟨p,hp,nd⟩ : ∃ p∈T,¬p∣n := by simpa using not_forall.mp (fun h => d (test.mpr h))
    rw [prod_eq_zero hp (by simp [mark,nd])]
    simp [mark,d]

theorem multiples_prefix (d n : ℕ) : (∑ i∈range n,mark (d∣i+1))=(n/d:ℕ) := by
  rw [← Nat.card_multiples n d]
  simp [mark,Finset.sum_boole]

theorem multiples_block (d t l : ℕ) :
    (∑ i∈range l,mark (d∣t+i+1))=((t+l)/d:ℕ)-((t/d:ℕ):ℝ) := by
  have e := multiples_prefix d (t+l)
  rw [sum_range_add,multiples_prefix] at e
  linarith

theorem floor_error (d n : ℕ) (hd : 0<d) :
    0≤(n:ℝ)/d-(n/d:ℕ) ∧ (n:ℝ)/d-(n/d:ℕ)<1 := by
  have dp : (0:ℝ)<d := by exact_mod_cast hd
  constructor
  · apply sub_nonneg.mpr
    rw [le_div_iff₀ dp]
    exact_mod_cast Nat.div_mul_le_self n d
  · apply sub_lt_iff_lt_add.mpr
    rw [div_lt_iff₀ dp]
    rw [mul_comm,add_comm (1:ℝ)];exact_mod_cast (Nat.lt_mul_div_succ n hd)

def density (s : ℕ) : ℝ := ∏ p∈s.primeFactors,(1+ -(1/(p:ℝ)))

theorem density_expand (s : ℕ) :
    density s=∑ T∈s.primeFactors.powerset,(-1:ℝ)^T.card/(rad T:ℝ) := by
  rw [density,prod_one_add]
  apply sum_congr rfl
  intro T _
  simp [prod_neg,rad,prod_div_distrib,div_eq_mul_inv]

theorem block_error (s t l : ℕ) (hs : 0<s) :
    |block s t l-(l:ℝ)*density s| ≤ (2:ℝ)^s.primeFactors.card := by
  unfold block
  simp_rw [indicator s _ hs.ne' (Nat.succ_ne_zero _)]
  rw [sum_comm,density_expand,mul_sum,←sum_sub_distrib]
  calc
    _ ≤ ∑ T∈s.primeFactors.powerset, |(∑ i∈range l,(-1:ℝ)^T.card*mark (rad T ∣ t+i+1))-
          l*((-1:ℝ)^T.card/(rad T:ℝ))| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ _T∈s.primeFactors.powerset,(1:ℝ) := by
      apply sum_le_sum
      intro T hT
      have hd : 0<rad T := prod_pos fun p hp => (Nat.prime_of_mem_primeFactors (mem_powerset.mp hT hp)).pos
      have h₁ := floor_error (rad T) (t+l) hd
      have h₂ := floor_error (rad T) t hd
      rw [←mul_sum,multiples_block,show (l:ℝ)*((-1:ℝ)^T.card/(rad T:ℝ))=(-1:ℝ)^T.card*(l/(rad T:ℝ)) by ring,
        ←mul_sub,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]
      push_cast at h₁
      rw [add_div] at h₁
      exact abs_le.mpr ⟨by linarith,by linarith⟩
    _ = _ := by simp

end
end Conjectures.CoprimeGaps
