module
public import FermatBases
public import Mathlib.Tactic
@[expose] public section
namespace BitPowers
private theorem gap_half {k n : ℕ} (hk : 1<k) (h : Shape k (2*n+1)) : Shape k n := by
  generalize eq : 2*n+1=m at h
  cases h with
  | base =>
    have hd : 2 ∣ 2^(k-1) := dvd_pow_self _ (by omega)
    omega
  | @odd t ht =>
    have he : n=t := by omega
    exact he ▸ ht
  | @shift t ht =>
    have hd : 2 ∣ 2^k*t := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
    omega

private theorem gap_low_binomial (B k : ℕ) : ∃ v : ℕ, (B+1)^k=1+B*(k+B*v) := by
  induction k with
  | zero => exact ⟨0,by simp⟩
  | succ k ih =>
    obtain ⟨v,hv⟩ := ih
    exact ⟨k+v*(B+1),by rw [pow_succ,hv]; ring⟩

private theorem gap_v2 {u : ℕ} (hu : Odd u) (b : ℕ) :
    padicValNat 2 (2^b*u)=b := by
  obtain ⟨w,hw⟩ := hu
  rw [padicValNat.mul (by positivity) (by omega),padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd (by omega : ¬2∣u),Nat.add_zero]

/-- For any odd root x>1, the distance from its bottom bit to its next set bit minus
one is divisible by every putative odd counterexample exponent. -/
theorem root_bottom_gap {s k u : ℕ} (hs : 1≤s) (hk : 1<k) (ho : Odd k) (hou : Odd u)
    (shape : Shape k ((2^s*u+1)^k)) : k ∣ s-1 := by
  obtain ⟨v,hv⟩ := gap_low_binomial (2^s*u) k
  let w := u*(k+2^s*u*v)
  have hu : 1≤u := by obtain ⟨i,hi⟩ := hou; omega
  have hw1 : 1<w := by
    dsimp [w]
    calc 1 < k+2^s*u*v := by omega
         _ ≤ u*(k+2^s*u*v) := Nat.le_mul_of_pos_left _ hu
  have hd2 : 2 ∣ 2^s*u*v := dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _) _
  have hodd : Odd w := by
    apply Odd.mul hou
    obtain ⟨a,ha⟩ := ho
    obtain ⟨b,hb⟩ := hd2
    exact ⟨a+b,by omega⟩
  have he : (2^s*u+1)^k=2*(2^(s-1)*w)+1 := by
    rw [←mul_assoc,←pow_succ', Nat.sub_add_cancel hs,hv]
    dsimp [w]; ring
  rw [he] at shape
  have hhalf := gap_half hk shape
  rcases shape_low_bits hk hhalf with ⟨a,ha⟩ | ⟨q,z,hz,heq⟩
  · have val := congrArg (padicValNat 2) ha
    rw [gap_v2 hodd, padicValNat.prime_pow] at val
    rw [←val] at ha
    have hfalse : w=1 := Nat.eq_of_mul_eq_mul_left (by positivity : 0<2^(s-1))
      (by simpa only [Nat.mul_one] using ha : 2^(s-1)*w=2^(s-1)*1)
    omega
  · have val := congrArg (padicValNat 2) heq
    rw [gap_v2 hodd, gap_v2 hz] at val
    exact ⟨q,val⟩

/-- The remaining exponents on a fixed base congruent to one modulo four
are divisors of a specific nonzero number, after powers of two have been stripped. -/
theorem registered_bottom_gap {s k j u y : ℕ} (hs : 1≤s) (hk : 1<k) (ho : Odd k) (hou : Odd u)
    (he : OMA.S_oeis_a163511.a ((2^j*(2^s*u+1))^k)=y^k) : k ∣ s-1 :=
  root_bottom_gap hs hk ho hou (shape_unshift_root_many hk (shape_of_power (by positivity) hk he))

end BitPowers
#print axioms BitPowers.registered_bottom_gap
