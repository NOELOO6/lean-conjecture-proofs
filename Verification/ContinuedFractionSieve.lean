import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Range
import Mathlib.Tactic

/-! A periodic sieve for Benoit Cloitre's OEIS A336344. -/
namespace ContinuedFractionSieve

def cfLen (a b : ℕ) : ℕ :=
  match b with
  | 0 => 0
  | b+1 => cfLen (b+1) (a%(b+1)) + 1
termination_by b
decreasing_by exact Nat.mod_lt _ (Nat.succ_pos _)

def Has (n : ℕ) : Prop := ∃ k : ℕ, 1≤k ∧ k≤n ∧ Nat.gcd n k=1 ∧ cfLen (n^2) (k^2)=2*cfLen n k

theorem step (n k : ℕ) (hk : 0<k) : cfLen n k = cfLen k (n%k)+1 := by
  cases k with | zero => omega | succ k => rw [cfLen]

/-- A denominator witnesses every sufficiently large numerator in the same square-modulus class. -/
def good (k r : ℕ) : Bool := decide (Nat.gcd (r%k) k=1 ∧
    cfLen (k^2) ((r^2)%(k^2))+1 = 2*(cfLen k (r%k)+1))

theorem good_mod (k r : ℕ) : good k (r%(k^2)) = good k r := by
  have h₁ : (r%(k^2))%k = r%k := Nat.mod_mod_of_dvd _ (by simp [pow_two])
  have h₂ : ((r%(k^2))^2)%(k^2) = (r^2)%(k^2) := (Nat.mod_modEq r (k^2)).pow 2
  simp [good,h₁,h₂]

theorem realizes (k n : ℕ) (hk : 0<k) (hkn : k≤n) (h : good k n = true) : Has n := by
  simp only [good,decide_eq_true_eq] at h
  refine ⟨k,hk,hkn,?_,?_⟩
  · calc Nat.gcd n k = Nat.gcd k n := Nat.gcd_comm ..
         _ = Nat.gcd (n%k) k := Nat.gcd_rec ..
         _ = 1 := h.1
  · rw [step (n^2) (k^2) (by positivity), step n k hk]; exact h.2

/-- A list of denominator tests. Each modulus is the square of its denominator. -/
def period : List ℕ → ℕ
  | [] => 1
  | k::ks => k^2 * period ks

def misses (ks : List ℕ) (i : ℕ) : Bool := ks.all fun k => !(good k i)

def holes (ks : List ℕ) := (Finset.range (period ks)).filter fun i => misses ks i = true

def localBad (k : ℕ) := (Finset.range (k^2)).filter fun i => good k i = false

def bound : List ℕ → ℕ
  | [] => 1
  | k::ks => (localBad k).card * bound ks

def separated : List ℕ → Bool
  | [] => true
  | k::ks => decide (0<k ∧ (k^2).Coprime (period ks)) && separated ks

theorem dvd_period {k ks} (hk : k ∈ ks) : k^2 ∣ period ks := by
  induction ks with
  | nil => simp at hk
  | cons a as ih =>
    rcases List.mem_cons.mp hk with rfl | h
    · exact dvd_mul_right ..
    · exact dvd_mul_of_dvd_right (ih h) _

theorem period_pos {ks} (hs : separated ks = true) : 0 < period ks := by
  induction ks with
  | nil => decide
  | cons a as ih =>
    simp only [separated,Bool.and_eq_true,decide_eq_true_eq] at hs
    exact Nat.mul_pos (pow_pos hs.1.1 _) (ih hs.2)

theorem misses_period (ks : List ℕ) (i : ℕ) : misses ks (i%period ks) = misses ks i := by
  rw [Bool.eq_iff_iff]
  simp only [misses,List.all_eq_true,Bool.not_eq_true']
  have hh (k : ℕ) (hk : k ∈ ks) : good k (i % period ks) = good k i := by
    rw [← good_mod k (i%period ks), Nat.mod_mod_of_dvd _ (dvd_period hk), good_mod]
  constructor
  · intro h k hk; rw [← hh k hk]; exact h k hk
  · intro h k hk; rw [hh k hk]; exact h k hk

theorem holes_bound (ks : List ℕ) (sep : separated ks = true) : (holes ks).card ≤ bound ks := by
  induction ks with
  | nil => decide
  | cons k ks ih =>
    simp only [separated,Bool.and_eq_true,decide_eq_true_eq] at sep
    have hm : 0 < k^2 := pow_pos sep.1.1 _
    have ht := period_pos sep.2
    let dst := (localBad k) ×ˢ (holes ks)
    let code := fun i : ℕ => (i%(k^2),i%period ks)
    have maps : ∀ i ∈ holes (k::ks), code i ∈ dst := by
      intro i hi
      have h := (Finset.mem_filter.mp hi).2
      simp only [misses,List.all_cons,Bool.and_eq_true,Bool.not_eq_true'] at h
      apply Finset.mem_product.mpr
      constructor
      · exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ hm),by change good k (i%(k^2)) = false; rw [good_mod]; exact h.1⟩
      · exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ ht),by rw [misses_period]; exact h.2⟩
    have inj : Set.InjOn code (holes (k::ks) : Set ℕ) := by
      intro a ha b hb h
      have h₁ : a ≡ b [MOD k^2] := congrArg Prod.fst h
      have h₂ : a ≡ b [MOD period ks] := congrArg Prod.snd h
      have both := (Nat.modEq_and_modEq_iff_modEq_mul sep.1.2).mp ⟨h₁,h₂⟩
      exact both.eq_of_lt_of_lt (Finset.mem_range.mp (Finset.mem_filter.mp ha).1)
        (Finset.mem_range.mp (Finset.mem_filter.mp hb).1)
    calc
      (holes (k::ks)).card ≤ dst.card := Finset.card_le_card_of_injOn code maps inj
      _ = (localBad k).card * (holes ks).card := Finset.card_product ..
      _ ≤ bound (k::ks) := Nat.mul_le_mul_left _ (ih sep.2)

/-- Every complete period beyond the largest denominator contains at most `bound ks` exceptions. -/
theorem exceptions_per_block (ks : List ℕ) (sep : separated ks = true) (t : ℕ)
    (large : ∀ k ∈ ks, 0 < k ∧ k ≤ t*period ks) :
    Set.ncard {i : ℕ | i < period ks ∧ ¬ Has (t*period ks+i)} ≤ bound ks := by
  classical
  apply le_trans _ (holes_bound ks sep)
  rw [← Set.ncard_coe_finset]
  apply Set.ncard_le_ncard _ (Finset.finite_toSet _)
  intro i h
  refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr h.1,?_⟩
  have nope : misses ks (t*period ks+i) = true := by
    simp only [misses,List.all_eq_true,Bool.not_eq_true']
    intro k hk
    cases eq : good k (t*period ks+i) with
    | false => rfl
    | true => exact (h.2 (realizes _ _ (large k hk).1 (by have := (large k hk).2; omega) eq)).elim
  rwa [← misses_period, Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt h.1] at nope

/-- The same bound holds on every complete block in a progression with coprime stride. -/
theorem exceptions_in_progression (ks : List ℕ) (sep : separated ks = true)
    (a s : ℕ) (cop : (period ks).Coprime s) (large : ∀ k ∈ ks, 0 < k ∧ k ≤ a) :
    Set.ncard {i : ℕ | i < period ks ∧ ¬ Has (a+s*i)} ≤ bound ks := by
  classical
  let exceptions := (Finset.range (period ks)).filter fun i => ¬ Has (a+s*i)
  have hset : {i : ℕ | i < period ks ∧ ¬ Has (a+s*i)} = (exceptions : Set ℕ) := by
    ext; simp [exceptions]
  rw [hset,Set.ncard_coe_finset]
  apply le_trans _ (holes_bound ks sep)
  let code := fun i : ℕ => (a+s*i) % period ks
  apply Finset.card_le_card_of_injOn code
  · intro i hi
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ (period_pos sep)),?_⟩
    change misses ks ((a+s*i)%period ks) = true
    rw [misses_period]
    simp only [misses,List.all_eq_true,Bool.not_eq_true']
    intro k hk
    have hn := (Finset.mem_filter.mp hi).2
    cases eq : good k (a+s*i) with
    | false => rfl
    | true => exact (hn (realizes _ _ (large k hk).1 (by have := (large k hk).2; omega) eq)).elim
  · intro i hi j hj hij
    have h : a+s*i ≡ a+s*j [MOD period ks] := hij
    have h' := Nat.ModEq.cancel_left_of_coprime cop (Nat.ModEq.add_left_cancel' a h)
    exact h'.eq_of_lt_of_lt (Finset.mem_range.mp (Finset.mem_filter.mp hi).1)
      (Finset.mem_range.mp (Finset.mem_filter.mp hj).1)

