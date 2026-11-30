import OMAStatements.S_oeis_a163511
import Mathlib

/-!
This reduction builds on the published A365801/A365802 binary descriptions by Antti Karttunen
and the modular discussion in PRs #148109 and #148119. It also uses the odd-base reduction
discussed by ordinarybob on the problem board. Its new inputs are the bottom-run obstruction
for an odd root congruent to one modulo four, and the two families proved in the companion step.
-/

namespace BitPowers

/-- The binary indices of kth powers in Karttunen's prime walk. -/
inductive Shape (k : ℕ) : ℕ → Prop
  | base : Shape k (2 ^ (k - 1))
  | odd {t : ℕ} : Shape k t → Shape k (2 * t + 1)
  | shift {t : ℕ} : Shape k t → Shape k (2 ^ k * t)

end BitPowers

namespace BitPowers

/-- The exponent records how many of the odd transitions have occurred. -/
theorem shape_residue {k n : ℕ} (hk : 1 < k) (h : Shape k n) :
    ∃ j : ℕ, ∀ q : ℕ, 2^k ≡ 1 [MOD q] → n+1 ≡ 3*2^j [MOD q] := by
  induction h with
  | base =>
    refine ⟨k-1, fun q hq => ?_⟩
    have e : 2^(k-1)*2 = 2^k := by
      rw [← pow_succ, Nat.sub_add_cancel (by omega : 1 ≤ k)]
    calc
      2^(k-1)+1 ≡ 2^(k-1)+2^k [MOD q] := hq.symm.add_left _
      _ = 3*2^(k-1) := by rw [← e]; ring
  | @odd t h ih =>
    obtain ⟨j,hj⟩ := ih
    refine ⟨j+1, fun q hq => ?_⟩
    convert (hj q hq).mul_left 2 using 1 <;> ring
  | @shift t h ih =>
    obtain ⟨j,hj⟩ := ih
    refine ⟨j, fun q hq => ?_⟩
    have e := (hq.mul_right t).add_right 1
    simpa using e.trans (by simpa using hj q hq)

theorem reduce_exponent {k j q : ℕ} (hq : 2^k ≡ 1 [MOD q]) :
    2^j ≡ 2^(j%k) [MOD q] := by
  have e := hq.pow (j/k)
  calc
    2^j = 2^(j%k) * (2^k)^(j/k) := by
      rw [← pow_mul, ← pow_add, Nat.mod_add_div]
    _ ≡ 2^(j%k) * 1^(j/k) [MOD q] := e.mul_left _
    _ = _ := by simp

/-- Repeated squaring. Each recursive call halves the exponent. -/
def powResidue (q b e : ℕ) : ℕ :=
  if h : e = 0 then 1 % q else
    let v := powResidue q b (e/2)
    if e%2 = 0 then (v*v)%q else (v*v*b)%q
termination_by e
decreasing_by exact Nat.div_lt_self (Nat.pos_of_ne_zero h) (by decide)

theorem powResidue_spec (q b e : ℕ) : powResidue q b e = b^e % q := by
  induction e using Nat.strong_induction_on with
  | h e ih =>
    rw [powResidue]
    split_ifs with hz h2
    · simp [hz]
    · rw [ih _ (Nat.div_lt_self (Nat.pos_of_ne_zero hz) (by decide))]
      rw [← Nat.mul_mod, ← pow_add]
      congr 2
      omega
    · rw [ih _ (Nat.div_lt_self (Nat.pos_of_ne_zero hz) (by decide))]
      rw [show b^(e/2)%q * (b^(e/2)%q) * b % q =
          (b^(e/2)*b^(e/2)*b)%q by simp [Nat.mul_mod]]
      rw [← pow_add, ← pow_succ]
      congr 2
      omega

/-- q rejects this residue if it violates the prime-field power test. -/
def rejects (k j q : ℕ) : Bool :=
  let v := (3*2^j-1)%q
  v != 0 && powResidue q v ((q-1)/k) != 1

