import Mathlib.Data.Nat.Digits.Lemmas
import Mathlib.Data.Nat.Prime.Nth
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

namespace Firoozbakht

abbrev R := ZMod 11

def width (n : ℕ) := if n = 0 then 1 else (Nat.digits 10 n).length

def append (a b : ℕ) := a * 10 ^ width b + b

/-- Concatenation after a fixed prefix, inserting one separator before every new prime. -/
def extend (k : ℕ) (u : ℕ) : List ℕ → ℕ
  | [] => u
  | p :: ps => extend k (append (append u k) p) ps

def sign (e : ℕ) : R := (-1)^e

private theorem ten_eq : (10 : R) = -1 := by decide

private theorem cast_append (a b : ℕ) :
    (append a b : R) = (a : R) * sign (width b) + b := by
  simp only [append, Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, sign, ten_eq]

structure Aff where
  constant : R
  gap : R
deriving DecidableEq

def Aff.eval (u : Aff) (k : ℕ) : R := u.constant + u.gap * k

def advance (w p : ℕ) (u : Aff) : Aff :=
  let s := sign (width p)
  ⟨u.constant * sign w * s + p, (u.gap * sign w + 1) * s⟩

private theorem advance_eval (u : Aff) (k p v : ℕ) (h : (v : R) = u.eval k) :
    (append (append v k) p : R) = (advance (width k) p u).eval k := by
  rw [cast_append, cast_append, h]
  simp only [Aff.eval, advance]
  ring

def scan (w : ℕ) (u : Aff) : List ℕ → Aff
  | [] => u
  | p :: ps => scan w (advance w p u) ps

theorem extend_eval (ps : List ℕ) (u : Aff) (k v : ℕ) (h : (v : R) = u.eval k) :
    (extend k v ps : R) = (scan (width k) u ps).eval k := by
  induction ps generalizing u v with
  | nil => exact h
  | cons p ps ih => exact ih _ _ (advance_eval u k p v h)

def ordinary (ps : List ℕ) : R := (ps.map (fun p => (p : R))).sum

/-- Alternating signs with a plus on the final term. -/
def alternating : List ℕ → R
  | [] => 0
  | p :: ps => (-1:R)^ps.length * p + alternating ps

private theorem sign_cases (w : ℕ) : sign w = 1 ∨ sign w = -1 := by
  induction w with
  | zero => simp [sign]
  | succ w ih =>
    change (-1:R)^(w+1) = 1 ∨ (-1:R)^(w+1) = -1
    rw [pow_succ]
    rcases ih with h|h <;> change (-1:R)^w = _ at h <;> simp [h]

private theorem scan_odd_width (ps : List ℕ) (hps : ∀ p ∈ ps, sign (width p) = -1)
    (w : ℕ) (hw : sign w = -1) (u : Aff) :
    scan w u ps = ⟨u.constant + ordinary ps, u.gap - (ps.length : R)⟩ := by
  induction ps generalizing u with
  | nil => cases u; simp [scan, ordinary]
  | cons p ps ih =>
    simp only [scan, ih (fun q hq => hps q (List.mem_cons_of_mem _ hq))]
    have hp := hps p List.mem_cons_self
    simp [advance, hw, hp, ordinary, add_assoc]
    ring

private theorem scan_even_width (ps : List ℕ) (hps : ∀ p ∈ ps, sign (width p) = -1)
    (w : ℕ) (hw : sign w = 1) (u : Aff) :
    scan w u ps =
      ⟨(-1:R)^ps.length * u.constant + alternating ps,
       if Even ps.length then u.gap else -u.gap-1⟩ := by
  induction ps generalizing u with
  | nil => cases u; simp [scan, alternating]
  | cons p ps ih =>
    simp only [scan, ih (fun q hq => hps q (List.mem_cons_of_mem _ hq))]
    have hp := hps p List.mem_cons_self
    simp only [List.length_cons, alternating, advance, hw, hp, mul_one, mul_neg,
      pow_succ, Nat.even_add_one]
    by_cases h : Even ps.length <;> simp [h] <;> ring_nf
    simp

/-- An eligible even offset that cancels both residues makes every separator composite. -/
theorem exclusion (ps : List ℕ) (hps : ∀ p ∈ ps, sign (width p) = -1)
    (he : Even ps.length) (ht : (ps.length : R) = 2)
    (a b : R) (ha : ordinary ps = -a) (hb : alternating ps = -b)
    (k v : ℕ)
    (hodd : sign (width k) = -1 → (v : R) = (⟨a,2⟩ : Aff).eval k)
    (heven : sign (width k) = 1 → (v : R) = (⟨b,0⟩ : Aff).eval k)
    (hlt : 11 < extend k v ps) : ¬ (extend k v ps).Prime := by
  have hz : (extend k v ps : R) = 0 := by
    rcases sign_cases (width k) with h | h
    · rw [extend_eval ps _ _ _ (heven h), scan_even_width ps hps _ h, if_pos he,
        he.neg_one_pow, hb]
      simp [Aff.eval]
    · rw [extend_eval ps _ _ _ (hodd h), scan_odd_width ps hps _ h, ht,ha]
      simp [Aff.eval]
  intro hp
  have hd := (ZMod.natCast_eq_zero_iff _ _).mp hz
  have := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 11) hp).mp hd
  omega