/-- Quotient reconstruction as in chuyeow's first registered A336344 reduction. -/
private theorem terminal (a : ℕ) (ha : 2 ≤ a) :
    0 < 1 ∧ 1 < a ∧ Nat.gcd a 1 = 1 ∧ cfLen a 1 = 1 := by
  refine ⟨by decide, ha, Nat.gcd_one_right _, ?_⟩
  rw [cfLen, Nat.mod_one, cfLen]

private theorem prepend (q : ℕ) (hq : 0 < q) {a b l : ℕ}
    (h : 0 < b ∧ b < a ∧ Nat.gcd a b = 1 ∧ cfLen a b = l) :
    0 < a ∧ a < q*a+b ∧ Nat.gcd (q*a+b) a = 1 ∧ cfLen (q*a+b) a = l+1 := by
  obtain ⟨hb, hba, hg, hl⟩ := h
  have hm : (q*a+b) % a = b := by rw [Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt hba]
  refine ⟨by omega, by nlinarith [Nat.mul_le_mul_right a hq], ?_, ?_⟩
  · rw [Nat.gcd_comm, Nat.gcd_rec, hm, Nat.gcd_comm, hg]
  · rw [step _ _ (by omega),hm,hl]

private lemma from_chains {a b l u v d n k : ℕ}
    (hs : 0 < b ∧ b < a ∧ Nat.gcd a b = 1 ∧ cfLen a b = l)
    (hq : 0 < v ∧ v < u ∧ Nat.gcd u v = 1 ∧ cfLen u v = d)
    (ha : a = n) (hb : b = k) (hu : u = n^2) (hv : v = k^2) (hl : d = 2*l) : Has n := by
  subst a; subst b; subst u; subst v
  exact ⟨k,hs.1,hs.2.1.le,hs.2.2.1,by rw [hq.2.2.2,hs.2.2.2,hl]⟩

