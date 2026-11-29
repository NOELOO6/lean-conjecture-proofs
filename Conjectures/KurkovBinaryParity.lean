module

public import Conjectures.KurkovPartitionOperators
public import Conjectures.KurkovPartitionConvolution

/-! # Binary partition numbers modulo four -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

theorem binary_succ (n : ℕ) : binary (n+1)=binary n+binary ((n+1)/2) := by
  let j := (n+1).log2+1
  have bound : n+1<2^j := Nat.lt_log2_self
  have big (x : ℕ) (hx : x≤n+1) : 2*x<2^(j+1+1) := by
    rw [pow_succ,pow_succ];omega
  rw [←ways_binary (j+1) (n+1) (big _ (by omega)),←ways_binary (j+1) n (big _ (by omega))]
  have pair (x : ℕ) : ways (j+1) (2*x)=pref (ways j) x := by simpa using ways_pair j x 0 (by decide)
  rw [pair,pair,pref,sum_range_succ];congr 1
  have ev (r : ℕ) (hr : r<2) : ways j (2*((n+1)/2)+r)=pref (ways (j-1)) ((n+1)/2) := by
    exact ways_pair _ _ _ hr
  have hb : 2*((n+1)/2)<2^(j+1) := by rw [pow_succ];omega
  rw [←ways_binary j _ hb]
  calc
    ways j (n+1)=ways j (2*((n+1)/2)+(n+1)%2) := by congr 1;omega
    _ = pref (ways (j-1)) _ := ev _ (by omega)
    _ = ways j (2*((n+1)/2)) := by simpa using (ev 0 (by decide)).symm

/-- An exact rational equality with integral quotient. -/
def congr4 (x : ℚ) (r : ℤ) := ∃ z : ℤ, x=4*(z:ℚ)+(r:ℚ)

theorem congr4_add {x y : ℚ} {r s : ℤ} (hx : congr4 x r) (hy : congr4 y s) :
    congr4 (x+y) (r+s) := by
  obtain ⟨a,ha⟩ := hx;obtain ⟨b,hb⟩ := hy
  refine ⟨a+b,?_⟩;push_cast;linarith

theorem congr4_change {x : ℚ} {r s : ℤ} (hx : congr4 x r) (hrs : r%4=s%4) : congr4 x s := by
  obtain ⟨a,ha⟩ := hx
  have he : r=4*(r/4-s/4)+s := by omega
  refine ⟨a+(r/4-s/4),?_⟩
  have hq := congrArg (fun z : ℤ => (z:ℚ)) he
  push_cast at hq ⊢
  linarith

/-- Equals one precisely when the binary valuation is even. -/
def good (n : ℕ) : ℕ := (n.factorization 2+1)%2

theorem good_odd (m : ℕ) : good (2*m+1)=1 := by
  simp [good,Nat.factorization_eq_zero_of_not_dvd (show ¬2∣2*m+1 by omega)]

theorem good_double (m : ℕ) (hm : 0<m) : good (2*m)+good m=1 := by
  simp only [good,Nat.factorization_mul (by decide : 2≠0) hm.ne',Finsupp.add_apply,
    Nat.Prime.factorization_self Nat.prime_two]
  omega

theorem binary_residue (n : ℕ) (hn : 0<n) : congr4 (binary n) (2*(good n:ℤ)) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h1 : n=1
    · subst n;exact ⟨0,by decide +kernel⟩
    let m := n/2
    have hm : 0<m := by dsimp [m];omega
    have lt : m<n := by dsimp [m];omega
    have gd := good_double m hm
    have gm : good m<2 := Nat.mod_lt _ (by decide : 0<2)
    by_cases ho : n%2=0
    · have en : n=2*m := by dsimp [m];omega
      have ep : 2*m=2*(m-1)+1+1 := by omega
      have prev := ih (2*(m-1)+1) (by omega) (by omega)
      rw [good_odd] at prev
      rw [en,ep,binary_succ,←ep,show 2*m/2=m by omega]
      apply congr4_change (congr4_add prev (ih m lt hm))
      omega
    · have en : n=2*m+1 := by dsimp [m];omega
      rw [en,good_odd,binary_succ,show (2*m+1)/2=m by omega]
      apply congr4_change (congr4_add (ih (2*m) (by omega) (by omega)) (ih m lt hm))
      omega

theorem good_shift (n k : ℕ) (hn : 0<n) :
    good (2^(n.log2+1)*k+n)=good n := by
  let a := n.factorization 2
  let u := n/2^a
  have ha : a≤n.log2 := valuation_le n hn.ne'
  have hu : 2^a*u=n := Nat.ordProj_mul_ordCompl_eq_self n 2
  have odd : ¬2∣u := Nat.not_dvd_ordCompl Nat.prime_two hn.ne'
  have uv : 0<u := Nat.pos_of_ne_zero (fun hz => odd (hz ▸ dvd_zero 2))
  let v := 2^(n.log2-a)*k
  have eqn : 2^(n.log2+1)*k+n=2^a*(2*v+u) := by
    dsimp [v];rw [Nat.mul_add,hu]
    have e : 2^a*(2*2^(n.log2-a))=2^(n.log2+1) := by
      rw [Nat.mul_comm 2 _,←pow_succ,←pow_add];congr 1;omega
    rw [←Nat.mul_assoc 2,←Nat.mul_assoc, e]
  rw [eqn]
  simp only [good,Nat.factorization_mul (by positivity : 2^a≠0) (by omega : 2*v+u≠0),
    Finsupp.add_apply,Nat.Prime.factorization_pow Nat.prime_two,Finsupp.single_eq_same,
    Nat.factorization_eq_zero_of_not_dvd (show ¬2∣2*v+u by omega),Nat.add_zero]
  rfl

end Conjectures.KurkovPartitions
