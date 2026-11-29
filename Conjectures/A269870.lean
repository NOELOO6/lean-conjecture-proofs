/-
Coprimality with the number of odd divisors

How large can the difference between the two divisor-based counting functions be?

All terms of A046642 occur in A269870. Every extra term is a square or twice a square.
Consequently the difference in counts up to N is at most 2⌊√N⌋, and the two counting
proportions approach each other. Spiro proved that A046642 has a natural density in 1981,
so A269870 has that same density.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A269870.md
-/

module

public import Mathlib.Tactic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.Data.Nat.Factorization.Induction
public import Mathlib.Data.Nat.Sqrt

/-! # The density comparison of A269870 and A046642
-/

@[expose] public section
namespace Conjectures.OddDivisorCoprimality

def oddDivisors (n : Nat) := n.divisors.filter (fun d => d % 2 = 1)
def ordinary (N : Nat) := (Finset.Ioc 0 N).filter (fun n => n.Coprime n.divisors.card)
def oddOnly (N : Nat) := (Finset.Ioc 0 N).filter (fun n => n.Coprime (oddDivisors n).card)

open Filter Topology

private theorem odd_card_square (n : Nat) (hn : Odd n.divisors.card) :
    ∃ t : Nat, n=t^2 := by
  induction n using Nat.recOnPrimeCoprime with
  | zero => exact ⟨0,by norm_num⟩
  | prime_pow p k hp =>
    rw [← ArithmeticFunction.sigma_zero_apply,ArithmeticFunction.sigma_zero_apply_prime_pow hp] at hn
    obtain ⟨t,ht⟩ := hn
    exact ⟨p^t,by rw [show k=t*2 by omega,pow_mul]⟩
  | coprime a b _ _ cop ih jh =>
    rw [cop.card_divisors_mul, Nat.odd_mul] at hn
    obtain ⟨r,hr⟩ := ih hn.1
    obtain ⟨s,hs⟩ := jh hn.2
    exact ⟨r*s,by rw [hr,hs,mul_pow]⟩

private theorem odd_part_divisors (k m : Nat) (hm : Odd m) :
    oddDivisors (2^k*m)=m.divisors := by
  have nz : m≠0 := by rintro rfl; simp at hm
  ext d
  simp only [oddDivisors,Finset.mem_filter,Nat.mem_divisors]
  constructor
  · rintro ⟨⟨div,_⟩,odd⟩
    have cop : d.Coprime 2 := Nat.coprime_two_right.mpr (Nat.odd_iff.mpr odd)
    exact ⟨(cop.pow_right k).dvd_mul_left.mp div,nz⟩
  · rintro ⟨div,_⟩
    exact ⟨⟨div.trans (dvd_mul_left _ _),mul_ne_zero (pow_ne_zero _ (by decide)) nz⟩,
      Nat.odd_iff.mp ((hm.coprime_two_right.coprime_dvd_left div).odd_of_right)⟩

private theorem inclusion (N : Nat) : ordinary N ⊆ oddOnly N := by
  intro n hn
  obtain ⟨range,cop⟩ := Finset.mem_filter.mp hn
  have pos := (Finset.mem_Ioc.mp range).1
  obtain ⟨k,m,odd,rfl⟩ := Nat.exists_eq_two_pow_mul_odd pos.ne'
  apply Finset.mem_filter.mpr ⟨range,?_⟩
  rw [odd_part_divisors k m odd]
  rw [(odd.coprime_two_left.pow_left k).card_divisors_mul] at cop
  exact cop.coprime_dvd_right (dvd_mul_left _ _)

/-- Every extra term is a square or twice a square. -/
theorem difference_form (N n : Nat) (hn : n ∈ oddOnly N \ ordinary N) :
    ∃ r : Nat, n=r^2 ∨ n=2*r^2 := by
  obtain ⟨yes,no⟩ := Finset.mem_sdiff.mp hn
  obtain ⟨range,cop⟩ := Finset.mem_filter.mp yes
  have pos := (Finset.mem_Ioc.mp range).1
  obtain ⟨k,m,odd,rfl⟩ := Nat.exists_eq_two_pow_mul_odd pos.ne'
  rw [odd_part_divisors k m odd] at cop
  cases k with
  | zero =>
    exact False.elim (no (Finset.mem_filter.mpr ⟨range,by simpa using cop⟩))
  | succ k =>
    have dvd : 2 ∣ 2^(k+1)*m := dvd_mul_of_dvd_left (dvd_pow_self 2 (by omega)) _
    have om := (cop.coprime_dvd_left dvd).odd_of_left
    obtain ⟨r,hr⟩ := odd_card_square m om
    rcases Nat.mod_two_eq_zero_or_one (k+1) with parity|parity
    · use 2^((k+1)/2)*r
      left
      rw [hr,mul_pow,← pow_mul,show (k+1)/2*2=k+1 by omega]
    · use 2^((k+1)/2)*r
      right
      rw [hr,mul_pow,← pow_mul]
      have e : (k+1)/2*2+1=k+1 := by omega
      calc
        _ = 2^((k+1)/2*2+1)*r^2 := by rw [e]
        _ = _ := by rw [pow_succ]; ring