set_option maxHeartbeats 2000000 in
private theorem multiples_tail0 (t : ℕ) : Has (36450+29160*t) := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (3) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (449+360*t) (by omega) s2
  have s4 := prepend (4) (by omega) s3
  have s5 := prepend (1) (by omega) s4
  have s6 := prepend (1) (by omega) s5
  have u0 := terminal (13) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (44+36*t) (by omega) u2
  have u4 := prepend (2) (by omega) u3
  have u5 := prepend (12) (by omega) u4
  have u6 := prepend (4) (by omega) u5
  have u7 := prepend (4) (by omega) u6
  have u8 := prepend (5) (by omega) u7
  have u9 := prepend (1) (by omega) u8
  have u10 := prepend (4+4*t) (by omega) u9
  have u11 := prepend (6) (by omega) u10
  have u12 := prepend (4) (by omega) u11
  have u13 := prepend (3) (by omega) u12
  exact from_chains (n := (36450+29160*t)) (k := (20249+16200*t)) s6 u13 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init0_0 : Has 7290 := by
  have s0 := terminal (5) (by omega)
  have s1 := prepend (6) (by omega) s0
  have s2 := prepend (235) (by omega) s1
  have u0 := terminal (5) (by omega)
  have u1 := prepend (31) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (4) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (55300) (by omega) u4
  exact from_chains (n := 7290) (k := 31) s2 u5 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_2_mod_8_multiple_3645 (n : ℕ) (hn : 71 ≤ n) (hr : n % 8 = 2) (hd : 3645 ∣ n) : Has n := by
  by_cases h0 : n = 7290
  · rw [h0]; exact multiples_init0_0
  have hmod : n % 29160 = 7290 := by omega
  let t := (n - 36450) / 29160
  have he : n = 36450+29160*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail0 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail1 (t : ℕ) : Has (7750+4000*t) := by
  have s0 := terminal (6) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (1) (by omega) s2
  have s4 := prepend (38+20*t) (by omega) s3
  have s5 := prepend (10) (by omega) s4
  have u0 := terminal (5) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (7) (by omega) u1
  have u3 := prepend (1) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (30+16*t) (by omega) u4
  have u6 := prepend (2) (by omega) u5
  have u7 := prepend (3) (by omega) u6
  have u8 := prepend (13) (by omega) u7
  have u9 := prepend (1) (by omega) u8
  have u10 := prepend (1+1*t) (by omega) u9
  have u11 := prepend (100) (by omega) u10
  exact from_chains (n := (7750+4000*t)) (k := (773+400*t)) s5 u11 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init1_0 : Has 3750 := by
  have s0 := terminal (3) (by omega)
  have s1 := prepend (6) (by omega) s0
  have s2 := prepend (2) (by omega) s1
  have s3 := prepend (91) (by omega) s2
  have u0 := terminal (9) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (17) (by omega) u1
  have u3 := prepend (1) (by omega) u2
  have u4 := prepend (3) (by omega) u3
  have u5 := prepend (1) (by omega) u4
  have u6 := prepend (1) (by omega) u5
  have u7 := prepend (8365) (by omega) u6
  exact from_chains (n := 3750) (k := 41) s3 u7 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_6_mod_32_multiple_125 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 6) (hd : 125 ∣ n) : Has n := by
  by_cases h0 : n = 3750
  · rw [h0]; exact multiples_init1_0
  have hmod : n % 4000 = 3750 := by omega
  let t := (n - 7750) / 4000
  have he : n = 7750+4000*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail1 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail2 (t : ℕ) : Has (9990+4320*t) := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (2) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (1) (by omega) s2
  have s4 := prepend (138+60*t) (by omega) s3
  have s5 := prepend (5) (by omega) s4
  have s6 := prepend (1) (by omega) s5
  have u0 := terminal (5) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (1331+576*t) (by omega) u1
  have u3 := prepend (3) (by omega) u2
  have u4 := prepend (16) (by omega) u3
  have u5 := prepend (2) (by omega) u4
  have u6 := prepend (1) (by omega) u5
  have u7 := prepend (1+1*t) (by omega) u6
  have u8 := prepend (1) (by omega) u7
  have u9 := prepend (1) (by omega) u8
  have u10 := prepend (1) (by omega) u9
  have u11 := prepend (3) (by omega) u10
  have u12 := prepend (2) (by omega) u11
  have u13 := prepend (1) (by omega) u12
  exact from_chains (n := (9990+4320*t)) (k := (8327+3600*t)) s6 u13 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init2_0 : Has 1350 := by
  have s0 := terminal (3) (by omega)
  have s1 := prepend (2) (by omega) s0
  have s2 := prepend (2) (by omega) s1
  have s3 := prepend (79) (by omega) s2
  have u0 := terminal (2) (by omega)
  have u1 := prepend (3) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (1) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (2) (by omega) u4
  have u6 := prepend (4) (by omega) u5
  have u7 := prepend (6306) (by omega) u6
  exact from_chains (n := 1350) (k := 17) s3 u7 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init2_1 : Has 5670 := by
  have s0 := terminal (8) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (333) (by omega) s2
  have u0 := terminal (7) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (1) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (6) (by omega) u4
  have u6 := prepend (1) (by omega) u5
  have u7 := prepend (111241) (by omega) u6
  exact from_chains (n := 5670) (k := 17) s3 u7 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_6_mod_32_multiple_135 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 6) (hd : 135 ∣ n) : Has n := by
  by_cases h0 : n = 1350
  · rw [h0]; exact multiples_init2_0
  by_cases h1 : n = 5670
  · rw [h1]; exact multiples_init2_1
  have hmod : n % 4320 = 1350 := by omega
  let t := (n - 9990) / 4320
  have he : n = 9990+4320*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail2 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail3 (t : ℕ) : Has (14406+10976*t) := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (2) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (293+224*t) (by omega) s2
  have s4 := prepend (3) (by omega) s3
  have s5 := prepend (1) (by omega) s4
  have s6 := prepend (1) (by omega) s5
  have u0 := terminal (49) (by omega)
  have u1 := prepend (5+4*t) (by omega) u0
  have u2 := prepend (4) (by omega) u1
  have u3 := prepend (2) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (3) (by omega) u4
  have u6 := prepend (3) (by omega) u5
  have u7 := prepend (1) (by omega) u6
  have u8 := prepend (4) (by omega) u7
  have u9 := prepend (3) (by omega) u8
  have u10 := prepend (4+4*t) (by omega) u9
  have u11 := prepend (1) (by omega) u10
  have u12 := prepend (15) (by omega) u11
  have u13 := prepend (3) (by omega) u12
  exact from_chains (n := (14406+10976*t)) (k := (8231+6272*t)) s6 u13 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init3_0 : Has 3430 := by
  have s0 := terminal (3) (by omega)
  have s1 := prepend (3) (by omega) s0
  have s2 := prepend (3) (by omega) s1
  have s3 := prepend (1) (by omega) s2
  have s4 := prepend (79) (by omega) s3
  have u0 := terminal (2) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (5) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (3) (by omega) u4
  have u6 := prepend (2) (by omega) u5
  have u7 := prepend (5) (by omega) u6
  have u8 := prepend (1) (by omega) u7
  have u9 := prepend (6362) (by omega) u8
  exact from_chains (n := 3430) (k := 43) s4 u9 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_6_mod_32_multiple_343 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 6) (hd : 343 ∣ n) : Has n := by
  by_cases h0 : n = 3430
  · rw [h0]; exact multiples_init3_0
  have hmod : n % 10976 = 3430 := by omega
  let t := (n - 14406) / 10976
  have he : n = 14406+10976*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail3 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail4 (t : ℕ) : Has (171366+70304*t) := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (2) (by omega) s1
  have s3 := prepend (1) (by omega) s2
  have s4 := prepend (3) (by omega) s3
  have s5 := prepend (1) (by omega) s4
  have s6 := prepend (125+52*t) (by omega) s5
  have s7 := prepend (1) (by omega) s6
  have s8 := prepend (25) (by omega) s7
  have u0 := terminal (21) (by omega)
  have u1 := prepend (2) (by omega) u0
  have u2 := prepend (5) (by omega) u1
  have u3 := prepend (1) (by omega) u2
  have u4 := prepend (3) (by omega) u3
  have u5 := prepend (1) (by omega) u4
  have u6 := prepend (8+4*t) (by omega) u5
  have u7 := prepend (1) (by omega) u6
  have u8 := prepend (22) (by omega) u7
  have u9 := prepend (1) (by omega) u8
  have u10 := prepend (2) (by omega) u9
  have u11 := prepend (1) (by omega) u10
  have u12 := prepend (1) (by omega) u11
  have u13 := prepend (3) (by omega) u12
  have u14 := prepend (2) (by omega) u13
  have u15 := prepend (1+1*t) (by omega) u14
  have u16 := prepend (1) (by omega) u15
  have u17 := prepend (675) (by omega) u16
  exact from_chains (n := (171366+70304*t)) (k := (6593+2704*t)) s8 u17 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init4_0 : Has 30758 := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (5) (by omega) s0
  have s2 := prepend (2796) (by omega) s1
  have u0 := terminal (4) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (5) (by omega) u1
  have u3 := prepend (3) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (7818632) (by omega) u4
  exact from_chains (n := 30758) (k := 11) s2 u5 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init4_1 : Has 101062 := by
  have s0 := terminal (24) (by omega)
  have s1 := prepend (2) (by omega) s0
  have s2 := prepend (2062) (by omega) s1
  have u0 := terminal (2) (by omega)
  have u1 := prepend (8) (by omega) u0
  have u2 := prepend (7) (by omega) u1
  have u3 := prepend (3) (by omega) u2
  have u4 := prepend (6) (by omega) u3
  have u5 := prepend (4253864) (by omega) u4
  exact from_chains (n := 101062) (k := 49) s2 u5 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_6_mod_32_multiple_2197 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 6) (hd : 2197 ∣ n) : Has n := by
  by_cases h0 : n = 30758
  · rw [h0]; exact multiples_init4_0
  by_cases h1 : n = 101062
  · rw [h1]; exact multiples_init4_1
  have hmod : n % 70304 = 30758 := by omega
  let t := (n - 171366) / 70304
  have he : n = 171366+70304*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail4 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail5 (t : ℕ) : Has (6750+4320*t) := by
  have s0 := terminal (11) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (92+60*t) (by omega) s1
  have s3 := prepend (1) (by omega) s2
  have s4 := prepend (4) (by omega) s3
  have s5 := prepend (1) (by omega) s4
  have u0 := terminal (24) (by omega)
  have u1 := prepend (56+36*t) (by omega) u0
  have u2 := prepend (5) (by omega) u1
  have u3 := prepend (23) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (4) (by omega) u4
  have u6 := prepend (1+1*t) (by omega) u5
  have u7 := prepend (2) (by omega) u6
  have u8 := prepend (1) (by omega) u7
  have u9 := prepend (3) (by omega) u8
  have u10 := prepend (2) (by omega) u9
  have u11 := prepend (1) (by omega) u10
  exact from_chains (n := (6750+4320*t)) (k := (5623+3600*t)) s5 u11 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init5_0 : Has 2430 := by
  have s0 := terminal (10) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (220) (by omega) s1
  have u0 := terminal (5) (by omega)
  have u1 := prepend (3) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (4) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (48800) (by omega) u4
  exact from_chains (n := 2430) (k := 11) s2 u5 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_30_mod_32_multiple_135 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 30) (hd : 135 ∣ n) : Has n := by
  by_cases h0 : n = 2430
  · rw [h0]; exact multiples_init5_0
  have hmod : n % 4320 = 2430 := by omega
  let t := (n - 6750) / 4320
  have he : n = 6750+4320*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail5 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail6 (t : ℕ) : Has (6174+10976*t) := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (2) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (125+224*t) (by omega) s2
  have s4 := prepend (3) (by omega) s3
  have s5 := prepend (1) (by omega) s4
  have s6 := prepend (1) (by omega) s5
  have u0 := terminal (49) (by omega)
  have u1 := prepend (2+4*t) (by omega) u0
  have u2 := prepend (4) (by omega) u1
  have u3 := prepend (2) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (3) (by omega) u4
  have u6 := prepend (3) (by omega) u5
  have u7 := prepend (1) (by omega) u6
  have u8 := prepend (4) (by omega) u7
  have u9 := prepend (3) (by omega) u8
  have u10 := prepend (1+4*t) (by omega) u9
  have u11 := prepend (1) (by omega) u10
  have u12 := prepend (15) (by omega) u11
  have u13 := prepend (3) (by omega) u12
  exact from_chains (n := (6174+10976*t)) (k := (3527+6272*t)) s6 u13 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_30_mod_32_multiple_343 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 30) (hd : 343 ∣ n) : Has n := by
  have hmod : n % 10976 = 6174 := by omega
  let t := (n - 6174) / 10976
  have he : n = 6174+10976*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail6 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail7 (t : ℕ) : Has (55902+42592*t) := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (2) (by omega) s2
  have s4 := prepend (2) (by omega) s3
  have s5 := prepend (1) (by omega) s4
  have s6 := prepend (57+44*t) (by omega) s5
  have s7 := prepend (22) (by omega) s6
  have u0 := terminal (21) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (21) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (4+4*t) (by omega) u4
  have u6 := prepend (3) (by omega) u5
  have u7 := prepend (2) (by omega) u6
  have u8 := prepend (2) (by omega) u7
  have u9 := prepend (1) (by omega) u8
  have u10 := prepend (1) (by omega) u9
  have u11 := prepend (1) (by omega) u10
  have u12 := prepend (4) (by omega) u11
  have u13 := prepend (3) (by omega) u12
  have u14 := prepend (1+1*t) (by omega) u13
  have u15 := prepend (484) (by omega) u14
  exact from_chains (n := (55902+42592*t)) (k := (2539+1936*t)) s7 u15 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init7_0 : Has 13310 := by
  have s0 := terminal (16) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (782) (by omega) s1
  have u0 := terminal (8) (by omega)
  have u1 := prepend (3) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (7) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (612996) (by omega) u4
  exact from_chains (n := 13310) (k := 17) s2 u5 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_30_mod_32_multiple_1331 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 30) (hd : 1331 ∣ n) : Has n := by
  by_cases h0 : n = 13310
  · rw [h0]; exact multiples_init7_0
  have hmod : n % 42592 = 13310 := by omega
  let t := (n - 55902) / 42592
  have he : n = 55902+42592*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail7 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail8 (t : ℕ) : Has (153790+70304*t) := by
  have s0 := terminal (2) (by omega)
  have s1 := prepend (1) (by omega) s0
  have s2 := prepend (2) (by omega) s1
  have s3 := prepend (1) (by omega) s2
  have s4 := prepend (3) (by omega) s3
  have s5 := prepend (1) (by omega) s4
  have s6 := prepend (112+52*t) (by omega) s5
  have s7 := prepend (1) (by omega) s6
  have s8 := prepend (25) (by omega) s7
  have u0 := terminal (3) (by omega)
  have u1 := prepend (2) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (2) (by omega) u2
  have u4 := prepend (4) (by omega) u3
  have u5 := prepend (5) (by omega) u4
  have u6 := prepend (1) (by omega) u5
  have u7 := prepend (1) (by omega) u6
  have u8 := prepend (8+4*t) (by omega) u7
  have u9 := prepend (4) (by omega) u8
  have u10 := prepend (1) (by omega) u9
  have u11 := prepend (4) (by omega) u10
  have u12 := prepend (3) (by omega) u11
  have u13 := prepend (3) (by omega) u12
  have u14 := prepend (5) (by omega) u13
  have u15 := prepend (1+1*t) (by omega) u14
  have u16 := prepend (1) (by omega) u15
  have u17 := prepend (675) (by omega) u16
  exact from_chains (n := (153790+70304*t)) (k := (5917+2704*t)) s8 u17 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init8_0 : Has 13182 := by
  have s0 := terminal (3) (by omega)
  have s1 := prepend (4) (by omega) s0
  have s2 := prepend (1) (by omega) s1
  have s3 := prepend (1) (by omega) s2
  have s4 := prepend (454) (by omega) s3
  have u0 := terminal (3) (by omega)
  have u1 := prepend (1) (by omega) u0
  have u2 := prepend (2) (by omega) u1
  have u3 := prepend (1) (by omega) u2
  have u4 := prepend (1) (by omega) u3
  have u5 := prepend (2) (by omega) u4
  have u6 := prepend (2) (by omega) u5
  have u7 := prepend (1) (by omega) u6
  have u8 := prepend (3) (by omega) u7
  have u9 := prepend (206617) (by omega) u8
  exact from_chains (n := 13182) (k := 29) s4 u9 (by ring) (by ring) (by ring) (by ring) (by decide)

