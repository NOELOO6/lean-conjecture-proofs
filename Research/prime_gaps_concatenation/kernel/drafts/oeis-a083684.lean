import OMAStatements.S_oeis_a083684
-- Credit: @NOELOO6 with Codex. See the attribution of the statements and affine reduction below.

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

namespace Firoozbakht

theorem block_add' (s a b : ℕ) : block s (a+b) = block s a ++ block (s+a) b := by
  induction a generalizing s with
  | zero => simp [block]
  | succ a ih =>
    rw [Nat.succ_add]
    simp only [block,List.cons_append,List.cons.injEq,true_and]
    simpa only [Nat.succ_eq_add_one,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using ih (s+1)

theorem scan_append' (w : ℕ) (u : Aff) (xs ys : List ℕ) :
    scan w u (xs++ys) = scan w (scan w u xs) ys := by
  induction xs generalizing u with
  | nil => rfl
  | cons p ps ih => exact ih _

theorem initial_add (s h w : ℕ) (hs : 1 ≤ s) :
    initial (s+h) w = scan w (initial s w) (block s h) := by
  unfold initial
  rw [show s+h-1 = (s-1)+h by omega, block_add', scan_append', show 1+(s-1)=s by omega]

theorem mem_block_bounds {s n p : ℕ} (h : p ∈ block s n) :
    ∃ i, s ≤ i ∧ i < s+n ∧ p = primeAt i := by
  induction n generalizing s with
  | zero => simp [block] at h
  | succ n ih =>
    rcases List.mem_cons.mp h with e|hh
    · exact ⟨s, le_rfl, by omega,e⟩
    · obtain ⟨i,hi,hu,eq⟩ := ih hh
      exact ⟨i,by omega,by omega,eq⟩

def below (d : ℕ) := Nat.count Nat.Prime (10^d)

theorem width_in_decade {e p : ℕ} (lo : 10^e ≤ p) (hi : p < 10^(e+1)) : width p = e+1 := by
  have hp : p ≠ 0 := (lt_of_lt_of_le (Nat.pow_pos (by decide : 0 < 10)) lo).ne'
  have h₁ := (Nat.digits_length_le_iff (b:=10) (k:=e+1) (by decide) p).2 hi
  have h₂ := (Nat.lt_digits_length_iff (b:=10) (k:=e) (by decide) p).2 lo
  simp [width,hp]; omega

theorem block_width {e s h : ℕ} (lo : below e ≤ s) (hi : s+h ≤ below (e+1)) :
    ∀ p ∈ block s h, width p = e+1 := by
  intro p hp
  obtain ⟨i,hi',hj,rfl⟩ := mem_block_bounds hp
  exact width_in_decade ((Nat.count_le_iff_le_nth Nat.infinite_setOfPred_prime).1 (lo.trans hi'))
    ((Nat.lt_nth_iff_count_lt Nat.infinite_setOfPred_prime).1 (hj.trans_le hi))

-- Acting on a separator coefficient with a block of a single decimal width.
def gapRun (w e : ℕ) (s : R) (n : ℕ) : R :=
  if sign w * sign e = 1 then s + (n : R)*sign e
  else if Even n then s else -s + sign e

theorem sign_cases' (e : ℕ) : sign e = 1 ∨ sign e = -1 := by
  induction e with
  | zero => simp [sign]
  | succ e ih => rcases ih with h|h <;> change (-1:R)^e = _ at h <;> simp [sign, pow_succ,h]

theorem scan_gap_run {w e : ℕ} {ps : List ℕ} (hw : ∀ p ∈ ps, width p = e) (u : Aff) :
    (scan w u ps).gap = gapRun w e u.gap ps.length := by
  induction ps generalizing u with
  | nil => simp [scan,gapRun]
  | cons p ps ih =>
    have hp := hw p List.mem_cons_self
    rw [scan, ih (fun q hq => hw q (List.mem_cons_of_mem _ hq))]
    rcases sign_cases' w with h|h <;> rcases sign_cases' e with k|k <;>
      by_cases even : Even ps.length <;>
      simp [gapRun, advance,hp,h,k,Nat.even_add_one,even,show (-1:R) ≠ 1 by decide] <;> ring

theorem boundary_transition (e w : ℕ) (hs : 1 ≤ below e) :
    (initial (below (e+1)) w).gap =
      gapRun w (e+1) (initial (below e) w).gap (below (e+1)-below e) := by
  have le : below e ≤ below (e+1) := Nat.count_monotone _ (Nat.pow_le_pow_right (by decide) (by omega))
  have he : below e + (below (e+1)-below e) = below (e+1) := by omega
  have a := initial_add (below e) (below (e+1)-below e) w hs
  rw [he] at a
  rw [a, scan_gap_run (e:=e+1) (block_width (le_refl _) he.le),block_length]

end Firoozbakht

namespace Firoozbakht

/-- Prime counts at the decimal boundaries used in A006880, indexed by exponent. -/
def tabulated : ℕ → ℕ
  | 0 => 0
  | 1 => 4
  | 2 => 25
  | 3 => 168
  | 4 => 1229
  | 5 => 9592
  | 6 => 78498
  | 7 => 664579
  | 8 => 5761455
  | 9 => 50847534
  | 10 => 455052511
  | 11 => 4118054813
  | 12 => 37607912018
  | 13 => 346065536839
  | 14 => 3204941750802
  | 15 => 29844570422669
  | 16 => 279238341033925
  | _ => 0

def tabSlope (w : ℕ) : ℕ → R
  | 0 => 0
  | n+1 => gapRun w (n+1) (tabSlope w n) (tabulated (n+1) - max 1 (tabulated n))

theorem below_one : below 1 = 4 := by decide +kernel

theorem below_pos {e : ℕ} (h : 1 ≤ e) : 1 ≤ below e := by
  have hm : below 1 ≤ below e :=
    Nat.count_monotone _ (Nat.pow_le_pow_right (by decide : 0 < 10) h)
  rw [below_one] at hm
  omega

def CountInputs := ∀ e : ℕ, 2 ≤ e → e ≤ 16 → below e = tabulated e

theorem count_inputs_all (counts : CountInputs) {e : ℕ} (h : e ≤ 16) : below e = tabulated e := by
  match e with
  | 0 => decide +kernel
  | 1 => exact below_one
  | e+2 => exact counts _ (by omega) h

theorem tabSlope_spec (w : ℕ) (counts : CountInputs) {e : ℕ} (hlo : 1 ≤ e) (hhi : e ≤ 16) :
    (initial (below e) w).gap = tabSlope w e := by
  induction e with
  | zero => omega
  | succ e ih =>
    cases e with
    | zero =>
      rw [below_one]
      have h := initial_add 1 3 w (by decide)
      rw [show 1+3=4 by decide] at h
      rw [h,scan_gap_run (e:=1) (block_width (e:=0) (by decide +kernel : below 0 ≤ 1)
        (by rw [show 0+1=1 by decide,below_one])),block_length]
      rfl
    | succ e =>
      have lo : 1 ≤ e+1 := by omega
      have hi : e+1 ≤ 16 := by omega
      rw [boundary_transition (e+1) w (below_pos lo),ih lo hi]
      have cp := below_pos lo
      rw [count_inputs_all counts hi] at cp
      rw [count_inputs_all counts hi,count_inputs_all counts hhi]
      conv_rhs => rw [tabSlope,max_eq_right cp]

theorem decade_slopes (counts : CountInputs) :
    (initial 279238341033925 1).gap = 2 ∧ (initial 279238341033925 2).gap = 0 := by
  have h₁ := tabSlope_spec 1 counts (e:=16) (by decide) (by decide)
  have h₂ := tabSlope_spec 2 counts (e:=16) (by decide) (by decide)
  rw [counts 16 (by decide) (by decide)] at h₁ h₂
  exact ⟨h₁.trans (by decide +kernel),h₂.trans (by decide +kernel)⟩

end Firoozbakht
namespace FiroozCert

def psFrom : ℕ → ℕ → List ℕ
  | _,0 => []
  | lo,k+1 => if lo.Prime then lo :: psFrom (lo+1) k else psFrom (lo+1) k

theorem psFrom_add (lo k h : ℕ) : psFrom lo (k+h) = psFrom lo k ++ psFrom (lo+k) h := by
  induction k generalizing lo with
  | zero => simp [psFrom]
  | succ k ih =>
    rw [Nat.succ_add]
    simp only [psFrom,ih]
    by_cases hp : lo.Prime <;> simp [hp, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem psFrom_empty {lo k : ℕ} (h : ∀ x, lo ≤ x → x < lo+k → ¬ x.Prime) : psFrom lo k = [] := by
  induction k generalizing lo with
  | zero => rfl
  | succ k ih =>
    rw [psFrom, if_neg (h lo le_rfl (by omega))]
    exact ih (fun x hl hu => h x (by omega) (by omega))

theorem actual_block (lo n : ℕ) :
    Firoozbakht.block (Nat.count Nat.Prime lo) (psFrom lo n).length = psFrom lo n := by
  induction n generalizing lo with
  | zero => rfl
  | succ n ih =>
    have step := ih (lo+1)
    rw [Nat.count_succ] at step
    by_cases hp : lo.Prime
    · simpa only [psFrom,if_pos hp,List.length_cons,Firoozbakht.block,Nat.nth_count hp,
        Firoozbakht.primeAt] using congrArg (lo :: ·) (show
          Firoozbakht.block (Nat.count Nat.Prime lo+1) (psFrom (lo+1) n).length = psFrom (lo+1) n
          by simpa [hp] using step)
    · simpa only [psFrom,if_neg hp, Nat.add_zero] using (show
          Firoozbakht.block (Nat.count Nat.Prime lo) (psFrom (lo+1) n).length = psFrom (lo+1) n
          by simpa [hp] using step)
end FiroozCert
namespace FiroozCert
def gammaLoop : ℕ → ℕ → ℕ → ℕ × ℕ
  | 0, _, _ => (0,0)
  | fuel+1, c, k => if c%2=0 then gammaLoop fuel (c/2) (k+1)
    else (2^k + (c/2)%2^k, (c/2)/2^k)

def gamma (c : ℕ) := gammaLoop 60 c 0


def gaps : ℕ → ℕ → List ℕ
  | 0,_ => []
  | n+1,c => let a := gamma c; a.1 :: gaps n a.2

def expand (lo : ℕ) : List ℕ → List ℕ
  | [] => []
  | h::hs => (lo+h) :: expand (lo+h) hs

end FiroozCert

namespace FiroozCert
open Firoozbakht

theorem psFrom_count (lo n : ℕ) :
    Nat.count Nat.Prime (lo+n) = Nat.count Nat.Prime lo + (psFrom lo n).length := by
  induction n generalizing lo with
  | zero => simp [psFrom]
  | succ n ih =>
    have tail := ih (lo+1)
    rw [Nat.count_succ] at tail
    rw [show lo+(n+1)=lo+1+n by omega,tail,psFrom]
    by_cases h : lo.Prime <;> simp [h,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

theorem block_take (s a b : ℕ) (h : a ≤ b) : (block s b).take a = block s a := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [block_add', List.take_left' (block_length s a)]

theorem alternating_append (xs ys : List ℕ) :
    alternating (xs++ys) = (-1:R)^ys.length * alternating xs + alternating ys := by
  induction xs with
  | nil => simp [alternating]
  | cons p ps ih =>
    simp only [List.cons_append, alternating, List.length_append, pow_add,ih]
    ring



def At (off i : ℕ) : Prop := Nat.count Nat.Prime (10^16+1+off) = (Nat.count Nat.Prime (10^16+1))+i

def Prefix (s t : ℕ) (a b : R) :=
  ordinary (block s t) = a ∧ alternating (block s t) = b

theorem start_count (x : ℕ) : Nat.count Nat.Prime (x+0) = Nat.count Nat.Prime x+0 := by simp only [Nat.add_zero]

theorem at_zero : At 0 0 := start_count (10^16+1)

theorem prefix_zero : Prefix (Nat.count Nat.Prime (10^16+1)) 0 0 0 := by simp [Prefix,block,ordinary,alternating]

theorem at_next {off i span n : ℕ} {ps : List ℕ}
    (prev : At off i) (hp : psFrom (10^16+1+off) span = ps) (len : ps.length = n) :
    At (off+span) (i+n) := by
  unfold At at *
  rw [← Nat.add_assoc,psFrom_count,hp,len,prev,Nat.add_assoc]

theorem local_prefix {off i span j : ℕ} {ps : List ℕ} {a b : R}
    (prev : At off i) (hp : psFrom (10^16+1+off) span = ps)
    (hj : j ≤ ps.length) (sums : ordinary (ps.take j) = a ∧ alternating (ps.take j) = b) :
    Prefix ((Nat.count Nat.Prime (10^16+1))+i) j a b := by
  have act := actual_block (10^16+1+off) span
  rw [hp,prev] at act
  have eq := congrArg (List.take j) act
  rw [block_take _ _ _ hj] at eq
  simpa only [Prefix,eq] using sums

theorem ordinary_append (xs ys : List ℕ) : ordinary (xs++ys) = ordinary xs + ordinary ys := by
  have cons (p : ℕ) (ps : List ℕ) : ordinary (p::ps) = (p:R) + ordinary ps := rfl
  induction xs with
  | nil => simp only [List.nil_append,show ordinary [] = 0 from rfl,zero_add]
  | cons p ps ih => rw [List.cons_append,cons,cons,ih,add_assoc]

theorem join_prefix {s t k : ℕ} {a b c d : R} (h : Prefix s t a b)
    (h' : Prefix (s+t) k c d) :
    Prefix s (t+k) (a+c) ((-1:R)^k*b+d) := by
  obtain ⟨u,v⟩ := h
  obtain ⟨w,z⟩ := h'
  unfold Prefix
  rw [block_add',ordinary_append,u,w,alternating_append,block_length,v,z]
  exact ⟨rfl,rfl⟩

theorem in_window {off n t : ℕ} (a : At off n) (hu : 10^16+1+off ≤ 10^17) (ht : t ≤ n) :
    ∀ p ∈ block (Nat.count Nat.Prime (10^16+1)) t, sign (width p) = -1 := by
  have hi : (Nat.count Nat.Prime (10^16+1))+t ≤ below 17 := by
    calc (Nat.count Nat.Prime (10^16+1))+t ≤ (Nat.count Nat.Prime (10^16+1))+n := Nat.add_le_add_left ht _
         _ = Nat.count Nat.Prime (10^16+1+off) := a.symm
         _ ≤ below 17 := Nat.count_monotone _ hu
  have hlo : below 16 ≤ (Nat.count Nat.Prime (10^16+1)) := Nat.count_monotone _ (by decide : 10^16 ≤ 10^16+1)
  intro p hp
  rw [block_width (e:=16) hlo hi p hp]
  decide

end FiroozCert

namespace FiroozCert
open Firoozbakht

theorem start_value (inputs : CountInputs) : (Nat.count Nat.Prime (10^16+1)) = 279238341033925 := by
  have eq := inputs 16 (by decide) (by decide)
  change Nat.count Nat.Prime (10^16) = 279238341033925 at eq
  have composite : ¬ (10^16 : ℕ).Prime := by
    intro hp
    have d : 2 ∣ (10^16 : ℕ) := by decide
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp d
    omega
  rw [Nat.count_succ,if_neg composite,Nat.add_zero,eq]

theorem disproof_of_table_and_pairs (inputs : CountInputs) (last : At 692419 18856)
    (pairs : ∀ x y : R, ∃ t : ℕ, (Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t≤18856) ∧
      Prefix (Nat.count Nat.Prime (10^16+1)) t x y) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (primeConcat n k).Prime := by
  have hs := start_value inputs
  have gaps := decade_slopes inputs
  apply from_counts_and_cover (Nat.count Nat.Prime (10^16+1)) (hs ▸ (by decide : 2 ≤ 279238341033925)) (hs ▸ gaps.1) (hs ▸ gaps.2)
  intro x y
  obtain ⟨t,⟨he,hz,h3,ht⟩,ha,hb⟩ := pairs x y
  exact ⟨t,he,hz,by rw [hs]; omega,by rwa [hs],in_window last (by decide) ht,ha,hb⟩

end FiroozCert


namespace FiroozCert
open Firoozbakht

theorem bounded_obstruction (s : ℕ) (point : s = 279238341033925)
    (ho : (initial s 1).gap = 2) (hv : (initial s 2).gap = 0)
    (window : ∀ t ≤ 18856, ∀ p ∈ block s t, sign (width p) = -1)
    (pairs : ∀ x y : R, ∃ t : ℕ,
      (Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t ≤ 18856) ∧ Prefix s t x y) :
    ∃ n : ℕ, 279238341033927 ≤ n ∧ n ≤ 279238341052781 ∧ n%3 ≠ 1 ∧
      ∀ k, 11 ∣ primeConcat n k ∧ 11 < primeConcat n k := by
  obtain ⟨t, ⟨he, hz, h3, ht⟩, ha, hb⟩ :=
    pairs (-(initial s 1).constant) (-(initial s 2).constant)
  have rem := (ZMod.natCast_eq_natCast_iff' t 2 11).mp hz
  refine ⟨s+t, by omega, by omega, by omega, fun k => ⟨?_, prefix_large _ _ (by omega)⟩⟩
  apply (ZMod.natCast_eq_zero_iff _ _).mp
  rw [← extend_prefix s t k (by omega)]
  rcases Firoozbakht.sign_cases (width k) with hk | hk
  · have h := Firoozbakht.initial_eval s k 2 (by omega) (by simpa [sign] using hk)
    rw [extend_eval _ _ _ _ h, Firoozbakht.scan_even_width _ (window t ht) _ hk, block_length]
    simp [Aff.eval, he, he.neg_one_pow, hv, hb]
  · have h := Firoozbakht.initial_eval s k 1 (by omega) (by simpa [sign] using hk)
    rw [extend_eval _ _ _ _ h, Firoozbakht.scan_odd_width _ (window t ht) _ hk, block_length]
    simp [Aff.eval, ha, ho, hz]

theorem bounded_of_table (inputs : CountInputs) (last : At 692419 18856)
    (pairs : ∀ x y : R, ∃ t : ℕ, (Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t≤18856) ∧
      Prefix (Nat.count Nat.Prime (10^16+1)) t x y) :
    ∃ n : ℕ, 279238341033927 ≤ n ∧ n ≤ 279238341052781 ∧ n%3 ≠ 1 ∧
      ∀ k, 11 ∣ primeConcat n k ∧ 11 < primeConcat n k := by
  have hs := start_value inputs
  have gaps := decade_slopes inputs
  exact bounded_obstruction (Nat.count Nat.Prime (10^16+1)) hs (hs ▸ gaps.1) (hs ▸ gaps.2)
    (fun t ht => in_window last (by decide) ht) pairs

end FiroozCert
namespace FiroozCert.Full
open Firoozbakht
def row0 := expand 10000000000000000 (gaps 96 0x20480a1c8282090220484432121220a320320442a110ca05a090a40214221d0a86434220340c4091e81a1d034142202a03a0480a00502d07408480a80140440c80a110248104e409a80104440b40e831028285a0ba0640880680500828342412054150440a40e854021a40c83140120a04760)
def E0 := psFrom 10000000000000001 3763 = row0
def row1 := expand 10000000000003763 (gaps 96 0x2d0110a042028b41c828d40a828e85d0221683a1452004390228050054050c80502414a0824146a0642a190d2011c814880d0120481102a0841216808822144d0541040f4120928021c82502848443c808209090a82211050140d010a8043d028190014088220c40a806805088142104a0)
def E1 := psFrom 10000000000003764 3654 = row1
def row2 := expand 10000000000007417 (gaps 96 0xe84100d048a6a0041a8287405a02206a068a1c80841080a045682850685a0a872050840b205903a1483a074011d05090881100a0505202848141a08408810e80a80a1210a0541d01200421042010280d05a0084a02680808740a10790040a0d14e84408682100500a108247428882468)
def E2 := psFrom 10000000000007418 3476 = row2
def row3 := expand 10000000000010893 (gaps 96 0x1414040a01120c80480280740a542214b204890e810a0d14c8140103a0d088010134285101d00440a0208828281a088710321d0240d40d0d0281c806a05340429140541840a620082a0a801024740040120a3a0285411044121209506a048441505201422190a82848120c86201a0720)
def E3 := psFrom 10000000000010894 3436 = row3
def row4 := expand 10000000000014329 (gaps 96 0x242c8443a02110482853448272090214020141a220480505221082107202a01480b41a2a801a0221080a1214480407408404e4023504a0c850448141281a1282902402174088641504a0240440220515012a1a83a0c81a15051202808a012032094020741a04402d008a80448540d40)
def E4 := psFrom 10000000000014330 3434 = row4
def row5 := expand 10000000000017763 (gaps 96 0x3a1214807408419048050321c8040a01050914903a00105350680a0508a10508900a0441d04a02540902a04a0740d0140680a815008a485110101024068350089a0282852501221d090c80901208813a12343102a0040241d40280101350050504340d05503a121c81427a084010)
def E5 := psFrom 10000000000017764 3250 = row5
def row6 := expand 10000000000021013 (gaps 96 0xd00424020c809008e40a2a051488110045021a0503902990a828285341d00910c41d0c8081a02a0914287a03a05220d0e40680950740c83a0d0541e81414121d0a4090d4014022014345050420e87412094084110420648068242200405490e82474241a0a414909090d0a08)
def E6 := psFrom 10000000000021014 3104 = row6
def row7 := expand 10000000000024117 (gaps 96 0x287404a0d001029a243a0d010d1d03a06d0041208202a068740a18829d002005002804402d0108345501110221d091c8110020441424090da02a0a205021280a010b41281040743902a0909101415024145a0b40b4091c80500828520f40e8150140a110282a0a7429280e8145168045a0c848)
def E7 := psFrom 10000000000024118 3750 = row7
def row8 := expand 10000000000027867 (gaps 96 0xa408280d091d0e8086a0420b401048641c80283434042a0242054e86428681d0620887206868c80080141c80412014090085120340284d00d0042d01a024413429f40a85204848a10481540902220340283900a0a3a1d088540890aa0488409052029002050341209028c408816804)
def E8 := psFrom 10000000000027868 3334 = row8
def row9 := expand 10000000000031201 (gaps 96 0x3a0a81d0243a14820140280a3a143d014084204804148110a4101900a054090d40d202a0e82d0214144508879012209404641d0504828812409407202204ea0720284900a012012208824405042a014686a0480808a44140204a0020d4120480a390142d01a0a528434050b400409090)
def E9 := psFrom 10000000000031202 3840 = row9
def row10 := expand 10000000000035041 (gaps 96 0x51101190f41d0441220814882b404488164340a090c80950840a81e80140a740404220481480902120880901a80f4088440101d01a0480444246a011a8250129740a268048640881c819050740481010540e40a34104250720a40a910c814268008141a091a82d00502427a02)
def E10 := psFrom 10000000000035042 3432 = row10
def row11 := expand 10000000000038473 (gaps 96 0xc4120a06d002201d00d02a0881390620e4010d04d148047426814a10090e85028040a0088850907409d0641f40e20110500e80a28224050242680041640505400a00501881040428289448a2a09a00854048074014120740a040450681680340520c40a345501a80a8310514742080a45a0)
def E11 := psFrom 10000000000038474 4364 = row11
def row12 := expand 10000000000042837 (gaps 96 0x501a050483105388012039052084122a0440e8142204482a02081101a0e80440687206412248050240b406824410802814d0340c4110e8220a81206a02900901040501422541281e82204a8120a220e85d0141a014012022008050210220490902822028142a02815068620541a134048520d010)
def E12 := psFrom 10000000000042838 3754 = row12
def row13 := expand 10000000000046591 (gaps 96 0x841a8116809a022004110e400a01212221640911022b40a090511409083a1f4090504a220483a0083a050e844020a40d049021503880482500404220440d0e81043405008224141880a83410881a0a050541c83202104050a14f4074091240f414821053a1a2903202142408)
def E13 := psFrom 10000000000046592 3438 = row13
def row14 := expand 10000000000050029 (gaps 96 0x6a01415064342848282808886102a08824528740914282414441501409012034190480a0a210210100401028094020e86a0a320541940a441a023280140681501471022120a801094190541a0a4008a41c82890081a0504824400480d4143a02429107414640482d0050220448642d008)
def E14 := psFrom 10000000000050030 3612 = row14
def row15 := expand 10000000000053641 (gaps 96 0x21065021051140080a83428f4190882820284844220491d0340a822014024891f400a04208402294e852009004814844048120281900a05d025a0341d0680502820a034010d0640e81481d0a848b901c810a052090487a05a004050e203a034121e81a146208205a0b4134028420b2048)
def E15 := psFrom 10000000000053642 3758 = row15
def row16 := expand 10000000000057399 (gaps 96 0x24120680891683a124011490a1204d1c8128050040a8142a0a80280d1a80a050e844121a8341209050208220742208816802824085400402a00a028442a10805053a1204340106a05c8290720882b41d0d4014090a8e82910e20542434044851d028081d01082e80040d1e4010d0)
def E16 := psFrom 10000000000057400 3262 = row16
def row17 := expand 10000000000060661 (gaps 96 0xd415090a83a1d0a0d0243203204a0282a0684503a123903a048720a40950640904a044090683202110150089010540440940d01010e414340a046a0a20483a004242a0220524541502900a03409188143208828911048220d1215048e414c82a01121468141a021683a0140e824a008)
def E17 := psFrom 10000000000060662 3186 = row17
def row18 := expand 10000000000063847 (gaps 96 0xa01102906206a02828743a81c811008aa05a0908a1340084a04a07a0a10904d01520b20251880a06402409a14041083a0283422091a350542d03100e81a28282506101901210142890506832110240a82107a0904d1c808814283d02414120d088241503d00a1881a0ba0a292829d0)
def E18 := psFrom 10000000000063848 3600 = row18
def row19 := expand 10000000000067447 (gaps 96 0x2448e40500a00502506a0d200d025044150521052910c820a01439028884a050140443a0524482809014242902a010740740c8110620b41c829a80a0a40a0ea0220887d02d00854048809032089d01190114268082a054150ca0640a1d0d1222045681e807401207415028114)
def E19 := psFrom 10000000000067448 3314 = row19
def row20 := expand 10000000000070761 (gaps 96 0xa53a01405405062044168048220a342a074050550168321c82454088281214541507100e81681a0740a82a0683c80e8128a80102680d14885050441250120881286414e41d00a0112401100504a008090096404848c80868020740906814090680874343d0090542204481903474321d0)
def E20 := psFrom 10000000000070762 3688 = row20
def row21 := expand 10000000000074449 (gaps 96 0x9034040a0340340e8020840740c8484a2a0e8220a205074048292090350250042101a06204102201403a0450144434101051a1281d0689050904a8220280202241503501501429074210210110150090742d014241410401208207419034328054051280c805024120448840a285034123502)
def E21 := psFrom 10000000000074450 3498 = row21
def row22 := expand 10000000000077947 (gaps 96 0xe81a39004221a24742907a0441d0c40a3d048b411068248050e401402074052d0320b40100900a40d104008090142e822088240a14220220e411048050220a3410414805204a0e2048248220020881120a828a1080d00a0522088819048742901a0540880281e82105a05414c841022110540840)
def E22 := psFrom 10000000000077948 3932 = row22
def row23 := expand 10000000000081879 (gaps 96 0x250120882a02680808a7202529940a2428280464040d0295088530812802120412051a05054021a0204824522022453880481d02101a02320840a40080680504848080208404283503c402206412390141452d0742a110082900a0a82a110e8042408a41e81a10401140848)
def E23 := psFrom 10000000000081880 3054 = row23
def row24 := expand 10000000000084933 (gaps 96 0x2202900a483a021006809d05a0a84d0221904481a1140687205409084123a19094048284c404887a00501d0640a15008904a243a1c8150508900868741a0e80a403a031028804041340a7207407a0290540910482891a289400a0521052501101c40420240a8150743a0a83881a2804054050)
def E24 := psFrom 10000000000084934 4104 = row24
def row25 := expand 10000000000089037 (gaps 96 0x141504a0140a1c40d1903a0720e85100a148010142804039014481d011008e85200a002028441448520120a74044d01a120428e40083a1908a022090a20140c802014150a288a0482848620504220e853464340a07201408682214141a082a0128040e821050281214202203d02a0340)
def E25 := psFrom 10000000000089038 3514 = row25
def row26 := expand 10000000000092551 (gaps 96 0x64010640d4068081d009a108250520282020443a01406a04a04412120448741c40110043a0941906a0050144090220420340e80a8120d401a02a0114834220d1d090a0464120740081d02474282068008068110341482850e848b4084028220590450541102207411068c824150290220d0281a0)
def E26 := psFrom 10000000000092552 3656 = row26
def row27 := expand 10000000000096207 (gaps 96 0x141209404280c8074054044050e848c41e402842088485a05204a401a0541101410501a08505a041010881131034241404805074050040a40e81103081502404a1a07405408412321a1340682864245010119028641a8047428a340a0a620269021034108010882409104804390120)
def E27 := psFrom 10000000000096208 3400 = row27
def row28 := expand 10000000000099607 (gaps 96 0x8834288148206d02d01a0ca00a064014008510090420685a05240120284a0a123240120a291d0a7414442c804828683a148340a072052902402814c80501220284a0a134041440a190882880241682a044851480100a0420f404d1c81a1502442a0282d0210288829491283500680)
def E28 := psFrom 10000000000099608 3756 = row28
def row29 := expand 10000000000103363 (gaps 96 0x5068684848741101208853d079029a2d0129a0a048854050489a01a050da02428284a0a41105a80a81424052004811044021500102a110540a34524641281190e20543a0109a0501028485a0240a2451681d0225068020320021a3c814340d0114a6404804487432150)
def E29 := psFrom 10000000000103364 3168 = row29
def row30 := expand 10000000000106531 (gaps 96 0x1280c814240201405d00d40d0d40220220e848e848b411012028d050d41e8150420e80d004289008220340e4110c4142020229012028241a032020200868242848806805050104e851904824121500d0148150741c80a1a32114090d09401047402743a050104811051501a09014091d0)
def E30 := psFrom 10000000000106532 3408 = row30
def row31 := expand 10000000000109939 (gaps 96 0xe85a004190a87202206a00a07428c81100501500850821e8148143a01047414814905051a021d088650090420240082101a80e848e850a80ba009d04a40a3100e81082802028434148044d02449034342d0210220040a68a4128090282a01402801010d0a68a28840a8342828528240)
def E31 := psFrom 10000000000109940 3644 = row31
def row32 := expand 10000000000113583 (gaps 96 0x68121200408820848a541481f40c8020a14220d05202a0941101a050a14a81101100206a014021c8148020a123280e83a1a321448120820520241682340241503a050802068242828750141d00281881e800832110a8341528c400a02c201a04100a801013d0142201400850102a0aa01a0ad014)
def E32 := psFrom 10000000000113584 4096 = row32
def row33 := expand 10000000000117679 (gaps 96 0x2808090343a0509050d1c80901101a1740e41901145090e8532150e4010523a0a2910ba01310441106890481a14541e82922448e8116811050481900a012042088720c8244150f2051502a41d0b201422150e40d04848b404201a0681a072019044164008e8481a05a0e80080c82)
def E33 := psFrom 10000000000117680 3488 = row33
def row34 := expand 10000000000121167 (gaps 96 0xe402409c8241d0121940541681a0080a110505028085090e848881202740640040a14a48410450e20650050242a804839024143208812921901204a00200868084434486a01221e8110020e41080681a221040d414a08a0a0a44120883a02244d03206809d0fa015014090188110)
def E34 := psFrom 10000000000121168 3426 = row34
def row35 := expand 10000000000124593 (gaps 96 0xa12240500a0a40440482a1681502811408443455029d08a00a0a26202102481e8246a052050428e85221e83505a0e81c80d0e82a0104848240040e81100281d0d0a0a8010241283214d0720321281501428881904888740808221540e84205416824450150440900a04801022090440140310190)
def E35 := psFrom 10000000000124594 3826 = row35
def row36 := expand 10000000000128419 (gaps 96 0x254320ba0a0a150281409a39051d05a028740d028d07405419041401a044390620c82e82891e80505a05d062008440b20d40b41a1d05a0884d0221d401416403d0120680140040a814086800809a048202050502404808815090a8020850141500851a4002042052051a80682990a85a0)
def E36 := psFrom 10000000000128420 3642 = row36
def row37 := expand 10000000000132061 (gaps 96 0x240a2910941480d05a09088220a822022968242205a06428c80850e40908851a1c80a11011480e4014310310042201010a59024085203a0640a83a1d02419088720287a084050b4140a0140900d00880509090250a110120487412340a80aa0710088090841d022a0ca068c80888285a048)
def E37 := psFrom 10000000000132062 3558 = row37
def row38 := expand 10000000000135619 (gaps 96 0x3a194094010449405068086844343428e4044048341408d40640440ca0129488141642432027202820501404028281200904a0681401052010a2680209a2444221680b40641141448a540681a02050e8420120042a0a2105a0e862054164050c80215027429c82d00480881a0)
def E38 := psFrom 10000000000135620 3314 = row38
def row39 := expand 10000000000138933 (gaps 96 0x90d0550088128805082110a812a0a148144812868142a048520c41224050090443a0e804140a145101d07415022620504814a2202848d0883404190740a050a4021280c81d01a0540a1081101a06868680872054048346d015011006406411202543081c821074128a8741a0740)
def E39 := psFrom 10000000000138934 3460 = row39
def row40 := expand 10000000000142393 (gaps 96 0x8864043d011a80ba03d02502810d01088044428140441640541a05002028550128883202203409022850b401250520881a0285901501048122d04424643d004247421022874050513a088090350502809a0d40641450a40e2015029108405091480a08a0a1c80509a0520b40c81505a0)
def E40 := psFrom 10000000000142394 3720 = row40
def row41 := expand 10000000000146113 (gaps 96 0x2a03434640881108808883a03404814050041200a0420a010243900a406852041028412004805150c84280a2848286a0442c805090504d409145402a009281d0743101202203a0450885208050540880481a81900404804a834088090a40681a1d0d03404825017411014221a3280440d414d14)
def E41 := psFrom 10000000000146114 3944 = row41
def row42 := expand 10000000000150057 (gaps 96 0x64010a142212174005028080a0d40208e850214541d0a82a0c87a08874021216a0a68740080a0454108348044483905a084108321d0e86202828b20290e8220140420134520285282402620202024a0904e418814743405024343a048221a08081429024243504a00a028)
def E42 := psFrom 10000000000150058 3090 = row42
def row43 := expand 10000000000153147 (gaps 96 0xd1d09028220140f40d0540905201101503a02414f40a0a0440a81288910a8141421412805024090342424144022090503411068440a80d0640e8291034050520440900a0d0a808480d0740e80a81408881120a80a04839019016424244050a443103a0e20150290420240900a0289404)
def E43 := psFrom 10000000000153148 3216 = row43
def row44 := expand 10000000000156363 (gaps 96 0x440da01d07422150251504a0741040d168021d0882202068420e8150220108802091d0e8141a0904100229002074090b40e8040a090a409a042024150020140281d0541224524244149123a1a020840e812091451c82a1106829010104340a010720c81a0320534040d0342506a0)
def E44 := psFrom 10000000000156364 3166 = row44
def row45 := expand 10000000000159529 (gaps 96 0x2214822144092025204903a142815015014090190347424288400824110008110941905d0841840a120e41100a0420040a2908168010520687415050ac803404e82e80a401a0740907431064289068440a150885110540c809091c81d050d0340a18802108010743a050e4010a8140212814320)
def E45 := psFrom 10000000000159530 3648 = row45
def row46 := expand 10000000000163177 (gaps 96 0xe8441100824143207a050904a05148145d0540483505a0287a01a0420d1240a443903204a074010042947202a028350210340a1d04882a0040482804108128150d41a268088220082451a11404a068510190482890a812110e85a0a41a1d0320081d029215390124543a0d04814242a0)
def E46 := psFrom 10000000000163178 3474 = row46
def row47 := expand 10000000000166651 (gaps 96 0xa81c804a00501214b4110082902081234524420e4134054010284a01a00c8024a0e8420e40a228148150850e8682682848e40d03414e202882054390741502890500404d13402680509e80681d0541083902a05107405048740a190f40283480040a085090253d02a0a04310340902)
def E47 := psFrom 10000000000166652 3812 = row47
def row48 := expand 10000000000170463 (gaps 96 0x104482080220090321d090080904414801402852901410a05a0104819045021502080340b4110286828041643a14841d01050a0a0820240681283906415a0e8120253434242a05a04822074054028ba061029d0940d40020420a8043412934011208808828a82c808a0d0e85a0480a0)
def E48 := psFrom 10000000000170464 3618 = row48
def row49 := expand 10000000000174081 (gaps 96 0x428ea0040a150c8720541d0341c40240102850a8034054090840940d0a0901a06808a042a028168121453a110114810801090a8245a06a024804a05150082620220741a1d03a012043409044011a834140680740914fa0620e828120284d00a01880520111041209a0141a06828040490190)
def E49 := psFrom 10000000000174082 3846 = row49
def row50 := expand 10000000000177927 (gaps 96 0xf40c409a0542201024050287a02412110740480440e8485415408400832008141402814e844042a0c82e4110516810103a1883a1a82a110087412147411064121a401343a0420443a14d402091088020087422145418809d402742d0142103902204e802088120e8140922a0883428)
def E50 := psFrom 10000000000177928 3294 = row50
def row51 := expand 10000000000181221 (gaps 96 0x741a14150240480518802150b4110141c80a1a320a923504890240082406810404206a010340d0c40a15032050483500c802321d09145409025415051a050e87d029a35020825090904805062050440420140910a83102414010040410904891f4090a8042a0a342681d04640)
def E51 := psFrom 10000000000181222 3256 = row51
def row52 := expand 10000000000184477 (gaps 96 0x20a40940104a0e81a090743a1d05108347d0145a02808084101900413429283a0501409090e8088150e841009012500d034112120081488240964048340481900d008828b40240d0ba00a80886d02104428b5074120040d0a82d0141a81b4090682680883a8010d1d02442848390468054090)
def E52 := psFrom 10000000000184478 3960 = row52
def row53 := expand 10000000000188437 (gaps 96 0x1681081a1c8054021008140d0d4068242203402a028a2a0720143a1481501d009029140901c81408740d40114a40740520083a02a0c85310289021a050103a0108110253101409c829a09013a0482a1b402414112141a0e81d012804824741508a2010e40481502a0641103a011901c80)
def E53 := psFrom 10000000000188438 3740 = row53
def row54 := expand 10000000000192177 (gaps 96 0xd4147205200408825051101a0250b40120d110280102500a06a0290a31048d4090240a2a0a81101103902408a900891d0a34220483902a0a81046a091e8020950120520220f4064088090350080a00426812342903a02a0110081404829506812045054044051234043a16801044094)
def E54 := psFrom 10000000000192178 3370 = row54
def row55 := expand 10000000000195547 (gaps 96 0x8852e81102835014143401012a0c84a051a0280a80c8120a8050a1244680a534041d4020a02204203419010a80a11a80a241a8190919404d04a2501d0020b212164040d02950e40d01168220491a0890240a3100280e4090b4010e41a1a0500a07404742810c405022)
def E55 := psFrom 10000000000195548 3344 = row55
def row56 := expand 10000000000198891 (gaps 96 0xe86d01043907500890c5009051a0902804050e4120a04281a0c8241451a809008420e8543a16814120884404284481444174145405014243200202080814089f4052052a110a2890681481681453451a80a0d052d0482834346103a0ba120a04405188144a0c848)
def E56 := psFrom 10000000000198892 2968 = row56
def row57 := expand 10000000000201859 (gaps 96 0x342a03a02849400a068740a816a0283902204510c80868742459028083880d024110102804640a0a44d0234012082014145414150021040486502902a09090a0e80f40720220a2d0242204811068083902211024190e828812101a0e40d09121902891e824143880640a62014024044090)
def E57 := psFrom 10000000000201860 3758 = row57
def row58 := expand 10000000000205617 (gaps 96 0x14541e815084140a02209401012079029d054090e404e8140a0901a02a0041d0a642a110a443a12068098802050542434151a108241a0e813a0540a74368090c8740448140228a34643a090441d08809014741c80a2214640a221040e412040102a0280474068068144a0ca0520)
def E58 := psFrom 10000000000205618 3166 = row58
def row59 := expand 10000000000208783 (gaps 96 0x541502402834641907408ba1a834641480c8243421032002024245202808e812014150741108862051d064044814221d0883a0881100a80454020281488120840480900100905a088110148b4014008140280209012910f40e824140e808880b2004142206404813a020902890ba14)
def E59 := psFrom 10000000000208784 3128 = row59
def row60 := expand 10000000000211911 (gaps 96 0x32814a51028a340a04872008443907404350241414142946a04a0441d404d00481211090a80212221102202411045014242471009a404417408804247204831004010054014168048144d0152105350221200a021000812808950520a85a028042a0a2505086802812150283901d02414)
def E60 := psFrom 10000000000211912 3822 = row60
def row61 := expand 10000000000215733 (gaps 96 0x28129f405a0141a0a408a0514542848865029a1d068541451c80a0b40e80280a741900a0c4190112090120502241409011c805202a010341340140080881483904502401014200202c841019074390340281c80a110541682d01a051283a1c8141d02850940d00a01a0540a01012024145050)
def E61 := psFrom 10000000000215734 3718 = row61
def row62 := expand 10000000000219451 (gaps 96 0x8804b409090a2d0522806a0172088441a1d0480434050290510d03428940282d02a0d1100824220e815068140840520511069009d072074144204828b41502101408740a814281414484850501205d044024091d0620541d0084409044168128d0a38814a80d02501d0299054150)
def E62 := psFrom 10000000000219452 3402 = row62
def row63 := expand 10000000000222853 (gaps 96 0x50941202a028282a100681a0c80a143204203402819028481041040d0120640240c81d053a1081680e824020e84204407409405044122105310340d02a022014024041032054050681a0120148150c848d094090ba19011081a0a80f40140080081107206a0085414e8220e82a0e4021444221740)
def E63 := psFrom 10000000000222854 3828 = row63
def row64 := expand 10000000000226681 (gaps 96 0xa110020442081c82a1c828881741d0222903d00d00411a8108010341905a032024804409024010640a80868141408404a014120a0140340d0a828e8320141a021502852034048290440901880741212121100820c800a028840080a04541a2902a0f4145050ba02894040416824520e2005028b40)
def E64 := psFrom 10000000000226682 3828 = row64
def row65 := expand 10000000000230509 (gaps 96 0x2888148022d0284804120a0d011120284821d0112402024042035042031005088508140641214680844164120940284a0a411010505090b40283d06a042051d072091d0282c824086832023902a051103402a0390740a0d048121008c81503903404483a0043a11011481501a0)
def E65 := psFrom 10000000000230510 3120 = row65
def row66 := expand 10000000000233629 (gaps 96 0xe40a010142921411004811074020504d0220950043101900d004121aa0110120d1d0740481210814534489a0520940740c87a0c8442874091e80902a0e8440a190485a0f20251fa014540501a0e8509051100820c80a40240a34190040a0120150241448340640f410202451a00814650148)
def E66 := psFrom 10000000000233630 3960 = row66
def row67 := expand 10000000000237589 (gaps 96 0x410a2e8090941a014021a15054050c83503a1d090c80a1c40a7d01d04a08814142a0d0a090442890e83d01220282902a0428442a1108829029008a443a14a1220a82a0a1a81a210342102a0a06808848540104810a1740e8141a1082214a290241a068291083900502850)
def E67 := psFrom 10000000000237590 3122 = row67
def row68 := expand 10000000000240711 (gaps 96 0x1400814320141d04826801010450081a0c868d41081120684845a00a108241204414b4110e8488854221c8147205404403a03500428ca0620681401028287424482200500d0290390642880a0904434128b401415008682404240e4028289108150242901401044146902d05094c40340)
def E68 := psFrom 10000000000240712 3436 = row68
def row69 := expand 10000000000244147 (gaps 96 0xf41905a0532074028242205050682481282474050443d0141d05900905a024110a251a1d01503a1e40d1481905203101c8210281144414e41d0282b4110ca061034486202880a09123e80c8068144844321211414620e85a091082412944d0640882890241683a0282680907a04a0)
def E69 := psFrom 10000000000244148 3602 = row69
def row70 := expand 10000000000247749 (gaps 96 0x2107206a008514c40d401a01a0441940010122412090483a1d088140a0f4054188141d034528880a0080910090050340a14402902a148220a405a03502212241200203900c8068221d0c87410804b404802809423500b2110c414834143a1a8221506862020202740281881a1d0a8116425028)
def E70 := psFrom 10000000000247750 3870 = row70
def row71 := expand 10000000000251619 (gaps 96 0x10488414a643102a08853a148208008246414206a064220214650220c81d0150390220940a390485200502105402090211022168250440e804641240919409408812050a4814150285280a412120d09401406822416832048121451411683a108082320a80d0441106891083a0a82428)
def E71 := psFrom 10000000000251620 3462 = row71
def row72 := expand 10000000000255081 (gaps 96 0x3a01200e81d0a81209050883a0d010e81a0b41d0080c809043a0020240a2504d002048120a190343d0220c40a190488407200868220a28a81502428880a14941468240a19090502204429c8108050a28c40d00a0020541081a188220d064123900a011d0241480a090b4050e864245a0d0d0)
def E72 := psFrom 10000000000255082 3312 = row72
def row73 := expand 10000000000258393 (gaps 96 0x48168110483414e85144401012880282080a80480a1502681a028441d04811081468440500d0110740c83a02825028e808a40a82a02831042091d0520143a0340a1100f4011080a2505090512806809d0a1d02d0142d06891c83a0494108014042090a834443a0a82d0041214254008110)
def E73 := psFrom 10000000000258394 3498 = row73
def row74 := expand 10000000000261891 (gaps 96 0x2928321109414741a1448e824150420540d0641208681d068c80854110c835006402a0c8525050c80a815050d04854050280e801110e834121681a108221340210150244121d091a8010441d0680202883a0190050e8640a122104a00a052d0640d02900502c84a0a2202101683a1280a0340)
def E74 := psFrom 10000000000261892 3606 = row74
def row75 := expand 10000000000265497 (gaps 96 0x8c83a1080a0340e81203a0541a09044021a1e809005028d0a8290320c80680140941d0283a0d0f40c414880d0168190c404940102a00431053905a0a6409068e40a190642414041202120a2424040280c839048d40140a83429a210489a00a064144409408c20440480d0e41683a1d044)
def E75 := psFrom 10000000000265498 3400 = row75
def row76 := expand 10000000000268897 (gaps 96 0x80500a011012a028520641483d0720081101a81a368150020541a1a020a801004250141d0420a4854240101010641d020888142428a829009028b20720a4a02288720a743214a143281281a814aa024321456409190b10108120882c800811024286401190220120d088090120a68)
def E76 := psFrom 10000000000268898 3564 = row76
def row77 := expand 10000000000272461 (gaps 96 0x390042a10822120941010040d0f40448528a83a14904d1105008094840d40840681a1c83a110940e8344414443102a0901091682d07d03428a740d06d024540502c8620880503a02824620840a28502202d039028914e8228440a120208404a0085048190502120e8090)
def E77 := psFrom 10000000000272462 2892 = row77
def row78 := expand 10000000000275353 (gaps 96 0x1240441d00503a022949a048240040a21009a390740d4052d008c8320a340a0a813428d200e8090241488041641342100828720a040d00a00a0742a0040241412051481c829f404500a805050a0081105221484148406809d0e824021201012832009a4084120a088151408)
def E78 := psFrom 10000000000275354 3458 = row78
def row79 := expand 10000000000278811 (gaps 96 0x29a09048240340a6814120281080880e40440740b416815048e408a1490a148050841a05054141429507a07a025040d026809a0840e853a1d02850a190450281900405008a81201409a014054029021014246429d0481402150283a052320c802024025415014150290050680848)
def E79 := psFrom 10000000000278812 3216 = row79
def row80 := expand 10000000000282027 (gaps 96 0x342828120640a2680a40d12210342a0d04ea014242412068242906204a04a0212034014050d40a84900a014010e81204481d01a80d0a26a0443a110a220a020541d0082a090aa00081a2442054050741d09a01a014020850340d0a290a3a15068680a014390509c8310112502a010)
def E80 := psFrom 10000000000282028 3384 = row80
def row81 := expand 10000000000285411 (gaps 96 0x504a0350108244834074051c80d0440a1340c81434281050aa0543506808742448e8742a0a29c82281c81a80d0b200c80441881a0a83902a064010484101a0906852881a80e80c83a034010a21008685a01201d01a14d1a81501205a03a090481121022801141a0542c81d06a06422168310288848)
def E81 := psFrom 10000000000285412 4036 = row81
def row82 := expand 10000000000289447 (gaps 96 0x1472072048441081505432090a74320440a812209201a1082885008514882a0c41102291a8242140840682540480a1480a0900a03a011c8028190420743902209148409881d40214010102814286891d0240280a1283a08812190521d0240a14441404010d0440e41d0b2048)
def E82 := psFrom 10000000000289448 3144 = row82
def row83 := expand 10000000000292591 (gaps 96 0x1a1d0e40a80d02864110512122011c81502811221028910819014247402110d1488441a0228940d0640e41d0120720509106888040e8150140482d020a0643280240e874220880e8114091d0b20341040480281550190440502a0b4110940481501101d401044a801044044150e844141a0)
def E83 := psFrom 10000000000292592 3612 = row83
def row84 := expand 10000000000296203 (gaps 96 0xe40a12501903500901d01501010741a050d1c83a1424a0287435048940d0a812a0a1211074022850740440e86844020900a07205a0681a06874048110a34210720420488828a242214e202a0540a0a0b401a0440880c81468e41209e8142a09a008c80874110040a151d02d0050320)
def E84 := psFrom 10000000000296204 3258 = row84
def row85 := expand 10000000000299461 (gaps 96 0xc80890882503a0485500a15091240d010f4034010a802400413a0c40a121900901490821a2d0442846a04d0289050b2021480740c87425028241a24343a0e40a5a008142214a241d00808320320620282209110a2a08412042834010480880b204a05121480a06a0041211008)
def E85 := psFrom 10000000000299462 3246 = row85
def row86 := expand 10000000000302707 (gaps 96 0xe8110507401190485089068483404482901a8110da07a00a02a0e40a0419029c80d04828040a0a80d02206a05241a050b40840d0a8440902891c809024220a150688828280901a1c8134042a01a0519028240c8094d1c839012051a05042054090d40a80a11024120a042029140c2068)
def E86 := psFrom 10000000000302708 3342 = row86
def row87 := expand 10000000000306049 (gaps 96 0xd042414340448250040500281d0e200a05402143200a02502281408440a1281412088486a008284429a83103103a089d024084088550190710050082804047429480a1940915025343a028541e81a02121208824710120220241a0e40480e81d051c80a023900d01903428c80a0d0a7a0)
def E87 := psFrom 10000000000306050 3542 = row87
def row88 := expand 10000000000309591 (gaps 96 0xe40a24110114021a281202d01480a54220640e8090290086853d02a0240282a1481080d0240224740a11008543c81a1a14e400828108414e40081a114090a2a03402402245a02210290681a054146480c41109048328010520120482208808441640041540a542414068123d0640a0868050)
def E88 := psFrom 10000000000309592 3742 = row88
def row89 := expand 10000000000313333 (gaps 96 0x17200a010540143414220e83d02a088042d0720ba0480501d0a20043d0420882900c80a402409028642500a010501410804141a1d0885a0a8040a811022a088020e81168050254281064190040283a1c83448c81422090a6d009024210340281239008520641080a3901a0881d029054220a220840)
def E89 := psFrom 10000000000313334 3668 = row89
def row90 := expand 10000000000317001 (gaps 96 0xc848e848590f419084091400a0a8131012d04503901220d40d108321a28a1501a0441208805052068085346416401012014090281903902a0640340d0a80a1d0086888250028044009018830806822050d4050d1482a1482505220508842024110684434342107200a01500280a01072062048)
def E90 := psFrom 10000000000317002 3640 = row90
def row91 := expand 10000000000320641 (gaps 96 0x1a00480881a050680880640d0481500a011214620020420464088050148e850505125004801048120d4050e8291d0c82b4028294107400501d0d0481e8022910085390210146851e82480540a44110320683500a81d024040a02a0e80080e41083a110c81d02208202240e80a83a0882)
def E91 := psFrom 10000000000320642 3612 = row91
def row92 := expand 10000000000324253 (gaps 96 0x1c4052214882b40f4010a824743204811d00d4062051680b402235024268240d4074190042a010f4064052243d031011505a0e8242874044110340d0e85902441034142428a32054010720041220410882a02406808aa0246a0a74242a4188008090248540901a02a01121468)
def E92 := psFrom 10000000000324254 3600 = row92
def row93 := expand 10000000000327853 (gaps 96 0xa842091c81468141c82928020b20a9051c8074021a06850106a08404401028090540923474141425051a068098806808a0f4010d0910829a28481481d06a0505068c81500c809022025019012050202808812141412128a82a02204901080a1505044a80ba02a0540a2a0a12050)
def E93 := psFrom 10000000000327854 3344 = row93
def row94 := expand 10000000000331197 (gaps 96 0x2a050a10a09a110902409044804148a288416831034042a0c2008284850907a0442910482a01a02410402a034190e8620b40480a04811068a414d14283a08405064010f41444110040283d00a0e201205402401a02740540d40083681d0840080e80a29881a0140040501d01212108150520)
def E94 := psFrom 10000000000331198 3486 = row94
def row95 := expand 10000000000334683 (gaps 96 0xa020518814440a1281480a120e80448d40a472008242d028481205408806403503208140590120a814241a80c40885286809051408541a804720285146501340100101500a80d1a80102204864010110020950741e8012004101200640d0a24534420a0428a83a0a80040741472094010)
def E95 := psFrom 10000000000334684 3774 = row95
def row96 := expand 10000000000338457 (gaps 96 0x284100a008090520905055004402851d0543211090a4090a8150089050241682414020ba08804040a1508804310040450a0a3a0900a028a84402144088485201202720481120c40420340881440904406871034410050440a0082419024540c816816d02a0e82d008aa025120902902a010)
def E96 := psFrom 10000000000338458 3504 = row96
def row97 := expand 10000000000341961 (gaps 96 0x340d20291024190e8242414321a210220541106a0291d0c8740a14e85048004091c82a0d010a4050506a0519048280415035011422190a540a121a80a40e402810812390043900890502d01214020906408a00101504a024429a02188220a281a009e8089068240a12220a0a050)
def E97 := psFrom 10000000000341962 3270 = row97
def row98 := expand 10000000000345231 (gaps 96 0x14d014089190a80429106a008d4050a243a0040a87101454321a0681490909206808442106206868d4020e804e85344888442451448041a8228110741a0080081281502743d01190220914d0740440482942200890e82474241102a1212810824524620350090241103202a0)
def E98 := psFrom 10000000000345232 3180 = row98
def row99 := expand 10000000000348411 (gaps 96 0x340d0190141422800a05a0c40a401a0539053281440b200d00a188090340a008294a4432128320420108010286824010a81120a04285c40740211068684a0c81206a03900881c8247428a3435008a20a34448088240964010d0908a0a0881a1d0687414285103501a0883a0040f40d0d0)
def E99 := psFrom 10000000000348412 3816 = row99
def row100 := expand 10000000000352227 (gaps 96 0x284891105110a110044814090e8139052a1d01500444a8443a0e828080a04e8141440202a015074390682120541d00403405490a81881220808903422150e86503a1083209002054320868021d008c85101468a0d031048b2048c8420a440881a0680240a0100a02a034520)
def E100 := psFrom 10000000000352228 3262 = row100
def row101 := expand 10000000000355489 (gaps 96 0x390542c8010284a0a4110a5241a03a05a03a049016424110208090250d00e804c40480a05a04408a4028685020a0d0e82c85422010c404a81414141120441440500802110941c83c81e80500844020081a2903200808b40a802120d00a0520521074047206a06a0a08e81201402a0244a0)
def E101 := psFrom 10000000000355490 3578 = row101
def row102 := expand 10000000000359067 (gaps 96 0x2682901282c80a286829c8050082420a28411008120c40280280082c81240d0040f41900a07429a390420d40b681c4084090687401034042205a02501502a0341d068620c80202120e87a0a340d0440c80b907209121d02a0420420502150289090a4020216831052011f40504a02d04408804)
def E102 := psFrom 10000000000359068 3880 = row102
def row103 := expand 10000000000362947 (gaps 96 0x10d05a028420342454147a0e814221c82d0040901d02854021d03d00d0294a68282a0087419029008b400844090243209028289108210540900d01904409050822472028420c82e811240488814241310287500202090e8440280820340439042091f4045a0021a321082d021002150)
def E103 := psFrom 10000000000362948 3560 = row103
def row104 := expand 10000000000366507 (gaps 96 0x341483a090a2a0914812010e8243a121a1282850085422142540a0d07203a80a442481a141d01a812815051a8014020500412008543a148090690021682506409068a350090440894120e8143a0a40e842011040e81090420e87100a0202090e810805194090503416808110048340a80640)
def E104 := psFrom 10000000000366508 3822 = row104
def row105 := expand 10000000000370329 (gaps 96 0x740540e8342c8008220a4091d028282a0310220683a1480280a80e811052005028505204205080e804c40281504503a134088741432090040c4108144848010244a050081a020a0040d110241d025408814816428c82a81a0a1482a0102850100480282a09104014141121a0505901064010340)
def E105 := psFrom 10000000000370330 3634 = row105
def row106 := expand 10000000000373963 (gaps 96 0x142422190640a282294e81429048241a044005021002024041010c4140900a80507a0540502512a02416400808681a0e8340a150e40100a0081101102a0640a0b900102280140a0410d0247408400206842081015014108342852068440482214a12052042010d090b4051d0d0282a0a40)
def E106 := psFrom 10000000000373964 3570 = row106
def row107 := expand 10000000000377533 (gaps 96 0xa409082014800900240740680a121405029a08081444148c87100404345202842806a0190010220841c82a1d0502068021a0481220341427a0e41d01414640883a090e81424134420c874290829a1a1454150a410141a0020240a1902a00d03a050e802050224250090262002054110)
def E107 := psFrom 10000000000377534 3456 = row107
def row108 := expand 10000000000380989 (gaps 96 0xe80640b405a00a0c811053a1282428a254148852024122a010240a40b41a40a12808147411120881214087a091108822801a008a44320a82106822f2050a12809204140868240280c41940c82a720c828852c80a81a0a100d03a022404291091081214514a01080740)
def E108 := psFrom 10000000000380990 3408 = row108
def row109 := expand 10000000000384397 (gaps 96 0x121d0e4120a1d091428509a321340ea028240c81408c2021032084068243209091d051a110288043a0682901a00203c80e207200501204280414e40280901206404808a48120a1a09e81a068221240c41a81501503b40420a28d14710142101a2428e82901a8110e80900a0103a0020020620)
def E109 := psFrom 10000000000384398 4082 = row109
def row110 := expand 10000000000388479 (gaps 96 0x10a24350247409051481204816821014142900d010a0d40528028d01402852a8090e405050140d0a15014285012044142428a12050740681d068901090504482d01902a14e2048920240a1a80101220a2050c81d00907203414a64310443906422814882a0880502442051a350720)
def E110 := psFrom 10000000000388480 3492 = row110
def row111 := expand 10000000000391971 (gaps 96 0x6868c8420941083903434283414682082c8484e82a0a2890c87d0310140080a8340e81a00201d010804a84420804d040a07206404822144a0208529680481d062068b40494050c84a04a02c815032174008620881206a0640a044024032039048b40488110390743102204c4010d0)
def E111 := psFrom 10000000000391972 3562 = row111
def row112 := expand 10000000000395533 (gaps 96 0x8c8148122201010a0101205409a03434090481050252d0543903d024541101a0509a401028022481d00419022008885021d0d02824143a8048088190d110083503a140901280e80d054021442054048120a0103412050841680880040480a0220141501501d054110291d0514885408814)
def E112 := psFrom 10000000000395534 3468 = row112
def row113 := expand 10000000000399001 (gaps 96 0xa1a82950680501080d011483a04200e8122d02422044051c40d02201214220486a00a0d14248a08084a0b20284207435048a8128c82907d0347432022200407500681452d01a0887200a010940743a121452d01a0e814020211024320910620390010282a0d04a243900428814220420)
def E113 := psFrom 10000000000399002 3798 = row113
def row114 := expand 10000000000402799 (gaps 96 0x12a06201d0347409013a8108281024110840509a012091d0f40d0341235024240500880e80101d01a0a82804140c81682a0504500a090440a050d14c829a028104a6828140e80a24743a1d0341240444084028148150441881474340a06a024290143480c40e415090428089190940440)
def E114 := psFrom 10000000000402800 3524 = row114
def row115 := expand 10000000000406323 (gaps 96 0x3a190881d00101101d04a050540d415008320a51504828340e81445002012024050a81102202834550291091d054e82901a0506a02a0ca0290244a0a4409280e40220a02028142d0487a01880508e8028046100280e404412288406824292090406404541d0e84501d06808504485200a0)
def E115 := psFrom 10000000000406324 3688 = row115
def row116 := expand 10000000000410011 (gaps 96 0x24112149900d0287434500814241680106d03103a0841940a320e4190340040341909a068740440a2c848720041740501a0841d0b4148404a150150110280112150420f201203a0320a2501a8022902a01041010e8488808e82a0a2a0d4090908824743461015407400818822146808)
def E116 := psFrom 10000000000410012 3738 = row116
def row117 := expand 10000000000413749 (gaps 96 0x25d03a010a534514290347d005032028340101428480903102848164245439012008142408681500201a00a1a8243502681505403408a0742428a483411050a828a80448e83a05501c814687409a0a204a442a1d04a014220082c80a809d0541740840d02202a0a80d004100402a0)
def E117 := psFrom 10000000000413750 3504 = row117
def row118 := expand 10000000000417253 (gaps 96 0x240a82808143501504a0c848a87400809068740840740906890a81505068090282a0a400829682910740a0806401010040a8143501010294520543a1c832150883404816828d0640040220485414284a0087204200101342500a803a02890902241480140c852a04a14168148346a02808)
def E118 := psFrom 10000000000417254 3494 = row118
def row119 := expand 10000000000420747 (gaps 96 0x94e41a2894054050941c8240501a1209042024022080d0841a1a023a148388128020a802406890a2d051903e80d14c820844288a0a040a02411048520d0480a1d091f4088720205034280a0541a80d082029014422190b41a15028282a010434122848008146100a24743a1340)
def E119 := psFrom 10000000000420748 3454 = row119
def row120 := expand 10000000000424201 (gaps 96 0x24086a07411002022e41480a02284d1480a1212110a409a14522910252d06884190a743a050b20440a0440241d0d1240d0f40a2a010d010e81081082680e82105102414150041528481a14f40a408874244903a1d09122a122a81a090041680d0940a120a3a150e41340)
def E120 := psFrom 10000000000424202 3128 = row120
def row121 := expand 10000000000427329 (gaps 96 0x141d0f40e822050104d1c8284e82c8268742a094010480507a0681d03404048168321d00409402d0090e813451a10819034347202420540a83a002032110b40b40a4202720241680d02a068350210120a84411048286808620224243280483a0120511068a5209090c8443428d1240)
def E121 := psFrom 10000000000427330 3394 = row121
def row122 := expand 10000000000430723 (gaps 96 0x2950b41a82a0d0508241405014150720886501080a81480a11220a8120a80901103a110140440340882a04510ca028a120d1681502890d40840c8110540502100900a06100282a110514111090880a1280212340d00a0a481a020740f4048146808420ca053448501405d0a403200a14)
def E122 := psFrom 10000000000430724 3470 = row122
def row123 := expand 10000000000434193 (gaps 96 0x21004220a8402100209021019010d0841428143a0a82a1108207428505068142a0100103e80107408828840083502a0a420ba00402802400814088145d0d40081a1d08848880a80a828d190a50123a1280a148090320080502934044040a10819048529483d06a0482a0086851282103a0)
def E123 := psFrom 10000000000434194 3754 = row123
def row124 := expand 10000000000437947 (gaps 96 0x9090280100d03101080882423a012054120a0881220a6851504409008141220c4044068143e81a320d4072050850540820906850100a0e85120a3a0988110b41101088240206a0040a11041407a0243a148828ca05120640ba0109014220a82a0d0a5a0940a3a12190220882)
def E124 := psFrom 10000000000437948 3104 = row124
def row125 := expand 10000000000441051 (gaps 96 0x29681d05304028a0868440906808685150882834121480a22090082d03a145414e40e8288281680880500802028220a2428a802814a4208825014809044150e8043a08681281881a14740280a9c8142a028720041483a0a8190509c82448a689010e409a0901a07205a0220)
def E125 := psFrom 10000000000441052 3142 = row125
def row126 := expand 10000000000444193 (gaps 96 0x900205090a120883a08805034340481105406403a04a01a05a0a020c81101c814680480100a03428107202941411048486a0112010909051d011483e81c81213402522023902a008020087502901200a0443a04818405207201900428a090284287414814114e80d02a1a80881680a108108050)
def E126 := psFrom 10000000000444194 3884 = row126
def row127 := expand 10000000000448077 (gaps 96 0x441a020480480f4028143a0840141d004010e81a0e8342408541d0e41d04418824741468b41040e850501412134088289123101902a0a150c81d0340104848b404e86200500482280140b41c4021103a090141d0d1480451502884090505409010e80902990241e81a120281e8020a815048)
def E127 := psFrom 10000000000448078 3430 = row127
def row128 := expand 10000000000451507 (gaps 96 0x3a1a1a0240a5a0540d0841280680214242d064150420640480a0a0281040a200a0d0640a42091083102a091a80d01268074012012100200868d4150440a2190040a2a0040a08887d008209682409009505416829108844110242a81488488824050320540a2214a2283101201400868)
def E128 := psFrom 10000000000451508 3290 = row128
def row129 := expand 10000000000454797 (gaps 96 0x1204a810e811028242900080740483401031010104480420343a1881500a0150021a020a1451508828641428480844120a04342a050741494048a05902540120a1412209404881205483a048310120914a0500910e82d41440502244206a0641081428041342a0410a82810)
def E129 := psFrom 10000000000454798 3276 = row129
def row130 := expand 10000000000458073 (gaps 96 0x241500202021a40c8442a0a3e80902805022190e20240910e82a0281280502150282848a2a0b20020b2028341428520e85a0541d0340040241a1a11024021452a110912141415008541214541a80502405050082d074145044821680d03405904482205051083a10822164004010)
def E130 := psFrom 10000000000458074 3180 = row130
def row131 := expand 10000000000461253 (gaps 96 0x2204884810d04812d02429d0a41280880a8321c8024012011480a1219028a2011310164241201121a08c80682850740ba0440286413100880120120882a04a822090205004802872011a812010a1a02120902242a0da01a00a044110742a14282a05050d14a0a02a02a0a3280)
def E131 := psFrom 10000000000461254 3268 = row131
def row132 := expand 10000000000464521 (gaps 96 0x90a40912290290328050104a80a0c40100a00080a405088501010a090e804128282540a3a1280a028292121040882891a0280a220a40b204080a83404342e81080901d028a2080c824340d02852068a5350743448a741a044024020681a3a050a40083a4002050681500a0d11082048)
def E132 := psFrom 10000000000464522 3588 = row132
def row133 := expand 10000000000468109 (gaps 96 0x244828110021082a044d2039048287202540a04f40e83a0c82103a02207404742481d0040c40e4150254142409d091e81281d0d044090a8044002050ad05a0683202720a6203205d00a1e40840a1010d0640a0e40840491a1a0224442850aa008fa05a0541d03a01902a14914687a0)
def E133 := psFrom 10000000000468110 3672 = row133
def row134 := expand 10000000000471781 (gaps 96 0x1414241a090a821034113a1681540520e40906202a0e4090e83500890687102500a0d14e813480e82100205100410a40241a82210801051a8088244404420020320b4010241a148050441d0d1d044148806800a001012028042a028742214682b412320483a110404064010106404203a034050)
def E134 := psFrom 10000000000471782 3720 = row134
def row135 := expand 10000000000475501 (gaps 96 0x51e81281494110a6a0e41508835028040220150142409d04d0a80100448e83502404268068320083a0502088844028048827a0291200805406868b41905412807402902503416a0841411450a8244a0084811d00900a390142821a1a1481f40a441a09014090d409044145d0)
def E135 := psFrom 10000000000475502 3300 = row135
def row136 := expand 10000000000478801 (gaps 96 0x2d00880e41103406a02d02b40a0a0508a028a685200480223a02501710090520220720120220d0491940fd014882a04a02a0340e80902902a050fa00a094010220590150685090212028081a04848720c82a0112388190210090e404e802028710145047d00900a40094a20120682285147402404880)
def E136 := psFrom 10000000000478802 4842 = row136
def row137 := expand 10000000000483643 (gaps 96 0x9a050140a80c4024120101480d14b203d029680d04868120840906a02891a0c80a831013880080507419014110720f40d0105088040d05320740641680201408868c20140102901d02a090681d0742214f4121424210388034190e41a19402a0280888526808828140480102e80480c81102a044320240)
def E137 := psFrom 10000000000483644 4098 = row137
def row138 := expand 10000000000487741 (gaps 96 0xa6890a1042a190a804090150220280d0140850285432050444051502742a0a80900a0840a9540840a80d06a090a829c80d02890a8088050284a0c80c80883a0906808208b400201204a20814485a0882828484281906a00410808808815054188110a484828914f40d0a848)
def E138 := psFrom 10000000000487742 2942 = row138
def row139 := expand 10000000000490683 (gaps 96 0x3a07d02501064048440c80950240e81480682910741204441501439048212010480903500922281208840da04828081a04429d048142474241d0320140d0a24443428d1a819059009012280882101206401201a08a0a2453412090502720a150094e850a804a32021a014110)
def E139 := psFrom 10000000000490684 3264 = row139
def row140 := expand 10000000000493947 (gaps 96 0x72050910a53a05405050e400814620250404120109062032089d048340472091230816839068a414041444054032048b4024050821d09090c868a110141412890320320a8a814420284421068ca072090501414a6208404c403400404d1102206d0120a01050e8010)
def E140 := psFrom 10000000000493948 3072 = row140
def row141 := expand 10000000000497019 (gaps 96 0xe41411d0540a81102282a0c8140d02a050682d04103a0a80681a221d00202a0a8420e874221c82452428a34805a82d075013401434042d020808514b202a064120081640241940284a0020540840720087205400808b40a6419048440240a12008681a06209108110085410824440988090520)
def E141 := psFrom 10000000000497020 3828 = row141
def row142 := expand 10000000000500847 (gaps 96 0x268a406806812220907402282839042011481480868a2a0e81414142444148128110020511084123472022a048112043a014094052414220109068110441205068240a010882883424143d012021a088720110122a0e80a050e8742448282429222050a48e81429240)
def E142 := psFrom 10000000000500848 2650 = row142
def row143 := expand 10000000000503497 (gaps 96 0xa7103a128140203a042022065028424120a090c8741a80482820212832023a16822010d0e8285405145409050d40482842004244a0b41d02404850141416825028041d06a06a044c40a0451472088534520d0e802812090243a0140620720541a11069008482214a08141d0040d40)
def E143 := psFrom 10000000000503498 3440 = row143
def row144 := expand 10000000000506937 (gaps 96 0x3a072020821204834310650141a05021a022968242900d40441120506829d0c852a0483080ad028887a0080902214509068484a090320c808440215064347d02680b20242e80940d0b416822145082680d0e84828541a80140d40828028340d0310508240e41a8244a02828540440)
def E144 := psFrom 10000000000506938 3664 = row144
def row145 := expand 10000000000510601 (gaps 96 0x34442203a03a15014150441a110143a048090120341408254110e82891c83444021c83a090920142a0a2943404e81202414282d029906a0688416802122468082480c2068da0020511091c8221d0d14c848d041200a024108342a00824143202411044023a010e40140d0109414)
def E145 := psFrom 10000000000510602 3080 = row145
def row146 := expand 10000000000513681 (gaps 96 0x9402203d0134520e811004420680204a0541e8110c40506a04822268aa0540a014050c80504a0c8420481208090141d0f408822120a1500a042068141a8142814250642a08828a1014094f41228283a1500854242a07a068540283452d0343428241a14050310310284202680b0814)
def E146 := psFrom 10000000000513682 3498 = row146
def row147 := expand 10000000000517179 (gaps 96 0x2810d1408242209a012a051d03a0420840a40880a24350240a05a0094284810340541083d03d01204b4150220848c40d0040e829505108148d4054008483a02a0a543a088221880080480a024088041a80504a8241429682901429410a04741448287a090880480883a0d40)
def E147 := psFrom 10000000000517180 3160 = row147
def row148 := expand 10000000000520339 (gaps 96 0x24011021024290509014247429a3906424680868540a250520f40881680d02501452034121a812502920d052028542340642205401409084028388140414141882414147a090880a1109414540880106a041402441340d01428a19050080081a08c804202c810804811032048282a05201a0)
def E148 := psFrom 10000000000520340 3764 = row148
def row149 := expand 10000000000524103 (gaps 96 0x2990941d068150144894108020d40483a0641100808240a83a1211074150742a110e40102d0114024d021014121840a24090441d00808441502903281d0285a0e8050121083a0a409190f407408412390142208804410248148a06412110c8241a0904414e8420d20140a40740480282c81a1d02e4010)
def E149 := psFrom 10000000000524104 3970 = row149
def row150 := expand 10000000000528073 (gaps 96 0x885414743a146a032074090e41a8134245245880a240e81229c809440241b4091d0e8120940a10818404834210241448a80102214114e812a0428740101d03501101900434190346a004110a0a06a05d0243431013a128321c8045220d004034010a83a12095014110280808320)
def E150 := psFrom 10000000000528074 3344 = row150
def row151 := expand 10000000000531417 (gaps 96 0x120a346a048340d025034502120d0742c8010a24321488522008390741a108210483a02541468484d401a03204412047d00e81d09a03a0541d0040a2a05091904200a011905400814488851028280448aa0720404034014050a8247a0440a40d0a042a0087208839002008068020a010)
def E151 := psFrom 10000000000531418 3324 = row151
def row152 := expand 10000000000534741 (gaps 96 0xc414822090082a12051640282102102a0a41080413a1e81a81040684a04a0320505a01681a8028014048511068020120e8210221d01415050a428c40d40880415024068108121480a811008082844320682204202810410c400402a00428540a5210741a002002816828506a014143500e80a46a0)
def E152 := psFrom 10000000000534742 3888 = row152
def row153 := expand 10000000000538629 (gaps 96 0x24010e402320908828c40740084101205023500a0a824513502905a04828041a80104d005400a0d0a310108802098805014247a0141410104a14204a05408d404500905128020440a8120c82390110c8741590290242990e8543a0281486a022028240e80a3428541140240e81900a0)
def E153 := psFrom 10000000000538630 3550 = row153
def row154 := expand 10000000000542179 (gaps 96 0x2188350243a050e41906a050419024268720d04a852200404808800a04204482204040d0a120e8350289088640a09281081a8020a10400204a0501405204811940c8143281452008141a020900a02205540884a008440c403a0d010340281502405002050a104204a0168011d0140904a008)
def E154 := psFrom 10000000000542180 3720 = row154
def row155 := expand 10000000000545899 (gaps 96 0x82a0840a48150a28e86821a0a40240881415019024620a410839006805050d190041c40c8282014246a0a80d0190740502e8720d40902411024044880a0140a1d0064005009074321e802110e851a81d094110282a0a1d015061025028a2a415091240485a0e81d0020083214402864148)
def E155 := psFrom 10000000000545900 3708 = row155
def row156 := expand 10000000000549607 (gaps 96 0x4a02a0a0a810a150540883a110841424090882a08828240a404207405002084088246500e8090a441425110240208804a86404420504200414208190590820020a41e821028112282801004220a40a1d02a1408740a1883a010d05022051a00802120100d0220900202281101481040)
def E156 := psFrom 10000000000549608 3264 = row156
def row157 := expand 10000000000552871 (gaps 96 0x120d40b41906404824514120a0c806814250110021212a0504821012015016409150e80102a0d0900802020881d0c82a0220720a4894110a720a4120e401a0e85a00a07405014010642d00854050741740a420e8640428e82d00c81a1104a03a02c80a81210742e8048147409068a4110114208)
def E157 := psFrom 10000000000552872 3752 = row157
def row158 := expand 10000000000556623 (gaps 96 0x3a024296404a0083202a0282102428120485120a1d05422061016a05412839064310509d0590a14150120220140444240d00448b40140441a3907205110e80903904900881442044020a834284844242a051c8112d008c84a0a74021a1d0450243501429028740485a00825050)
def E158 := psFrom 10000000000556624 3348 = row158
def row159 := expand 10000000000559971 (gaps 96 0xd148810a0202110e822834241880c852503500821a121201064110e85a0684409074044080287424740a050b4140500a40a020541108828a53901429940e848e8534440868320480a120a12390501011035012091e8390640e80082404242a0541a14320d40680502a01190)
def E159 := psFrom 10000000000559972 3036 = row159
def row160 := expand 10000000000563007 (gaps 96 0x291091d0141a008120d0520d13402689a010480a80219400a0485418824483900880d03421052e80e824524440a022680a80c8108010440a1a834281200439026850c406a0a2411044168028010142990340883a08a02502680210122d0484a814143a0a9683a0040d1904814220481a0a40)
def E160 := psFrom 10000000000563008 3826 = row160
def row161 := expand 10000000000566833 (gaps 96 0x84a068740d03a0e402350020c823a048540a2c8050e84822012084110104340c40041904481441004220e848e86890d0e8511101d05a0905a00a15020a803414c81d0244201204d02c811062048941205062028350144a028443214c416808683a1a822068094041902100240e419054)
def E161 := psFrom 10000000000566834 3636 = row161
def row162 := expand 10000000000570469 (gaps 96 0xa168046a0e409a18809d0e848341f40741411d0513405409090508406a0345201203a0640140502141a01414940a81a1882414150590290082541a14540509110641d0241940a288a028940a800814a2048a40481212320c8068122a050e40280a084051281a0440e41082885068740240)
def E162 := psFrom 10000000000570470 3542 = row162
def row163 := expand 10000000000574011 (gaps 96 0x4520a848905050140a741202802804201681462068e40d0fa0420d034094123a0e83a1a0503500100a0285e8049014281204a048c415404831013d00105a0740a10140900500080240541d0509028140a04240480a80e82e80109090a61034524042a0a045390285409a0683a0a3d0420240d0)
def E163 := psFrom 10000000000574012 3876 = row163
def row164 := expand 10000000000577887 (gaps 96 0xa0543504a05110c404a850a1082680880d06a0241d011236814e8240900a8068243a190a68840a0e817407a01103901d020814d14517400a012a0440900a00900201a02140540084100a1500a0220b405406a03a0940102824145121d0681401013280483e80502501d0e403401142420d1081102a0)
def E164 := psFrom 10000000000577888 4116 = row164
def row165 := expand 10000000000582003 (gaps 96 0x90682851a128145a0a4891411c82834084023906501424021a0944050502802025421028520410343a02a072068541280a80280081281681901408a40250050283503a04941d01414a2541902408a045490a0e811028542844810a090b410815035018805a01220d04a720)
def E165 := psFrom 10000000000582004 3294 = row165
def row166 := expand 10000000000585297 (gaps 96 0x11d00a0d0e41080a08a0481451900280010048020680681281102441a29044221c82440050210120680903e81d0c848b40c81454140503448b41451a1101d00a11010e8240822a0a814021d0e414d01054a5a0920241415002122102103c81d0a74242901201090a8a3a1d00100640)
def E166 := psFrom 10000000000585298 3552 = row166
def row167 := expand 10000000000588849 (gaps 96 0x740a82c81228140c40a40241340084804014050540240a1504810d045091100854096404828905011683a0e83a0202168010440a0e815072010340908680946503a12135002144054110681101042452680a40c413400a0502090540d0e84426808a008816812810a814168048441d048)
def E167 := psFrom 10000000000588850 3658 = row167
def row168 := expand 10000000000592507 (gaps 96 0x680080c85d0321281a09068020020242d048a442c810815028540903207404010310440140208086848440a0090020e40c85429d0883a0d050d412250740540641720e200a0111200905120a0102a0c842028534110806400d0184028020741a008095028a850281a82910240140e8020c82480)
def E168 := psFrom 10000000000592508 3972 = row168
def row169 := expand 10000000000596479 (gaps 96 0xa089004108190284844a1d03a1881411034190041204d01d091d011683502424041040905341148023a05054122107421074390720e805028a04804a83a0a2a094014008684412341d0141404520040a80a1d0a502168148110840a81080a010120a4022103501104415054142)
def E169 := psFrom 10000000000596480 3140 = row169
def row170 := expand 10000000000599619 (gaps 96 0x44020680215044021a3a1902414b40720120040540a4042028d12320a80a0a21240390120a1440840108848b41d0e848940f4034122a81215008682900881103a0089148250280a03201409025429b404a4091b408822852d049025064043501a804401409014120a1a4088340d010a110b40a40)
def E170 := psFrom 10000000000599620 3940 = row170
def row171 := expand 10000000000603559 (gaps 96 0xe80a47c80e40a39068741108808c850a020910d1905200808a0a8050543a0880d019019028e8443904103a1d400204201044828114741140c85a0e808da048e8020a4850d40e85090420482a027204202a0440082100a094048320c8390043411018808a0d0841c40240a8045a05090)
def E171 := psFrom 10000000000603560 3572 = row171
def row172 := expand 10000000000607131 (gaps 96 0x1e81228e40a124620c8541d020a034241100a05054108042848220a81202420541505419048286414682841540f404e414940a10807405123a1a028088114188146a0083a0420a010310743a1c83c817405150a12a03407206102a190a7d00e80082451a0e40a7428882a0d0c40d0)
def E172 := psFrom 10000000000607132 3592 = row172
def row173 := expand 10000000000610723 (gaps 96 0x284a0140a204a44390228148011040883a0e8320208884428a2a0464123a120a1209028884884050e84a0140c81e8090741225012d01501462081004d0451022a0485321a0903a0e8420a020140c81105a045090c4050824640d0289050114e8285a06412022028240)
def E173 := psFrom 10000000000610724 3008 = row173
def row174 := expand 10000000000613731 (gaps 96 0xe83101203405409501d02920850941080b400a012064128240901a02c8741c80440081c80281101a8021505a014008089a0682905414050043101481d0120500812190288850a80a21068081415a05142854321504a0143a1a11014150850541e80200830804815390720a120e828)
def E174 := psFrom 10000000000613732 3430 = row174
def row175 := expand 10000000000617161 (gaps 96 0x1328082002090481a0440241494050e874144882044220a4043406a050b40048048420c80500901a051e83a0410881507434280a01d0046a0a620e40340885043a80920142505141103a110840212808081a40e414a40a80d071032110a8220e86502a0881505150440a0905090c814010140501a0)
def E175 := psFrom 10000000000617162 4058 = row175
def row176 := expand 10000000000621219 (gaps 96 0x27402850829a83a050ba06a0912101034508740482890082a81a09a01404501408687a0e811032120a188021d0240902441507a0c87a0a40b404402402142502a008488842034190040881212021211902a1a80a023a14c8081404824240880a0d03421028404839012923a0440)
def E176 := psFrom 10000000000621220 3300 = row176
def row177 := expand 10000000000624519 (gaps 96 0x1104412a074008241901901901642a0340a8340103501101a0d41a32122a1c801403502503101501429081441d06854148250343101190509d40a412221a321140140682200a0250742480c80214340a800809022a0d11014050b4050c406402825048244502904503201400a04a025d008080850)
def E177 := psFrom 10000000000624520 3838 = row177
def row178 := expand 10000000000628357 (gaps 96 0x22012a154010e804342e8010d04c4050fa0441881a09f4034190909022012a1a810502d00a0a24110140d04405032091c81d02686821a0441a2850e40a1288a00100d01d01a120a1a0a050541422a0d0e821008c824242204480c809008008014150b40a1504501881a3881080a110)
def E178 := psFrom 10000000000628358 3432 = row178
def row179 := expand 10000000000631789 (gaps 96 0x5062014021480d4051682472048340a068082350541a80e80105090440889012a0a80905021740880a090a8010120880419064120640a680808a48c848412002008068122214a02988074005002805a004514320c84a0283d03a0503a0534350014053472088515014220d00a05d01102)
def E179 := psFrom 10000000000631790 3684 = row179
def row180 := expand 10000000000635473 (gaps 96 0x9c81480a815048b2052205045084088121c8020480452990484439034340a0450280d01080040d0d0541412090442a0d09014044100e81090720841e809a147205b40d1082414142740480a80a81421015028a241a05088522044088720a864310124742a1d06848e868)
def E180 := psFrom 10000000000635474 3138 = row180
def row181 := expand 10000000000638611 (gaps 96 0x24051a050fa050d04d02d0740a050c82a08404829a2d00103904101200404483214d0108a04201a0020a44245220a0a8048090520340040e8524020c84824123a0140d1d091a8120d4028341041480808251c8088221d0d08824020285a025a0c41040281205089a02804801400c80)
def E181 := psFrom 10000000000638612 3450 = row181
def row182 := expand 10000000000642061 (gaps 96 0x9683a1d0d088245a0640482910241540841204535008d41a2414021882920881a82281081a0a83a048090290120140a10481c8021a110120ca02a0d010340d0840504a2680740287208862021425074150190242fa05a0741101121d068e405074085052201409a0529a24741a0240)
def E182 := psFrom 10000000000642062 3420 = row182
def row183 := expand 10000000000645481 (gaps 96 0x4742080d010881502280e800a0020e41082481e8210220f416809010a804482501080280104824122c80a250740850f40e824143a188141a0a2a06874310043410a020280d401a01411900481209d0486404340100d02501201405091080a02241120883a14108809042034088120a22150)
def E183 := psFrom 10000000000645482 3356 = row183
def row184 := expand 10000000000648837 (gaps 96 0x87a0285a0082e8290068090240a042a0513400402a0390340a0680850e86206a05320683080440280825432044088142910482205a0743e81c8220491509050681404808838809014122a04b4110240c8290143d0140900500a0483a0482c80a8285082028340d048742d05320501123214)
def E184 := psFrom 10000000000648838 3472 = row184
def row185 := expand 10000000000652309 (gaps 96 0x2e81f4021500a01201500a0b4022204d0d0e862014150ca01164244a05414e8502068142a03a0686a004344826890a0a108221d0a84d01a090a5a01411028251d0d20508404850080a0a40e8112110d41a0a010241080d0220b40aa00890e8340a1464110b20643a048040422090)
def E185 := psFrom 10000000000652310 3374 = row185
def row186 := expand 10000000000655683 (gaps 96 0x28720d0340882b40280100a0d04914400a0102805048142d074220103a0020e82828750086200a0454050a83a0341214120420740884014110a8743a004010a82a81a09013e814ca07a088590021452069002032014143428f41451a28424110120042822104d01281a1105405025050)
def E186 := psFrom 10000000000655684 3606 = row186
def row187 := expand 10000000000659289 (gaps 96 0x342804050a3a0b20742a0882d0720e8540988081a01a0c811068282a0c8320a2a0a48140481a81a2d074094e82c8519044320a81212408204428440420129a2990ca0241d0320840a80208740540280a208108250284440c84409401d02910509414242421010a1a2990e85a0)
def E187 := psFrom 10000000000659290 3378 = row187
def row188 := expand 10000000000662667 (gaps 96 0x1010a48040880902a090681a1502720482208844010288a0120c2068a443208a010a14168010d110685150020820642a0f4064050d40140940283a819091d012044140500e401409053a0500a04d03a1a008008320a80a1a0a168221620287405090b40740c8484d0a2085408e40682a0)
def E188 := psFrom 10000000000662668 3504 = row188
def row189 := expand 10000000000666171 (gaps 96 0x507205a05141409042048110090340280480d064346a004050e864190122008144206a02a420c204d004740968342208a03500880d0d04104640283a1d0c4122d00880d0a4022e41100202a0e4140414240281742451a1102a072024074084088164241d034643a06801403903a0883480940)
def E189 := psFrom 10000000000666172 3796 = row189
def row190 := expand 10000000000669967 (gaps 96 0x244409104482102a044021a0081414045142903404294486101642104a05068240d0010220541a40e84851d048420906402d00d40480a054150d4084008524120540c8280401201205110f40880a804281a022884823205054050240c852d0685050d1100851501a050a4720)
def E190 := psFrom 10000000000669968 3036 = row190
def row191 := expand 10000000000673003 (gaps 96 0x3a1b40f4146832024088345150140504a022d02d050140590040a0a5006811009011020a03a034010040282894741081444110840e40d40509128140850a81741280501200a028241a110c40282a0a042a0883a064088114220d094088221a2080282a110284421048e80d00a0a8220b28110)
def E191 := psFrom 10000000000673004 3576 = row191
def row192 := expand 10000000000676579 (gaps 96 0x6d01c828883404388050d12110241a81b405414480a80920482829010a844284e205101d05409502390320a401110741280504200901a2d0343410104409e809681680a40c8440a0504a2e81d03a010d0143c81282d02a0e82828240824028484a02020243a0a405121a81105a0720a48)
def E192 := psFrom 10000000000676580 3920 = row192
def row193 := expand 10000000000680499 (gaps 96 0x1a068021d0886822044142b41c80280a39059028b401412808c80a1083906102c8054074090e828541340240480422054090d40482a190a834048044014050a8109052d048a207408a403412350020a481402245320901a0214150683501220885a0a4a0e4122428840e40501409082110)
def E193 := psFrom 10000000000680500 3484 = row193
def row194 := expand 10000000000683983 (gaps 96 0x2400408802026824122481a35048a84414720941490a2a04a83a05a00100480880474094541d0a85a09050441505408834532120d0340040508081a1d03900c81d05048088045204a22805068120d01405123d0282814240821a0e86422044011040a4201a0741680480a0d0a08)
def E194 := psFrom 10000000000683984 3150 = row194
def row195 := expand 10000000000687133 (gaps 96 0x128280201500883a121214c8320740c809005010401500900a00404e8320090050541240914ba04850a8245152028485202900d0790221105240a42091a02091052850820741212350390220a4091202148412220840920680a048b40a120740a1080686808540e80d0909050211008)
def E195 := psFrom 10000000000687134 3626 = row195
def row196 := expand 10000000000690759 (gaps 40 0x9010120488414e405091683a0d01200100d04902d01429a1a068368023902a04a01d022150141a144a0741a14368050440)
def E196 := psFrom 10000000000690760 1660 = row196
def expected : ℕ → Prop
  | 0 => E0
  | 1 => E1
  | 2 => E2
  | 3 => E3
  | 4 => E4
  | 5 => E5
  | 6 => E6
  | 7 => E7
  | 8 => E8
  | 9 => E9
  | 10 => E10
  | 11 => E11
  | 12 => E12
  | 13 => E13
  | 14 => E14
  | 15 => E15
  | 16 => E16
  | 17 => E17
  | 18 => E18
  | 19 => E19
  | 20 => E20
  | 21 => E21
  | 22 => E22
  | 23 => E23
  | 24 => E24
  | 25 => E25
  | 26 => E26
  | 27 => E27
  | 28 => E28
  | 29 => E29
  | 30 => E30
  | 31 => E31
  | 32 => E32
  | 33 => E33
  | 34 => E34
  | 35 => E35
  | 36 => E36
  | 37 => E37
  | 38 => E38
  | 39 => E39
  | 40 => E40
  | 41 => E41
  | 42 => E42
  | 43 => E43
  | 44 => E44
  | 45 => E45
  | 46 => E46
  | 47 => E47
  | 48 => E48
  | 49 => E49
  | 50 => E50
  | 51 => E51
  | 52 => E52
  | 53 => E53
  | 54 => E54
  | 55 => E55
  | 56 => E56
  | 57 => E57
  | 58 => E58
  | 59 => E59
  | 60 => E60
  | 61 => E61
  | 62 => E62
  | 63 => E63
  | 64 => E64
  | 65 => E65
  | 66 => E66
  | 67 => E67
  | 68 => E68
  | 69 => E69
  | 70 => E70
  | 71 => E71
  | 72 => E72
  | 73 => E73
  | 74 => E74
  | 75 => E75
  | 76 => E76
  | 77 => E77
  | 78 => E78
  | 79 => E79
  | 80 => E80
  | 81 => E81
  | 82 => E82
  | 83 => E83
  | 84 => E84
  | 85 => E85
  | 86 => E86
  | 87 => E87
  | 88 => E88
  | 89 => E89
  | 90 => E90
  | 91 => E91
  | 92 => E92
  | 93 => E93
  | 94 => E94
  | 95 => E95
  | 96 => E96
  | 97 => E97
  | 98 => E98
  | 99 => E99
  | 100 => E100
  | 101 => E101
  | 102 => E102
  | 103 => E103
  | 104 => E104
  | 105 => E105
  | 106 => E106
  | 107 => E107
  | 108 => E108
  | 109 => E109
  | 110 => E110
  | 111 => E111
  | 112 => E112
  | 113 => E113
  | 114 => E114
  | 115 => E115
  | 116 => E116
  | 117 => E117
  | 118 => E118
  | 119 => E119
  | 120 => E120
  | 121 => E121
  | 122 => E122
  | 123 => E123
  | 124 => E124
  | 125 => E125
  | 126 => E126
  | 127 => E127
  | 128 => E128
  | 129 => E129
  | 130 => E130
  | 131 => E131
  | 132 => E132
  | 133 => E133
  | 134 => E134
  | 135 => E135
  | 136 => E136
  | 137 => E137
  | 138 => E138
  | 139 => E139
  | 140 => E140
  | 141 => E141
  | 142 => E142
  | 143 => E143
  | 144 => E144
  | 145 => E145
  | 146 => E146
  | 147 => E147
  | 148 => E148
  | 149 => E149
  | 150 => E150
  | 151 => E151
  | 152 => E152
  | 153 => E153
  | 154 => E154
  | 155 => E155
  | 156 => E156
  | 157 => E157
  | 158 => E158
  | 159 => E159
  | 160 => E160
  | 161 => E161
  | 162 => E162
  | 163 => E163
  | 164 => E164
  | 165 => E165
  | 166 => E166
  | 167 => E167
  | 168 => E168
  | 169 => E169
  | 170 => E170
  | 171 => E171
  | 172 => E172
  | 173 => E173
  | 174 => E174
  | 175 => E175
  | 176 => E176
  | 177 => E177
  | 178 => E178
  | 179 => E179
  | 180 => E180
  | 181 => E181
  | 182 => E182
  | 183 => E183
  | 184 => E184
  | 185 => E185
  | 186 => E186
  | 187 => E187
  | 188 => E188
  | 189 => E189
  | 190 => E190
  | 191 => E191
  | 192 => E192
  | 193 => E193
  | 194 => E194
  | 195 => E195
  | 196 => E196
  | _ => False
def Evidence := ∀ j : ℕ, j < 197 → expected j
end FiroozCert.Full
namespace FiroozCert.Full
open Firoozbakht
set_option maxRecDepth 8192 in
theorem at0 (h : Evidence) : At 3763 96 :=
  at_next (span:=3763) (n:=96) at_zero (h 0 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2 0 8 :=
  join_prefix (t:=0) (k:=2) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=0) (b:=8) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit46 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 46 1 7 :=
  join_prefix (t:=0) (k:=46) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=1) (b:=7) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit68 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 68 6 2 :=
  join_prefix (t:=0) (k:=68) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=6) (b:=2) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full0 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 96 1 5 :=
  join_prefix (t:=0) (k:=96) prefix_zero
    (local_prefix (off:=0) (span:=3763) (ps:=row0) (a:=1) (b:=5) at_zero (h 0 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at1 (h : Evidence) : At 7417 192 :=
  at_next (span:=3654) (n:=96) (at0 h) (h 1 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit112 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 112 10 4 :=
  join_prefix (t:=96) (k:=16) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=9) (b:=10) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit134 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 134 7 4 :=
  join_prefix (t:=96) (k:=38) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=6) (b:=10) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit178 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 178 4 0 :=
  join_prefix (t:=96) (k:=82) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=3) (b:=6) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full1 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 192 5 10 :=
  join_prefix (t:=96) (k:=96) (full0 h)
    (local_prefix (off:=3763) (span:=3654) (ps:=row1) (a:=4) (b:=5) (at0 h) (h 1 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at2 (h : Evidence) : At 10893 288 :=
  at_next (span:=3476) (n:=96) (at1 h) (h 2 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit200 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 200 3 3 :=
  join_prefix (t:=192) (k:=8) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=9) (b:=4) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit244 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 244 8 7 :=
  join_prefix (t:=192) (k:=52) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=3) (b:=8) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit266 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 266 8 2 :=
  join_prefix (t:=192) (k:=74) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=3) (b:=3) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full2 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 288 2 1 :=
  join_prefix (t:=192) (k:=96) (full1 h)
    (local_prefix (off:=7417) (span:=3476) (ps:=row2) (a:=8) (b:=2) (at1 h) (h 2 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at3 (h : Evidence) : At 14329 384 :=
  at_next (span:=3436) (n:=96) (at2 h) (h 3 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit310 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 310 7 7 :=
  join_prefix (t:=288) (k:=22) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=5) (b:=6) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit332 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 332 9 8 :=
  join_prefix (t:=288) (k:=44) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=7) (b:=7) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit376 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 376 6 1 :=
  join_prefix (t:=288) (k:=88) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=4) (b:=0) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full3 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 384 10 4 :=
  join_prefix (t:=288) (k:=96) (full2 h)
    (local_prefix (off:=10893) (span:=3436) (ps:=row3) (a:=8) (b:=3) (at2 h) (h 3 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at4 (h : Evidence) : At 17763 480 :=
  at_next (span:=3434) (n:=96) (at3 h) (h 4 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit398 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 398 8 3 :=
  join_prefix (t:=384) (k:=14) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=9) (b:=10) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit442 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 442 1 0 :=
  join_prefix (t:=384) (k:=58) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=2) (b:=7) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit464 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 464 5 10 :=
  join_prefix (t:=384) (k:=80) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=6) (b:=6) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full4 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 480 6 3 :=
  join_prefix (t:=384) (k:=96) (full3 h)
    (local_prefix (off:=14329) (span:=3434) (ps:=row4) (a:=7) (b:=10) (at3 h) (h 4 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at5 (h : Evidence) : At 21013 576 :=
  at_next (span:=3250) (n:=96) (at4 h) (h 5 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit508 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 508 8 0 :=
  join_prefix (t:=480) (k:=28) (full4 h)
    (local_prefix (off:=17763) (span:=3250) (ps:=row5) (a:=2) (b:=8) (at4 h) (h 5 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit574 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 574 1 10 :=
  join_prefix (t:=480) (k:=94) (full4 h)
    (local_prefix (off:=17763) (span:=3250) (ps:=row5) (a:=6) (b:=7) (at4 h) (h 5 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full5 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 576 1 7 :=
  join_prefix (t:=480) (k:=96) (full4 h)
    (local_prefix (off:=17763) (span:=3250) (ps:=row5) (a:=6) (b:=4) (at4 h) (h 5 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at6 (h : Evidence) : At 24117 672 :=
  at_next (span:=3104) (n:=96) (at5 h) (h 6 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit596 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 596 7 8 :=
  join_prefix (t:=576) (k:=20) (full5 h)
    (local_prefix (off:=21013) (span:=3104) (ps:=row6) (a:=6) (b:=1) (at5 h) (h 6 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit640 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 640 2 0 :=
  join_prefix (t:=576) (k:=64) (full5 h)
    (local_prefix (off:=21013) (span:=3104) (ps:=row6) (a:=1) (b:=4) (at5 h) (h 6 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full6 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 672 5 7 :=
  join_prefix (t:=576) (k:=96) (full5 h)
    (local_prefix (off:=21013) (span:=3104) (ps:=row6) (a:=4) (b:=0) (at5 h) (h 6 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at7 (h : Evidence) : At 27867 768 :=
  at_next (span:=3750) (n:=96) (at6 h) (h 7 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit706 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 706 10 9 :=
  join_prefix (t:=672) (k:=34) (full6 h)
    (local_prefix (off:=24117) (span:=3750) (ps:=row7) (a:=5) (b:=2) (at6 h) (h 7 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full7 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 768 7 10 :=
  join_prefix (t:=672) (k:=96) (full6 h)
    (local_prefix (off:=24117) (span:=3750) (ps:=row7) (a:=2) (b:=3) (at6 h) (h 7 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at8 (h : Evidence) : At 31201 864 :=
  at_next (span:=3334) (n:=96) (at7 h) (h 8 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit772 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 772 8 9 :=
  join_prefix (t:=768) (k:=4) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=1) (b:=10) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit794 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 794 7 2 :=
  join_prefix (t:=768) (k:=26) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=0) (b:=3) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit838 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 838 9 1 :=
  join_prefix (t:=768) (k:=70) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=2) (b:=2) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit860 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 860 4 5 :=
  join_prefix (t:=768) (k:=92) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=8) (b:=6) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full8 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 864 0 2 :=
  join_prefix (t:=768) (k:=96) (full7 h)
    (local_prefix (off:=27867) (span:=3334) (ps:=row8) (a:=4) (b:=3) (at7 h) (h 8 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at9 (h : Evidence) : At 35041 960 :=
  at_next (span:=3840) (n:=96) (at8 h) (h 9 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit904 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 904 4 9 :=
  join_prefix (t:=864) (k:=40) (full8 h)
    (local_prefix (off:=31201) (span:=3840) (ps:=row9) (a:=4) (b:=7) (at8 h) (h 9 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit926 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 926 6 8 :=
  join_prefix (t:=864) (k:=62) (full8 h)
    (local_prefix (off:=31201) (span:=3840) (ps:=row9) (a:=6) (b:=6) (at8 h) (h 9 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full9 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 960 3 1 :=
  join_prefix (t:=864) (k:=96) (full8 h)
    (local_prefix (off:=31201) (span:=3840) (ps:=row9) (a:=3) (b:=10) (at8 h) (h 9 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at10 (h : Evidence) : At 38473 1056 :=
  at_next (span:=3432) (n:=96) (at9 h) (h 10 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit970 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 970 2 7 :=
  join_prefix (t:=960) (k:=10) (full9 h)
    (local_prefix (off:=35041) (span:=3432) (ps:=row10) (a:=10) (b:=6) (at9 h) (h 10 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1036 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1036 9 3 :=
  join_prefix (t:=960) (k:=76) (full9 h)
    (local_prefix (off:=35041) (span:=3432) (ps:=row10) (a:=6) (b:=2) (at9 h) (h 10 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full10 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1056 4 7 :=
  join_prefix (t:=960) (k:=96) (full9 h)
    (local_prefix (off:=35041) (span:=3432) (ps:=row10) (a:=1) (b:=6) (at9 h) (h 10 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at11 (h : Evidence) : At 42837 1152 :=
  at_next (span:=4364) (n:=96) (at10 h) (h 11 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full11 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1152 1 4 :=
  join_prefix (t:=1056) (k:=96) (full10 h)
    (local_prefix (off:=38473) (span:=4364) (ps:=row11) (a:=8) (b:=8) (at10 h) (h 11 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at12 (h : Evidence) : At 46591 1248 :=
  at_next (span:=3754) (n:=96) (at11 h) (h 12 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1168 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1168 7 10 :=
  join_prefix (t:=1152) (k:=16) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=6) (b:=6) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1190 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1190 3 8 :=
  join_prefix (t:=1152) (k:=38) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=2) (b:=4) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1234 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1234 0 2 :=
  join_prefix (t:=1152) (k:=82) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=10) (b:=9) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full12 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1248 2 4 :=
  join_prefix (t:=1152) (k:=96) (full11 h)
    (local_prefix (off:=42837) (span:=3754) (ps:=row12) (a:=1) (b:=0) (at11 h) (h 12 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at13 (h : Evidence) : At 50029 1344 :=
  at_next (span:=3438) (n:=96) (at12 h) (h 13 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1300 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1300 3 9 :=
  join_prefix (t:=1248) (k:=52) (full12 h)
    (local_prefix (off:=46591) (span:=3438) (ps:=row13) (a:=1) (b:=5) (at12 h) (h 13 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full13 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1344 5 3 :=
  join_prefix (t:=1248) (k:=96) (full12 h)
    (local_prefix (off:=46591) (span:=3438) (ps:=row13) (a:=3) (b:=10) (at12 h) (h 13 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at14 (h : Evidence) : At 53641 1440 :=
  at_next (span:=3612) (n:=96) (at13 h) (h 14 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1366 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1366 2 3 :=
  join_prefix (t:=1344) (k:=22) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=8) (b:=0) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1388 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1388 9 0 :=
  join_prefix (t:=1344) (k:=44) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=4) (b:=8) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1432 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1432 8 10 :=
  join_prefix (t:=1344) (k:=88) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=3) (b:=7) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full14 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1440 3 0 :=
  join_prefix (t:=1344) (k:=96) (full13 h)
    (local_prefix (off:=50029) (span:=3612) (ps:=row14) (a:=9) (b:=8) (at13 h) (h 14 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at15 (h : Evidence) : At 57399 1536 :=
  at_next (span:=3758) (n:=96) (at14 h) (h 15 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1454 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1454 10 0 :=
  join_prefix (t:=1440) (k:=14) (full14 h)
    (local_prefix (off:=53641) (span:=3758) (ps:=row15) (a:=7) (b:=0) (at14 h) (h 15 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1498 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1498 3 6 :=
  join_prefix (t:=1440) (k:=58) (full14 h)
    (local_prefix (off:=53641) (span:=3758) (ps:=row15) (a:=0) (b:=6) (at14 h) (h 15 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full15 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1536 4 10 :=
  join_prefix (t:=1440) (k:=96) (full14 h)
    (local_prefix (off:=53641) (span:=3758) (ps:=row15) (a:=1) (b:=10) (at14 h) (h 15 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at16 (h : Evidence) : At 60661 1632 :=
  at_next (span:=3262) (n:=96) (at15 h) (h 16 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1564 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1564 6 5 :=
  join_prefix (t:=1536) (k:=28) (full15 h)
    (local_prefix (off:=57399) (span:=3262) (ps:=row16) (a:=2) (b:=6) (at15 h) (h 16 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1586 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1586 1 6 :=
  join_prefix (t:=1536) (k:=50) (full15 h)
    (local_prefix (off:=57399) (span:=3262) (ps:=row16) (a:=8) (b:=7) (at15 h) (h 16 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full16 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1632 4 9 :=
  join_prefix (t:=1536) (k:=96) (full15 h)
    (local_prefix (off:=57399) (span:=3262) (ps:=row16) (a:=0) (b:=10) (at15 h) (h 16 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at17 (h : Evidence) : At 63847 1728 :=
  at_next (span:=3186) (n:=96) (at16 h) (h 17 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1652 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1652 5 8 :=
  join_prefix (t:=1632) (k:=20) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=1) (b:=10) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1696 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1696 9 9 :=
  join_prefix (t:=1632) (k:=64) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=5) (b:=0) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1718 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1718 6 9 :=
  join_prefix (t:=1632) (k:=86) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=2) (b:=0) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full17 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1728 3 6 :=
  join_prefix (t:=1632) (k:=96) (full16 h)
    (local_prefix (off:=60661) (span:=3186) (ps:=row17) (a:=10) (b:=8) (at16 h) (h 17 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at18 (h : Evidence) : At 67447 1824 :=
  at_next (span:=3600) (n:=96) (at17 h) (h 18 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1762 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1762 8 6 :=
  join_prefix (t:=1728) (k:=34) (full17 h)
    (local_prefix (off:=63847) (span:=3600) (ps:=row18) (a:=5) (b:=0) (at17 h) (h 18 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full18 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1824 8 0 :=
  join_prefix (t:=1728) (k:=96) (full17 h)
    (local_prefix (off:=63847) (span:=3600) (ps:=row18) (a:=5) (b:=5) (at17 h) (h 18 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at19 (h : Evidence) : At 70761 1920 :=
  at_next (span:=3314) (n:=96) (at18 h) (h 19 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1850 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1850 4 3 :=
  join_prefix (t:=1824) (k:=26) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=7) (b:=3) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1894 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1894 1 4 :=
  join_prefix (t:=1824) (k:=70) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=4) (b:=4) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit1916 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1916 2 10 :=
  join_prefix (t:=1824) (k:=92) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=5) (b:=10) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full19 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1920 10 5 :=
  join_prefix (t:=1824) (k:=96) (full18 h)
    (local_prefix (off:=67447) (span:=3314) (ps:=row19) (a:=2) (b:=5) (at18 h) (h 19 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at20 (h : Evidence) : At 74449 2016 :=
  at_next (span:=3688) (n:=96) (at19 h) (h 20 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit1960 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 1960 3 4 :=
  join_prefix (t:=1920) (k:=40) (full19 h)
    (local_prefix (off:=70761) (span:=3688) (ps:=row20) (a:=4) (b:=10) (at19 h) (h 20 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full20 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2016 6 5 :=
  join_prefix (t:=1920) (k:=96) (full19 h)
    (local_prefix (off:=70761) (span:=3688) (ps:=row20) (a:=7) (b:=0) (at19 h) (h 20 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at21 (h : Evidence) : At 77947 2112 :=
  at_next (span:=3498) (n:=96) (at20 h) (h 21 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2048 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2048 1 5 :=
  join_prefix (t:=2016) (k:=32) (full20 h)
    (local_prefix (off:=74449) (span:=3498) (ps:=row21) (a:=6) (b:=0) (at20 h) (h 21 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full21 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2112 1 2 :=
  join_prefix (t:=2016) (k:=96) (full20 h)
    (local_prefix (off:=74449) (span:=3498) (ps:=row21) (a:=6) (b:=8) (at20 h) (h 21 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at22 (h : Evidence) : At 81879 2208 :=
  at_next (span:=3932) (n:=96) (at21 h) (h 22 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2158 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2158 8 5 :=
  join_prefix (t:=2112) (k:=46) (full21 h)
    (local_prefix (off:=77947) (span:=3932) (ps:=row22) (a:=7) (b:=3) (at21 h) (h 22 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit2180 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2180 4 4 :=
  join_prefix (t:=2112) (k:=68) (full21 h)
    (local_prefix (off:=77947) (span:=3932) (ps:=row22) (a:=3) (b:=2) (at21 h) (h 22 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full22 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2208 9 0 :=
  join_prefix (t:=2112) (k:=96) (full21 h)
    (local_prefix (off:=77947) (span:=3932) (ps:=row22) (a:=8) (b:=9) (at21 h) (h 22 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at23 (h : Evidence) : At 84933 2304 :=
  at_next (span:=3054) (n:=96) (at22 h) (h 23 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2224 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2224 10 8 :=
  join_prefix (t:=2208) (k:=16) (full22 h)
    (local_prefix (off:=81879) (span:=3054) (ps:=row23) (a:=1) (b:=8) (at22 h) (h 23 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit2246 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2246 0 7 :=
  join_prefix (t:=2208) (k:=38) (full22 h)
    (local_prefix (off:=81879) (span:=3054) (ps:=row23) (a:=2) (b:=7) (at22 h) (h 23 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full23 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2304 9 3 :=
  join_prefix (t:=2208) (k:=96) (full22 h)
    (local_prefix (off:=81879) (span:=3054) (ps:=row23) (a:=0) (b:=3) (at22 h) (h 23 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at24 (h : Evidence) : At 89037 2400 :=
  at_next (span:=4104) (n:=96) (at23 h) (h 24 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2312 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2312 7 3 :=
  join_prefix (t:=2304) (k:=8) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=9) (b:=0) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit2356 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2356 0 4 :=
  join_prefix (t:=2304) (k:=52) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=2) (b:=1) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit2378 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2378 10 1 :=
  join_prefix (t:=2304) (k:=74) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=1) (b:=9) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full24 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2400 1 0 :=
  join_prefix (t:=2304) (k:=96) (full23 h)
    (local_prefix (off:=84933) (span:=4104) (ps:=row24) (a:=3) (b:=8) (at23 h) (h 24 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at25 (h : Evidence) : At 92551 2496 :=
  at_next (span:=3514) (n:=96) (at24 h) (h 25 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2422 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2422 4 6 :=
  join_prefix (t:=2400) (k:=22) (full24 h)
    (local_prefix (off:=89037) (span:=3514) (ps:=row25) (a:=3) (b:=6) (at24 h) (h 25 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full25 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2496 3 10 :=
  join_prefix (t:=2400) (k:=96) (full24 h)
    (local_prefix (off:=89037) (span:=3514) (ps:=row25) (a:=2) (b:=10) (at24 h) (h 25 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at26 (h : Evidence) : At 96207 2592 :=
  at_next (span:=3656) (n:=96) (at25 h) (h 26 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2510 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2510 0 1 :=
  join_prefix (t:=2496) (k:=14) (full25 h)
    (local_prefix (off:=92551) (span:=3656) (ps:=row26) (a:=8) (b:=2) (at25 h) (h 26 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit2576 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2576 7 9 :=
  join_prefix (t:=2496) (k:=80) (full25 h)
    (local_prefix (off:=92551) (span:=3656) (ps:=row26) (a:=4) (b:=10) (at25 h) (h 26 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full26 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2592 2 8 :=
  join_prefix (t:=2496) (k:=96) (full25 h)
    (local_prefix (off:=92551) (span:=3656) (ps:=row26) (a:=10) (b:=9) (at25 h) (h 26 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at27 (h : Evidence) : At 99607 2688 :=
  at_next (span:=3400) (n:=96) (at26 h) (h 27 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2620 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2620 10 6 :=
  join_prefix (t:=2592) (k:=28) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=8) (b:=9) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit2642 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2642 5 1 :=
  join_prefix (t:=2592) (k:=50) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=3) (b:=4) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit2686 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2686 6 7 :=
  join_prefix (t:=2592) (k:=94) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=4) (b:=10) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full27 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2688 2 6 :=
  join_prefix (t:=2592) (k:=96) (full26 h)
    (local_prefix (off:=96207) (span:=3400) (ps:=row27) (a:=0) (b:=9) (at26 h) (h 27 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at28 (h : Evidence) : At 103363 2784 :=
  at_next (span:=3756) (n:=96) (at27 h) (h 28 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2774 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2774 6 0 :=
  join_prefix (t:=2688) (k:=86) (full27 h)
    (local_prefix (off:=99607) (span:=3756) (ps:=row28) (a:=4) (b:=5) (at27 h) (h 28 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full28 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2784 2 7 :=
  join_prefix (t:=2688) (k:=96) (full27 h)
    (local_prefix (off:=99607) (span:=3756) (ps:=row28) (a:=0) (b:=1) (at27 h) (h 28 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at29 (h : Evidence) : At 106531 2880 :=
  at_next (span:=3168) (n:=96) (at28 h) (h 29 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2818 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2818 2 6 :=
  join_prefix (t:=2784) (k:=34) (full28 h)
    (local_prefix (off:=103363) (span:=3168) (ps:=row29) (a:=0) (b:=10) (at28 h) (h 29 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full29 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2880 2 4 :=
  join_prefix (t:=2784) (k:=96) (full28 h)
    (local_prefix (off:=103363) (span:=3168) (ps:=row29) (a:=0) (b:=8) (at28 h) (h 29 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at30 (h : Evidence) : At 109939 2976 :=
  at_next (span:=3408) (n:=96) (at29 h) (h 30 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit2906 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2906 3 0 :=
  join_prefix (t:=2880) (k:=26) (full29 h)
    (local_prefix (off:=106531) (span:=3408) (ps:=row30) (a:=1) (b:=7) (at29 h) (h 30 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full30 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 2976 0 9 :=
  join_prefix (t:=2880) (k:=96) (full29 h)
    (local_prefix (off:=106531) (span:=3408) (ps:=row30) (a:=9) (b:=5) (at29 h) (h 30 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at31 (h : Evidence) : At 113583 3072 :=
  at_next (span:=3644) (n:=96) (at30 h) (h 31 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3016 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3016 9 5 :=
  join_prefix (t:=2976) (k:=40) (full30 h)
    (local_prefix (off:=109939) (span:=3644) (ps:=row31) (a:=9) (b:=7) (at30 h) (h 31 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full31 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3072 10 4 :=
  join_prefix (t:=2976) (k:=96) (full30 h)
    (local_prefix (off:=109939) (span:=3644) (ps:=row31) (a:=10) (b:=6) (at30 h) (h 31 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at32 (h : Evidence) : At 117679 3168 :=
  at_next (span:=4096) (n:=96) (at31 h) (h 32 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3104 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3104 3 5 :=
  join_prefix (t:=3072) (k:=32) (full31 h)
    (local_prefix (off:=113583) (span:=4096) (ps:=row32) (a:=4) (b:=1) (at31 h) (h 32 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit3148 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3148 2 5 :=
  join_prefix (t:=3072) (k:=76) (full31 h)
    (local_prefix (off:=113583) (span:=4096) (ps:=row32) (a:=3) (b:=1) (at31 h) (h 32 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full32 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3168 3 4 :=
  join_prefix (t:=3072) (k:=96) (full31 h)
    (local_prefix (off:=113583) (span:=4096) (ps:=row32) (a:=4) (b:=0) (at31 h) (h 32 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at33 (h : Evidence) : At 121167 3264 :=
  at_next (span:=3488) (n:=96) (at32 h) (h 33 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3170 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3170 6 10 :=
  join_prefix (t:=3168) (k:=2) (full32 h)
    (local_prefix (off:=117679) (span:=3488) (ps:=row33) (a:=3) (b:=6) (at32 h) (h 33 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit3214 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3214 4 7 :=
  join_prefix (t:=3168) (k:=46) (full32 h)
    (local_prefix (off:=117679) (span:=3488) (ps:=row33) (a:=1) (b:=3) (at32 h) (h 33 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full33 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3264 9 1 :=
  join_prefix (t:=3168) (k:=96) (full32 h)
    (local_prefix (off:=117679) (span:=3488) (ps:=row33) (a:=6) (b:=8) (at32 h) (h 33 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at34 (h : Evidence) : At 124593 3360 :=
  at_next (span:=3426) (n:=96) (at33 h) (h 34 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3280 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3280 5 0 :=
  join_prefix (t:=3264) (k:=16) (full33 h)
    (local_prefix (off:=121167) (span:=3426) (ps:=row34) (a:=7) (b:=10) (at33 h) (h 34 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full34 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3360 0 2 :=
  join_prefix (t:=3264) (k:=96) (full33 h)
    (local_prefix (off:=121167) (span:=3426) (ps:=row34) (a:=2) (b:=1) (at33 h) (h 34 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at35 (h : Evidence) : At 128419 3456 :=
  at_next (span:=3826) (n:=96) (at34 h) (h 35 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3412 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3412 5 3 :=
  join_prefix (t:=3360) (k:=52) (full34 h)
    (local_prefix (off:=124593) (span:=3826) (ps:=row35) (a:=5) (b:=1) (at34 h) (h 35 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit3434 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3434 9 6 :=
  join_prefix (t:=3360) (k:=74) (full34 h)
    (local_prefix (off:=124593) (span:=3826) (ps:=row35) (a:=9) (b:=4) (at34 h) (h 35 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full35 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3456 8 7 :=
  join_prefix (t:=3360) (k:=96) (full34 h)
    (local_prefix (off:=124593) (span:=3826) (ps:=row35) (a:=8) (b:=5) (at34 h) (h 35 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at36 (h : Evidence) : At 132061 3552 :=
  at_next (span:=3642) (n:=96) (at35 h) (h 36 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full36 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3552 3 10 :=
  join_prefix (t:=3456) (k:=96) (full35 h)
    (local_prefix (off:=128419) (span:=3642) (ps:=row36) (a:=6) (b:=3) (at35 h) (h 36 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at37 (h : Evidence) : At 135619 3648 :=
  at_next (span:=3558) (n:=96) (at36 h) (h 37 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3610 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3610 2 1 :=
  join_prefix (t:=3552) (k:=58) (full36 h)
    (local_prefix (off:=132061) (span:=3558) (ps:=row37) (a:=10) (b:=2) (at36 h) (h 37 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full37 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3648 3 0 :=
  join_prefix (t:=3552) (k:=96) (full36 h)
    (local_prefix (off:=132061) (span:=3558) (ps:=row37) (a:=0) (b:=1) (at36 h) (h 37 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at38 (h : Evidence) : At 138933 3744 :=
  at_next (span:=3314) (n:=96) (at37 h) (h 38 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3676 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3676 6 4 :=
  join_prefix (t:=3648) (k:=28) (full37 h)
    (local_prefix (off:=135619) (span:=3314) (ps:=row38) (a:=3) (b:=4) (at37 h) (h 38 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit3698 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3698 10 2 :=
  join_prefix (t:=3648) (k:=50) (full37 h)
    (local_prefix (off:=135619) (span:=3314) (ps:=row38) (a:=7) (b:=2) (at37 h) (h 38 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full38 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3744 9 2 :=
  join_prefix (t:=3648) (k:=96) (full37 h)
    (local_prefix (off:=135619) (span:=3314) (ps:=row38) (a:=6) (b:=2) (at37 h) (h 38 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at39 (h : Evidence) : At 142393 3840 :=
  at_next (span:=3460) (n:=96) (at38 h) (h 39 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3764 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3764 5 7 :=
  join_prefix (t:=3744) (k:=20) (full38 h)
    (local_prefix (off:=138933) (span:=3460) (ps:=row39) (a:=7) (b:=5) (at38 h) (h 39 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit3808 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3808 5 5 :=
  join_prefix (t:=3744) (k:=64) (full38 h)
    (local_prefix (off:=138933) (span:=3460) (ps:=row39) (a:=7) (b:=3) (at38 h) (h 39 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full39 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3840 7 2 :=
  join_prefix (t:=3744) (k:=96) (full38 h)
    (local_prefix (off:=138933) (span:=3460) (ps:=row39) (a:=9) (b:=0) (at38 h) (h 39 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at40 (h : Evidence) : At 146113 3936 :=
  at_next (span:=3720) (n:=96) (at39 h) (h 40 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3874 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3874 10 3 :=
  join_prefix (t:=3840) (k:=34) (full39 h)
    (local_prefix (off:=142393) (span:=3720) (ps:=row40) (a:=3) (b:=1) (at39 h) (h 40 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full40 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3936 1 5 :=
  join_prefix (t:=3840) (k:=96) (full39 h)
    (local_prefix (off:=142393) (span:=3720) (ps:=row40) (a:=5) (b:=3) (at39 h) (h 40 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at41 (h : Evidence) : At 150057 4032 :=
  at_next (span:=3944) (n:=96) (at40 h) (h 41 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit3962 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 3962 0 3 :=
  join_prefix (t:=3936) (k:=26) (full40 h)
    (local_prefix (off:=146113) (span:=3944) (ps:=row41) (a:=10) (b:=9) (at40 h) (h 41 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full41 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4032 10 0 :=
  join_prefix (t:=3936) (k:=96) (full40 h)
    (local_prefix (off:=146113) (span:=3944) (ps:=row41) (a:=9) (b:=6) (at40 h) (h 41 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at42 (h : Evidence) : At 153147 4128 :=
  at_next (span:=3090) (n:=96) (at41 h) (h 42 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full42 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4128 5 8 :=
  join_prefix (t:=4032) (k:=96) (full41 h)
    (local_prefix (off:=150057) (span:=3090) (ps:=row42) (a:=6) (b:=8) (at41 h) (h 42 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at43 (h : Evidence) : At 156363 4224 :=
  at_next (span:=3216) (n:=96) (at42 h) (h 43 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full43 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4224 5 5 :=
  join_prefix (t:=4128) (k:=96) (full42 h)
    (local_prefix (off:=153147) (span:=3216) (ps:=row43) (a:=0) (b:=8) (at42 h) (h 43 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at44 (h : Evidence) : At 159529 4320 :=
  at_next (span:=3166) (n:=96) (at43 h) (h 44 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit4292 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4292 8 8 :=
  join_prefix (t:=4224) (k:=68) (full43 h)
    (local_prefix (off:=156363) (span:=3166) (ps:=row44) (a:=3) (b:=3) (at43 h) (h 44 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full44 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4320 8 5 :=
  join_prefix (t:=4224) (k:=96) (full43 h)
    (local_prefix (off:=156363) (span:=3166) (ps:=row44) (a:=3) (b:=0) (at43 h) (h 44 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at45 (h : Evidence) : At 163177 4416 :=
  at_next (span:=3648) (n:=96) (at44 h) (h 45 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit4358 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4358 5 4 :=
  join_prefix (t:=4320) (k:=38) (full44 h)
    (local_prefix (off:=159529) (span:=3648) (ps:=row45) (a:=8) (b:=10) (at44 h) (h 45 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full45 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4416 10 0 :=
  join_prefix (t:=4320) (k:=96) (full44 h)
    (local_prefix (off:=159529) (span:=3648) (ps:=row45) (a:=2) (b:=6) (at44 h) (h 45 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at46 (h : Evidence) : At 166651 4512 :=
  at_next (span:=3474) (n:=96) (at45 h) (h 46 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit4490 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4490 5 6 :=
  join_prefix (t:=4416) (k:=74) (full45 h)
    (local_prefix (off:=163177) (span:=3474) (ps:=row46) (a:=6) (b:=6) (at45 h) (h 46 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full46 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4512 2 0 :=
  join_prefix (t:=4416) (k:=96) (full45 h)
    (local_prefix (off:=163177) (span:=3474) (ps:=row46) (a:=3) (b:=0) (at45 h) (h 46 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at47 (h : Evidence) : At 170463 4608 :=
  at_next (span:=3812) (n:=96) (at46 h) (h 47 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit4556 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4556 9 2 :=
  join_prefix (t:=4512) (k:=44) (full46 h)
    (local_prefix (off:=166651) (span:=3812) (ps:=row47) (a:=7) (b:=2) (at46 h) (h 47 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit4600 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4600 2 8 :=
  join_prefix (t:=4512) (k:=88) (full46 h)
    (local_prefix (off:=166651) (span:=3812) (ps:=row47) (a:=0) (b:=8) (at46 h) (h 47 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full47 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4608 7 3 :=
  join_prefix (t:=4512) (k:=96) (full46 h)
    (local_prefix (off:=166651) (span:=3812) (ps:=row47) (a:=5) (b:=3) (at46 h) (h 47 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at48 (h : Evidence) : At 174081 4704 :=
  at_next (span:=3618) (n:=96) (at47 h) (h 48 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit4622 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4622 3 1 :=
  join_prefix (t:=4608) (k:=14) (full47 h)
    (local_prefix (off:=170463) (span:=3618) (ps:=row48) (a:=7) (b:=9) (at47 h) (h 48 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit4666 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4666 3 7 :=
  join_prefix (t:=4608) (k:=58) (full47 h)
    (local_prefix (off:=170463) (span:=3618) (ps:=row48) (a:=7) (b:=4) (at47 h) (h 48 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full48 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4704 4 5 :=
  join_prefix (t:=4608) (k:=96) (full47 h)
    (local_prefix (off:=170463) (span:=3618) (ps:=row48) (a:=8) (b:=2) (at47 h) (h 48 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at49 (h : Evidence) : At 177927 4800 :=
  at_next (span:=3846) (n:=96) (at48 h) (h 49 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit4798 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4798 3 10 :=
  join_prefix (t:=4704) (k:=94) (full48 h)
    (local_prefix (off:=174081) (span:=3846) (ps:=row49) (a:=10) (b:=5) (at48 h) (h 49 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full49 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4800 1 7 :=
  join_prefix (t:=4704) (k:=96) (full48 h)
    (local_prefix (off:=174081) (span:=3846) (ps:=row49) (a:=8) (b:=2) (at48 h) (h 49 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at50 (h : Evidence) : At 181221 4896 :=
  at_next (span:=3294) (n:=96) (at49 h) (h 50 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full50 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4896 1 7 :=
  join_prefix (t:=4800) (k:=96) (full49 h)
    (local_prefix (off:=177927) (span:=3294) (ps:=row50) (a:=0) (b:=0) (at49 h) (h 50 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at51 (h : Evidence) : At 184477 4992 :=
  at_next (span:=3256) (n:=96) (at50 h) (h 51 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit4952 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4952 8 1 :=
  join_prefix (t:=4896) (k:=56) (full50 h)
    (local_prefix (off:=181221) (span:=3256) (ps:=row51) (a:=7) (b:=5) (at50 h) (h 51 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full51 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 4992 0 8 :=
  join_prefix (t:=4896) (k:=96) (full50 h)
    (local_prefix (off:=181221) (span:=3256) (ps:=row51) (a:=10) (b:=1) (at50 h) (h 51 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at52 (h : Evidence) : At 188437 5088 :=
  at_next (span:=3960) (n:=96) (at51 h) (h 52 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit5062 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5062 1 2 :=
  join_prefix (t:=4992) (k:=70) (full51 h)
    (local_prefix (off:=184477) (span:=3960) (ps:=row52) (a:=1) (b:=5) (at51 h) (h 52 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full52 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5088 6 9 :=
  join_prefix (t:=4992) (k:=96) (full51 h)
    (local_prefix (off:=184477) (span:=3960) (ps:=row52) (a:=6) (b:=1) (at51 h) (h 52 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at53 (h : Evidence) : At 192177 5184 :=
  at_next (span:=3740) (n:=96) (at52 h) (h 53 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full53 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5184 2 6 :=
  join_prefix (t:=5088) (k:=96) (full52 h)
    (local_prefix (off:=188437) (span:=3740) (ps:=row53) (a:=7) (b:=8) (at52 h) (h 53 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at54 (h : Evidence) : At 195547 5280 :=
  at_next (span:=3370) (n:=96) (at53 h) (h 54 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit5260 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5260 3 2 :=
  join_prefix (t:=5184) (k:=76) (full53 h)
    (local_prefix (off:=192177) (span:=3370) (ps:=row54) (a:=1) (b:=7) (at53 h) (h 54 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full54 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5280 7 4 :=
  join_prefix (t:=5184) (k:=96) (full53 h)
    (local_prefix (off:=192177) (span:=3370) (ps:=row54) (a:=5) (b:=9) (at53 h) (h 54 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at55 (h : Evidence) : At 198891 5376 :=
  at_next (span:=3344) (n:=96) (at54 h) (h 55 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full55 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5376 1 1 :=
  join_prefix (t:=5280) (k:=96) (full54 h)
    (local_prefix (off:=195547) (span:=3344) (ps:=row55) (a:=5) (b:=8) (at54 h) (h 55 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at56 (h : Evidence) : At 201859 5472 :=
  at_next (span:=2968) (n:=96) (at55 h) (h 56 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit5392 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5392 7 5 :=
  join_prefix (t:=5376) (k:=16) (full55 h)
    (local_prefix (off:=198891) (span:=2968) (ps:=row56) (a:=6) (b:=4) (at55 h) (h 56 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full56 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5472 0 0 :=
  join_prefix (t:=5376) (k:=96) (full55 h)
    (local_prefix (off:=198891) (span:=2968) (ps:=row56) (a:=10) (b:=10) (at55 h) (h 56 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at57 (h : Evidence) : At 205617 5568 :=
  at_next (span:=3758) (n:=96) (at56 h) (h 57 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit5524 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5524 4 2 :=
  join_prefix (t:=5472) (k:=52) (full56 h)
    (local_prefix (off:=201859) (span:=3758) (ps:=row57) (a:=4) (b:=2) (at56 h) (h 57 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full57 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5568 3 3 :=
  join_prefix (t:=5472) (k:=96) (full56 h)
    (local_prefix (off:=201859) (span:=3758) (ps:=row57) (a:=3) (b:=3) (at56 h) (h 57 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at58 (h : Evidence) : At 208783 5664 :=
  at_next (span:=3166) (n:=96) (at57 h) (h 58 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit5656 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5656 0 5 :=
  join_prefix (t:=5568) (k:=88) (full57 h)
    (local_prefix (off:=205617) (span:=3166) (ps:=row58) (a:=8) (b:=2) (at57 h) (h 58 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full58 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5664 0 3 :=
  join_prefix (t:=5568) (k:=96) (full57 h)
    (local_prefix (off:=205617) (span:=3166) (ps:=row58) (a:=8) (b:=0) (at57 h) (h 58 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at59 (h : Evidence) : At 211911 5760 :=
  at_next (span:=3128) (n:=96) (at58 h) (h 59 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full59 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5760 9 2 :=
  join_prefix (t:=5664) (k:=96) (full58 h)
    (local_prefix (off:=208783) (span:=3128) (ps:=row59) (a:=9) (b:=10) (at58 h) (h 59 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at60 (h : Evidence) : At 215733 5856 :=
  at_next (span:=3822) (n:=96) (at59 h) (h 60 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit5854 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5854 0 0 :=
  join_prefix (t:=5760) (k:=94) (full59 h)
    (local_prefix (off:=211911) (span:=3822) (ps:=row60) (a:=2) (b:=9) (at59 h) (h 60 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full60 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5856 0 4 :=
  join_prefix (t:=5760) (k:=96) (full59 h)
    (local_prefix (off:=211911) (span:=3822) (ps:=row60) (a:=2) (b:=2) (at59 h) (h 60 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at61 (h : Evidence) : At 219451 5952 :=
  at_next (span:=3718) (n:=96) (at60 h) (h 61 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit5876 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5876 9 10 :=
  join_prefix (t:=5856) (k:=20) (full60 h)
    (local_prefix (off:=215733) (span:=3718) (ps:=row61) (a:=9) (b:=6) (at60 h) (h 61 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full61 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 5952 6 10 :=
  join_prefix (t:=5856) (k:=96) (full60 h)
    (local_prefix (off:=215733) (span:=3718) (ps:=row61) (a:=6) (b:=6) (at60 h) (h 61 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at62 (h : Evidence) : At 222853 6048 :=
  at_next (span:=3402) (n:=96) (at61 h) (h 62 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full62 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6048 5 6 :=
  join_prefix (t:=5952) (k:=96) (full61 h)
    (local_prefix (off:=219451) (span:=3402) (ps:=row62) (a:=10) (b:=7) (at61 h) (h 62 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at63 (h : Evidence) : At 226681 6144 :=
  at_next (span:=3828) (n:=96) (at62 h) (h 63 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit6074 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6074 1 9 :=
  join_prefix (t:=6048) (k:=26) (full62 h)
    (local_prefix (off:=222853) (span:=3828) (ps:=row63) (a:=7) (b:=3) (at62 h) (h 63 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full63 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6144 2 1 :=
  join_prefix (t:=6048) (k:=96) (full62 h)
    (local_prefix (off:=222853) (span:=3828) (ps:=row63) (a:=8) (b:=6) (at62 h) (h 63 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at64 (h : Evidence) : At 230509 6240 :=
  at_next (span:=3828) (n:=96) (at63 h) (h 64 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full64 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6240 10 6 :=
  join_prefix (t:=6144) (k:=96) (full63 h)
    (local_prefix (off:=226681) (span:=3828) (ps:=row64) (a:=8) (b:=5) (at63 h) (h 64 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at65 (h : Evidence) : At 233629 6336 :=
  at_next (span:=3120) (n:=96) (at64 h) (h 65 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full65 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6336 0 9 :=
  join_prefix (t:=6240) (k:=96) (full64 h)
    (local_prefix (off:=230509) (span:=3120) (ps:=row65) (a:=1) (b:=3) (at64 h) (h 65 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at66 (h : Evidence) : At 237589 6432 :=
  at_next (span:=3960) (n:=96) (at65 h) (h 66 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit6382 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6382 7 1 :=
  join_prefix (t:=6336) (k:=46) (full65 h)
    (local_prefix (off:=233629) (span:=3960) (ps:=row66) (a:=7) (b:=3) (at65 h) (h 66 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full66 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6432 2 7 :=
  join_prefix (t:=6336) (k:=96) (full65 h)
    (local_prefix (off:=233629) (span:=3960) (ps:=row66) (a:=2) (b:=9) (at65 h) (h 66 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at67 (h : Evidence) : At 240711 6528 :=
  at_next (span:=3122) (n:=96) (at66 h) (h 67 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full67 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6528 2 10 :=
  join_prefix (t:=6432) (k:=96) (full66 h)
    (local_prefix (off:=237589) (span:=3122) (ps:=row67) (a:=0) (b:=3) (at66 h) (h 67 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at68 (h : Evidence) : At 244147 6624 :=
  at_next (span:=3436) (n:=96) (at67 h) (h 68 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full68 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6624 4 9 :=
  join_prefix (t:=6528) (k:=96) (full67 h)
    (local_prefix (off:=240711) (span:=3436) (ps:=row68) (a:=2) (b:=10) (at67 h) (h 68 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at69 (h : Evidence) : At 247749 6720 :=
  at_next (span:=3602) (n:=96) (at68 h) (h 69 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full69 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6720 10 6 :=
  join_prefix (t:=6624) (k:=96) (full68 h)
    (local_prefix (off:=244147) (span:=3602) (ps:=row69) (a:=6) (b:=8) (at68 h) (h 69 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at70 (h : Evidence) : At 251619 6816 :=
  at_next (span:=3870) (n:=96) (at69 h) (h 70 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full70 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6816 9 6 :=
  join_prefix (t:=6720) (k:=96) (full69 h)
    (local_prefix (off:=247749) (span:=3870) (ps:=row70) (a:=10) (b:=0) (at69 h) (h 70 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at71 (h : Evidence) : At 255081 6912 :=
  at_next (span:=3462) (n:=96) (at70 h) (h 71 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit6866 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6866 2 4 :=
  join_prefix (t:=6816) (k:=50) (full70 h)
    (local_prefix (off:=251619) (span:=3462) (ps:=row71) (a:=4) (b:=9) (at70 h) (h 71 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full71 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 6912 9 9 :=
  join_prefix (t:=6816) (k:=96) (full70 h)
    (local_prefix (off:=251619) (span:=3462) (ps:=row71) (a:=0) (b:=3) (at70 h) (h 71 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at72 (h : Evidence) : At 258393 7008 :=
  at_next (span:=3312) (n:=96) (at71 h) (h 72 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full72 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7008 6 5 :=
  join_prefix (t:=6912) (k:=96) (full71 h)
    (local_prefix (off:=255081) (span:=3312) (ps:=row72) (a:=8) (b:=7) (at71 h) (h 72 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at73 (h : Evidence) : At 261891 7104 :=
  at_next (span:=3498) (n:=96) (at72 h) (h 73 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit7042 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7042 4 1 :=
  join_prefix (t:=7008) (k:=34) (full72 h)
    (local_prefix (off:=258393) (span:=3498) (ps:=row73) (a:=9) (b:=7) (at72 h) (h 73 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full73 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7104 8 10 :=
  join_prefix (t:=7008) (k:=96) (full72 h)
    (local_prefix (off:=258393) (span:=3498) (ps:=row73) (a:=2) (b:=5) (at72 h) (h 73 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at74 (h : Evidence) : At 265497 7200 :=
  at_next (span:=3606) (n:=96) (at73 h) (h 74 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit7174 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7174 1 3 :=
  join_prefix (t:=7104) (k:=70) (full73 h)
    (local_prefix (off:=261891) (span:=3606) (ps:=row74) (a:=4) (b:=4) (at73 h) (h 74 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit7196 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7196 2 2 :=
  join_prefix (t:=7104) (k:=92) (full73 h)
    (local_prefix (off:=261891) (span:=3606) (ps:=row74) (a:=5) (b:=3) (at73 h) (h 74 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full74 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7200 7 3 :=
  join_prefix (t:=7104) (k:=96) (full73 h)
    (local_prefix (off:=261891) (span:=3606) (ps:=row74) (a:=10) (b:=4) (at73 h) (h 74 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at75 (h : Evidence) : At 268897 7296 :=
  at_next (span:=3400) (n:=96) (at74 h) (h 75 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit7262 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7262 2 9 :=
  join_prefix (t:=7200) (k:=62) (full74 h)
    (local_prefix (off:=265497) (span:=3400) (ps:=row75) (a:=6) (b:=6) (at74 h) (h 75 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full75 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7296 8 7 :=
  join_prefix (t:=7200) (k:=96) (full74 h)
    (local_prefix (off:=265497) (span:=3400) (ps:=row75) (a:=1) (b:=4) (at74 h) (h 75 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at76 (h : Evidence) : At 272461 7392 :=
  at_next (span:=3564) (n:=96) (at75 h) (h 76 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full76 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7392 3 6 :=
  join_prefix (t:=7296) (k:=96) (full75 h)
    (local_prefix (off:=268897) (span:=3564) (ps:=row76) (a:=6) (b:=10) (at75 h) (h 76 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at77 (h : Evidence) : At 275353 7488 :=
  at_next (span:=2892) (n:=96) (at76 h) (h 77 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full77 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7488 3 7 :=
  join_prefix (t:=7392) (k:=96) (full76 h)
    (local_prefix (off:=272461) (span:=2892) (ps:=row77) (a:=0) (b:=1) (at76 h) (h 77 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at78 (h : Evidence) : At 278811 7584 :=
  at_next (span:=3458) (n:=96) (at77 h) (h 78 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full78 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7584 9 7 :=
  join_prefix (t:=7488) (k:=96) (full77 h)
    (local_prefix (off:=275353) (span:=3458) (ps:=row78) (a:=6) (b:=0) (at77 h) (h 78 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at79 (h : Evidence) : At 282027 7680 :=
  at_next (span:=3216) (n:=96) (at78 h) (h 79 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit7636 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7636 0 6 :=
  join_prefix (t:=7584) (k:=52) (full78 h)
    (local_prefix (off:=278811) (span:=3216) (ps:=row79) (a:=2) (b:=10) (at78 h) (h 79 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full79 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7680 7 9 :=
  join_prefix (t:=7584) (k:=96) (full78 h)
    (local_prefix (off:=278811) (span:=3216) (ps:=row79) (a:=9) (b:=2) (at78 h) (h 79 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at80 (h : Evidence) : At 285411 7776 :=
  at_next (span:=3384) (n:=96) (at79 h) (h 80 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full80 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7776 3 5 :=
  join_prefix (t:=7680) (k:=96) (full79 h)
    (local_prefix (off:=282027) (span:=3384) (ps:=row80) (a:=7) (b:=7) (at79 h) (h 80 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at81 (h : Evidence) : At 289447 7872 :=
  at_next (span:=4036) (n:=96) (at80 h) (h 81 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit7790 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7790 7 0 :=
  join_prefix (t:=7776) (k:=14) (full80 h)
    (local_prefix (off:=285411) (span:=4036) (ps:=row81) (a:=4) (b:=6) (at80 h) (h 81 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full81 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7872 2 2 :=
  join_prefix (t:=7776) (k:=96) (full80 h)
    (local_prefix (off:=285411) (span:=4036) (ps:=row81) (a:=10) (b:=8) (at80 h) (h 81 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at82 (h : Evidence) : At 292591 7968 :=
  at_next (span:=3144) (n:=96) (at81 h) (h 82 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit7900 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7900 10 5 :=
  join_prefix (t:=7872) (k:=28) (full81 h)
    (local_prefix (off:=289447) (span:=3144) (ps:=row82) (a:=8) (b:=3) (at81 h) (h 82 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full82 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 7968 5 1 :=
  join_prefix (t:=7872) (k:=96) (full81 h)
    (local_prefix (off:=289447) (span:=3144) (ps:=row82) (a:=3) (b:=10) (at81 h) (h 82 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at83 (h : Evidence) : At 296203 8064 :=
  at_next (span:=3612) (n:=96) (at82 h) (h 83 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full83 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8064 9 10 :=
  join_prefix (t:=7968) (k:=96) (full82 h)
    (local_prefix (off:=292591) (span:=3612) (ps:=row83) (a:=4) (b:=9) (at82 h) (h 83 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at84 (h : Evidence) : At 299461 8160 :=
  at_next (span:=3258) (n:=96) (at83 h) (h 84 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full84 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8160 9 4 :=
  join_prefix (t:=8064) (k:=96) (full83 h)
    (local_prefix (off:=296203) (span:=3258) (ps:=row84) (a:=0) (b:=5) (at83 h) (h 84 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at85 (h : Evidence) : At 302707 8256 :=
  at_next (span:=3246) (n:=96) (at84 h) (h 85 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit8164 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8164 0 10 :=
  join_prefix (t:=8160) (k:=4) (full84 h)
    (local_prefix (off:=299461) (span:=3246) (ps:=row85) (a:=2) (b:=6) (at84 h) (h 85 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem wit8252 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8252 7 6 :=
  join_prefix (t:=8160) (k:=92) (full84 h)
    (local_prefix (off:=299461) (span:=3246) (ps:=row85) (a:=9) (b:=2) (at84 h) (h 85 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full85 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8256 1 2 :=
  join_prefix (t:=8160) (k:=96) (full84 h)
    (local_prefix (off:=299461) (span:=3246) (ps:=row85) (a:=3) (b:=9) (at84 h) (h 85 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at86 (h : Evidence) : At 306049 8352 :=
  at_next (span:=3342) (n:=96) (at85 h) (h 86 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full86 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8352 3 6 :=
  join_prefix (t:=8256) (k:=96) (full85 h)
    (local_prefix (off:=302707) (span:=3342) (ps:=row86) (a:=2) (b:=4) (at85 h) (h 86 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at87 (h : Evidence) : At 309591 8448 :=
  at_next (span:=3542) (n:=96) (at86 h) (h 87 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full87 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8448 8 10 :=
  join_prefix (t:=8352) (k:=96) (full86 h)
    (local_prefix (off:=306049) (span:=3542) (ps:=row87) (a:=5) (b:=4) (at86 h) (h 87 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at88 (h : Evidence) : At 313333 8544 :=
  at_next (span:=3742) (n:=96) (at87 h) (h 88 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full88 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8544 2 4 :=
  join_prefix (t:=8448) (k:=96) (full87 h)
    (local_prefix (off:=309591) (span:=3742) (ps:=row88) (a:=5) (b:=5) (at87 h) (h 88 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at89 (h : Evidence) : At 317001 8640 :=
  at_next (span:=3668) (n:=96) (at88 h) (h 89 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full89 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8640 6 5 :=
  join_prefix (t:=8544) (k:=96) (full88 h)
    (local_prefix (off:=313333) (span:=3668) (ps:=row89) (a:=4) (b:=1) (at88 h) (h 89 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at90 (h : Evidence) : At 320641 8736 :=
  at_next (span:=3640) (n:=96) (at89 h) (h 90 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full90 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8736 0 2 :=
  join_prefix (t:=8640) (k:=96) (full89 h)
    (local_prefix (off:=317001) (span:=3640) (ps:=row90) (a:=5) (b:=8) (at89 h) (h 90 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at91 (h : Evidence) : At 324253 8832 :=
  at_next (span:=3612) (n:=96) (at90 h) (h 91 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full91 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8832 0 0 :=
  join_prefix (t:=8736) (k:=96) (full90 h)
    (local_prefix (off:=320641) (span:=3612) (ps:=row91) (a:=0) (b:=9) (at90 h) (h 91 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at92 (h : Evidence) : At 327853 8928 :=
  at_next (span:=3600) (n:=96) (at91 h) (h 92 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit8846 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8846 4 8 :=
  join_prefix (t:=8832) (k:=14) (full91 h)
    (local_prefix (off:=324253) (span:=3600) (ps:=row92) (a:=4) (b:=8) (at91 h) (h 92 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full92 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 8928 7 7 :=
  join_prefix (t:=8832) (k:=96) (full91 h)
    (local_prefix (off:=324253) (span:=3600) (ps:=row92) (a:=7) (b:=7) (at91 h) (h 92 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at93 (h : Evidence) : At 331197 9024 :=
  at_next (span:=3344) (n:=96) (at92 h) (h 93 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full93 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9024 2 4 :=
  join_prefix (t:=8928) (k:=96) (full92 h)
    (local_prefix (off:=327853) (span:=3344) (ps:=row93) (a:=6) (b:=8) (at92 h) (h 93 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at94 (h : Evidence) : At 334683 9120 :=
  at_next (span:=3486) (n:=96) (at93 h) (h 94 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full94 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9120 2 3 :=
  join_prefix (t:=9024) (k:=96) (full93 h)
    (local_prefix (off:=331197) (span:=3486) (ps:=row94) (a:=0) (b:=10) (at93 h) (h 94 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at95 (h : Evidence) : At 338457 9216 :=
  at_next (span:=3774) (n:=96) (at94 h) (h 95 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full95 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9216 8 4 :=
  join_prefix (t:=9120) (k:=96) (full94 h)
    (local_prefix (off:=334683) (span:=3774) (ps:=row95) (a:=6) (b:=1) (at94 h) (h 95 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at96 (h : Evidence) : At 341961 9312 :=
  at_next (span:=3504) (n:=96) (at95 h) (h 96 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full96 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9312 7 5 :=
  join_prefix (t:=9216) (k:=96) (full95 h)
    (local_prefix (off:=338457) (span:=3504) (ps:=row96) (a:=10) (b:=1) (at95 h) (h 96 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at97 (h : Evidence) : At 345231 9408 :=
  at_next (span:=3270) (n:=96) (at96 h) (h 97 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full97 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9408 3 5 :=
  join_prefix (t:=9312) (k:=96) (full96 h)
    (local_prefix (off:=341961) (span:=3270) (ps:=row97) (a:=7) (b:=0) (at96 h) (h 97 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at98 (h : Evidence) : At 348411 9504 :=
  at_next (span:=3180) (n:=96) (at97 h) (h 98 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit9418 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9418 0 9 :=
  join_prefix (t:=9408) (k:=10) (full97 h)
    (local_prefix (off:=345231) (span:=3180) (ps:=row98) (a:=8) (b:=4) (at97 h) (h 98 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full98 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9504 8 9 :=
  join_prefix (t:=9408) (k:=96) (full97 h)
    (local_prefix (off:=345231) (span:=3180) (ps:=row98) (a:=5) (b:=4) (at97 h) (h 98 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at99 (h : Evidence) : At 352227 9600 :=
  at_next (span:=3816) (n:=96) (at98 h) (h 99 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full99 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9600 2 1 :=
  join_prefix (t:=9504) (k:=96) (full98 h)
    (local_prefix (off:=348411) (span:=3816) (ps:=row99) (a:=5) (b:=3) (at98 h) (h 99 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at100 (h : Evidence) : At 355489 9696 :=
  at_next (span:=3262) (n:=96) (at99 h) (h 100 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full100 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9696 7 1 :=
  join_prefix (t:=9600) (k:=96) (full99 h)
    (local_prefix (off:=352227) (span:=3262) (ps:=row100) (a:=5) (b:=0) (at99 h) (h 100 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at101 (h : Evidence) : At 359067 9792 :=
  at_next (span:=3578) (n:=96) (at100 h) (h 101 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full101 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9792 9 5 :=
  join_prefix (t:=9696) (k:=96) (full100 h)
    (local_prefix (off:=355489) (span:=3578) (ps:=row101) (a:=2) (b:=4) (at100 h) (h 101 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at102 (h : Evidence) : At 362947 9888 :=
  at_next (span:=3880) (n:=96) (at101 h) (h 102 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full102 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9888 10 7 :=
  join_prefix (t:=9792) (k:=96) (full101 h)
    (local_prefix (off:=359067) (span:=3880) (ps:=row102) (a:=1) (b:=2) (at101 h) (h 102 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at103 (h : Evidence) : At 366507 9984 :=
  at_next (span:=3560) (n:=96) (at102 h) (h 103 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full103 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 9984 0 7 :=
  join_prefix (t:=9888) (k:=96) (full102 h)
    (local_prefix (off:=362947) (span:=3560) (ps:=row103) (a:=1) (b:=0) (at102 h) (h 103 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at104 (h : Evidence) : At 370329 10080 :=
  at_next (span:=3822) (n:=96) (at103 h) (h 104 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full104 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10080 2 8 :=
  join_prefix (t:=9984) (k:=96) (full103 h)
    (local_prefix (off:=366507) (span:=3822) (ps:=row104) (a:=2) (b:=1) (at103 h) (h 104 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at105 (h : Evidence) : At 373963 10176 :=
  at_next (span:=3634) (n:=96) (at104 h) (h 105 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full105 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10176 4 0 :=
  join_prefix (t:=10080) (k:=96) (full104 h)
    (local_prefix (off:=370329) (span:=3634) (ps:=row105) (a:=2) (b:=3) (at104 h) (h 105 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at106 (h : Evidence) : At 377533 10272 :=
  at_next (span:=3570) (n:=96) (at105 h) (h 106 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full106 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10272 6 6 :=
  join_prefix (t:=10176) (k:=96) (full105 h)
    (local_prefix (off:=373963) (span:=3570) (ps:=row106) (a:=2) (b:=6) (at105 h) (h 106 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at107 (h : Evidence) : At 380989 10368 :=
  at_next (span:=3456) (n:=96) (at106 h) (h 107 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full107 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10368 3 0 :=
  join_prefix (t:=10272) (k:=96) (full106 h)
    (local_prefix (off:=377533) (span:=3456) (ps:=row107) (a:=8) (b:=5) (at106 h) (h 107 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at108 (h : Evidence) : At 384397 10464 :=
  at_next (span:=3408) (n:=96) (at107 h) (h 108 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit10430 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10430 6 6 :=
  join_prefix (t:=10368) (k:=62) (full107 h)
    (local_prefix (off:=380989) (span:=3408) (ps:=row108) (a:=3) (b:=6) (at107 h) (h 108 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full108 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10464 10 2 :=
  join_prefix (t:=10368) (k:=96) (full107 h)
    (local_prefix (off:=380989) (span:=3408) (ps:=row108) (a:=7) (b:=2) (at107 h) (h 108 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at109 (h : Evidence) : At 388479 10560 :=
  at_next (span:=4082) (n:=96) (at108 h) (h 109 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full109 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10560 6 3 :=
  join_prefix (t:=10464) (k:=96) (full108 h)
    (local_prefix (off:=384397) (span:=4082) (ps:=row109) (a:=7) (b:=1) (at108 h) (h 109 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at110 (h : Evidence) : At 391971 10656 :=
  at_next (span:=3492) (n:=96) (at109 h) (h 110 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full110 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10656 5 2 :=
  join_prefix (t:=10560) (k:=96) (full109 h)
    (local_prefix (off:=388479) (span:=3492) (ps:=row110) (a:=10) (b:=10) (at109 h) (h 110 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at111 (h : Evidence) : At 395533 10752 :=
  at_next (span:=3562) (n:=96) (at110 h) (h 111 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full111 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10752 7 9 :=
  join_prefix (t:=10656) (k:=96) (full110 h)
    (local_prefix (off:=391971) (span:=3562) (ps:=row111) (a:=2) (b:=7) (at110 h) (h 111 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at112 (h : Evidence) : At 399001 10848 :=
  at_next (span:=3468) (n:=96) (at111 h) (h 112 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full112 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10848 5 10 :=
  join_prefix (t:=10752) (k:=96) (full111 h)
    (local_prefix (off:=395533) (span:=3468) (ps:=row112) (a:=9) (b:=1) (at111 h) (h 112 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at113 (h : Evidence) : At 402799 10944 :=
  at_next (span:=3798) (n:=96) (at112 h) (h 113 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full113 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 10944 4 2 :=
  join_prefix (t:=10848) (k:=96) (full112 h)
    (local_prefix (off:=399001) (span:=3798) (ps:=row113) (a:=10) (b:=3) (at112 h) (h 113 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at114 (h : Evidence) : At 406323 11040 :=
  at_next (span:=3524) (n:=96) (at113 h) (h 114 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full114 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11040 7 3 :=
  join_prefix (t:=10944) (k:=96) (full113 h)
    (local_prefix (off:=402799) (span:=3524) (ps:=row114) (a:=3) (b:=1) (at113 h) (h 114 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at115 (h : Evidence) : At 410011 11136 :=
  at_next (span:=3688) (n:=96) (at114 h) (h 115 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit11068 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11068 9 7 :=
  join_prefix (t:=11040) (k:=28) (full114 h)
    (local_prefix (off:=406323) (span:=3688) (ps:=row115) (a:=2) (b:=4) (at114 h) (h 115 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full115 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11136 0 4 :=
  join_prefix (t:=11040) (k:=96) (full114 h)
    (local_prefix (off:=406323) (span:=3688) (ps:=row115) (a:=4) (b:=1) (at114 h) (h 115 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at116 (h : Evidence) : At 413749 11232 :=
  at_next (span:=3738) (n:=96) (at115 h) (h 116 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit11222 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11222 6 3 :=
  join_prefix (t:=11136) (k:=86) (full115 h)
    (local_prefix (off:=410011) (span:=3738) (ps:=row116) (a:=6) (b:=10) (at115 h) (h 116 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full116 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11232 9 7 :=
  join_prefix (t:=11136) (k:=96) (full115 h)
    (local_prefix (off:=410011) (span:=3738) (ps:=row116) (a:=9) (b:=3) (at115 h) (h 116 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at117 (h : Evidence) : At 417253 11328 :=
  at_next (span:=3504) (n:=96) (at116 h) (h 117 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full117 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11328 5 1 :=
  join_prefix (t:=11232) (k:=96) (full116 h)
    (local_prefix (off:=413749) (span:=3504) (ps:=row117) (a:=7) (b:=5) (at116 h) (h 117 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at118 (h : Evidence) : At 420747 11424 :=
  at_next (span:=3494) (n:=96) (at117 h) (h 118 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full118 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11424 6 3 :=
  join_prefix (t:=11328) (k:=96) (full117 h)
    (local_prefix (off:=417253) (span:=3494) (ps:=row118) (a:=1) (b:=2) (at117 h) (h 118 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at119 (h : Evidence) : At 424201 11520 :=
  at_next (span:=3454) (n:=96) (at118 h) (h 119 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full119 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11520 9 10 :=
  join_prefix (t:=11424) (k:=96) (full118 h)
    (local_prefix (off:=420747) (span:=3454) (ps:=row119) (a:=3) (b:=7) (at118 h) (h 119 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at120 (h : Evidence) : At 427329 11616 :=
  at_next (span:=3128) (n:=96) (at119 h) (h 120 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full120 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11616 6 1 :=
  join_prefix (t:=11520) (k:=96) (full119 h)
    (local_prefix (off:=424201) (span:=3128) (ps:=row120) (a:=8) (b:=2) (at119 h) (h 120 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at121 (h : Evidence) : At 430723 11712 :=
  at_next (span:=3394) (n:=96) (at120 h) (h 121 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full121 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11712 6 1 :=
  join_prefix (t:=11616) (k:=96) (full120 h)
    (local_prefix (off:=427329) (span:=3394) (ps:=row121) (a:=0) (b:=0) (at120 h) (h 121 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at122 (h : Evidence) : At 434193 11808 :=
  at_next (span:=3470) (n:=96) (at121 h) (h 122 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full122 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11808 9 7 :=
  join_prefix (t:=11712) (k:=96) (full121 h)
    (local_prefix (off:=430723) (span:=3470) (ps:=row122) (a:=3) (b:=6) (at121 h) (h 122 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at123 (h : Evidence) : At 437947 11904 :=
  at_next (span:=3754) (n:=96) (at122 h) (h 123 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full123 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 11904 0 2 :=
  join_prefix (t:=11808) (k:=96) (full122 h)
    (local_prefix (off:=434193) (span:=3754) (ps:=row123) (a:=2) (b:=6) (at122 h) (h 123 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at124 (h : Evidence) : At 441051 12000 :=
  at_next (span:=3104) (n:=96) (at123 h) (h 124 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full124 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12000 7 7 :=
  join_prefix (t:=11904) (k:=96) (full123 h)
    (local_prefix (off:=437947) (span:=3104) (ps:=row124) (a:=7) (b:=5) (at123 h) (h 124 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at125 (h : Evidence) : At 444193 12096 :=
  at_next (span:=3142) (n:=96) (at124 h) (h 125 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full125 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12096 3 3 :=
  join_prefix (t:=12000) (k:=96) (full124 h)
    (local_prefix (off:=441051) (span:=3142) (ps:=row125) (a:=7) (b:=7) (at124 h) (h 125 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at126 (h : Evidence) : At 448077 12192 :=
  at_next (span:=3884) (n:=96) (at125 h) (h 126 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full126 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12192 10 9 :=
  join_prefix (t:=12096) (k:=96) (full125 h)
    (local_prefix (off:=444193) (span:=3884) (ps:=row126) (a:=7) (b:=6) (at125 h) (h 126 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at127 (h : Evidence) : At 451507 12288 :=
  at_next (span:=3430) (n:=96) (at126 h) (h 127 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full127 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12288 4 0 :=
  join_prefix (t:=12192) (k:=96) (full126 h)
    (local_prefix (off:=448077) (span:=3430) (ps:=row127) (a:=5) (b:=2) (at126 h) (h 127 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at128 (h : Evidence) : At 454797 12384 :=
  at_next (span:=3290) (n:=96) (at127 h) (h 128 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full128 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12384 2 4 :=
  join_prefix (t:=12288) (k:=96) (full127 h)
    (local_prefix (off:=451507) (span:=3290) (ps:=row128) (a:=9) (b:=4) (at127 h) (h 128 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at129 (h : Evidence) : At 458073 12480 :=
  at_next (span:=3276) (n:=96) (at128 h) (h 129 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit12410 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12410 5 2 :=
  join_prefix (t:=12384) (k:=26) (full128 h)
    (local_prefix (off:=454797) (span:=3276) (ps:=row129) (a:=3) (b:=9) (at128 h) (h 129 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full129 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12480 4 10 :=
  join_prefix (t:=12384) (k:=96) (full128 h)
    (local_prefix (off:=454797) (span:=3276) (ps:=row129) (a:=2) (b:=6) (at128 h) (h 129 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at130 (h : Evidence) : At 461253 12576 :=
  at_next (span:=3180) (n:=96) (at129 h) (h 130 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full130 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12576 6 6 :=
  join_prefix (t:=12480) (k:=96) (full129 h)
    (local_prefix (off:=458073) (span:=3180) (ps:=row130) (a:=2) (b:=7) (at129 h) (h 130 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at131 (h : Evidence) : At 464521 12672 :=
  at_next (span:=3268) (n:=96) (at130 h) (h 131 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full131 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12672 9 9 :=
  join_prefix (t:=12576) (k:=96) (full130 h)
    (local_prefix (off:=461253) (span:=3268) (ps:=row131) (a:=3) (b:=3) (at130 h) (h 131 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at132 (h : Evidence) : At 468109 12768 :=
  at_next (span:=3588) (n:=96) (at131 h) (h 132 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full132 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12768 2 6 :=
  join_prefix (t:=12672) (k:=96) (full131 h)
    (local_prefix (off:=464521) (span:=3588) (ps:=row132) (a:=4) (b:=8) (at131 h) (h 132 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at133 (h : Evidence) : At 471781 12864 :=
  at_next (span:=3672) (n:=96) (at132 h) (h 133 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full133 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12864 2 4 :=
  join_prefix (t:=12768) (k:=96) (full132 h)
    (local_prefix (off:=468109) (span:=3672) (ps:=row133) (a:=0) (b:=9) (at132 h) (h 133 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at134 (h : Evidence) : At 475501 12960 :=
  at_next (span:=3720) (n:=96) (at133 h) (h 134 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full134 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 12960 7 6 :=
  join_prefix (t:=12864) (k:=96) (full133 h)
    (local_prefix (off:=471781) (span:=3720) (ps:=row134) (a:=5) (b:=2) (at133 h) (h 134 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at135 (h : Evidence) : At 478801 13056 :=
  at_next (span:=3300) (n:=96) (at134 h) (h 135 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full135 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13056 8 9 :=
  join_prefix (t:=12960) (k:=96) (full134 h)
    (local_prefix (off:=475501) (span:=3300) (ps:=row135) (a:=1) (b:=3) (at134 h) (h 135 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at136 (h : Evidence) : At 483643 13152 :=
  at_next (span:=4842) (n:=96) (at135 h) (h 136 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit13136 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13136 1 1 :=
  join_prefix (t:=13056) (k:=80) (full135 h)
    (local_prefix (off:=478801) (span:=4842) (ps:=row136) (a:=4) (b:=3) (at135 h) (h 136 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full136 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13152 2 9 :=
  join_prefix (t:=13056) (k:=96) (full135 h)
    (local_prefix (off:=478801) (span:=4842) (ps:=row136) (a:=5) (b:=0) (at135 h) (h 136 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at137 (h : Evidence) : At 487741 13248 :=
  at_next (span:=4098) (n:=96) (at136 h) (h 137 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit13180 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13180 5 9 :=
  join_prefix (t:=13152) (k:=28) (full136 h)
    (local_prefix (off:=483643) (span:=4098) (ps:=row137) (a:=3) (b:=0) (at136 h) (h 137 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full137 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13248 3 1 :=
  join_prefix (t:=13152) (k:=96) (full136 h)
    (local_prefix (off:=483643) (span:=4098) (ps:=row137) (a:=1) (b:=3) (at136 h) (h 137 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at138 (h : Evidence) : At 490683 13344 :=
  at_next (span:=2942) (n:=96) (at137 h) (h 138 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full138 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13344 5 1 :=
  join_prefix (t:=13248) (k:=96) (full137 h)
    (local_prefix (off:=487741) (span:=2942) (ps:=row138) (a:=2) (b:=0) (at137 h) (h 138 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at139 (h : Evidence) : At 493947 13440 :=
  at_next (span:=3264) (n:=96) (at138 h) (h 139 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full139 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13440 1 2 :=
  join_prefix (t:=13344) (k:=96) (full138 h)
    (local_prefix (off:=490683) (span:=3264) (ps:=row139) (a:=7) (b:=1) (at138 h) (h 139 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at140 (h : Evidence) : At 497019 13536 :=
  at_next (span:=3072) (n:=96) (at139 h) (h 140 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full140 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13536 4 6 :=
  join_prefix (t:=13440) (k:=96) (full139 h)
    (local_prefix (off:=493947) (span:=3072) (ps:=row140) (a:=3) (b:=4) (at139 h) (h 140 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at141 (h : Evidence) : At 500847 13632 :=
  at_next (span:=3828) (n:=96) (at140 h) (h 141 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full141 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13632 5 4 :=
  join_prefix (t:=13536) (k:=96) (full140 h)
    (local_prefix (off:=497019) (span:=3828) (ps:=row141) (a:=1) (b:=9) (at140 h) (h 141 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at142 (h : Evidence) : At 503497 13728 :=
  at_next (span:=2650) (n:=96) (at141 h) (h 142 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit13642 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13642 10 10 :=
  join_prefix (t:=13632) (k:=10) (full141 h)
    (local_prefix (off:=500847) (span:=2650) (ps:=row142) (a:=5) (b:=6) (at141 h) (h 142 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full142 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13728 5 5 :=
  join_prefix (t:=13632) (k:=96) (full141 h)
    (local_prefix (off:=500847) (span:=2650) (ps:=row142) (a:=0) (b:=1) (at141 h) (h 142 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at143 (h : Evidence) : At 506937 13824 :=
  at_next (span:=3440) (n:=96) (at142 h) (h 143 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit13730 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13730 9 4 :=
  join_prefix (t:=13728) (k:=2) (full142 h)
    (local_prefix (off:=503497) (span:=3440) (ps:=row143) (a:=4) (b:=10) (at142 h) (h 143 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full143 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13824 2 3 :=
  join_prefix (t:=13728) (k:=96) (full142 h)
    (local_prefix (off:=503497) (span:=3440) (ps:=row143) (a:=8) (b:=9) (at142 h) (h 143 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at144 (h : Evidence) : At 510601 13920 :=
  at_next (span:=3664) (n:=96) (at143 h) (h 144 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full144 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 13920 7 6 :=
  join_prefix (t:=13824) (k:=96) (full143 h)
    (local_prefix (off:=506937) (span:=3664) (ps:=row144) (a:=5) (b:=3) (at143 h) (h 144 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at145 (h : Evidence) : At 513681 14016 :=
  at_next (span:=3080) (n:=96) (at144 h) (h 145 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full145 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14016 10 5 :=
  join_prefix (t:=13920) (k:=96) (full144 h)
    (local_prefix (off:=510601) (span:=3080) (ps:=row145) (a:=3) (b:=10) (at144 h) (h 145 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at146 (h : Evidence) : At 517179 14112 :=
  at_next (span:=3498) (n:=96) (at145 h) (h 146 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full146 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14112 1 9 :=
  join_prefix (t:=14016) (k:=96) (full145 h)
    (local_prefix (off:=513681) (span:=3498) (ps:=row146) (a:=2) (b:=4) (at145 h) (h 146 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at147 (h : Evidence) : At 520339 14208 :=
  at_next (span:=3160) (n:=96) (at146 h) (h 147 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full147 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14208 1 10 :=
  join_prefix (t:=14112) (k:=96) (full146 h)
    (local_prefix (off:=517179) (span:=3160) (ps:=row147) (a:=0) (b:=1) (at146 h) (h 147 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at148 (h : Evidence) : At 524103 14304 :=
  at_next (span:=3764) (n:=96) (at147 h) (h 148 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full148 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14304 2 5 :=
  join_prefix (t:=14208) (k:=96) (full147 h)
    (local_prefix (off:=520339) (span:=3764) (ps:=row148) (a:=1) (b:=6) (at147 h) (h 148 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at149 (h : Evidence) : At 528073 14400 :=
  at_next (span:=3970) (n:=96) (at148 h) (h 149 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full149 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14400 4 6 :=
  join_prefix (t:=14304) (k:=96) (full148 h)
    (local_prefix (off:=524103) (span:=3970) (ps:=row149) (a:=2) (b:=1) (at148 h) (h 149 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at150 (h : Evidence) : At 531417 14496 :=
  at_next (span:=3344) (n:=96) (at149 h) (h 150 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full150 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14496 9 8 :=
  join_prefix (t:=14400) (k:=96) (full149 h)
    (local_prefix (off:=528073) (span:=3344) (ps:=row150) (a:=5) (b:=2) (at149 h) (h 150 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at151 (h : Evidence) : At 534741 14592 :=
  at_next (span:=3324) (n:=96) (at150 h) (h 151 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit14522 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14522 1 8 :=
  join_prefix (t:=14496) (k:=26) (full150 h)
    (local_prefix (off:=531417) (span:=3324) (ps:=row151) (a:=3) (b:=0) (at150 h) (h 151 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full151 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14592 7 10 :=
  join_prefix (t:=14496) (k:=96) (full150 h)
    (local_prefix (off:=531417) (span:=3324) (ps:=row151) (a:=9) (b:=2) (at150 h) (h 151 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at152 (h : Evidence) : At 538629 14688 :=
  at_next (span:=3888) (n:=96) (at151 h) (h 152 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full152 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14688 5 6 :=
  join_prefix (t:=14592) (k:=96) (full151 h)
    (local_prefix (off:=534741) (span:=3888) (ps:=row152) (a:=9) (b:=7) (at151 h) (h 152 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at153 (h : Evidence) : At 542179 14784 :=
  at_next (span:=3550) (n:=96) (at152 h) (h 153 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full153 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14784 5 1 :=
  join_prefix (t:=14688) (k:=96) (full152 h)
    (local_prefix (off:=538629) (span:=3550) (ps:=row153) (a:=0) (b:=6) (at152 h) (h 153 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at154 (h : Evidence) : At 545899 14880 :=
  at_next (span:=3720) (n:=96) (at153 h) (h 154 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full154 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14880 4 3 :=
  join_prefix (t:=14784) (k:=96) (full153 h)
    (local_prefix (off:=542179) (span:=3720) (ps:=row154) (a:=10) (b:=2) (at153 h) (h 154 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at155 (h : Evidence) : At 549607 14976 :=
  at_next (span:=3708) (n:=96) (at154 h) (h 155 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full155 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 14976 8 4 :=
  join_prefix (t:=14880) (k:=96) (full154 h)
    (local_prefix (off:=545899) (span:=3708) (ps:=row155) (a:=4) (b:=1) (at154 h) (h 155 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at156 (h : Evidence) : At 552871 15072 :=
  at_next (span:=3264) (n:=96) (at155 h) (h 156 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full156 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15072 1 3 :=
  join_prefix (t:=14976) (k:=96) (full155 h)
    (local_prefix (off:=549607) (span:=3264) (ps:=row156) (a:=4) (b:=10) (at155 h) (h 156 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at157 (h : Evidence) : At 556623 15168 :=
  at_next (span:=3752) (n:=96) (at156 h) (h 157 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full157 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15168 3 2 :=
  join_prefix (t:=15072) (k:=96) (full156 h)
    (local_prefix (off:=552871) (span:=3752) (ps:=row157) (a:=2) (b:=10) (at156 h) (h 157 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at158 (h : Evidence) : At 559971 15264 :=
  at_next (span:=3348) (n:=96) (at157 h) (h 158 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full158 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15264 9 10 :=
  join_prefix (t:=15168) (k:=96) (full157 h)
    (local_prefix (off:=556623) (span:=3348) (ps:=row158) (a:=6) (b:=8) (at157 h) (h 158 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at159 (h : Evidence) : At 563007 15360 :=
  at_next (span:=3036) (n:=96) (at158 h) (h 159 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full159 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15360 6 3 :=
  join_prefix (t:=15264) (k:=96) (full158 h)
    (local_prefix (off:=559971) (span:=3036) (ps:=row159) (a:=8) (b:=4) (at158 h) (h 159 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at160 (h : Evidence) : At 566833 15456 :=
  at_next (span:=3826) (n:=96) (at159 h) (h 160 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full160 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15456 2 6 :=
  join_prefix (t:=15360) (k:=96) (full159 h)
    (local_prefix (off:=563007) (span:=3826) (ps:=row160) (a:=7) (b:=3) (at159 h) (h 160 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at161 (h : Evidence) : At 570469 15552 :=
  at_next (span:=3636) (n:=96) (at160 h) (h 161 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full161 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15552 7 6 :=
  join_prefix (t:=15456) (k:=96) (full160 h)
    (local_prefix (off:=566833) (span:=3636) (ps:=row161) (a:=5) (b:=0) (at160 h) (h 161 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at162 (h : Evidence) : At 574011 15648 :=
  at_next (span:=3542) (n:=96) (at161 h) (h 162 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full162 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15648 1 5 :=
  join_prefix (t:=15552) (k:=96) (full161 h)
    (local_prefix (off:=570469) (span:=3542) (ps:=row162) (a:=5) (b:=10) (at161 h) (h 162 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at163 (h : Evidence) : At 577887 15744 :=
  at_next (span:=3876) (n:=96) (at162 h) (h 163 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full163 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15744 3 2 :=
  join_prefix (t:=15648) (k:=96) (full162 h)
    (local_prefix (off:=574011) (span:=3876) (ps:=row163) (a:=2) (b:=8) (at162 h) (h 163 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at164 (h : Evidence) : At 582003 15840 :=
  at_next (span:=4116) (n:=96) (at163 h) (h 164 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full164 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15840 5 3 :=
  join_prefix (t:=15744) (k:=96) (full163 h)
    (local_prefix (off:=577887) (span:=4116) (ps:=row164) (a:=2) (b:=1) (at163 h) (h 164 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at165 (h : Evidence) : At 585297 15936 :=
  at_next (span:=3294) (n:=96) (at164 h) (h 165 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full165 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 15936 2 0 :=
  join_prefix (t:=15840) (k:=96) (full164 h)
    (local_prefix (off:=582003) (span:=3294) (ps:=row165) (a:=8) (b:=8) (at164 h) (h 165 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at166 (h : Evidence) : At 588849 16032 :=
  at_next (span:=3552) (n:=96) (at165 h) (h 166 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full166 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16032 9 8 :=
  join_prefix (t:=15936) (k:=96) (full165 h)
    (local_prefix (off:=585297) (span:=3552) (ps:=row166) (a:=7) (b:=8) (at165 h) (h 166 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at167 (h : Evidence) : At 592507 16128 :=
  at_next (span:=3658) (n:=96) (at166 h) (h 167 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full167 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16128 2 3 :=
  join_prefix (t:=16032) (k:=96) (full166 h)
    (local_prefix (off:=588849) (span:=3658) (ps:=row167) (a:=4) (b:=6) (at166 h) (h 167 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at168 (h : Evidence) : At 596479 16224 :=
  at_next (span:=3972) (n:=96) (at167 h) (h 168 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full168 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16224 2 3 :=
  join_prefix (t:=16128) (k:=96) (full167 h)
    (local_prefix (off:=592507) (span:=3972) (ps:=row168) (a:=0) (b:=0) (at167 h) (h 168 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at169 (h : Evidence) : At 599619 16320 :=
  at_next (span:=3140) (n:=96) (at168 h) (h 169 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full169 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16320 5 10 :=
  join_prefix (t:=16224) (k:=96) (full168 h)
    (local_prefix (off:=596479) (span:=3140) (ps:=row169) (a:=3) (b:=7) (at168 h) (h 169 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at170 (h : Evidence) : At 603559 16416 :=
  at_next (span:=3940) (n:=96) (at169 h) (h 170 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full170 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16416 1 9 :=
  join_prefix (t:=16320) (k:=96) (full169 h)
    (local_prefix (off:=599619) (span:=3940) (ps:=row170) (a:=7) (b:=10) (at169 h) (h 170 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at171 (h : Evidence) : At 607131 16512 :=
  at_next (span:=3572) (n:=96) (at170 h) (h 171 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full171 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16512 7 6 :=
  join_prefix (t:=16416) (k:=96) (full170 h)
    (local_prefix (off:=603559) (span:=3572) (ps:=row171) (a:=6) (b:=8) (at170 h) (h 171 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at172 (h : Evidence) : At 610723 16608 :=
  at_next (span:=3592) (n:=96) (at171 h) (h 172 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full172 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16608 9 1 :=
  join_prefix (t:=16512) (k:=96) (full171 h)
    (local_prefix (off:=607131) (span:=3592) (ps:=row172) (a:=2) (b:=6) (at171 h) (h 172 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at173 (h : Evidence) : At 613731 16704 :=
  at_next (span:=3008) (n:=96) (at172 h) (h 173 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full173 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16704 9 5 :=
  join_prefix (t:=16608) (k:=96) (full172 h)
    (local_prefix (off:=610723) (span:=3008) (ps:=row173) (a:=0) (b:=4) (at172 h) (h 173 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at174 (h : Evidence) : At 617161 16800 :=
  at_next (span:=3430) (n:=96) (at173 h) (h 174 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full174 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16800 0 10 :=
  join_prefix (t:=16704) (k:=96) (full173 h)
    (local_prefix (off:=613731) (span:=3430) (ps:=row174) (a:=2) (b:=5) (at173 h) (h 174 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at175 (h : Evidence) : At 621219 16896 :=
  at_next (span:=4058) (n:=96) (at174 h) (h 175 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full175 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16896 8 3 :=
  join_prefix (t:=16800) (k:=96) (full174 h)
    (local_prefix (off:=617161) (span:=4058) (ps:=row175) (a:=8) (b:=4) (at174 h) (h 175 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at176 (h : Evidence) : At 624519 16992 :=
  at_next (span:=3300) (n:=96) (at175 h) (h 176 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full176 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 16992 2 0 :=
  join_prefix (t:=16896) (k:=96) (full175 h)
    (local_prefix (off:=621219) (span:=3300) (ps:=row176) (a:=5) (b:=8) (at175 h) (h 176 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at177 (h : Evidence) : At 628357 17088 :=
  at_next (span:=3838) (n:=96) (at176 h) (h 177 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit17008 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17008 8 4 :=
  join_prefix (t:=16992) (k:=16) (full176 h)
    (local_prefix (off:=624519) (span:=3838) (ps:=row177) (a:=6) (b:=4) (at176 h) (h 177 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full177 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17088 9 5 :=
  join_prefix (t:=16992) (k:=96) (full176 h)
    (local_prefix (off:=624519) (span:=3838) (ps:=row177) (a:=7) (b:=5) (at176 h) (h 177 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at178 (h : Evidence) : At 631789 17184 :=
  at_next (span:=3432) (n:=96) (at177 h) (h 178 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full178 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17184 7 8 :=
  join_prefix (t:=17088) (k:=96) (full177 h)
    (local_prefix (off:=628357) (span:=3432) (ps:=row178) (a:=9) (b:=3) (at177 h) (h 178 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at179 (h : Evidence) : At 635473 17280 :=
  at_next (span:=3684) (n:=96) (at178 h) (h 179 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full179 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17280 4 5 :=
  join_prefix (t:=17184) (k:=96) (full178 h)
    (local_prefix (off:=631789) (span:=3684) (ps:=row179) (a:=8) (b:=8) (at178 h) (h 179 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at180 (h : Evidence) : At 638611 17376 :=
  at_next (span:=3138) (n:=96) (at179 h) (h 180 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full180 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17376 6 10 :=
  join_prefix (t:=17280) (k:=96) (full179 h)
    (local_prefix (off:=635473) (span:=3138) (ps:=row180) (a:=2) (b:=5) (at179 h) (h 180 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at181 (h : Evidence) : At 642061 17472 :=
  at_next (span:=3450) (n:=96) (at180 h) (h 181 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full181 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17472 1 7 :=
  join_prefix (t:=17376) (k:=96) (full180 h)
    (local_prefix (off:=638611) (span:=3450) (ps:=row181) (a:=6) (b:=8) (at180 h) (h 181 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at182 (h : Evidence) : At 645481 17568 :=
  at_next (span:=3420) (n:=96) (at181 h) (h 182 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full182 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17568 0 7 :=
  join_prefix (t:=17472) (k:=96) (full181 h)
    (local_prefix (off:=642061) (span:=3420) (ps:=row182) (a:=10) (b:=0) (at181 h) (h 182 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at183 (h : Evidence) : At 648837 17664 :=
  at_next (span:=3356) (n:=96) (at182 h) (h 183 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full183 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17664 9 8 :=
  join_prefix (t:=17568) (k:=96) (full182 h)
    (local_prefix (off:=645481) (span:=3356) (ps:=row183) (a:=9) (b:=1) (at182 h) (h 183 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at184 (h : Evidence) : At 652309 17760 :=
  at_next (span:=3472) (n:=96) (at183 h) (h 184 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full184 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17760 0 9 :=
  join_prefix (t:=17664) (k:=96) (full183 h)
    (local_prefix (off:=648837) (span:=3472) (ps:=row184) (a:=2) (b:=1) (at183 h) (h 184 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at185 (h : Evidence) : At 655683 17856 :=
  at_next (span:=3374) (n:=96) (at184 h) (h 185 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full185 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17856 10 2 :=
  join_prefix (t:=17760) (k:=96) (full184 h)
    (local_prefix (off:=652309) (span:=3374) (ps:=row185) (a:=10) (b:=4) (at184 h) (h 185 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at186 (h : Evidence) : At 659289 17952 :=
  at_next (span:=3606) (n:=96) (at185 h) (h 186 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full186 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 17952 7 1 :=
  join_prefix (t:=17856) (k:=96) (full185 h)
    (local_prefix (off:=655683) (span:=3606) (ps:=row186) (a:=8) (b:=10) (at185 h) (h 186 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at187 (h : Evidence) : At 662667 18048 :=
  at_next (span:=3378) (n:=96) (at186 h) (h 187 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full187 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18048 3 4 :=
  join_prefix (t:=17952) (k:=96) (full186 h)
    (local_prefix (off:=659289) (span:=3378) (ps:=row187) (a:=7) (b:=3) (at186 h) (h 187 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at188 (h : Evidence) : At 666171 18144 :=
  at_next (span:=3504) (n:=96) (at187 h) (h 188 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem wit18130 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18130 4 10 :=
  join_prefix (t:=18048) (k:=82) (full187 h)
    (local_prefix (off:=662667) (span:=3504) (ps:=row188) (a:=1) (b:=6) (at187 h) (h 188 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem full188 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18144 4 9 :=
  join_prefix (t:=18048) (k:=96) (full187 h)
    (local_prefix (off:=662667) (span:=3504) (ps:=row188) (a:=1) (b:=5) (at187 h) (h 188 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at189 (h : Evidence) : At 669967 18240 :=
  at_next (span:=3796) (n:=96) (at188 h) (h 189 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full189 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18240 5 5 :=
  join_prefix (t:=18144) (k:=96) (full188 h)
    (local_prefix (off:=666171) (span:=3796) (ps:=row189) (a:=1) (b:=7) (at188 h) (h 189 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at190 (h : Evidence) : At 673003 18336 :=
  at_next (span:=3036) (n:=96) (at189 h) (h 190 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full190 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18336 1 3 :=
  join_prefix (t:=18240) (k:=96) (full189 h)
    (local_prefix (off:=669967) (span:=3036) (ps:=row190) (a:=7) (b:=9) (at189 h) (h 190 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at191 (h : Evidence) : At 676579 18432 :=
  at_next (span:=3576) (n:=96) (at190 h) (h 191 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full191 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18432 2 5 :=
  join_prefix (t:=18336) (k:=96) (full190 h)
    (local_prefix (off:=673003) (span:=3576) (ps:=row191) (a:=1) (b:=2) (at190 h) (h 191 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at192 (h : Evidence) : At 680499 18528 :=
  at_next (span:=3920) (n:=96) (at191 h) (h 192 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full192 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18528 0 1 :=
  join_prefix (t:=18432) (k:=96) (full191 h)
    (local_prefix (off:=676579) (span:=3920) (ps:=row192) (a:=9) (b:=7) (at191 h) (h 192 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at193 (h : Evidence) : At 683983 18624 :=
  at_next (span:=3484) (n:=96) (at192 h) (h 193 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full193 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18624 5 4 :=
  join_prefix (t:=18528) (k:=96) (full192 h)
    (local_prefix (off:=680499) (span:=3484) (ps:=row193) (a:=5) (b:=3) (at192 h) (h 193 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at194 (h : Evidence) : At 687133 18720 :=
  at_next (span:=3150) (n:=96) (at193 h) (h 194 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full194 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18720 3 4 :=
  join_prefix (t:=18624) (k:=96) (full193 h)
    (local_prefix (off:=683983) (span:=3150) (ps:=row194) (a:=9) (b:=0) (at193 h) (h 194 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at195 (h : Evidence) : At 690759 18816 :=
  at_next (span:=3626) (n:=96) (at194 h) (h 195 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full195 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18816 7 9 :=
  join_prefix (t:=18720) (k:=96) (full194 h)
    (local_prefix (off:=687133) (span:=3626) (ps:=row195) (a:=4) (b:=5) (at194 h) (h 195 (by decide)) (by decide +kernel) (by decide +kernel))
set_option maxRecDepth 8192 in
theorem at196 (h : Evidence) : At 692419 18856 :=
  at_next (span:=1660) (n:=40) (at195 h) (h 196 (by decide)) (by decide +kernel)
set_option maxRecDepth 8192 in
theorem full196 (h : Evidence) : Prefix (Nat.count Nat.Prime (10^16+1)) 18856 10 7 :=
  join_prefix (t:=18816) (k:=40) (full195 h)
    (local_prefix (off:=690759) (span:=1660) (ps:=row196) (a:=3) (b:=9) (at195 h) (h 196 (by decide)) (by decide +kernel) (by decide +kernel))
def Eligible (t : ℕ) := Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t ≤ 18856
set_option maxRecDepth 8192 in
theorem all_pairs (h : Evidence) (x y : R) : ∃ t, Eligible t ∧ Prefix (Nat.count Nat.Prime (10^16+1)) t x y := by
  change Fin 11 at x y
  rcases x with ⟨x,hx⟩
  rcases y with ⟨y,hy⟩
  interval_cases x
  · interval_cases y
    · exact ⟨5854,by unfold Eligible; decide +kernel,wit5854 h⟩
    · exact ⟨2510,by unfold Eligible; decide +kernel,wit2510 h⟩
    · exact ⟨1234,by unfold Eligible; decide +kernel,wit1234 h⟩
    · exact ⟨3962,by unfold Eligible; decide +kernel,wit3962 h⟩
    · exact ⟨2356,by unfold Eligible; decide +kernel,wit2356 h⟩
    · exact ⟨5656,by unfold Eligible; decide +kernel,wit5656 h⟩
    · exact ⟨7636,by unfold Eligible; decide +kernel,wit7636 h⟩
    · exact ⟨2246,by unfold Eligible; decide +kernel,wit2246 h⟩
    · exact ⟨2,by unfold Eligible; decide +kernel,wit2 h⟩
    · exact ⟨9418,by unfold Eligible; decide +kernel,wit9418 h⟩
    · exact ⟨8164,by unfold Eligible; decide +kernel,wit8164 h⟩
  · interval_cases y
    · exact ⟨442,by unfold Eligible; decide +kernel,wit442 h⟩
    · exact ⟨13136,by unfold Eligible; decide +kernel,wit13136 h⟩
    · exact ⟨5062,by unfold Eligible; decide +kernel,wit5062 h⟩
    · exact ⟨7174,by unfold Eligible; decide +kernel,wit7174 h⟩
    · exact ⟨1894,by unfold Eligible; decide +kernel,wit1894 h⟩
    · exact ⟨2048,by unfold Eligible; decide +kernel,wit2048 h⟩
    · exact ⟨1586,by unfold Eligible; decide +kernel,wit1586 h⟩
    · exact ⟨46,by unfold Eligible; decide +kernel,wit46 h⟩
    · exact ⟨14522,by unfold Eligible; decide +kernel,wit14522 h⟩
    · exact ⟨6074,by unfold Eligible; decide +kernel,wit6074 h⟩
    · exact ⟨574,by unfold Eligible; decide +kernel,wit574 h⟩
  · interval_cases y
    · exact ⟨640,by unfold Eligible; decide +kernel,wit640 h⟩
    · exact ⟨3610,by unfold Eligible; decide +kernel,wit3610 h⟩
    · exact ⟨7196,by unfold Eligible; decide +kernel,wit7196 h⟩
    · exact ⟨1366,by unfold Eligible; decide +kernel,wit1366 h⟩
    · exact ⟨6866,by unfold Eligible; decide +kernel,wit6866 h⟩
    · exact ⟨3148,by unfold Eligible; decide +kernel,wit3148 h⟩
    · exact ⟨2818,by unfold Eligible; decide +kernel,wit2818 h⟩
    · exact ⟨970,by unfold Eligible; decide +kernel,wit970 h⟩
    · exact ⟨4600,by unfold Eligible; decide +kernel,wit4600 h⟩
    · exact ⟨7262,by unfold Eligible; decide +kernel,wit7262 h⟩
    · exact ⟨1916,by unfold Eligible; decide +kernel,wit1916 h⟩
  · interval_cases y
    · exact ⟨2906,by unfold Eligible; decide +kernel,wit2906 h⟩
    · exact ⟨4622,by unfold Eligible; decide +kernel,wit4622 h⟩
    · exact ⟨5260,by unfold Eligible; decide +kernel,wit5260 h⟩
    · exact ⟨200,by unfold Eligible; decide +kernel,wit200 h⟩
    · exact ⟨1960,by unfold Eligible; decide +kernel,wit1960 h⟩
    · exact ⟨3104,by unfold Eligible; decide +kernel,wit3104 h⟩
    · exact ⟨1498,by unfold Eligible; decide +kernel,wit1498 h⟩
    · exact ⟨4666,by unfold Eligible; decide +kernel,wit4666 h⟩
    · exact ⟨1190,by unfold Eligible; decide +kernel,wit1190 h⟩
    · exact ⟨1300,by unfold Eligible; decide +kernel,wit1300 h⟩
    · exact ⟨4798,by unfold Eligible; decide +kernel,wit4798 h⟩
  · interval_cases y
    · exact ⟨178,by unfold Eligible; decide +kernel,wit178 h⟩
    · exact ⟨7042,by unfold Eligible; decide +kernel,wit7042 h⟩
    · exact ⟨5524,by unfold Eligible; decide +kernel,wit5524 h⟩
    · exact ⟨1850,by unfold Eligible; decide +kernel,wit1850 h⟩
    · exact ⟨2180,by unfold Eligible; decide +kernel,wit2180 h⟩
    · exact ⟨860,by unfold Eligible; decide +kernel,wit860 h⟩
    · exact ⟨2422,by unfold Eligible; decide +kernel,wit2422 h⟩
    · exact ⟨3214,by unfold Eligible; decide +kernel,wit3214 h⟩
    · exact ⟨8846,by unfold Eligible; decide +kernel,wit8846 h⟩
    · exact ⟨904,by unfold Eligible; decide +kernel,wit904 h⟩
    · exact ⟨18130,by unfold Eligible; decide +kernel,wit18130 h⟩
  · interval_cases y
    · exact ⟨3280,by unfold Eligible; decide +kernel,wit3280 h⟩
    · exact ⟨2642,by unfold Eligible; decide +kernel,wit2642 h⟩
    · exact ⟨12410,by unfold Eligible; decide +kernel,wit12410 h⟩
    · exact ⟨3412,by unfold Eligible; decide +kernel,wit3412 h⟩
    · exact ⟨4358,by unfold Eligible; decide +kernel,wit4358 h⟩
    · exact ⟨3808,by unfold Eligible; decide +kernel,wit3808 h⟩
    · exact ⟨4490,by unfold Eligible; decide +kernel,wit4490 h⟩
    · exact ⟨3764,by unfold Eligible; decide +kernel,wit3764 h⟩
    · exact ⟨1652,by unfold Eligible; decide +kernel,wit1652 h⟩
    · exact ⟨13180,by unfold Eligible; decide +kernel,wit13180 h⟩
    · exact ⟨464,by unfold Eligible; decide +kernel,wit464 h⟩
  · interval_cases y
    · exact ⟨2774,by unfold Eligible; decide +kernel,wit2774 h⟩
    · exact ⟨376,by unfold Eligible; decide +kernel,wit376 h⟩
    · exact ⟨68,by unfold Eligible; decide +kernel,wit68 h⟩
    · exact ⟨11222,by unfold Eligible; decide +kernel,wit11222 h⟩
    · exact ⟨3676,by unfold Eligible; decide +kernel,wit3676 h⟩
    · exact ⟨1564,by unfold Eligible; decide +kernel,wit1564 h⟩
    · exact ⟨10430,by unfold Eligible; decide +kernel,wit10430 h⟩
    · exact ⟨2686,by unfold Eligible; decide +kernel,wit2686 h⟩
    · exact ⟨926,by unfold Eligible; decide +kernel,wit926 h⟩
    · exact ⟨1718,by unfold Eligible; decide +kernel,wit1718 h⟩
    · exact ⟨3170,by unfold Eligible; decide +kernel,wit3170 h⟩
  · interval_cases y
    · exact ⟨7790,by unfold Eligible; decide +kernel,wit7790 h⟩
    · exact ⟨6382,by unfold Eligible; decide +kernel,wit6382 h⟩
    · exact ⟨794,by unfold Eligible; decide +kernel,wit794 h⟩
    · exact ⟨2312,by unfold Eligible; decide +kernel,wit2312 h⟩
    · exact ⟨134,by unfold Eligible; decide +kernel,wit134 h⟩
    · exact ⟨5392,by unfold Eligible; decide +kernel,wit5392 h⟩
    · exact ⟨8252,by unfold Eligible; decide +kernel,wit8252 h⟩
    · exact ⟨310,by unfold Eligible; decide +kernel,wit310 h⟩
    · exact ⟨596,by unfold Eligible; decide +kernel,wit596 h⟩
    · exact ⟨2576,by unfold Eligible; decide +kernel,wit2576 h⟩
    · exact ⟨1168,by unfold Eligible; decide +kernel,wit1168 h⟩
  · interval_cases y
    · exact ⟨508,by unfold Eligible; decide +kernel,wit508 h⟩
    · exact ⟨4952,by unfold Eligible; decide +kernel,wit4952 h⟩
    · exact ⟨266,by unfold Eligible; decide +kernel,wit266 h⟩
    · exact ⟨398,by unfold Eligible; decide +kernel,wit398 h⟩
    · exact ⟨17008,by unfold Eligible; decide +kernel,wit17008 h⟩
    · exact ⟨2158,by unfold Eligible; decide +kernel,wit2158 h⟩
    · exact ⟨1762,by unfold Eligible; decide +kernel,wit1762 h⟩
    · exact ⟨244,by unfold Eligible; decide +kernel,wit244 h⟩
    · exact ⟨4292,by unfold Eligible; decide +kernel,wit4292 h⟩
    · exact ⟨772,by unfold Eligible; decide +kernel,wit772 h⟩
    · exact ⟨1432,by unfold Eligible; decide +kernel,wit1432 h⟩
  · interval_cases y
    · exact ⟨1388,by unfold Eligible; decide +kernel,wit1388 h⟩
    · exact ⟨838,by unfold Eligible; decide +kernel,wit838 h⟩
    · exact ⟨4556,by unfold Eligible; decide +kernel,wit4556 h⟩
    · exact ⟨1036,by unfold Eligible; decide +kernel,wit1036 h⟩
    · exact ⟨13730,by unfold Eligible; decide +kernel,wit13730 h⟩
    · exact ⟨3016,by unfold Eligible; decide +kernel,wit3016 h⟩
    · exact ⟨3434,by unfold Eligible; decide +kernel,wit3434 h⟩
    · exact ⟨11068,by unfold Eligible; decide +kernel,wit11068 h⟩
    · exact ⟨332,by unfold Eligible; decide +kernel,wit332 h⟩
    · exact ⟨1696,by unfold Eligible; decide +kernel,wit1696 h⟩
    · exact ⟨5876,by unfold Eligible; decide +kernel,wit5876 h⟩
  · interval_cases y
    · exact ⟨1454,by unfold Eligible; decide +kernel,wit1454 h⟩
    · exact ⟨2378,by unfold Eligible; decide +kernel,wit2378 h⟩
    · exact ⟨3698,by unfold Eligible; decide +kernel,wit3698 h⟩
    · exact ⟨3874,by unfold Eligible; decide +kernel,wit3874 h⟩
    · exact ⟨112,by unfold Eligible; decide +kernel,wit112 h⟩
    · exact ⟨7900,by unfold Eligible; decide +kernel,wit7900 h⟩
    · exact ⟨2620,by unfold Eligible; decide +kernel,wit2620 h⟩
    · exact ⟨18856,by unfold Eligible; decide +kernel,full196 h⟩
    · exact ⟨2224,by unfold Eligible; decide +kernel,wit2224 h⟩
    · exact ⟨706,by unfold Eligible; decide +kernel,wit706 h⟩
    · exact ⟨13642,by unfold Eligible; decide +kernel,wit13642 h⟩
end FiroozCert.Full

/-!
Firoozbakht's conjectures, formalized by @Dugongue and Sudharsan Rajendiran.
The separator reduction builds on @jgx0's work in LeftToSolve PR 119725.
Both conclusions use the types of the original registered declarations.
-/
namespace FiroozCert

def ObstructedWindow : Prop :=
  ∃ n : ℕ, 279238341033927 ≤ n ∧ n ≤ 279238341052781 ∧ n % 3 ≠ 1 ∧
    ∀ k, 11 ∣ Firoozbakht.primeConcat n k ∧ 11 < Firoozbakht.primeConcat n k

theorem no_separator (h : ObstructedWindow) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n % 3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime := by
  obtain ⟨n, hlo, _, h3, every⟩ := h
  refine ⟨n, by omega, by omega, h3, ?_⟩
  intro k hp
  obtain ⟨hd, hgt⟩ := every k
  have he := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 11) hp).mp hd
  omega

end FiroozCert


namespace FiroozCert
theorem verified_window_of_inputs (h : Firoozbakht.CountInputs) (p : Full.Evidence) :
    ObstructedWindow := bounded_of_table h (Full.at196 p) (Full.all_pairs p)
end FiroozCert
namespace OMA.S_oeis_a083684

theorem cat_eq (x y : ℕ) : cat x y = Firoozbakht.append x y := by
  simp only [cat,len,Firoozbakht.append,Firoozbakht.width_eq_max]

theorem same_concat (n k : ℕ) : fp k n = Firoozbakht.primeConcat n k := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => exact Nat.nth_prime_zero_eq_two.symm
  | more n _ ih =>
    change cat (cat (fp k (n+1)) k) _ = Firoozbakht.append (Firoozbakht.append _ k) _
    rw [ih,cat_eq,cat_eq]

theorem refuted_by (bad : ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime) :
    ¬ (∀ n : ℕ, InSeq n → n=3 ∨ (n%3=1 ∧ 3 ∣ ∑ i ∈ Finset.range n, Nat.nth Nat.Prime i)) := by
  intro claim
  obtain ⟨n,npos,h3,hm,all⟩ := bad
  have inside : InSeq n := ⟨npos,fun k _ hp => all k ((same_concat n k) ▸ hp)⟩
  rcases claim n inside with h | h
  · exact h3 h
  · exact hm h.1

theorem refuted_in_window (h : FiroozCert.ObstructedWindow) : ¬ (type_of% @OMA.S_oeis_a083684.main) :=
  refuted_by (FiroozCert.no_separator h)

end OMA.S_oeis_a083684
theorem refuted_of_inputs (h : Firoozbakht.CountInputs) (p : FiroozCert.Full.Evidence) : ¬ (type_of% @OMA.S_oeis_a083684.main) :=
  OMA.S_oeis_a083684.refuted_in_window (FiroozCert.verified_window_of_inputs h p)

/-! A finite-set foundation for a prime-count certificate. The recurrence counts
positive integers up to an inclusive endpoint and does not enumerate them when used recursively. -/
namespace FiroozCount
open Finset

def rough (x w : ℕ) := (Icc 1 x).filter (fun n => n.Coprime w)

def phi (x w : ℕ) := (rough x w).card

theorem mem_rough {x w n : ℕ} : n ∈ rough x w ↔ 1 ≤ n ∧ n ≤ x ∧ n.Coprime w := by
  simp only [rough, mem_filter,mem_Icc,and_assoc]

theorem phi_one (x : ℕ) : phi x 1 = x := by simp [phi,rough]

theorem rough_split (x w p : ℕ) (hp : p.Prime) (hw : p.Coprime w) : (rough x (p*w)) ∪ ((rough (x/p) w).image (p*·)) = rough x w := by
  classical
  ext n
  simp only [mem_union,mem_image,mem_rough,Nat.coprime_mul_iff_right]
  constructor
  · rintro (⟨hl,hu,_,hc⟩ | ⟨k,⟨hl,hu,hc⟩,rfl⟩)
    · exact ⟨hl,hu,hc⟩
    · exact ⟨Nat.mul_pos hp.pos hl, (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hp.pos).1 hu),
        hw.mul_left hc⟩
  · rintro ⟨hl,hu,hc⟩
    by_cases d : p ∣ n
    · obtain ⟨k,rfl⟩ := d
      right
      refine ⟨k,⟨?_,?_,(Nat.coprime_mul_iff_left.mp hc).2⟩,rfl⟩
      · by_contra! h; have : k=0 := by omega
        simp [this] at hl
      · exact (Nat.le_div_iff_mul_le hp.pos).2 (by simpa [Nat.mul_comm] using hu)
    · exact Or.inl ⟨hl,hu,(hp.coprime_iff_not_dvd.mpr d).symm,hc⟩

theorem rough_disjoint (x w p : ℕ) (hp : p.Prime) : Disjoint (rough x (p*w)) ((rough (x/p) w).image (p*·)) := by
  classical
  rw [Finset.disjoint_left]
  intro n hn hbad
  obtain ⟨k,_,rfl⟩ := mem_image.mp hbad
  have hc := (Nat.coprime_mul_iff_right.mp (mem_rough.mp hn).2.2).1
  exact (hp.coprime_iff_not_dvd.mp hc.symm) (dvd_mul_right _ _)

theorem phi_step (x w p : ℕ) (hp : p.Prime) (hw : p.Coprime w) :
    phi x (p*w) + phi (x/p) w = phi x w := by
  classical
  have split := rough_split x w p hp hw
  have dis := rough_disjoint x w p hp
  have hc := congrArg Finset.card split
  rw [card_union_of_disjoint dis,card_image_of_injective _ (fun a b e => Nat.eq_of_mul_eq_mul_left hp.pos e)] at hc
  exact hc

end FiroozCount

namespace FiroozCount
open Finset

/-- All composite survivors after sieving by primes up to `y`. -/
def compositeSurvivors (x y : ℕ) :=
  (rough x y.factorial).filter (fun n => 1 < n ∧ ¬ n.Prime)

theorem mem_compositeSurvivors {x y n : ℕ} : n ∈ compositeSurvivors x y ↔
    1 < n ∧ n ≤ x ∧ n.Coprime y.factorial ∧ ¬n.Prime := by
  simp only [compositeSurvivors, mem_filter,mem_rough]
  constructor
  · rintro ⟨⟨_,hu,hc⟩,hl,hp⟩; exact ⟨hl,hu,hc,hp⟩
  · rintro ⟨hl,hu,hc,hp⟩; exact ⟨⟨by omega,hu,hc⟩,hl,hp⟩

theorem phi_split {x y : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) :
    phi x y.factorial + y.primeCounting =
      x.primeCounting + 1 + (compositeSurvivors x y).card := by
  classical
  let primes := x.primesLE \ y.primesLE
  have pm {n : ℕ} : n ∈ primes ↔ n.Prime ∧ y < n ∧ n ≤ x := by
    simp only [primes,mem_sdiff,Nat.mem_primesLE]
    constructor
    · rintro ⟨⟨hu,hp⟩,hn⟩
      exact ⟨hp,lt_of_not_ge (fun e => hn ⟨e,hp⟩),hu⟩
    · rintro ⟨hp,hl,hu⟩; exact ⟨⟨hu,hp⟩,fun h => hl.not_ge h.1⟩
  have split : rough x y.factorial =
      insert 1 (primes ∪ compositeSurvivors x y) := by
    ext n
    rw [mem_rough,mem_insert,mem_union,pm,mem_compositeSurvivors]
    constructor
    · rintro ⟨hl,hu,hw⟩
      by_cases h : n=1
      · exact Or.inl h
      by_cases hp : n.Prime
      · exact Or.inr (Or.inl ⟨hp,lt_of_not_ge (fun e => hp.coprime_iff_not_dvd.mp hw (hp.dvd_factorial.mpr e)),hu⟩)
      · exact Or.inr (Or.inr ⟨by omega,hu,hw,hp⟩)
    · rintro (rfl | ⟨hp,low,hi⟩ | ⟨low,hi,hw,_⟩)
      · simp [hx]
      · exact ⟨hp.pos,hi,hp.coprime_iff_not_dvd.mpr (fun d => low.not_ge (hp.dvd_factorial.mp d))⟩
      · exact ⟨by omega,hi,hw⟩
  have dis : Disjoint primes (compositeSurvivors x y) := by
    apply Finset.disjoint_left.mpr
    intro n hp hc
    exact (mem_compositeSurvivors.mp hc).2.2.2 (pm.mp hp).1
  have absent : 1 ∉ primes ∪ compositeSurvivors x y := by
    simp [mem_union,pm,mem_compositeSurvivors,Nat.not_prime_one]
  have sub : y.primesLE ⊆ x.primesLE := fun _ h => Nat.mem_primesLE.mpr
    ⟨(Nat.mem_primesLE.mp h).1.trans hy,(Nat.mem_primesLE.mp h).2⟩
  have pc : primes.card + y.primeCounting = x.primeCounting := by
    dsimp [primes]
    have := Finset.card_sdiff_add_card_eq_card sub
    simpa only [Nat.primesLE_card_eq_primeCounting] using this
  unfold phi
  rw [split,card_insert_of_notMem absent,card_union_of_disjoint dis]
  omega

theorem minFac_gt {n y : ℕ} (hn : 1 < n) (hw : n.Coprime y.factorial) : y < n.minFac := by
  have hp := Nat.minFac_prime (by omega : n≠1)
  have hc := hw.coprime_dvd_left (Nat.minFac_dvd n)
  exact lt_of_not_ge (fun h => hp.coprime_iff_not_dvd.mp hc (hp.dvd_factorial.mpr h))

/-- When the sieve bound reaches the cube root, every composite survivor is
a product of two ordered primes strictly above the bound. -/
theorem semiprime_factors {x y n : ℕ} (cut : x < (y+1)^3)
    (hn : n ∈ compositeSurvivors x y) :
    ∃ p q : ℕ, y < p ∧ p.Prime ∧ p ≤ q ∧ q.Prime ∧ n = p*q := by
  obtain ⟨hn1,hnx,hcop,hcomp⟩ := mem_compositeSurvivors.mp hn
  let p := n.minFac
  let q := n / p
  have pd : p ∣ n := Nat.minFac_dvd n
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have gt : y < p := minFac_gt hn1 hcop
  have prod : p*q = n := Nat.mul_div_cancel' pd
  have pq : p ≤ q := by
    have hh := Nat.minFac_sq_le_self (by omega : 0<n) hcomp
    rw [pow_two] at hh
    exact (Nat.le_div_iff_mul_le hp.pos).2 hh
  have hq : q.Prime := by
    by_contra nq
    have qpos := hp.pos.trans_le pq
    have qtwo := hp.two_le.trans pq
    have qr := Nat.minFac_prime (by omega : q≠1)
    have qd := Nat.minFac_dvd q
    have qn : q ∣ n := prod ▸ dvd_mul_left _ _
    have pr : p ≤ q.minFac := Nat.minFac_le_of_dvd qr.two_le (qd.trans qn)
    have r2 := Nat.minFac_sq_le_self qpos nq
    have bound : p*p ≤ q := (Nat.mul_le_mul pr pr).trans (by simpa only [pow_two] using r2)
    have cube : (y+1)^3 ≤ p^3 := Nat.pow_le_pow_left gt 3
    have cuben : p^3 ≤ n := by
      calc p^3 = p*(p*p) := by ring
           _ ≤ p*q := Nat.mul_le_mul_left _ bound
           _ = n := prod
    omega
  exact ⟨p,q,gt,hp,pq,hq,prod.symm⟩

end FiroozCount
namespace FiroozCount
open Finset

def outer (x y : ℕ) := x.sqrt.primesLE \ y.primesLE
def inner (x p : ℕ) := (x/p).primesLE \ (p-1).primesLE
def pairs (x y : ℕ) := (outer x y).sigma (inner x)

theorem mem_outer {p x y : ℕ} : p ∈ outer x y ↔ p.Prime ∧ y<p ∧ p*p≤x := by
  simp only [outer,mem_sdiff,Nat.mem_primesLE,Nat.le_sqrt]
  constructor
  · rintro ⟨⟨hs,hp⟩,hn⟩
    exact ⟨hp,lt_of_not_ge (fun e => hn ⟨e,hp⟩),hs⟩
  · rintro ⟨hp,hy,hs⟩; exact ⟨⟨hs,hp⟩,fun h => hy.not_ge h.1⟩

theorem mem_inner {p q x : ℕ} (hp : p.Prime) : q ∈ inner x p ↔ q.Prime ∧ p≤q ∧ p*q≤x := by
  simp only [inner,mem_sdiff,Nat.mem_primesLE,Nat.le_div_iff_mul_le hp.pos]
  constructor
  · rintro ⟨⟨hs,hq⟩,hn⟩
    have low : ¬ q ≤ p-1 := fun e => hn ⟨e,hq⟩
    exact ⟨hq,by omega,by simpa [Nat.mul_comm] using hs⟩
  · rintro ⟨hq,hl,hs⟩
    exact ⟨⟨by simpa [Nat.mul_comm] using hs,hq⟩,fun h => (by have := hp.pos; omega : False)⟩

theorem mem_pairs {p q x y : ℕ} : (⟨p,q⟩ : Sigma (fun _ : ℕ => ℕ)) ∈ pairs x y ↔
    p.Prime ∧ q.Prime ∧ y < p ∧ p ≤ q ∧ p*q ≤ x := by
  rw [pairs,mem_sigma,mem_outer]
  constructor
  · rintro ⟨⟨hp,hy,_⟩,hq⟩
    obtain ⟨prime,lo,hi⟩ := (mem_inner hp).mp hq
    exact ⟨hp,prime,hy,lo,hi⟩
  · rintro ⟨hp,hq,hy,low,hi⟩
    exact ⟨⟨hp,hy,(Nat.mul_le_mul_left _ low).trans hi⟩,(mem_inner hp).mpr ⟨hq,low,hi⟩⟩

theorem minFac_pair {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (pq : p ≤ q) :
    (p*q).minFac = p := by
  apply Nat.le_antisymm (Nat.minFac_le_of_dvd hp.two_le (dvd_mul_right _ _))
  have small := Nat.minFac_prime (by nlinarith [hp.two_le,hq.two_le] : p*q ≠ 1)
  rcases small.dvd_mul.mp (Nat.minFac_dvd (p*q)) with d | d
  · exact ((Nat.prime_dvd_prime_iff_eq small hp).mp d).ge
  · exact pq.trans ((Nat.prime_dvd_prime_iff_eq small hq).mp d).ge

theorem count_pairs {x y : ℕ} (cut : x < (y+1)^3) :
    (pairs x y).card = (compositeSurvivors x y).card := by
  classical
  apply Finset.card_bij (fun (t : Sigma (fun _ : ℕ => ℕ)) _ => t.1*t.2)
  · rintro ⟨p,q⟩ h
    obtain ⟨hp,hq,gt,lo,hi⟩ := mem_pairs.mp h
    apply mem_compositeSurvivors.mpr
    have hpc := hp.coprime_iff_not_dvd.mpr (fun d => gt.not_ge (hp.dvd_factorial.mp d))
    have hqc := hq.coprime_iff_not_dvd.mpr (fun d => (gt.trans_le lo).not_ge (hq.dvd_factorial.mp d))
    exact ⟨by nlinarith [hp.two_le,hq.two_le],hi,hpc.mul_left hqc,
      Nat.not_prime_mul hp.ne_one hq.ne_one⟩
  · rintro ⟨p,q⟩ h ⟨p',q'⟩ h' eq
    obtain ⟨hp,hq,_,lo,_⟩ := mem_pairs.mp h
    obtain ⟨hp',hq',_,lo',_⟩ := mem_pairs.mp h'
    change p*q=p'*q' at eq
    have e : p=p' := (minFac_pair hp hq lo).symm.trans ((congrArg Nat.minFac eq).trans (minFac_pair hp' hq' lo'))
    subst p'
    have eq' := Nat.eq_of_mul_eq_mul_left hp.pos eq
    subst q'; rfl
  · intro n hn
    obtain ⟨p,q,gt,hp,le,hq,eq⟩ := semiprime_factors cut hn
    exact ⟨⟨p,q⟩,mem_pairs.mpr ⟨hp,hq,gt,le,eq ▸ (mem_compositeSurvivors.mp hn).2.1⟩,eq.symm⟩

theorem meissel {x y : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) (cut : x < (y+1)^3) :
    phi x y.factorial + y.primeCounting = x.primeCounting + 1 +
      ∑ p ∈ outer x y, ((x/p).primeCounting - (p-1).primeCounting) := by
  rw [phi_split hx hy, ← count_pairs cut]
  congr 1
  unfold pairs
  rw [Finset.card_sigma]
  apply Finset.sum_congr rfl
  intro p h
  have H := mem_outer.mp h
  have pp := (Nat.le_div_iff_mul_le H.1.pos).2 H.2.2
  have sub : (p-1).primesLE ⊆ (x/p).primesLE := fun _ h => Nat.mem_primesLE.mpr
    ⟨(Nat.mem_primesLE.mp h).1.trans (by omega),(Nat.mem_primesLE.mp h).2⟩
  simp only [inner,Finset.card_sdiff_of_subset sub,Nat.primesLE_card_eq_primeCounting]

end FiroozCount
namespace FiroozCount
open Finset

theorem phi_zero (w : ℕ) : phi 0 w = 0 := by simp [phi,rough]

theorem phi_succ (x w : ℕ) : phi (x+1) w =
    phi x w + if (x+1).Coprime w then 1 else 0 := by
  by_cases h : (x+1).Coprime w
  · have eq : rough (x+1) w = insert (x+1) (rough x w) := by
      ext k
      simp only [mem_rough,mem_insert]
      constructor
      · rintro ⟨hl,hu,hc⟩
        by_cases e : k=x+1
        · exact Or.inl e
        · exact Or.inr ⟨hl,by omega,hc⟩
      · rintro (rfl | ⟨hl,hu,hc⟩)
        · exact ⟨by omega,le_rfl,h⟩
        · exact ⟨hl,by omega,hc⟩
    have absent : x+1 ∉ rough x w := fun bad => (by have := (mem_rough.mp bad).2.1; omega)
    rw [phi,eq,card_insert_of_notMem absent,if_pos h,phi]
  · have eq : rough (x+1) w = rough x w := by
      ext k; rw [mem_rough,mem_rough]
      constructor
      · rintro ⟨hl,hu,hc⟩
        have hn : k≠x+1 := fun e => h (e ▸ hc)
        exact ⟨hl,by omega,hc⟩
      · rintro ⟨hl,hu,hc⟩; exact ⟨hl,by omega,hc⟩
    rw [phi,eq,if_neg h,Nat.add_zero,phi]

theorem phi_period (w x : ℕ) : phi (w+x) w = phi w w + phi x w := by
  induction x with
  | zero => simp [phi_zero]
  | succ x ih =>
    rw [← Nat.add_assoc,phi_succ,ih,phi_succ x w]
    have eq : (w+x+1).Coprime w ↔ (x+1).Coprime w := by
      change Nat.gcd (w+x+1) w=1 ↔ Nat.gcd (x+1) w=1
      rw [Nat.add_assoc,Nat.add_comm w (x+1),Nat.gcd_add_self_left]
    rw [if_congr eq rfl rfl,Nat.add_assoc]

theorem phi_periods (w k t : ℕ) : phi (k*w+t) w = k*phi w w + phi t w := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul,show k*w+w+t=w+(k*w+t) by omega,phi_period,ih,Nat.succ_mul]
    omega

theorem phi_quot (w x : ℕ) : phi x w = (x/w)*phi w w + phi (x%w) w := by
  conv_lhs => rw [← Nat.div_add_mod x w, Nat.mul_comm w (x/w)]
  exact phi_periods _ _ _

/-- Count survivors of the four smallest primes with one division and one
210-entry prefix table. The packed prefix at residue r occupies byte r. -/
def wheelTable : ℕ := 0x302f2f2f2f2f2f2f2f2f2f2e2e2d2d2d2d2c2c2b2b2b2b2a2a2a2a2a2a2929282828282828272727272626252525252424242424242323232323232222212121212121202020201f1f1e1e1e1e1e1e1d1d1d1d1c1c1c1c1c1c1b1b1b1b1b1b1b1b1a1a1a1a1919181818181717161616161515151515151515141414141414131313131212121212121111101010100f0f0f0f0f0f0e0e0d0d0d0d0d0d0c0c0c0c0c0c0b0b0b0b0a0a0909090908080808080807070606060606060505050504040303030302020101010101010101010100

def phi210 (x : ℕ) := (x/210)*48 + (wheelTable >>> (8*(x%210)))%256

theorem wheel_table_valid : ∀ r : Fin 210,
    (wheelTable >>> (8*r.val))%256 = phi r.val 210 := by decide +kernel

theorem phi210_spec (x : ℕ) : phi210 x = phi x 210 := by
  rw [phi_quot 210 x,show phi 210 210 = 48 by decide +kernel,phi210]
  exact congrArg ((x/210*48)+·) (wheel_table_valid ⟨x%210,Nat.mod_lt _ (by decide)⟩)

end FiroozCount
namespace FiroozCount
open Finset

theorem phi_congr {w v : ℕ} (h : ∀ n : ℕ, n.Coprime w ↔ n.Coprime v) (x : ℕ) :
    phi x w = phi x v := by
  unfold phi
  congr 1
  ext n; simp only [mem_rough,h]

theorem phi_small {x y : ℕ} (pos : 0 < x) (le : x ≤ y) : phi x y.factorial = 1 := by
  have eq : rough x y.factorial = {1} := by
    ext n
    rw [mem_rough,mem_singleton]
    constructor
    · rintro ⟨hl,hu,hc⟩
      by_contra hn
      have gt := minFac_gt (by omega : 1<n) hc
      have lb := Nat.minFac_le (by omega : 0<n)
      omega
    · rintro rfl; exact ⟨le_rfl,pos,by simp⟩
  simp [phi,eq]

theorem phi_composite {p : ℕ} (hp : ¬ p.Prime) (x : ℕ) (hpos : 0 < p) :
    phi x p.factorial = phi x (p-1).factorial := by
  apply phi_congr
  intro n
  constructor
  · intro hn; exact hn.coprime_dvd_right (Nat.factorial_dvd_factorial (Nat.sub_le _ _))
  · intro hn
    apply Nat.coprime_of_dvd
    intro q prime qn dq
    have le := prime.dvd_factorial.mp dq
    have ne : q≠p := fun e => hp (e ▸ prime)
    have hc := hn.coprime_dvd_left qn
    exact prime.coprime_iff_not_dvd.mp hc (prime.dvd_factorial.mpr (by omega))

theorem phi_seven (x : ℕ) : phi x (7:ℕ).factorial = phi x 210 := by
  apply phi_congr
  intro n
  exact ⟨fun h => h.coprime_dvd_right (by decide : 210 ∣ (7:ℕ).factorial),
    fun h => (h.pow_right 4).coprime_dvd_right (by decide : (7:ℕ).factorial ∣ 210^4)⟩

/-- Descending primes greater than 7. The recursive evaluator shares this list. -/
def levels : ℕ → List ℕ
  | 0 => []
  | a+1 => if 7 < a+1 ∧ (a+1).Prime then (a+1) :: levels a else levels a

def evalPhi : List ℕ → ℕ → ℕ
  | [],x => phi210 x
  | p::ps,x => if x=0 then 0 else if x≤p then 1 else evalPhi ps x - evalPhi ps (x/p)

theorem evalPhi_spec {a : ℕ} (ha : 7 ≤ a) (x : ℕ) : evalPhi (levels a) x = phi x a.factorial := by
  induction a generalizing x with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start,show levels 7=[] by decide +kernel,evalPhi,phi210_spec,phi_seven]
    have gt : 7<a+1 := by omega
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩,evalPhi]
      by_cases zero : x=0
      · simp [zero,phi_zero]
      rw [if_neg zero]
      by_cases short : x≤a+1
      · rw [if_pos short,phi_small (by omega) short]
      rw [if_neg short,ih (by omega),ih (by omega),Nat.factorial_succ]
      have h := phi_step x a.factorial (a+1) hp
        (hp.coprime_iff_not_dvd.mpr (fun d => by have := hp.dvd_factorial.mp d; omega))
      omega
    · rw [if_neg (fun h => hp h.2),ih (by omega)]
      exact (phi_composite hp x (by omega)).symm

theorem levels_length {a : ℕ} (ha : 7 ≤ a) : (levels a).length + 4 = a.primeCounting := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start]; decide +kernel
    have gt : 7<a+1 := by omega
    have prev := ih (by omega)
    have step : (a+1).primeCounting = a.primeCounting + if (a+1).Prime then 1 else 0 :=
      Nat.count_succ Nat.Prime (a+1)
    by_cases hp : (a+1).Prime <;> simp [levels,hp,gt,step] <;> omega

theorem full_sieve {x a : ℕ} (hx : 1≤x) (ha : a≤x) (sq : x<(a+1)^2) :
    phi x a.factorial + a.primeCounting = x.primeCounting + 1 := by
  have emp : compositeSurvivors x a = ∅ := by
    rw [Finset.eq_empty_iff_forall_notMem]
    intro n h
    obtain ⟨hl,hu,hc,hp⟩ := mem_compositeSurvivors.mp h
    have gt := minFac_gt hl hc
    have lb := Nat.minFac_sq_le_self (by omega : 0<n) hp
    exact sq.not_ge (((Nat.pow_le_pow_left gt 2).trans lb).trans hu)
  simpa only [emp,card_empty,Nat.add_zero] using phi_split hx ha

def legendre (x : ℕ) : ℕ :=
  let a := x.sqrt
  if a < 7 then x.primeCounting else let ps := levels a; evalPhi ps x + ps.length + 4 - 1

theorem legendre_spec (x : ℕ) : legendre x = x.primeCounting := by
  unfold legendre; dsimp only
  split
  · rfl
  · rename_i h
    have ha : 7≤x.sqrt := by omega
    have ale := Nat.sqrt_le_self x
    have count := full_sieve (by omega : 1≤x) ale (by simpa [pow_two] using Nat.lt_succ_sqrt x)
    rw [evalPhi_spec ha]
    have len := levels_length ha
    omega

end FiroozCount
namespace FiroozCount
open Firoozbakht

theorem boundary_via_legendre (e v : ℕ) (h : legendre (10^e-1) = v) : below e = v := by
  rw [legendre_spec,Nat.primeCounting_sub_one] at h
  exact h


end FiroozCount
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem inputs_count : Firoozbakht.CountInputs := by
  intro e lo hi
  interval_cases e <;> apply FiroozCount.boundary_via_legendre <;> decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem inputs_rows : FiroozCert.Full.Evidence := by
  intro j hi
  interval_cases j <;> unfold FiroozCert.Full.expected <;> decide +kernel
theorem OMA.disproof : ¬ (type_of% @OMA.S_oeis_a083684.main) :=
  refuted_of_inputs inputs_count inputs_rows
