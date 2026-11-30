import Conjectures.GreedyOddFactors

namespace Conjectures.GreedyReciprocal

/-- Denominator of the remaining distance at step 15. -/
def seedDen : ℕ := 29707182251546484732330051742641208516065119792980965982393241917117259102624829625474696405819175864857712239861137448610204895307756550750172053868067482022465663116213160895538737385168224033696867289241069964777775

/-- A computable integer continuation, indexed from step 15. -/
def candidate : ℕ → ℕ
  | 0 => seedDen
  | n+1 => let D := candidate n; D + D^2 / gap (2*n+33) D

/-- At each step the power of two dividing the new gap already divides D squared. -/
def TwoPart : Prop :=
  ∀ n k : ℕ, 2^k ∣ gap (2*n+33) (candidate n) → 2^k ∣ (candidate n)^2

theorem explicit_next (n D : ℕ) (hD : 0 < D) (hs : 1-S n = 1/(D : ℚ))
    (hg : gap (2*(n+1)+1) D ∣ D^2) :
    1-S (n+1) = 1 / ((D+D^2/gap (2*(n+1)+1) D : ℕ) : ℚ) := by
  let u := gap (2*(n+1)+1) D
  have hu : 0<u := gap_pos _ _ (by omega)
  have hq : u * (D^2/u) = D^2 := Nat.mul_div_cancel' hg
  have hz : (u : ℚ) * ((D^2/u : ℕ) : ℚ) = (D : ℚ)^2 := by exact_mod_cast hq
  rw [S_step, residual_step (S n) _ D (by omega) hD hs]
  change (u : ℚ) / (D * (D+u)) = 1 / ((D+D^2/u : ℕ) : ℚ)
  push_cast only [Nat.cast_add]
  apply (div_eq_div_iff (by positivity) (by positivity)).2
  nlinarith only [hz]

theorem from_two_part (test : TwoPart) : ∀ t : ℕ, 15 ≤ t →
    ((S t).den : ℤ) - (S t).num = 1 := by
  have all (n : ℕ) : 0 < candidate n ∧ OddFactors (2*n+31) (candidate n) ∧
      1-S (15+n) = 1/((candidate n : ℕ) : ℚ) := by
    induction n with
    | zero =>
      refine ⟨by decide, ?_, ?_⟩
      · intro m hm hle
        change m ∣ seedDen
        change m ≤ 31 at hle
        interval_cases m <;> first | decide | norm_num [Nat.odd_iff] at hm
      · convert residual_15 using 1 <;> norm_num [candidate, seedDen]
    | succ n ih =>
      obtain ⟨hD,hod,hs⟩ := ih
      obtain ⟨hd,ho⟩ := odd_step n (candidate n) hod (test n)
      have c : 2*(15+n+1)+1 = 2*n+33 := by omega
      have hdd : gap (2*(15+n+1)+1) (candidate n) ∣ (candidate n)^2 := by rwa [c]
      refine ⟨Nat.add_pos_left hD _, ?_, ?_⟩
      · simpa only [show 2*(n+1)+31=2*n+33 by omega,candidate] using ho
      · have result := explicit_next (15+n) (candidate n) hD hs hdd
        rw [c] at result
        exact result
  intro t ht
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le ht
  exact num_gap_of_unit _ _ (all n).1 (all n).2.2

/-- These two statements concern first encounters with odd primes and with their higher powers. -/
def PrimeSteps : Prop := ∀ n : ℕ, (2*n+33).Prime →
  ∀ k : ℕ, 2^k ∣ gap (2*n+33) (candidate n) → 2^k ∣ (candidate n)^2

def PrimePowerSteps : Prop := ∀ n p e : ℕ, p.Prime → 2 ≤ e → 2*n+33=p^e →
  ∀ k : ℕ, 2^k ∣ gap (2*n+33) (candidate n) → 2^k ∣ (candidate n)^2

private theorem composite_dvd (n D : ℕ) (hD : 0 < D) (old : OddFactors (2*n+31) D)
    (hc : ¬ (2*n+33).Prime)
    (hp : ¬ ∃ p e : ℕ, p.Prime ∧ 2 ≤ e ∧ 2*n+33=p^e) : (2*n+33) ∣ D := by
  let c := 2*n+33
  have hcpos : 0<c := by dsimp [c]; omega
  have hodd : Odd c := ⟨n+16, by dsimp [c]; omega⟩
  apply (Nat.factorization_le_iff_dvd hcpos.ne' hD.ne').mp
  intro p
  by_cases pp : p.Prime
  · let e := c.factorization p
    have hd : p^e ∣ c := Nat.ordProj_dvd c p
    have hpo := hodd.of_dvd_nat hd
    have hle := Nat.le_of_dvd hcpos hd
    have hne : c ≠ p^e := by
      intro eq
      by_cases ez : e = 0
      · rw [ez, pow_zero] at eq
        dsimp [c] at eq
        omega
      by_cases eo : e = 1
      · rw [eo, pow_one] at eq
        apply hc
        change c.Prime
        rwa [eq]
      exact hp ⟨p,e,pp,by omega,eq⟩
    apply (pp.pow_dvd_iff_le_factorization hD.ne').1
    apply old _ hpo
    obtain ⟨j,hj⟩ := hpo
    dsimp [c] at hle hne
    omega
  · simp [Nat.factorization_eq_zero_of_not_prime _ pp]

theorem prime_reduction (first : PrimeSteps) (powers : PrimePowerSteps) :
    ∀ t : ℕ, 15 ≤ t → ((S t).den : ℤ) - (S t).num = 1 := by
  apply from_two_part
  have both (n : ℕ) : (0 < candidate n ∧ OddFactors (2*n+31) (candidate n)) ∧
      ∀ k : ℕ, 2^k ∣ gap (2*n+33) (candidate n) → 2^k ∣ (candidate n)^2 := by
    induction n with
    | zero =>
      refine ⟨⟨by decide, ?_⟩, ?_⟩
      · intro m hm hle
        change m ∣ seedDen
        change m ≤ 31 at hle
        interval_cases m <;> first | decide | norm_num [Nat.odd_iff] at hm
      · intro k hk
        change 2^k ∣ 33 at hk
        cases k with
        | zero => simp
        | succ k =>
          have h2 : 2 ∣ 33 := (dvd_pow_self 2 (Nat.succ_ne_zero k)).trans hk
          norm_num at h2
    | succ n ih =>
      have hD : 0 < candidate (n+1) := Nat.add_pos_left ih.1.1 _
      have old : OddFactors (2*(n+1)+31) (candidate (n+1)) := by
        simpa only [show 2*(n+1)+31=2*n+33 by omega,candidate] using
          (odd_step n _ ih.1.2 ih.2).2
      refine ⟨⟨hD,old⟩,?_⟩
      by_cases hc : (2*(n+1)+33).Prime
      · exact first (n+1) hc
      by_cases hp : ∃ p e : ℕ, p.Prime ∧ 2≤e ∧ 2*(n+1)+33=p^e
      · obtain ⟨p,e,hp,he,eq⟩ := hp
        exact powers _ p e hp he eq
      have hd := composite_dvd (n+1) _ hD old hc hp
      intro k hk
      rw [gap, Nat.mod_eq_zero_of_dvd hd, Nat.sub_zero] at hk
      exact hk.trans (hd.trans (by rw [pow_two]; exact dvd_mul_right _ _))
  exact fun n => (both n).2

#print axioms prime_reduction

#print axioms from_two_part

end Conjectures.GreedyReciprocal