private theorem multiples_init8_1 : Has 83486 := by
  have s0 := terminal (5) (by omega)
  have s1 := prepend (16697) (by omega) s0
  have u0 := terminal (4) (by omega)
  have u1 := prepend (5) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (278796487) (by omega) u2
  exact from_chains (n := 83486) (k := 5) s1 u3 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_30_mod_32_multiple_2197 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 30) (hd : 2197 ∣ n) : Has n := by
  by_cases h0 : n = 13182
  · rw [h0]; exact multiples_init8_0
  by_cases h1 : n = 83486
  · rw [h1]; exact multiples_init8_1
  have hmod : n % 70304 = 13182 := by omega
  let t := (n - 153790) / 70304
  have he : n = 153790+70304*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail8 t

-- The following two families are the previously proved cases of muhuuh, PR #99691.
set_option maxHeartbeats 2000000 in
private theorem multiples_tail9 (t : ℕ) : Has (78+32*t) := by
  have s0 := terminal (4) (by omega)
  have s1 := prepend (9+4*t) (by omega) s0
  have s2 := prepend (2) (by omega) s1
  have u0 := terminal (4) (by omega)
  have u1 := prepend (37+16*t) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (3) (by omega) u2
  have u4 := prepend (2+1*t) (by omega) u3
  have u5 := prepend (4) (by omega) u4
  exact from_chains (n := (78+32*t)) (k := (37+16*t)) s2 u5 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_14_mod_32_multiple_1 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 14) (hd : 1 ∣ n) : Has n := by
  have hmod : n % 32 = 14 := by omega
  let t := (n - 78) / 32
  have he : n = 78+32*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail9 t

set_option maxHeartbeats 2000000 in
private theorem multiples_tail10 (t : ℕ) : Has (86+32*t) := by
  have s0 := terminal (4) (by omega)
  have s1 := prepend (10+4*t) (by omega) s0
  have s2 := prepend (2) (by omega) s1
  have u0 := terminal (2) (by omega)
  have u1 := prepend (167+64*t) (by omega) u0
  have u2 := prepend (1) (by omega) u1
  have u3 := prepend (1) (by omega) u2
  have u4 := prepend (2+1*t) (by omega) u3
  have u5 := prepend (4) (by omega) u4
  exact from_chains (n := (86+32*t)) (k := (41+16*t)) s2 u5 (by ring) (by ring) (by ring) (by ring) (by decide)

theorem progression_22_mod_32_multiple_1 (n : ℕ) (hn : 71 ≤ n) (hr : n % 32 = 22) (hd : 1 ∣ n) : Has n := by
  have hmod : n % 32 = 22 := by omega
  let t := (n - 86) / 32
  have he : n = 86+32*t := by dsimp [t]; omega
  rw [he]; exact multiples_tail10 t

/-- All even numerators in the unresolved parity class that are divisible by 3645 have witnesses. -/
theorem multiples_3645 (n : ℕ) (hn : 71 ≤ n) (h : n % 4 = 2) (hd : 3645 ∣ n) : Has n := by
  have h135 : 135 ∣ n := dvd_trans (by decide : 135 ∣ 3645) hd
  have cases : n%8=2 ∨ n%32=6 ∨ n%32=30 ∨ n%32=14 ∨ n%32=22 := by
    clear hd hn h135
    rw [← Nat.mod_mod_of_dvd n (by decide : 8 ∣ 32)]
    rw [← Nat.mod_mod_of_dvd n (by decide : 4 ∣ 32)] at h
    have hlt : n % 32 < 32 := Nat.mod_lt _ (by decide)
    generalize n % 32 = j at hlt h ⊢
    revert h
    interval_cases j <;> decide
  rcases cases with h | h | h | h | h
  · exact progression_2_mod_8_multiple_3645 n hn h hd
  · exact progression_6_mod_32_multiple_135 n hn h h135
  · exact progression_30_mod_32_multiple_135 n hn h h135
  · exact progression_14_mod_32_multiple_1 n hn h (one_dvd _)
  · exact progression_22_mod_32_multiple_1 n hn h (one_dvd _)