theorem count_bound (N : Nat) :
    (ordinary N).card ≤ (oddOnly N).card ∧ (oddOnly N).card ≤ (ordinary N).card+2*N.sqrt := by
  classical
  let roots := Finset.Ioc 0 N.sqrt
  have cover : oddOnly N \ ordinary N ⊆ roots.image (fun r => r^2) ∪ roots.image (fun r => 2*r^2) := by
    intro n hn
    have bounds := Finset.mem_Ioc.mp (Finset.mem_filter.mp (Finset.mem_sdiff.mp hn).1).1
    obtain ⟨r,eq|eq⟩ := difference_form N n hn
    · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨r,Finset.mem_Ioc.mpr
        ⟨by by_contra! h; simp [show r=0 by omega] at eq; omega,Nat.le_sqrt'.mpr (by omega)⟩,eq.symm⟩)
    · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨r,Finset.mem_Ioc.mpr
        ⟨by by_contra! h; simp [show r=0 by omega] at eq; omega,Nat.le_sqrt'.mpr (by omega)⟩,eq.symm⟩)
  have subset := inclusion N
  have h := (Finset.card_le_card cover).trans (Finset.card_union_le _ _)
  have lo := Finset.card_image_le (s:=roots) (f:=fun r => r^2)
  have hi := Finset.card_image_le (s:=roots) (f:=fun r => 2*r^2)
  have card : roots.card=N.sqrt := by simp [roots]
  have eq := Finset.card_sdiff_add_card_eq_card subset
  exact ⟨Finset.card_le_card subset,by omega⟩

/-- The two counting proportions differ by a quantity tending to zero. -/
theorem equal_density : Tendsto (fun N : Nat =>
    ((oddOnly N).card-(ordinary N).card : ℝ)/N) atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε pos
  obtain ⟨K,hK⟩ := exists_nat_gt (2/ε)
  have pK : 0 < K := by
    have hp : 0<(2:ℝ)/ε := by positivity
    exact_mod_cast (hp.trans hK)
  filter_upwards [eventually_ge_atTop (K^2)] with N hN
  have r := Nat.le_sqrt'.mpr hN
  have RN : 0 < (N:ℝ) := by exact_mod_cast (show 0<N by exact lt_of_lt_of_le (pow_pos pK 2) hN)
  have Rk : 2 < ε*(K:ℝ) := by linarith [(div_lt_iff₀ pos).mp hK]
  obtain ⟨lo,hi⟩ := count_bound N
  have dlo : ((ordinary N).card:ℝ) ≤ (oddOnly N).card := by exact_mod_cast lo
  have dhi : ((oddOnly N).card:ℝ) ≤ (ordinary N).card+2*(N.sqrt:ℝ) := by exact_mod_cast hi
  have sr : (N.sqrt:ℝ)^2 ≤ N := by exact_mod_cast Nat.sqrt_le' N
  have kr : (K:ℝ) ≤ N.sqrt := by exact_mod_cast r
  have root : (0:ℝ) < N.sqrt := by exact_mod_cast (show 0<N.sqrt by omega)
  rw [Real.dist_eq,sub_zero,abs_of_nonneg (div_nonneg (sub_nonneg.mpr dlo) RN.le),div_lt_iff₀ RN]
  nlinarith only [dhi,mul_lt_mul_of_pos_right (lt_of_lt_of_le Rk (mul_le_mul_of_nonneg_left kr pos.le)) root,
    mul_le_mul_of_nonneg_left sr pos.le]

theorem transfer (c : ℝ) (h : Tendsto (fun N : Nat => ((ordinary N).card:ℝ)/N) atTop (𝓝 c)) :
    Tendsto (fun N : Nat => ((oddOnly N).card:ℝ)/N) atTop (𝓝 c) := by
  simpa [sub_div,sub_add_cancel] using equal_density.add h

end Conjectures.OddDivisorCoprimality
