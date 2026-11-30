module

public import Language
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Tactic

@[expose] public section

namespace BitPowers

/-- A residue actually represented by a natural number in the binary language. -/
private def Reached (k m : ℕ) (z : ZMod m) : Prop := ∃ n : ℕ, Shape k n ∧ (n : ZMod m) = z

private theorem odd_reached {k m : ℕ} {z : ZMod m} (h : Reached k m z) :
    Reached k m (2*z+1) := by
  obtain ⟨n, hn, rfl⟩ := h
  exact ⟨_, hn.odd, by push_cast; rfl⟩

private theorem shift_reached {k m : ℕ} {z : ZMod m} (h : Reached k m z) :
    Reached k m (2^k*z) := by
  obtain ⟨n, hn, rfl⟩ := h
  exact ⟨_, hn.shift, by push_cast; rfl⟩

private theorem finite_preimage {α : Type*} [Finite α] {P : α → Prop} {f : α → α}
    (hf : Function.Injective f) (hstable : ∀ {x}, P x → P (f x)) {y : α} (hy : P y) :
    ∃ x, P x ∧ f x = y := by
  let g (x : Subtype P) : Subtype P := ⟨f x, hstable x.property⟩
  have hinj : Function.Injective g := fun a b hab => Subtype.ext (hf (congrArg Subtype.val hab))
  obtain ⟨x, hx⟩ := Finite.surjective_of_injective hinj ⟨y, hy⟩
  exact ⟨x, x.property, congrArg Subtype.val hx⟩

/-- Interchanging an appended 1 with a block of k appended zeros changes the value
by 2^k−1. The two affine maps are permutations modulo every odd m. -/
private theorem add_gap {k m : ℕ} (hm : Odd m) {y : ZMod m} (hy : Reached k m y) :
    Reached k m (y + ((2:ZMod m)^k - 1)) := by
  have : NeZero m := ⟨by obtain ⟨v,hv⟩ := hm; omega⟩
  have hu : IsUnit (2 : ZMod m) := (ZMod.isUnit_iff_coprime 2 m).mpr hm.coprime_two_left
  let f (z : ZMod m) := 2*(2^k*z)+1
  have hi : Function.Injective f := by
    intro a b hab
    exact (hu.pow k).mul_right_injective (hu.mul_right_injective (add_right_cancel hab))
  have hs {z : ZMod m} (hz : Reached k m z) : Reached k m (f z) :=
    odd_reached (shift_reached hz)
  obtain ⟨x, hx, rfl⟩ := finite_preimage hi (@hs) hy
  change Reached k m ((2*(2^k*x)+1) + (2^k-1))
  convert! shift_reached (odd_reached hx) using 1
  ring

private theorem add_gap_iff {k m : ℕ} (hm : Odd m) (y : ZMod m) :
    Reached k m (y + ((2:ZMod m)^k - 1)) ↔ Reached k m y := by
  have : NeZero m := ⟨by obtain ⟨v,hv⟩ := hm; omega⟩
  refine ⟨?_, add_gap hm⟩
  intro hy
  obtain ⟨x, hx, he⟩ := finite_preimage (P := Reached k m)
    (f := fun z => z + (2^k-1)) (fun _ _ h => add_right_cancel h) (add_gap hm) hy
  exact add_right_cancel he ▸ hx

private theorem reached_add_multiple {k m : ℕ} (hm : Odd m) (a r : ℕ) :
    Reached k m ((a + (2^k-1)*r : ℕ) : ZMod m) ↔ Reached k m (a : ZMod m) := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.mul_succ, ← add_assoc, Nat.cast_add, Nat.cast_sub (one_le_pow₀ (by decide)),
      Nat.cast_pow, Nat.cast_ofNat, Nat.cast_one, add_gap_iff hm, ih]

private theorem reached_mod {k m : ℕ} (hm : Odd m) (a : ℕ) :
    Reached k m (a : ZMod m) ↔ Reached k m ((a % (2^k-1) : ℕ) : ZMod m) := by
  have h := reached_add_multiple (k := k) hm (a % (2^k-1)) (a / (2^k-1))
  simpa only [Nat.mod_add_div] using h

/-- The odd modulus m sees exactly the residue classes that are already represented
modulo its gcd with the Mersenne number. -/
theorem shape_mod_odd_iff {k m y : ℕ} (hm : Odd m) :
    (∃ n : ℕ, Shape k n ∧ n ≡ y [MOD m]) ↔
      (∃ n : ℕ, Shape k n ∧ n ≡ y [MOD (2^k-1).gcd m]) := by
  constructor
  · rintro ⟨n, hn, hny⟩
    exact ⟨n, hn, hny.of_dvd (Nat.gcd_dvd_right _ _)⟩
  · rintro ⟨n, hn, hny⟩
    obtain ⟨z, hzn, hzy⟩ := Nat.chineseRemainder' hny
    have h0 : Reached k m (n : ZMod m) := ⟨n, hn, rfl⟩
    have hz : Reached k m (z : ZMod m) := by
      apply (reached_mod hm z).mpr
      rw [show z % (2^k-1) = n % (2^k-1) from hzn]
      exact (reached_mod hm n).mp h0
    obtain ⟨t, ht, he⟩ := hz
    exact ⟨t, ht, ((ZMod.natCast_eq_natCast_iff ..).mp he).trans hzy⟩

/-- A kth-power collision modulo the full Mersenne number implies a collision modulo every
positive modulus. The root and its index may depend on the modulus. -/
theorem all_moduli_of_mersenne {k n x : ℕ} (hk : 0 < k) (hn : Shape k n)
    (hx : n ≡ x^k [MOD 2^k-1]) {m : ℕ} (hm : 0 < m) :
    ∃ t y : ℕ, Shape k t ∧ t ≡ y^k [MOD m] := by
  obtain ⟨a, d, hd, rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm.ne'
  obtain ⟨t, ht, he⟩ := (shape_mod_odd_iff (k := k) hd).mpr
    ⟨n, hn, hx.of_dvd (Nat.gcd_dvd_left _ _)⟩
  have hs (b : ℕ) : Shape k (2^(k*b)*t) := by
    induction b with
    | zero => simpa using ht
    | succ b ih => simpa only [Nat.mul_succ, pow_add, mul_assoc, mul_left_comm, mul_comm] using ih.shift
  refine ⟨_, 2^a*x, hs a, ?_⟩
  rw [mul_pow, ← pow_mul, Nat.mul_comm a k]
  apply (he.mul_left' (2^(k*a))).of_dvd
  exact mul_dvd_mul_right (pow_dvd_pow 2 (by nlinarith : a ≤ k*a)) _

/-- Fifth powers are never excluded by a fixed residue modulus alone. -/
theorem fifth_power_mod_everywhere {m : ℕ} (hm : 0 < m) :
    ∃ t y : ℕ, Shape 5 t ∧ t ≡ y^5 [MOD m] := by
  have hn : Shape 5 67 := Shape.odd (Shape.odd Shape.base)
  exact all_moduli_of_mersenne (x := 7) (by decide) hn (by decide) hm

end BitPowers