/-- In every class modulo a power of two congruent to 2 modulo 4, arbitrarily
large numerators have witnesses and every witness exceeds any prescribed bound. -/
theorem unbounded_witness_denominators (e r K T : ℕ) (hr : r < 2^(e+2)) (he : r%4=2) :
    ∃ n : ℕ, T ≤ n ∧ n%(2^(e+2))=r ∧ Has n ∧ ∀ k : ℕ, 1 ≤ k → k ≤ n →
      Nat.gcd n k = 1 → cfLen (n^2) (k^2) = 2*cfLen n k → K < k := by
  let m : ℕ := 2^(e+2)
  have hm : 0 < m := pow_pos (by decide) _
  have h4 : 4 ∣ m := by
    dsimp [m]
    rw [pow_add]
    exact dvd_mul_left 4 (2^e)
  let oddPart : ℕ := ∏ i ∈ Finset.range (K+1), (2*i+1)
  let Q := 3645 * oddPart
  have hp : 0 < Q := Nat.mul_pos (by decide) (Finset.prod_pos (fun i _ => by omega))
  have hc2 : (2 : ℕ).Coprime Q := by
    apply Nat.Coprime.mul_right (by decide : (2 : ℕ).Coprime 3645)
    apply Nat.coprime_prod_right_iff.mpr
    intro i _
    exact Nat.coprime_two_left.mpr ⟨i,by omega⟩
  have hcop : m.Coprime Q := hc2.pow_left _
  let v := Nat.chineseRemainder hcop r 0
  let z := (T+71)*(m*Q)
  let n := v.val+z
  have hshift : m ∣ z := dvd_mul_of_dvd_right (dvd_mul_right m Q) (T+71)
  have hshiftQ : Q ∣ z := dvd_mul_of_dvd_right (dvd_mul_left Q m) (T+71)
  have hQn : Q ∣ n := dvd_add (Nat.modEq_zero_iff_dvd.mp v.property.2) hshiftQ
  have hres : n ≡ r [MOD m] := by
    simpa [n] using v.property.1.add (Nat.modEq_zero_iff_dvd.mpr hshift)
  have hmod : n%m=r := Eq.trans (show n%m=r%m from hres) (Nat.mod_eq_of_lt hr)
  have hpar : n%4=2 := by rw [← Nat.mod_mod_of_dvd n h4,hmod,he]
  have hlarge : T+71 ≤ n := by
    have hz : T+71 ≤ z := Nat.le_mul_of_pos_right _ (Nat.mul_pos hm hp)
    dsimp [n]; omega
  have hgood := multiples_3645 n (by omega) hpar (dvd_trans (dvd_mul_right 3645 oddPart) hQn)
  refine ⟨n,by omega,hmod,hgood,?_⟩
  intro k hk _ hg hl
  by_contra! small
  have hone (a : ℕ) : cfLen a 1=1 := by rw [step a 1 (by decide), Nat.mod_one, cfLen]
  have hk2 : 2 ≤ k := by
    by_contra! h
    have hk1 : k=1 := by omega
    subst k
    simp [hone] at hl
  have hodd : k%2=1 := by
    by_contra! h
    have hdiv : 2 ∣ Nat.gcd n k := Nat.dvd_gcd (by omega) (by omega)
    rw [hg] at hdiv; omega
  have hi : k/2 ∈ Finset.range (K+1) := Finset.mem_range.mpr (by omega)
  have divides : 2*(k/2)+1 ∣ oddPart := Finset.dvd_prod_of_mem (fun i : ℕ => 2*i+1) hi
  rw [show 2*(k/2)+1=k by omega] at divides
  have hkn : k ∣ n := dvd_trans (dvd_trans divides (dvd_mul_left oddPart 3645)) hQn
  rw [Nat.gcd_eq_right hkn] at hg
  omega

/-- A concrete numerator in the residual class 2 modulo 2048. -/
def primorialExample : ℕ := 2172193004618132387223691882440328035750633829545356356924474142833874028988516538485574099668932252666143573668229033908684410000547369334423764052146230815583296446009269769308367326872695326013111975090667651427083083769539917693597328141732718386641631493391421299871387216976648675161959211003712662552385191736220656278787453967276848592251708648757914278615390557751879182604822302657351811976063472406708567747162953177573824516081160183278695340683505216354395001668666605197823880094911812092310618293397655709010526925851763306543969014636070023403617587824349304778460434679342213372065320704246968772896252013458734693252183456023158786217613581101413578067721646522193515447656495250368448052055707928056878929329751976057069568275401868743007169220182361301856907372079225686639816826138714707133529055731528165398466544597559216646468920742678387302064003407127802559355283554764735692951215101741967428161268286558067101126615788659142394470220213523798646071662699881971123827496755498813626319544537511554183655365494369773836104101820026348815563899198610748693741636711998628554676353186774006196429222773113758005134187643613088508278455229547872641762810201942567721958309646212381352455089427294681865117456562444393236098830107727324336889905710137950162967785457322548323959010894787771871184107345896229995783753503898665491872135876292209635824544419294525227002846775448750601683138925310649194146498590083414910470561920941621496679303765635565630240473724687430256059086897221828971008542254606174105868671565497111920271161148072629199825504524630249769213488976230386454469727368297723055807365070723083217566294306291361862095128534140081082112319365579200596717443139078552111066984897338599761046215210030900712493877250

private theorem count_step {a b r l : ℕ} (hb : 0<b) (hr : a%b=r)
    (h : cfLen b r=l) : cfLen a b=l+1 := by rw [step _ _ hb,hr,h]

private theorem primorial_len_4099_1 : cfLen primorialExample 4099 = 6 := by
  apply count_step (r := 24) (l := 5) (by decide) (by decide +kernel)
  apply count_step (r := 19) (l := 4) (by decide) (by decide +kernel)
  apply count_step (r := 5) (l := 3) (by decide) (by decide +kernel)
  apply count_step (r := 4) (l := 2) (by decide) (by decide +kernel)
  apply count_step (r := 1) (l := 1) (by decide) (by decide +kernel)
  apply count_step (r := 0) (l := 0) (by decide) (by decide +kernel)
  rw [cfLen]

private theorem primorial_len_4099_2 : cfLen (primorialExample^2) (4099^2) = 15 := by
  apply count_step (r := 11141658) (l := 14) (by decide) (by decide +kernel)
  apply count_step (r := 5660143) (l := 13) (by decide) (by decide +kernel)
  apply count_step (r := 5481515) (l := 12) (by decide) (by decide +kernel)
  apply count_step (r := 178628) (l := 11) (by decide) (by decide +kernel)
  apply count_step (r := 122675) (l := 10) (by decide) (by decide +kernel)
  apply count_step (r := 55953) (l := 9) (by decide) (by decide +kernel)
  apply count_step (r := 10769) (l := 8) (by decide) (by decide +kernel)
  apply count_step (r := 2108) (l := 7) (by decide) (by decide +kernel)
  apply count_step (r := 229) (l := 6) (by decide) (by decide +kernel)
  apply count_step (r := 47) (l := 5) (by decide) (by decide +kernel)
  apply count_step (r := 41) (l := 4) (by decide) (by decide +kernel)
  apply count_step (r := 6) (l := 3) (by decide) (by decide +kernel)
  apply count_step (r := 5) (l := 2) (by decide) (by decide +kernel)
  apply count_step (r := 1) (l := 1) (by decide) (by decide +kernel)
  apply count_step (r := 0) (l := 0) (by decide) (by decide +kernel)
  rw [cfLen]