/-- Prime with zero-based index. -/
noncomputable abbrev primeAt (i : ℕ) := Nat.nth Nat.Prime i

/-- The first `n` primes with the separator `k` between consecutive primes. -/
noncomputable def primeConcat : ℕ → ℕ → ℕ
  | 0, _ => 0
  | 1, _ => primeAt 0
  | n + 2, k => append (append (primeConcat (n + 1) k) k) (primeAt (n+1))

noncomputable def block (start : ℕ) : ℕ → List ℕ
  | 0 => []
  | t+1 => primeAt start :: block (start+1) t

theorem block_length (start t : ℕ) : (block start t).length = t := by
  induction t generalizing start with
  | zero => rfl
  | succ t ih => simp [block, ih]

theorem extend_prefix (start t k : ℕ) (hstart : 0 < start) :
    extend k (primeConcat start k) (block start t) = primeConcat (start+t) k := by
  induction t generalizing start with
  | zero => rfl
  | succ t ih =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hstart.ne'
    simpa [block, extend, primeConcat, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
      using ih (j+2) (by omega)

private theorem append_ge (a b : ℕ) : a ≤ append a b := by
  dsimp [append]
  have h : 0 < 10 ^ width b := by positivity
  nlinarith

theorem prefix_large (n k : ℕ) (hn : 2 ≤ n) : 11 < primeConcat n k := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hn
    cases j with
    | zero =>
      have hk : 1 ≤ width k := by
        by_cases h : k = 0
        · simp [width,h]
        · have hpos := List.length_pos_iff.mpr (Nat.digits_ne_nil_iff_ne_zero.mpr h : Nat.digits 10 k ≠ [])
          simp only [width,if_neg h]
          omega
      have ht : 10 ≤ 10 ^ width k := Nat.le_self_pow (by omega) _
      have h := append_ge (append (primeAt 0) k) (primeAt 1)
      change 11 < append (append (primeAt 0) k) (primeAt 1)
      rw [show primeAt 0 = 2 from Nat.nth_prime_zero_eq_two] at *
      dsimp [append] at h ⊢
      omega
    | succ j =>
      have h := ih (2+j) (by omega) (by omega)
      have := (append_ge (primeConcat (2+j) k) k).trans
        (append_ge (append (primeConcat (2+j) k) k) (primeAt (2+j)))
      rw [show 2+(j+1) = j+1+2 by omega, primeConcat]
      simpa only [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using lt_of_lt_of_le h this

/-- All indices in `cover` avoid both exceptions in the original conjecture. The
    two block residues select an index independent of the separator. -/
theorem exists_bad_index (start : ℕ) (hs : 2 ≤ start)
    (a b : R)
    (hodd : ∀ k, sign (width k) = -1 → (primeConcat start k : R) = (⟨a,2⟩ : Aff).eval k)
    (heven : ∀ k, sign (width k) = 1 → (primeConcat start k : R) = (⟨b,0⟩ : Aff).eval k)
    (cover : ∀ x y : R, ∃ t : ℕ, Even t ∧ (t : R) = 2 ∧
      start+t ≠ 3 ∧ (start+t)%3 ≠ 1 ∧
      (∀ p ∈ block start t, sign (width p) = -1) ∧
      ordinary (block start t) = x ∧ alternating (block start t) = y) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n % 3 ≠ 1 ∧ ∀ k, ¬ (primeConcat n k).Prime := by
  obtain ⟨t,het,ht,h3,hmod,hps,hx,hy⟩ := cover (-a) (-b)
  refine ⟨start+t, by omega, h3,hmod,fun k => ?_⟩
  have he := extend_prefix start t k (by omega)
  rw [← he]
  exact exclusion _ hps (by simpa [block_length] using het)
    (by simpa [block_length] using ht) a b hx hy k _ (hodd k) (heven k)
    (he ▸ prefix_large (start+t) k (by omega))

private theorem scan_sign (ps : List ℕ) {w z : ℕ} (h : sign w = sign z) (u : Aff) :
    scan w u ps = scan z u ps := by
  induction ps generalizing u with
  | nil => rfl
  | cons p ps ih =>
    simp only [scan]
    rw [ih]
    simp [advance,h]

/-- Affine coefficients immediately after the first `n` primes. Used at positive `n`. -/
noncomputable def initial (n w : ℕ) : Aff :=
  scan w ⟨2,0⟩ (block 1 (n-1))

private theorem initial_eval (n k w : ℕ) (hn : 1 ≤ n) (hw : sign (width k) = sign w) :
    (primeConcat n k : R) = (initial n w).eval k := by
  have he := extend_prefix 1 (n-1) k (by decide)
  rw [show 1+(n-1)=n by omega] at he
  rw [← he]
  have h2 : (primeConcat 1 k : R) = (⟨2,0⟩ : Aff).eval k := by
    change (Nat.nth Nat.Prime 0 : R) = _
    rw [Nat.nth_prime_zero_eq_two]
    simp [Aff.eval]
  rw [extend_eval _ _ _ _ h2, scan_sign _ hw]
  rfl

/-- Only two numerical inputs remain: the separator coefficients at the initial
    index and a finite covering by subsequent prime blocks. -/
theorem from_counts_and_cover (start : ℕ) (hs : 2 ≤ start)
    (ho : (initial start 1).gap = 2) (he : (initial start 2).gap = 0)
    (cover : ∀ x y : R, ∃ t : ℕ, Even t ∧ (t : R) = 2 ∧
      start+t ≠ 3 ∧ (start+t)%3 ≠ 1 ∧
      (∀ p ∈ block start t, sign (width p) = -1) ∧
      ordinary (block start t) = x ∧ alternating (block start t) = y) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n % 3 ≠ 1 ∧ ∀ k, ¬ (primeConcat n k).Prime := by
  apply exists_bad_index start hs (initial start 1).constant (initial start 2).constant
  · intro k hk
    simpa [Aff.eval,ho] using initial_eval start k 1 (by omega) (by simpa [sign] using hk)
  · intro k hk
    simpa [Aff.eval,he] using initial_eval start k 2 (by omega) (by simpa [sign] using hk)
  · exact cover

/-- Both forms of the OEIS conjecture use the same decimal length. -/
theorem width_eq_max (n : ℕ) : width n = max 1 (Nat.digits 10 n).length := by
  by_cases hn : n=0
  · simp [hn,width]
  · have hpos := List.length_pos_iff.mpr (Nat.digits_ne_nil_iff_ne_zero.mpr hn : Nat.digits 10 n ≠ [])
    simp [width,hn,max_eq_right (by omega : 1 ≤ (Nat.digits 10 n).length)]

/-- The even-separator coefficient is the only incoming slope that restricts
the interval. A complete prefix table can accommodate every odd-separator
coefficient, both incoming constants and every admissibility class. -/
theorem arbitrary_slope_exclusion {start t : ℕ} (hs : 4≤start) (flip : Bool)
    (evenGap : (initial start 2).gap = if flip then -1 else 0)
    (parity : Even t ↔ flip=false) (oddGap : (t:R)=(initial start 1).gap)
    (digits : ∀ p∈block start t,sign (width p) = -1)
    (plain : ordinary (block start t) = -(initial start 1).constant)
    (alt : alternating (block start t) = if flip then (initial start 2).constant else -(initial start 2).constant)
    (k : ℕ) : ¬(primeConcat (start+t) k).Prime := by
  let u := initial start 1
  let v := initial start 2
  have prefixEq := extend_prefix start t k (by omega)
  have zero : (primeConcat (start+t) k : R)=0 := by
    rw [←prefixEq]
    obtain hk|hk := sign_cases (width k)
    · have h := initial_eval start k 2 (by omega) (by simpa [sign] using hk)
      rw [extend_eval _ _ _ _ h,scan_even_width _ digits _ hk,block_length]
      cases flip with
      | false =>
        have et : Even t := parity.mpr rfl
        simp only [Bool.false_eq_true,if_false] at evenGap alt
        simp [Aff.eval,et,et.neg_one_pow,evenGap,alt]
      | true =>
        have et : ¬Even t := fun ht => by have := parity.mp ht; contradiction
        have odd := Nat.not_even_iff_odd.mp et
        simp only [if_true] at evenGap alt
        simp [Aff.eval,et,odd.neg_one_pow,evenGap,alt]
    · have h := initial_eval start k 1 (by omega) (by simpa [sign] using hk)
      rw [extend_eval _ _ _ _ h,scan_odd_width _ digits _ hk,block_length]
      simp [Aff.eval,plain,oddGap]
  intro prime
  have div := (ZMod.natCast_eq_zero_iff _ _).mp zero
  have eq := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 11) prime).mp div
  have bound := prefix_large (start+t) k (by omega)
  omega

end Firoozbakht
#print axioms Firoozbakht.from_counts_and_cover
