module
public import Language
public import Mathlib.NumberTheory.PowModTotient
public import Mathlib.Tactic

@[expose] public section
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