private theorem primorial_len_4111_1 : cfLen primorialExample 4111 = 7 := by
  apply count_step (r := 592) (l := 6) (by decide) (by decide +kernel)
  apply count_step (r := 559) (l := 5) (by decide) (by decide +kernel)
  apply count_step (r := 33) (l := 4) (by decide) (by decide +kernel)
  apply count_step (r := 31) (l := 3) (by decide) (by decide +kernel)
  apply count_step (r := 2) (l := 2) (by decide) (by decide +kernel)
  apply count_step (r := 1) (l := 1) (by decide) (by decide +kernel)
  apply count_step (r := 0) (l := 0) (by decide) (by decide +kernel)
  rw [cfLen]

private theorem primorial_len_4111_2 : cfLen (primorialExample^2) (4111^2) = 17 := by
  apply count_step (r := 10418303) (l := 16) (by decide) (by decide +kernel)
  apply count_step (r := 6482018) (l := 15) (by decide) (by decide +kernel)
  apply count_step (r := 3936285) (l := 14) (by decide) (by decide +kernel)
  apply count_step (r := 2545733) (l := 13) (by decide) (by decide +kernel)
  apply count_step (r := 1390552) (l := 12) (by decide) (by decide +kernel)
  apply count_step (r := 1155181) (l := 11) (by decide) (by decide +kernel)
  apply count_step (r := 235371) (l := 10) (by decide) (by decide +kernel)
  apply count_step (r := 213697) (l := 9) (by decide) (by decide +kernel)
  apply count_step (r := 21674) (l := 8) (by decide) (by decide +kernel)
  apply count_step (r := 18631) (l := 7) (by decide) (by decide +kernel)
  apply count_step (r := 3043) (l := 6) (by decide) (by decide +kernel)
  apply count_step (r := 373) (l := 5) (by decide) (by decide +kernel)
  apply count_step (r := 59) (l := 4) (by decide) (by decide +kernel)
  apply count_step (r := 19) (l := 3) (by decide) (by decide +kernel)
  apply count_step (r := 2) (l := 2) (by decide) (by decide +kernel)
  apply count_step (r := 1) (l := 1) (by decide) (by decide +kernel)
  apply count_step (r := 0) (l := 0) (by decide) (by decide +kernel)
  rw [cfLen]

private theorem primorial_len_4127_1 : cfLen primorialExample 4127 = 9 := by
  apply count_step (r := 2020) (l := 8) (by decide) (by decide +kernel)
  apply count_step (r := 87) (l := 7) (by decide) (by decide +kernel)
  apply count_step (r := 19) (l := 6) (by decide) (by decide +kernel)
  apply count_step (r := 11) (l := 5) (by decide) (by decide +kernel)
  apply count_step (r := 8) (l := 4) (by decide) (by decide +kernel)
  apply count_step (r := 3) (l := 3) (by decide) (by decide +kernel)
  apply count_step (r := 2) (l := 2) (by decide) (by decide +kernel)
  apply count_step (r := 1) (l := 1) (by decide) (by decide +kernel)
  apply count_step (r := 0) (l := 0) (by decide) (by decide +kernel)
  rw [cfLen]

private theorem primorial_len_4127_2 : cfLen (primorialExample^2) (4127^2) = 18 := by
  apply count_step (r := 12615036) (l := 17) (by decide) (by decide +kernel)
  apply count_step (r := 4417093) (l := 16) (by decide) (by decide +kernel)
  apply count_step (r := 3780850) (l := 15) (by decide) (by decide +kernel)
  apply count_step (r := 636243) (l := 14) (by decide) (by decide +kernel)
  apply count_step (r := 599635) (l := 13) (by decide) (by decide +kernel)
  apply count_step (r := 36608) (l := 12) (by decide) (by decide +kernel)
  apply count_step (r := 13907) (l := 11) (by decide) (by decide +kernel)
  apply count_step (r := 8794) (l := 10) (by decide) (by decide +kernel)
  apply count_step (r := 5113) (l := 9) (by decide) (by decide +kernel)
  apply count_step (r := 3681) (l := 8) (by decide) (by decide +kernel)
  apply count_step (r := 1432) (l := 7) (by decide) (by decide +kernel)
  apply count_step (r := 817) (l := 6) (by decide) (by decide +kernel)
  apply count_step (r := 615) (l := 5) (by decide) (by decide +kernel)
  apply count_step (r := 202) (l := 4) (by decide) (by decide +kernel)
  apply count_step (r := 9) (l := 3) (by decide) (by decide +kernel)
  apply count_step (r := 4) (l := 2) (by decide) (by decide +kernel)
  apply count_step (r := 1) (l := 1) (by decide) (by decide +kernel)
  apply count_step (r := 0) (l := 0) (by decide) (by decide +kernel)
  rw [cfLen]

set_option maxRecDepth 24000 in
set_option maxHeartbeats 2000000 in
/-- This 1,756-digit numerator has least witness denominator 4127. -/
theorem least_witness_primorial_example :
    IsLeast {k : ℕ | 1 ≤ k ∧ k ≤ primorialExample ∧ Nat.gcd primorialExample k=1 ∧
        cfLen (primorialExample^2) (k^2) = 2*cfLen primorialExample k} 4127 := by
  constructor
  · refine ⟨by decide,by decide +kernel,by decide +kernel,?_⟩
    rw [primorial_len_4127_2,primorial_len_4127_1]
  · intro k hk
    by_contra! small
    have candidates : (List.range 4127).all (fun j => decide
        (Nat.gcd primorialExample j ≠ 1 ∨ j=1 ∨ j=4099 ∨ j=4111)) = true := by decide +kernel
    have hj := List.all_eq_true.mp candidates k (List.mem_range.mpr small)
    simp only [decide_eq_true_eq] at hj
    rcases hk with ⟨_,_,hg,hl⟩
    rcases hj with h | rfl | rfl | rfl
    · exact h hg
    · have h1 (a : ℕ) : cfLen a 1=1 := by rw [step a 1 (by decide),Nat.mod_one,cfLen]
      simp [h1] at hl
    · rw [primorial_len_4099_1,primorial_len_4099_2] at hl; omega
    · rw [primorial_len_4111_1,primorial_len_4111_2] at hl; omega


/-- Every odd denominator at least three has an explicit full residue class of witnesses. -/
theorem odd_denominator_family {k t n : ℕ} (hk : k=2*t+1) (hk3 : 3≤k) (hkn : k≤n)
    (hclass : n ≡ 1+k*t [MOD k^2]) :
    1≤k ∧ k≤n ∧ Nat.gcd n k=1 ∧ cfLen (n^2) (k^2)=2*cfLen n k := by
  have h1 : n%k=1 := by
    have h := hclass.of_dvd (by simp [pow_two] : k ∣ k^2)
    calc n%k=(1+k*t)%k := h
         _ = 1 := by rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega)]
  let u := k*(2*t)+1
  have hu : u<k^2 := by dsimp [u]; rw [hk]; nlinarith
  have hrepr : (1+k*t)^2 = (t^2)*(k^2)+u := by dsimp [u]; rw [hk]; ring
  have h2 : (n^2)%(k^2)=u := by
    calc (n^2)%(k^2)=((1+k*t)^2)%(k^2) := hclass.pow 2
         _ = u := by rw [hrepr,Nat.mul_add_mod_self_right,Nat.mod_eq_of_lt hu]
  have last := terminal (2*t) (by omega)
  have middle := prepend k (by omega) last
  have first := prepend 1 (by decide) middle
  have htop : cfLen (k^2) u = 3 := by
    have hnum : 1*(k*(2*t)+1)+(2*t)=k^2 := by rw [hk]; ring
    simpa only [hnum] using first.2.2.2
  have hbot : cfLen k 1 = 1 := by rw [step k 1 (by decide),Nat.mod_one,cfLen]
  refine ⟨by omega,hkn,?_,?_⟩
  · calc Nat.gcd n k = Nat.gcd k n := Nat.gcd_comm ..
         _ = Nat.gcd (n%k) k := Nat.gcd_rec ..
         _ = 1 := by rw [h1,Nat.gcd_one_left]
  · rw [step (n^2) (k^2) (by positivity), step n k (by omega), h1,h2,htop,hbot]