theorem excludes_power {k : ℕ} (hk : 1 < k) (qs : List ℕ)
    (valid : ∀ q ∈ qs, q.Prime ∧ k ∣ q-1 ∧ 2^k ≡ 1 [MOD q])
    (cover : (List.range k).all (fun j => qs.any (rejects k j)) = true)
    (b : ℕ) : ¬ Shape k (b^k) := by
  intro h
  obtain ⟨j,hj⟩ := shape_residue hk h
  let t := j%k
  have ht : t < k := Nat.mod_lt _ (by omega)
  obtain ⟨q,hmem,he⟩ := List.any_eq_true.mp (List.all_eq_true.mp cover t (List.mem_range.mpr ht))
  obtain ⟨hq,hd,hpow⟩ := valid q hmem
  have hs : b^k+1 ≡ 3*2^t [MOD q] :=
    (hj q hpow).trans ((reduce_exponent (j:=j) hpow).mul_left 3)
  have hv : b^k ≡ 3*2^t-1 [MOD q] := by
    apply Nat.ModEq.add_right_cancel' 1
    have hp : 0 < 2^t := by positivity
    rw [Nat.sub_add_cancel (by omega : 1 ≤ 3*2^t)]
    exact hs
  simp only [rejects, Bool.and_eq_true, bne_iff_ne] at he
  have hb : ¬ q ∣ b := by
    intro hdvd
    have hdiv : q ∣ b^k := hdvd.pow (by omega)
    exact he.1 (hv.symm.trans (Nat.modEq_zero_iff_dvd.mpr hdiv))
  have fermat := Nat.ModEq.pow_totient ((hq.coprime_iff_not_dvd.mpr hb).symm)
  rw [Nat.totient_prime hq] at fermat
  apply he.2
  rw [powResidue_spec]
  have hr : (b^k)^((q-1)/k) = b^(q-1) := by rw [← pow_mul, Nat.mul_div_cancel' hd]
  calc
    ((3*2^t-1)%q)^((q-1)/k)%q = (3*2^t-1)^((q-1)/k)%q := (Nat.pow_mod _ _ _).symm
    _ = (b^k)^((q-1)/k)%q := hv.symm.pow _
    _ = b^(q-1)%q := by rw [hr]
    _ = 1%q := fermat
    _ = 1 := Nat.mod_eq_of_lt hq.one_lt

end BitPowers

namespace BitPowers
set_option maxRecDepth 200000 in
theorem noPower2 (b : ℕ) : ¬ Shape 2 (b^2) := by
  apply excludes_power (by decide) [3]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower3 (b : ℕ) : ¬ Shape 3 (b^3) := by
  apply excludes_power (by decide) [7]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel
end BitPowers


namespace BitPowers

open OMA.S_oeis_a163511

/-- Bertrand's postulate verifies that the finite list search always finds a larger prime. -/
private theorem nextP_spec {p : ℕ} (hp : p.Prime) : p < nextP p ∧ (nextP p).Prime := by
  obtain ⟨q, hq, hlt, hle⟩ := Nat.exists_prime_lt_and_le_two_mul p hp.ne_zero
  unfold nextP
  cases he : (List.range (2 * p + 2)).find? (fun z => decide (p < z ∧ Nat.Prime z)) with
  | none =>
    have hm : q ∈ List.range (2 * p + 2) := List.mem_range.mpr (by omega)
    have := (List.find?_eq_none.mp he) q hm
    simp [hlt, hq] at this
  | some z => simpa using List.find?_some he

/-- Prime product computed on the remaining low-first binary digits; the omitted leading 1
contributes the terminal prime. -/
private def value (p : ℕ) : List ℕ → ℕ
  | [] => p
  | b :: bs => if b = 0 then p * value p bs else value (nextP p) bs

private theorem fold_value (bits : List ℕ) (p t : ℕ) :
    let s := bits.foldl step (p, t)
    s.2 * s.1 = t * value p bits := by
  induction bits generalizing p t with
  | nil => rfl
  | cons b bs ih =>
    by_cases hb : b = 0
    · subst b
      simpa only [List.foldl_cons, step, reduceCtorEq, if_true, value, mul_assoc] using ih p (t*p)
    · simpa only [List.foldl_cons, step, if_neg hb, value] using ih (nextP p) t

private theorem value_good (bits : List ℕ) {p : ℕ} (hp : p.Prime) :
    value p bits ≠ 0 ∧ ∀ q : ℕ, q.Prime → q < p → ¬ q ∣ value p bits := by
  induction bits generalizing p with
  | nil =>
    exact ⟨hp.ne_zero, fun q hq hlt hd =>
      hlt.ne ((Nat.prime_dvd_prime_iff_eq hq hp).mp hd)⟩
  | cons b bs ih =>
    by_cases hb : b = 0
    · rw [value, if_pos hb]
      obtain ⟨hn, hfree⟩ := ih hp
      refine ⟨mul_ne_zero hp.ne_zero hn, ?_⟩
      intro q hq hlt hd
      rcases hq.dvd_mul.mp hd with hd | hd
      · exact hlt.ne ((Nat.prime_dvd_prime_iff_eq hq hp).mp hd)
      · exact hfree q hq hlt hd
    · rw [value, if_neg hb]
      obtain ⟨hlt, hprime⟩ := nextP_spec hp
      obtain ⟨hn, hfree⟩ := ih hprime
      exact ⟨hn, fun q hq hqp => hfree q hq (hqp.trans hlt)⟩

private theorem multishift {k t : ℕ} (h : Shape k t) (m : ℕ) : Shape k (2^(k*m)*t) := by
  induction m with
  | zero => simpa
  | succ m ih =>
    simpa only [Nat.mul_succ, pow_add, mul_assoc, mul_left_comm, mul_comm] using Shape.shift ih

/-- With r zeros already read at the current prime, divisibility of each remaining prime
multiplicity forces the index to belong to the binary language. -/
private theorem parse {k : ℕ} (hk : 1 < k) (bits : List ℕ) (binary : ∀ b ∈ bits, b < 2)
    {p : ℕ} (hp : p.Prime) (r : ℕ)
    (hpow : ∀ q : ℕ, p ≤ q → k ∣ (p^r * value p bits).factorization q) :
    Shape k (2^r * Nat.ofDigits 2 (bits ++ [1])) := by
  induction bits generalizing p r with
  | nil =>
    have hd := hpow p (le_refl _)
    change k ∣ (p^r*p).factorization p at hd
    rw [← pow_succ, hp.factorization_pow, Finsupp.single_eq_same] at hd
    obtain ⟨m, hm⟩ := hd
    cases m with
    | zero => omega
    | succ m =>
      have hr : r = k * m + (k-1) := by rw [Nat.mul_succ] at hm; omega
      simpa only [List.nil_append, Nat.ofDigits_singleton, mul_one, hr, pow_add] using
        multishift (Shape.base (k := k)) m
  | cons b bs ih =>
    have hb := binary b (List.mem_cons_self ..)
    have hbits : ∀ z ∈ bs, z < 2 := fun z hz => binary z (List.mem_cons_of_mem _ hz)
    by_cases hz : b = 0
    · subst b
      have htail : ∀ q : ℕ, p ≤ q → k ∣ (p^(r+1)*value p bs).factorization q := by
        intro q hq
        simpa only [value, if_true, pow_succ, mul_assoc] using hpow q hq
      simpa only [List.cons_append, Nat.ofDigits_cons, zero_add, pow_succ, mul_assoc] using
        ih hbits hp (r+1) htail
    · have hb1 : b = 1 := by omega
      subst b
      obtain ⟨hlt, hprime⟩ := nextP_spec hp
      obtain ⟨hn, hfree⟩ := value_good bs hprime
      have hmult (q : ℕ) (hq : p ≤ q) :
          k ∣ (Finsupp.single p r : ℕ →₀ ℕ) q + (value (nextP p) bs).factorization q := by
        simpa only [value, if_neg (by decide : (1:ℕ) ≠ 0),
          Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hn, hp.factorization_pow,
          Finsupp.add_apply] using hpow q hq
      have hfactor := Nat.factorization_eq_zero_of_not_dvd (hfree p hp hlt)
      have hd : k ∣ r := by simpa only [Finsupp.single_eq_same, hfactor, add_zero] using hmult p le_rfl
      have htail : ∀ q : ℕ, nextP p ≤ q →
          k ∣ ((nextP p)^0 * value (nextP p) bs).factorization q := by
        intro q hq
        have hpq : p ≠ q := (hlt.trans_le hq).ne
        simpa only [pow_zero, one_mul, Finsupp.single_eq_of_ne hpq.symm, zero_add] using
          hmult q (hlt.le.trans hq)
      have hnext : Shape k (Nat.ofDigits 2 (bs ++ [1])) := by
        simpa only [pow_zero, one_mul] using ih hbits hprime 0 htail
      obtain ⟨m, rfl⟩ := hd
      simpa only [List.cons_append, Nat.ofDigits_cons, add_comm] using
        multishift (Shape.odd hnext) m

/-- If the A163511 prime walk returns a kth power at a positive index n, then n arises
from the base 2^(k−1) by repeatedly appending a single 1 or a block of k zeros.
The descriptions for particular k were given by Antti Karttunen in OEIS A365801 and A365802. -/
theorem shape_of_power {n k x : ℕ} (hn : 0 < n) (hk : 1 < k) (h : a n = x ^ k) :
    Shape k n := by
  let bits := (Nat.digits 2 n).dropLast
  have hb : ∀ b ∈ bits, b < 2 := fun b hbit =>
    Nat.digits_lt_base (by decide) (List.dropLast_subset _ hbit)
  have hne : Nat.digits 2 n ≠ [] := Nat.digits_ne_nil_iff_ne_zero.mpr hn.ne'
  have hlast : (Nat.digits 2 n).getLast hne = 1 := by
    have hlt := Nat.digits_lt_base (by decide : 1 < 2) (List.getLast_mem hne)
    have hnz := Nat.getLast_digit_ne_zero 2 hn.ne'
    omega
  have hreconstruct : bits ++ [1] = Nat.digits 2 n := by
    change (Nat.digits 2 n).dropLast ++ [1] = Nat.digits 2 n
    rw [← hlast]
    exact List.dropLast_concat_getLast hne
  have hx : value 2 bits = x^k := by
    simpa only [a, if_neg hn.ne', fold_value, one_mul, bits] using h
  have hval (q : ℕ) (_hq : 2 ≤ q) : k ∣ ((2:ℕ)^0 * value 2 bits).factorization q := by
    simp only [pow_zero, one_mul, hx, Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul]
    exact dvd_mul_right k _
  simpa only [pow_zero, one_mul, hreconstruct, Nat.ofDigits_digits] using
    parse hk bits hb Nat.prime_two 0 hval

private theorem value_zeros (r p : ℕ) (bs : List ℕ) :
    value p (List.replicate r 0 ++ bs) = p^r * value p bs := by
  induction r with
  | zero => simp
  | succ r ih => simp only [List.replicate_succ, List.cons_append, value, if_true, ih,
      pow_succ', mul_assoc]

private theorem power_representation {n k : ℕ} (hk : 1 < k) (h : Shape k n) :
    0 < n ∧ ∀ p : ℕ, ∃ x : ℕ, value p (Nat.digits 2 n).dropLast = x^k := by
  induction h with
  | base =>
    refine ⟨by positivity, fun p => ⟨p, ?_⟩⟩
    have hb : Nat.digits 2 (2 ^ (k-1)) = List.replicate (k-1) 0 ++ [1] := by
      simpa only [mul_one, Nat.digits_of_lt 2 1 (by decide) (by decide)] using
        (Nat.digits_base_pow_mul (m := 1) (k := k-1) (by decide : 1 < 2) (by decide))
    have hpred : k-1+1 = k := by omega
    rw [hb, List.dropLast_append_cons]
    change value p (List.replicate (k-1) 0 ++ []) = p^k
    rw [value_zeros]
    change p^(k-1)*p = p^k
    rw [← pow_succ, hpred]
  | @odd t _ ih =>
    obtain ⟨ht, hpower⟩ := ih
    refine ⟨by omega, fun p => ?_⟩
    obtain ⟨x, hx⟩ := hpower (nextP p)
    refine ⟨x, ?_⟩
    have hb : Nat.digits 2 (2*t+1) = 1 :: Nat.digits 2 t := by
      rw [Nat.digits_eq_cons_digits_div (by decide) (by omega)]
      rw [show (2*t+1)%2=1 by omega, show (2*t+1)/2=t by omega]
    rw [hb, List.dropLast_cons_of_ne_nil (Nat.digits_ne_nil_iff_ne_zero.mpr ht.ne')]
    exact hx
  | @shift t _ ih =>
    obtain ⟨ht, hpower⟩ := ih
    refine ⟨by positivity, fun p => ?_⟩
    obtain ⟨x, hx⟩ := hpower p
    refine ⟨p*x, ?_⟩
    rw [Nat.digits_base_pow_mul (by decide) ht,
      List.dropLast_append_of_ne_nil (Nat.digits_ne_nil_iff_ne_zero.mpr ht.ne'),
      value_zeros, hx, mul_pow]

/-- The grammar characterizes all positive positions at which the walk returns a kth power. -/
theorem shape_iff_power {n k : ℕ} (hn : 0 < n) (hk : 1 < k) :
    Shape k n ↔ ∃ x : ℕ, a n = x^k := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := (power_representation hk h).2 2
    exact ⟨x, by simpa only [a, if_neg hn.ne', fold_value, one_mul] using hx⟩
  · rintro ⟨x, hx⟩
    exact shape_of_power hn hk hx

end BitPowers

namespace BitPowers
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
end BitPowers

namespace BitPowers
private theorem unshift {k t : ℕ} (hk : 1<k) (h : Shape k (2^k*t)) : Shape k t := by
  generalize hm : 2^k*t=m at h
  cases h with
  | base =>
    have hb : (2:ℕ)^(k-1)<2^k := Nat.pow_lt_pow_right (by decide) (by omega)
    have hpos : (0:ℕ)<2^(k-1) := by positivity
    cases t with
    | zero => simp only [Nat.mul_zero] at hm; omega
    | succ t =>
      have hh := Nat.le_mul_of_pos_right (2^k) (Nat.zero_lt_succ t)
      exact False.elim (Nat.not_le_of_gt hb (hm ▸ hh))
  | @odd n _ =>
    have he : 2 ∣ 2^k*t := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
    omega
  | @shift n hn => exact (Nat.eq_of_mul_eq_mul_left (by positivity : 0<2^k) hm) ▸ hn

theorem shape_unshift_root {k t : ℕ} (hk : 1<k) (h : Shape k ((2*t)^k)) :
    Shape k (t^k) := unshift hk (by simpa only [mul_pow] using h)
end BitPowers

namespace BitPowers
/-- After the trailing ones of any language word come at least k-1 zeros. -/
theorem shape_suffix_block {k n : ℕ} (hk : 1<k) (h : Shape k n) :
    ∃ t w : ℕ, n+1=2^t*(2^(k-1)*w+1) := by
  induction h with
  | base => exact ⟨0,1,by simp⟩
  | @odd v _ ih =>
    obtain ⟨t,w,e⟩ := ih
    refine ⟨t+1,w,?_⟩
    rw [pow_succ',mul_assoc,← e]; omega
  | @shift v _ _ =>
    refine ⟨0,2*v,?_⟩
    rw [pow_zero,one_mul,←mul_assoc,←pow_succ, Nat.sub_add_cancel (by omega : 1≤k)]

private theorem odd_pow_cofactor {x k : ℕ} (hx : Odd x) (hk : Odd k) :
    ∃ w : ℕ, x^k+1=(x+1)*(2*w+1) := by
  obtain ⟨u,hu⟩ := hx
  obtain ⟨j,hj⟩ := hk
  rw [show k=2*j+1 by omega]
  clear hj k
  subst x
  induction j with
  | zero => exact ⟨0,by simp⟩
  | succ j ih =>
    obtain ⟨v,h⟩ := ih
    refine ⟨(2*u+1)^2*v + (2*u+1)*u, ?_⟩
    rw [show 2*(j+1)+1=2*j+1+2 by omega,pow_add]
    nlinarith only [congrArg (fun q : ℕ => q*(2*u+1)^2) h]

theorem valuation_pow_odd (t w : ℕ) : padicValNat 2 (2^t*(2*w+1)) = t := by
  rw [padicValNat.mul (by positivity) (by positivity), padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd (by omega : ¬2∣2*w+1), Nat.add_zero]

theorem valuation_sparse {x s k u : ℕ} (hk : 1<k)
    (h : x=2^s*(2^(k-1)*u+1)) : padicValNat 2 x=s := by
  obtain ⟨v,hv⟩ : 2 ∣ 2^(k-1)*u := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
  rw [h,hv,valuation_pow_odd]

theorem odd_power_plus_one_val {x k : ℕ} (hx : Odd x) (ho : Odd k) :
    padicValNat 2 (x^k+1)=padicValNat 2 (x+1) := by
  obtain ⟨d,hd⟩ := odd_pow_cofactor hx ho
  rw [hd,padicValNat.mul (by positivity) (by positivity),
    padicValNat.eq_zero_of_not_dvd (by omega : ¬2∣2*d+1),Nat.add_zero]

theorem shape_unshift_root_many {k x j : ℕ} (hk : 1<k) (h : Shape k ((2^j*x)^k)) :
    Shape k (x^k) := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
    rw [pow_succ',mul_assoc] at h
    exact ih (shape_unshift_root hk h)

theorem shape_large {k n : ℕ} (hk : 1<k) (h : Shape k n) : 2≤n := by
  induction h with
  | base => exact by simpa only [pow_one] using (Nat.pow_le_pow_right (by decide : 0<2) (by omega : 1≤k-1))
  | odd _ ih => omega
  | shift _ ih => exact ih.trans (Nat.le_mul_of_pos_left _ (by positivity))

/-- An odd-exponent counterexample whose base is 1 modulo 4 is 1 modulo 2^k.
In particular each such base x>1 requires 2^k≤x-1. -/
theorem root_one_mod_four {x k : ℕ} (hx : x%4=1) (hk : 1<k) (ho : Odd k)
    (h : Shape k (x^k)) : x ≡ 1 [MOD 2^k] := by
  have hodd : Odd x := ⟨x/2,by omega⟩
  have h1 : padicValNat 2 (x+1)=1 := by
    have hh : x+1=2^1*(2*(x/4)+1) := by rw [pow_one]; omega
    rw [hh,valuation_pow_odd]
  obtain ⟨t,w,hs⟩ := shape_suffix_block hk h
  have ht : t=1 := (valuation_sparse hk hs).symm.trans ((odd_power_plus_one_val hodd ho).trans h1)
  rw [ht,pow_one,Nat.mul_add,←mul_assoc,←pow_succ',
    Nat.sub_add_cancel (by omega : 1≤k)] at hs
  have eq : x^k=2^k*w+1 := by omega
  apply odd_pow_injective ho hodd odd_one
  simp only [eq,one_pow,Nat.ModEq,Nat.mul_add_mod_self_left]
end BitPowers
namespace OMA.R_oeis_a163511_R2
open OMA.S_oeis_a163511
open BitPowers

/-- Root classes with a long zero block above their trailing ones, and roots with two set bits. -/
def special (p u : ℕ) : Prop :=
  (∃ s w : ℕ, 2≤s ∧ u+1=2^s*(2^(p-1)*w+1)) ∨
  (∃ s : ℕ, 2≤s ∧ u=2^s+1)

/-- The residual binary-language assertion on odd bases outside the excluded families. -/
def H1 : Prop := ∀ p u : ℕ, p.Prime → 5≤p → 3≤u → Odd u → ¬special p u →
  (u%4=1 → u ≡ 1 [MOD 2^p]) → ¬Shape p (u^p)

/-- The near-Mersenne residue classes and the two-set-bit bases at every odd exponent at least five. -/
def H2 : Prop := ∀ p u : ℕ, 5≤p → Odd p → special p u → ¬Shape p (u^p)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a163511.main := by
  intro residual families n k x hn hk hx he
  obtain ⟨p,hp,v,hv⟩ := Nat.exists_prime_and_dvd (by omega : k≠1)
  have ep (t : ℕ) : t^k=(t^v)^p := by rw [←pow_mul,Nat.mul_comm v p,←hv]
  rw [ep n,ep x] at he
  have hshape := shape_of_power (by positivity) hp.one_lt he
  by_cases h2 : p=2
  · exact noPower2 _ (h2 ▸ hshape)
  by_cases h3 : p=3
  · exact noPower3 _ (h3 ▸ hshape)
  have oddp := hp.odd_of_ne_two h2
  have h5 : 5≤p := by obtain ⟨t,ht⟩ := oddp; have := hp.two_le; omega
  obtain ⟨j,u,hu,eu⟩ := Nat.exists_eq_two_pow_mul_odd (by positivity : n^v≠0)
  rw [eu] at hshape
  have sh := shape_unshift_root_many hp.one_lt hshape
  have ge : 3≤u := by
    have hbig := shape_large hp.one_lt sh
    by_contra! hsmall
    have eu1 : u=1 := by obtain ⟨t,ht⟩ := hu; omega
    simp [eu1] at hbig
  by_cases hs : special p u
  · exact families p u h5 oddp hs sh
  · exact residual p u hp h5 ge hu hs (fun h4 => root_one_mod_four h4 hp.one_lt oddp sh) sh
end OMA.R_oeis_a163511_R2
