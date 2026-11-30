module
public import Encoding
public import Cases
public import Mathlib.Data.Nat.Totient
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Tactic

@[expose] public section

namespace BitPowers

/-- No binary window of three consecutive digits is 101. The representation is padded by
zeros on the left, which preserves this property. -/
def Avoids101 (n : ℕ) : Prop := ∀ j : ℕ, n / 2^j % 8 ≠ 5

private theorem avoids_one : Avoids101 1 := by
  intro j
  have h : (1 / 2^j) % 8 ≤ 1 := (Nat.mod_le _ _).trans (Nat.div_le_self ..)
  omega

private theorem avoids_double {n : ℕ} (hn : Avoids101 n) : Avoids101 (2*n) := by
  intro j
  cases j with
  | zero => simp only [pow_zero, Nat.div_one]; omega
  | succ j =>
    rw [pow_succ', ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel_left _ (by decide : 0<2)]
    exact hn j

private theorem avoids_shift {n : ℕ} (hn : Avoids101 n) (r : ℕ) :
    Avoids101 (2^r*n) := by
  induction r with
  | zero => simpa using hn
  | succ r ih => simpa only [pow_succ',mul_assoc] using avoids_double ih

private theorem avoids_shift_iff {n r : ℕ} : Avoids101 (2^r*n) ↔ Avoids101 n := by
  refine ⟨fun h j => ?_, fun h => avoids_shift h r⟩
  have h' := h (r+j)
  rwa [pow_add, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel_left _ (by positivity)] at h'

private theorem avoids_odd {n : ℕ} (hn : Avoids101 n) (h4 : n%4 ≠ 2) :
    Avoids101 (2*n+1) := by
  intro j
  cases j with
  | zero => simp only [pow_zero, Nat.div_one]; omega
  | succ j =>
    rw [pow_succ', ← Nat.div_div_eq_div_mul, show (2*n+1)/2=n by omega]
    exact hn j

/-- Any possible counterexample at exponent at least three avoids the interior pattern 101. -/
theorem shape_avoids101 {k n : ℕ} (hk : 3 ≤ k) (h : Shape k n) : Avoids101 n := by
  have aux : Avoids101 n ∧ n%4 ≠ 2 := by
    induction h with
    | base =>
      refine ⟨by simpa using avoids_shift avoids_one (k-1), ?_⟩
      have hh : 4 ∣ 2^(k-1) := pow_dvd_pow 2 (by omega : 2 ≤ k-1)
      omega
    | odd h ih => exact ⟨avoids_odd ih.1 ih.2, by omega⟩
    | @shift t h ih =>
      refine ⟨avoids_shift ih.1 k, ?_⟩
      have hd : 4 ∣ 2^k*t := dvd_mul_of_dvd_left (pow_dvd_pow 2 (by omega : 2≤k)) t
      omega
  exact aux.1

/-- The base-eight residues having no digit equal to five. -/
def allowedOctal : ℕ → Finset ℕ
  | 0 => {0}
  | r+1 => ((allowedOctal r) ×ˢ ((Finset.range 8).erase 5)).image (fun p => 8*p.1+p.2)

theorem allowedOctal_card (r : ℕ) : (allowedOctal r).card ≤ 7^r := by
  induction r with
  | zero => simp [allowedOctal]
  | succ r ih =>
    change (Finset.image _ _).card ≤ _
    apply Finset.card_image_le.trans
    rw [Finset.card_product, show ((Finset.range 8).erase 5).card=7 by decide, pow_succ]
    exact Nat.mul_le_mul_right _ ih

private theorem avoids_div_eight {n : ℕ} (h : Avoids101 n) : Avoids101 (n/8) := by
  intro j
  simpa only [pow_add, show (2:ℕ)^3=8 by decide, Nat.div_div_eq_div_mul] using h (3+j)

theorem allowedOctal_mem {n : ℕ} (h : Avoids101 n) (r : ℕ) : n % 8^r ∈ allowedOctal r := by
  induction r generalizing n with
  | zero => simp [allowedOctal, Nat.mod_one]
  | succ r ih =>
    apply Finset.mem_image.mpr
    refine ⟨((n/8)%8^r,n%8), Finset.mem_product.mpr ⟨ih (avoids_div_eight h), ?_⟩, ?_⟩
    · exact Finset.mem_erase.mpr ⟨by simpa only [pow_zero, Nat.div_one] using h 0,
        Finset.mem_range.mpr (Nat.mod_lt _ (by decide))⟩
    · dsimp only
      rw [pow_succ', Nat.mod_mul]
      omega

/-- Odd powering is injective on the odd residue classes modulo every power of two. -/
theorem odd_pow_injective {k j x y : ℕ} (hk : Odd k) (hx : Odd x) (hy : Odd y)
    (h : x^k ≡ y^k [MOD 2^j]) : x ≡ y [MOD 2^j] := by
  cases j with
  | zero => simp [Nat.ModEq, Nat.mod_one]
  | succ j =>
    let M := 2^(j+1)
    let : NeZero M := ⟨by dsimp [M]; positivity⟩
    have cx : x.Coprime M := (Nat.coprime_two_right.mpr hx).pow_right _
    have cy : y.Coprime M := (Nat.coprime_two_right.mpr hy).pow_right _
    have hu : (Nat.card (ZMod M)ˣ).Coprime k := by
      rw [Nat.card_eq_fintype_card, ZMod.card_units_eq_totient, Nat.totient_prime_pow_succ Nat.prime_two]
      simpa using (Nat.coprime_two_left.mpr hk).pow_left j
    let u := ZMod.unitOfCoprime x cx
    let v := ZMod.unitOfCoprime y cy
    have eq : u^k = v^k := by
      apply Units.ext
      simpa only [Units.val_pow_eq_pow_val, u, v, ZMod.coe_unitOfCoprime, ← Nat.cast_pow] using
        (ZMod.natCast_eq_natCast_iff _ _ M).mpr h
    have uv : u = v := (powCoprime hu).injective eq
    apply (ZMod.natCast_eq_natCast_iff _ _ M).mp
    exact congrArg Units.val uv

open scoped Classical in
noncomputable def oddCandidates (k N : ℕ) : Finset ℕ :=
  (Finset.range N).filter fun x => Odd x ∧ Avoids101 (x^k)

open scoped Classical in
noncomputable def allCandidates (k N : ℕ) : Finset ℕ :=
  (Finset.range N).filter fun x => 0 < x ∧ Avoids101 (x^k)

/-- At most seven odd-power residues per base-eight digit can survive the binary test. -/
theorem oddCandidates_card {k : ℕ} (hk : Odd k) (r : ℕ) :
    (oddCandidates k (8^r)).card ≤ 7^r := by
  classical
  let f := fun x : ℕ => x^k % 8^r
  have he : Set.InjOn f (oddCandidates k (8^r) : Set ℕ) := by
    intro x hx y hy h
    obtain ⟨hltx, hoddx, _⟩ := Finset.mem_filter.mp hx
    obtain ⟨hlty, hoddy, _⟩ := Finset.mem_filter.mp hy
    have hp : (8:ℕ)^r = 2^(3*r) := by rw [pow_mul]; rfl
    have hxy : x^k ≡ y^k [MOD 2^(3*r)] := by simpa only [← hp,Nat.ModEq,f] using h
    have e := odd_pow_injective hk hoddx hoddy hxy
    simpa only [← hp, Nat.ModEq, Nat.mod_eq_of_lt (Finset.mem_range.mp hltx),
      Nat.mod_eq_of_lt (Finset.mem_range.mp hlty)] using e
  have him : (oddCandidates k (8^r)).image f ⊆ allowedOctal r := by
    intro t ht
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp ht
    exact allowedOctal_mem (Finset.mem_filter.mp hx).2.2 r
  rw [← Finset.card_image_of_injOn he]
  exact (Finset.card_le_card him).trans (allowedOctal_card _)

private theorem avoids_mul_two_pow {k t u : ℕ} (h : Avoids101 ((2^t*u)^k)) :
    Avoids101 (u^k) := by
  apply (avoids_shift_iff (r := t*k)).mp
  simpa only [mul_pow, pow_mul] using h

/-- A uniform bound including positive even bases. Splitting into the three possible
valuations below 3 and the multiples of 8 eliminates any logarithmic loss. -/
theorem allCandidates_card {k : ℕ} (hk : Odd k) (r : ℕ) :
    (allCandidates k (8^r)).card ≤ 4*7^r := by
  classical
  induction r with
  | zero =>
    have h := Finset.card_filter_le (Finset.range (8^0)) (fun x => 0<x ∧ Avoids101 (x^k))
    exact h.trans (by simp)
  | succ r ih =>
    let low := (((Finset.range 3) ×ˢ oddCandidates k (8^(r+1))).image
      (fun p => 2^p.1*p.2))
    let high := (allCandidates k (8^r)).image (8*·)
    have hs : allCandidates k (8^(r+1)) ⊆ low ∪ high := by
      intro x hx
      obtain ⟨hrange,hpos,hav⟩ := Finset.mem_filter.mp hx
      have hlt := Finset.mem_range.mp hrange
      obtain ⟨v,u,hu,rfl⟩ := Nat.exists_eq_two_pow_mul_odd hpos.ne'
      by_cases hv : v < 3
      · apply Finset.mem_union_left
        apply Finset.mem_image.mpr
        refine ⟨(v,u), Finset.mem_product.mpr ⟨Finset.mem_range.mpr hv, ?_⟩, rfl⟩
        apply Finset.mem_filter.mpr
        refine ⟨Finset.mem_range.mpr ?_, hu, avoids_mul_two_pow hav⟩
        exact (Nat.le_mul_of_pos_left _ (by positivity)).trans_lt hlt
      · have hv' : v=3+(v-3) := by omega
        rw [hv', pow_add, show (2:ℕ)^3=8 by decide, mul_assoc] at hlt hav hpos ⊢
        apply Finset.mem_union_right
        apply Finset.mem_image.mpr
        refine ⟨2^(v-3)*u, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ?_, ?_, ?_⟩, rfl⟩
        · rw [pow_succ'] at hlt
          omega
        · omega
        · exact avoids_mul_two_pow (t := 3) hav
    have hlo : low.card ≤ 3*7^(r+1) := by
      apply Finset.card_image_le.trans
      rw [Finset.card_product,Finset.card_range]
      exact Nat.mul_le_mul_left _ (oddCandidates_card hk _)
    have hhi : high.card ≤ 4*7^r := Finset.card_image_le.trans ih
    have bound := (Finset.card_le_card hs).trans (Finset.card_union_le low high)
    rw [show (7:ℕ)^(r+1)=7^r*7 by rw [pow_succ]] at hlo ⊢
    omega

open scoped Classical in
/-- Positive bases below N where the registered conjecture would fail at exponent k. -/
noncomputable def counterexamples (k N : ℕ) : Finset ℕ :=
  (Finset.range N).filter fun n => 0 < n ∧ ∃ x : ℕ, 0 < x ∧ OMA.S_oeis_a163511.a (n^k) = x^k

/-- Uniform finite counting theorem for the exact registered walk at every exponent. -/
theorem counterexamples_card {k : ℕ} (hk : 1 < k) (r : ℕ) :
    (counterexamples k (8^r)).card ≤ 4*7^r := by
  classical
  rcases Nat.even_or_odd k with he | ho
  · obtain ⟨u,hu⟩ := he
    have empty : counterexamples k (8^r) = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro n hn
      obtain ⟨_,hn, x, hx, eq⟩ := Finset.mem_filter.mp hn
      have hpow (m : ℕ) : m^k=(m^u)^2 := by rw [← pow_mul]; congr 1; omega
      rw [hpow n,hpow x] at eq
      exact noPower2 (n^u) ((shape_iff_power (n := (n^u)^2) (by positivity) (by decide)).2 ⟨x^u,eq⟩)
    simp [empty]
  · apply (Finset.card_le_card (t := allCandidates k (8^r)) ?_).trans (allCandidates_card ho r)
    intro n hn
    obtain ⟨hr,hn,x,hx,eq⟩ := Finset.mem_filter.mp hn
    have h3 : 3 ≤ k := by obtain ⟨d,hd⟩ := ho; omega
    exact Finset.mem_filter.mpr ⟨hr,hn,shape_avoids101 h3
      ((shape_iff_power (n := n^k) (by positivity) hk).2 ⟨x,eq⟩)⟩

end BitPowers
