module

public import Conjectures.StaircasePlacements
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.Data.Nat.PrimeFin

/-! # Prime exponents of the divisors of a superprimorial

The primes indexing the rows are taken in descending order. The largest
row capacity is therefore the exponent of two. Unique factorization
identifies the staircase vectors with actual natural-number divisors.
-/

@[expose] public section
namespace Conjectures.Superprimorial
open Finset
noncomputable section

def label {n : ℕ} (i : Fin (n+1)) := Nat.nth Nat.Prime (n-i.val)

theorem label_prime {n : ℕ} (i : Fin (n+1)) : (label i).Prime :=
  Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime _

theorem label_inj (n : ℕ) : Function.Injective (@label n) := by
  intro i j h
  have h' := (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective h
  apply Fin.ext
  change n-i.val=n-j.val at h'
  omega

theorem label_last (n : ℕ) : label (Fin.last n)=2 := by simp [label]

def encode {n : ℕ} (v : Fin (n+1) → ℕ) := ∏ i, label i ^ v i

def superprimorial (n : ℕ) := encode (n := n) Fin.val

theorem encode_ne {n : ℕ} (v : Fin (n+1) → ℕ) : encode v≠0 :=
  Finset.prod_ne_zero_iff.mpr (fun i _ => pow_ne_zero _ (label_prime i).ne_zero)

theorem encode_at {n : ℕ} (v : Fin (n+1) → ℕ) (i : Fin (n+1)) :
    (encode v).factorization (label i)=v i := by
  rw [encode,Nat.factorization_prod_apply (fun j _ => pow_ne_zero _ (label_prime j).ne_zero),
    Finset.sum_eq_single i]
  · exact Nat.factorization_pow_self (label_prime i)
  · intro j _ h
    simp [Nat.factorization_pow,(label_prime j).factorization,
      Ne.symm ((label_inj n).ne h)]
  · simp

theorem encode_outside {n p : ℕ} (v : Fin (n+1) → ℕ) (hp : ∀ i : Fin (n+1), label i≠p) :
    (encode v).factorization p=0 := by
  rw [encode,Nat.factorization_prod_apply (fun j _ => pow_ne_zero _ (label_prime j).ne_zero)]
  exact Finset.sum_eq_zero fun i _ => by
    simp [Nat.factorization_pow,(label_prime i).factorization,hp i]

def distinctMultiplicities (d : ℕ) : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → 0<d.factorization p →
    d.factorization p=d.factorization q → p=q

def Divisors (n k : ℕ) := {d : ℕ // d∣superprimorial n ∧ distinctMultiplicities d ∧
    ∃ m : ℕ, Odd m ∧ d=m*2^k}

theorem two_part {d k : ℕ} (hd : d≠0) :
    d.factorization 2=k ↔ ∃ m : ℕ, Odd m ∧ d=m*2^k := by
  constructor
  · intro h
    refine ⟨d / 2^d.factorization 2,(Nat.coprime_ordCompl Nat.prime_two hd).odd_of_left,?_⟩
    rw [← h,mul_comm]
    exact (Nat.ordProj_mul_ordCompl_eq_self d 2).symm
  · rintro ⟨m,hm,rfl⟩
    have hm0 : m≠0 := by rintro rfl; simp at hm
    have hm2 : ¬2∣m := Nat.prime_two.coprime_iff_not_dvd.mp hm.coprime_two_left
    rw [Nat.factorization_mul hm0 (pow_ne_zero _ (by decide)),Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd hm2,Nat.factorization_pow_self Nat.prime_two,zero_add]

theorem encode_dvd {n : ℕ} (v : Board n) : encode v.val ∣ superprimorial n := by
  apply Finset.prod_dvd_prod_of_dvd
  intro i _
  exact pow_dvd_pow _ (v.bounded i)

theorem encode_distinct {n : ℕ} (v : Board n) : distinctMultiplicities (encode v.val) := by
  intro p q _ _ hp he
  have hit (r : ℕ) (hr : 0<(encode v.val).factorization r) :
      ∃ i : Fin (n+1), label i=r := by
    by_contra! hn
    rw [encode_outside _ hn] at hr
    omega
  obtain ⟨i,rfl⟩ := hit p hp
  obtain ⟨j,rfl⟩ := hit q (he ▸ hp)
  rw [encode_at,encode_at] at he
  rw [encode_at] at hp
  exact congrArg label (v.unique i j hp.ne' he)

def toDivisor {n k : ℕ} (v : Exact n k) : Divisors n k := by
  refine ⟨encode v.1.val,encode_dvd _,encode_distinct _,(two_part (encode_ne _)).mp ?_⟩
  rw [← label_last n,encode_at]
  exact v.2

theorem divisor_ne {n k : ℕ} (d : Divisors n k) : d.1≠0 := by
  intro h
  have hd := d.2.1
  rw [h,Nat.zero_dvd] at hd
  exact encode_ne (n := n) Fin.val hd

def toVector {n k : ℕ} (d : Divisors n k) : Exact n k := by
  let v (i : Fin (n+1)) := d.1.factorization (label i)
  have hb : ∀ i, v i ≤ i.val := by
    intro i
    have h := (Nat.factorization_le_iff_dvd (divisor_ne d) (encode_ne (n := n) Fin.val)).mpr d.2.1
    exact (h (label i)).trans_eq (encode_at _ i)
  refine ⟨⟨v,hb,?_⟩,?_⟩
  · intro i j hi h
    exact label_inj n (d.2.2.1 _ _ (label_prime i) (label_prime j) (Nat.pos_of_ne_zero hi) h)
  · change d.1.factorization (label (Fin.last n))=k
    rw [label_last]
    exact (two_part (divisor_ne d)).mpr d.2.2.2

def divisorEquiv (n k : ℕ) : Exact n k ≃ Divisors n k where
  toFun := toDivisor
  invFun := toVector
  left_inv v := by
    apply Subtype.ext
    apply Placement.ext
    funext i
    exact encode_at _ i
  right_inv d := by
    apply Subtype.ext
    apply Nat.factorization_inj (encode_ne _) (divisor_ne d)
    ext p
    by_cases h : ∃ i : Fin (n+1), label i=p
    · obtain ⟨i,rfl⟩ := h
      exact encode_at _ i
    · push Not at h
      rw [encode_outside _ h]
      have hd := (Nat.factorization_le_iff_dvd (divisor_ne d) (encode_ne (n := n) Fin.val)).mpr d.2.1
      exact Nat.eq_zero_of_le_zero ((hd p).trans_eq (encode_outside _ h)) |>.symm

end
end Conjectures.Superprimorial