private theorem crt_above {m d : ℕ} (hm : 0<m) (hd : 0<d) (cop : m.Coprime d)
    (a b T : ℕ) : ∃ n : ℕ, T≤n ∧ n ≡ a [MOD m] ∧ n ≡ b [MOD d] := by
  let v := Nat.chineseRemainder cop a b
  let z := T*(m*d)
  have hzm : m ∣ z := dvd_mul_of_dvd_right (dvd_mul_right m d) T
  have hzd : d ∣ z := dvd_mul_of_dvd_right (dvd_mul_left d m) T
  have hz : T≤z := Nat.le_mul_of_pos_right _ (Nat.mul_pos hm hd)
  refine ⟨v.val+z,by omega,?_,?_⟩
  · simpa using v.property.1.add (Nat.modEq_zero_iff_dvd.mpr hzm)
  · simpa using v.property.2.add (Nat.modEq_zero_iff_dvd.mpr hzd)

/-- Every odd prime is the *least* witness at arbitrarily large numerators in
every even residue class modulo every positive power of two. -/
theorem each_odd_prime_is_least (p e r T : ℕ) (hp : p.Prime) (hp3 : 3≤p)
    (hr : r < 2^(e+1)) (he : Even r) :
    ∃ n : ℕ, T ≤ n ∧ n%(2^(e+1))=r ∧
      IsLeast {k : ℕ | 1≤k ∧ k≤n ∧ Nat.gcd n k=1 ∧ cfLen (n^2) (k^2)=2*cfLen n k} p := by
  let m : ℕ := 2^(e+1)
  let S := (Finset.range p).filter fun k => Odd k
  let d := ∏ k ∈ S, k
  have hm : 0<m := pow_pos (by decide) _
  have hd : 0<d := by
    apply Finset.prod_pos
    intro i hi
    obtain ⟨v,hv⟩ := (Finset.mem_filter.mp hi).2
    omega
  have hcop2 : (2 : ℕ).Coprime d := by
    apply Nat.coprime_prod_right_iff.mpr
    intro i hi
    exact Nat.coprime_two_left.mpr (Finset.mem_filter.mp hi).2
  have hpd : p.Coprime d := by
    apply Nat.coprime_prod_right_iff.mpr
    intro i hi
    obtain ⟨hi,ho⟩ := Finset.mem_filter.mp hi
    obtain ⟨v,hv⟩ := ho
    exact Nat.coprime_of_lt_prime (by omega) (Finset.mem_range.mp hi) hp
  have hpm : p.Coprime m := (Nat.coprime_of_lt_prime (by decide : 2 ≠ 0) (by omega) hp).pow_right _
  have hmd : m.Coprime d := hcop2.pow_left _
  obtain ⟨v,_,hvr,hvd⟩ := crt_above hm hd hmd r 0 0
  obtain ⟨t,ht⟩ := hp.odd_of_ne_two (by omega)
  obtain ⟨n,hn,hnp,hnv⟩ := crt_above (pow_pos hp.pos _) (Nat.mul_pos hm hd)
    ((hpm.mul_right hpd).pow_left 2) (1+p*t) v (T+p+71)
  have hclass : n ≡ r [MOD m] := (hnv.of_dvd (dvd_mul_right m d)).trans hvr
  have hnmod : n%m=r := Eq.trans (show n%m=r%m from hclass) (Nat.mod_eq_of_lt hr)
  have hdiv : d ∣ n := Nat.modEq_zero_iff_dvd.mp ((hnv.of_dvd (dvd_mul_left d m)).trans hvd)
  have h2m : 2 ∣ m := by dsimp [m]; rw [pow_succ]; exact dvd_mul_left _ _
  have hpar : 2 ∣ n := by
    have h := hclass.of_dvd h2m
    have hr' : 2 ∣ r := even_iff_two_dvd.mp he
    exact Nat.modEq_zero_iff_dvd.mp (h.trans (Nat.modEq_zero_iff_dvd.mpr hr'))
  refine ⟨n,by omega,hnmod,odd_denominator_family (by omega : p=2*t+1) hp3 (by omega) hnp,?_⟩
  intro k hk
  by_contra! small
  rcases hk with ⟨hk1,_,hg,hl⟩
  have hk2 : 2≤k := by
    by_contra! h
    have h1 : k=1 := by omega
    subst k
    have lone (a : ℕ) : cfLen a 1=1 := by rw [step a 1 (by decide),Nat.mod_one,cfLen]
    simp [lone] at hl
  by_cases hke : 2 ∣ k
  · have hz := Nat.dvd_gcd hpar hke
    rw [hg] at hz; omega
  · have hko : Odd k := ⟨k/2,by omega⟩
    have mem : k∈S := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr small,hko⟩
    have hkd : k ∣ d := Finset.dvd_prod_of_mem (fun i : ℕ => i) mem
    rw [Nat.gcd_eq_right (dvd_trans hkd hdiv)] at hg; omega



private theorem power_size {p a : ℕ} (hp : 3≤p) (ha : 0<a) : 3≤p^a :=
  hp.trans (le_self_pow₀ (by omega) (by omega))

private theorem smaller_prime_power_misses {p a b n t : ℕ} (hp : 3≤p) (ha : 0<a) (hab : a<b)
    (hodd : p^b=2*t+1) (hc : n ≡ 1+p^b*t [MOD (p^b)^2]) :
    cfLen (n^2) ((p^a)^2) ≠ 2*cfLen n (p^a) := by
  let j := p^a
  let q := p^b
  have hj3 : 3≤j := power_size hp ha
  have hj : j ∣ q := pow_dvd_pow p hab.le
  have h1 : n%j=1 := by
    have h := hc.of_dvd (dvd_trans hj (by simp [pow_two] : q ∣ q^2))
    have hmul : j ∣ q*t := dvd_mul_of_dvd_left hj t
    calc n%j=(1+q*t)%j := h
         _ = 1 := by rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hmul, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt (by omega)]
  have hone (x : ℕ) : cfLen x 1=1 := by rw [step x 1 (by decide),Nat.mod_one,cfLen]
  have hsmall : cfLen n j=2 := by rw [step n j (by omega),h1,hone]
  change cfLen (n^2) (j^2) ≠ 2*cfLen n j
  rw [hsmall]
  by_cases low : 2*a≤b
  · have hpow : j^2 ∣ q := by change (p^a)^2 ∣ p^b; rw [←pow_mul]; exact pow_dvd_pow p (by omega)
    have h := hc.of_dvd (dvd_trans hpow (by simp [pow_two] : q ∣ q^2))
    have hz := Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left hpow t)
    have hsingle : n ≡ 1 [MOD j^2] := h.trans (by simpa using (Nat.ModEq.rfl (a:=1)).add hz)
    have hrem : n^2%(j^2)=1 := Eq.trans (show n^2%(j^2)=1^2%(j^2) from hsingle.pow 2)
      (by rw [one_pow,Nat.mod_eq_of_lt (by nlinarith)])
    rw [step (n^2) (j^2) (by positivity),hrem,hone]; decide
  · let s := p^(b-a)
    let v := p^(2*a-b)
    have hs : 3≤s := power_size hp (by omega)
    have hv : 3≤v := power_size hp (by omega)
    have hjrep : j=s*v := by dsimp [j,s,v]; rw [← pow_add]; congr 1; omega
    have hqrep : q=j*s := by dsimp [q,j,s]; rw [← pow_add]; congr 1; omega
    obtain ⟨x,hx⟩ : ∃ x : ℕ, s=x+3 := ⟨s-3,by omega⟩
    obtain ⟨y,hy⟩ : ∃ y : ℕ, v=y+3 := ⟨v-3,by omega⟩
    let w := x^2+6*x+8
    let z := (y+2)*(w*(y+3)+(y+2))+(y+3)
    have hZ : z+q=j^2+1 := by dsimp [z,w]; rw [hqrep,hjrep,hx,hy]; ring
    have hq3 : 3≤q := power_size hp (by omega)
    have hzlt : z<j^2 := by omega
    have hpoly : (1+q*t)^2+q = (t^2+1)*q^2+1 := by change q=2*t+1 at hodd; rw [hodd]; ring
    have hz : n^2+q ≡ 1 [MOD j^2] := by
      have he := ((hc.pow 2).add_right q).of_dvd (pow_dvd_pow_of_dvd hj 2)
      apply he.trans
      change ((1+q*t)^2+q)%(j^2)=1%(j^2)
      rw [hpoly,Nat.add_mod,Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd hj 2) _),Nat.zero_add,Nat.mod_mod]
    have hzr : z+q ≡ 1 [MOD j^2] := by rw [hZ]; simp [Nat.ModEq,Nat.add_mod]
    have hrem : n^2%(j^2)=z := Eq.trans (show n^2%(j^2)=z%(j^2) from Nat.ModEq.add_right_cancel' q (hz.trans hzr.symm)) (Nat.mod_eq_of_lt hzlt)
    have t0 := terminal (y+2) (by omega)
    have t1 := prepend 1 (by decide) t0
    have t2 := prepend w (by dsimp [w]; omega) t1
    have t3 := prepend (y+2) (by omega) t2
    have t4 := prepend 1 (by decide) t3
    have hchain : cfLen (j^2) z=5 := by
      convert t4.2.2.2 using 1
      congr 1
      · dsimp [w,z]; rw [hjrep,hx,hy]; ring
      · dsimp [w,z]; ring
    rw [step (n^2) (j^2) (by positivity),hrem,hchain]; decide

/-- Every odd prime power of positive exponent occurs as a least denominator in each even
class modulo a positive power of two. -/
theorem each_odd_prime_power_is_least (p b e r T : ℕ) (hp : p.Prime) (hp3 : 3≤p) (hb : 0<b)
    (hr : r < 2^(e+1)) (he : Even r) :
    ∃ n : ℕ, T ≤ n ∧ n%(2^(e+1))=r ∧
      IsLeast {k : ℕ | 1≤k ∧ k≤n ∧ Nat.gcd n k=1 ∧ cfLen (n^2) (k^2)=2*cfLen n k} (p^b) := by
  let m : ℕ := 2^(e+1)
  let S := (Finset.range (p^b)).filter fun k => Odd k ∧ ¬p∣k
  let d := ∏ k ∈ S, k
  have hm : 0<m := pow_pos (by decide) _
  have hd : 0<d := by
    apply Finset.prod_pos
    intro i hi
    obtain ⟨v,hv⟩ := (Finset.mem_filter.mp hi).2.1
    omega
  have hcop2 : (2 : ℕ).Coprime d := by
    apply Nat.coprime_prod_right_iff.mpr
    intro i hi
    exact Nat.coprime_two_left.mpr (Finset.mem_filter.mp hi).2.1
  have hpd : p.Coprime d := by
    apply Nat.coprime_prod_right_iff.mpr
    intro i hi
    exact hp.coprime_iff_not_dvd.mpr (Finset.mem_filter.mp hi).2.2
  have hpm : p.Coprime m := (Nat.coprime_of_lt_prime (by decide : 2 ≠ 0) (by omega) hp).pow_right _
  obtain ⟨v,_,hvr,hvd⟩ := crt_above hm hd (hcop2.pow_left _) r 0 0
  have hpo := hp.odd_of_ne_two (by omega)
  obtain ⟨t,ht⟩ := (hpo.pow : Odd (p^b))
  obtain ⟨n,hn,hnp,hnv⟩ := crt_above (pow_pos (pow_pos hp.pos b) 2) (Nat.mul_pos hm hd)
    (((hpm.mul_right hpd).pow_left b).pow_left 2) (1+p^b*t) v (T+p^b+71)
  have hc : n ≡ r [MOD m] := (hnv.of_dvd (dvd_mul_right m d)).trans hvr
  have hnmod : n%m=r := Eq.trans (show n%m=r%m from hc) (Nat.mod_eq_of_lt hr)
  have hdn : d ∣ n := Nat.modEq_zero_iff_dvd.mp ((hnv.of_dvd (dvd_mul_left d m)).trans hvd)
  have h2m : 2 ∣ m := by dsimp [m]; rw [pow_succ]; exact dvd_mul_left _ _
  have hn2 : 2 ∣ n := Nat.modEq_zero_iff_dvd.mp
    ((hc.of_dvd h2m).trans (Nat.modEq_zero_iff_dvd.mpr (even_iff_two_dvd.mp he)))
  refine ⟨n,by omega,hnmod,odd_denominator_family (by omega : p^b=2*t+1) (power_size hp3 hb)
    (by omega) hnp,?_⟩
  intro k hk
  by_contra! small
  rcases hk with ⟨hk1,_,hg,hl⟩
  have lone (a : ℕ) : cfLen a 1=1 := by rw [step a 1 (by decide),Nat.mod_one,cfLen]
  have hk2 : 2≤k := by
    by_contra! h
    have h1 : k=1 := by omega
    subst k; simp [lone] at hl
  have hko : Odd k := by
    by_contra h
    have hke : 2 ∣ k := by
      by_contra h'
      exact h ⟨k/2,by omega⟩
    have hz := Nat.dvd_gcd hn2 hke
    rw [hg] at hz; omega
  have exclude (a : ℕ) (ha : 2≤a) (hs : a<p^b) (ho : Odd a) (hpa : ¬p∣a) (hak : a∣k) : False := by
    have mem : a∈S := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hs,ho,hpa⟩
    have hdd : a ∣ d := Finset.dvd_prod_of_mem (fun i : ℕ => i) mem
    have hz := Nat.dvd_gcd (dvd_trans hdd hdn) hak
    rw [hg] at hz
    have := Nat.le_of_dvd (by decide : 0<1) hz
    omega

  have only (q : ℕ) (hqp : q.Prime) (hqk : q∣k) : q=p := by
    by_contra neq
    have hq2 : q≠2 := by
      intro h; subst q
      obtain ⟨v,hv⟩ := hko; omega
    exact exclude q hqp.two_le (lt_of_le_of_lt (Nat.le_of_dvd (by omega) hqk) small)
      (hqp.odd_of_ne_two hq2) (fun h => neq ((Nat.prime_dvd_prime_iff_eq hp hqp).mp h).symm) hqk
  have eqpow := Nat.eq_prime_pow_of_unique_prime_dvd (by omega : k≠0) (fun {q} hq hd => only q hq hd)
  let a := k.primeFactorsList.length
  have heq : k=p^a := eqpow
  have ha : 0<a := by
    by_contra! h
    have h0 : a=0 := by omega
    rw [h0,pow_zero] at heq
    omega
  have hab : a<b := by
    by_contra! h
    have hh : p^b ≤ p^a := Nat.pow_le_pow_right hp.pos h
    omega
  rw [heq] at hl
  exact smaller_prime_power_misses hp3 ha hab (by omega : p^b=2*t+1) hnp hl

end ContinuedFractionSieve
