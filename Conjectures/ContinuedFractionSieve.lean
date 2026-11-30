import Mathlib.Data.Nat.ModEq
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

end ContinuedFractionSieve
