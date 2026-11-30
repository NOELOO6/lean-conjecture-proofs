module
public import SuffixCount
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Tactic

@[expose] public section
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

private theorem valuation_pow_odd (t w : ℕ) : padicValNat 2 (2^t*(2*w+1)) = t := by
  rw [padicValNat.mul (by positivity) (by positivity), padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd (by omega : ¬2∣2*w+1), Nat.add_zero]

private theorem valuation_sparse {x s k u : ℕ} (hk : 1<k)
    (h : x=2^s*(2^(k-1)*u+1)) : padicValNat 2 x=s := by
  obtain ⟨v,hv⟩ : 2 ∣ 2^(k-1)*u := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
  rw [h,hv,valuation_pow_odd]

private theorem odd_power_plus_one_val {x k : ℕ} (hx : Odd x) (ho : Odd k) :
    padicValNat 2 (x^k+1)=padicValNat 2 (x+1) := by
  obtain ⟨d,hd⟩ := odd_pow_cofactor hx ho
  rw [hd,padicValNat.mul (by positivity) (by positivity),
    padicValNat.eq_zero_of_not_dvd (by omega : ¬2∣2*d+1),Nat.add_zero]

/-- If the root already ends in at least two ones preceded by k-1 zeros, its odd
kth power cannot satisfy the language. This includes every odd Mersenne base at least 3. -/
theorem mersenne_residue_excludes_odd {x s k u : ℕ} (hs : 2≤s)
    (hx : x+1=2^s*(2^(k-1)*u+1)) (hk : 1<k) (ho : Odd k) : ¬ Shape k (x^k) := by
  intro shape
  have hd4 : 4 ∣ x+1 := hx ▸ dvd_mul_of_dvd_left (pow_dvd_pow 2 hs) _
  obtain ⟨b,hb⟩ := hd4
  have hx1 : 1<x := by
    have hp : 0<2^s := by positivity
    omega
  have hodd : Odd x := ⟨x/2,by omega⟩
  obtain ⟨t,w,eq⟩ := shape_suffix_block hk shape
  have hvx := valuation_sparse hk hx
  have hV : padicValNat 2 (x^k+1)=s := (odd_power_plus_one_val hodd ho).trans hvx
  have hdiv : 2 ∣ 2^(k-1)*w := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
  obtain ⟨v,hv⟩ := hdiv
  have ht : t=s := by rw [eq,hv,valuation_pow_odd] at hV; exact hV
  subst t
  let e := k-1
  have hepos : 0<e := by dsimp [e]; omega
  have heven : Even e := by
    obtain ⟨j,hj⟩ := ho
    exact ⟨j,by dsimp [e]; omega⟩
  have hfac : x*(x^e-1)=x^k-x := by
    rw [Nat.mul_sub, Nat.mul_one, ← pow_succ', show e+1=k by dsimp [e]; omega]
  have dvd : 2^(s+e) ∣ x^k-x := by
    refine ⟨w-u,?_⟩
    have hh : x^k+1=2^s*2^e*w+2^s := by
      dsimp [e]; simpa only [Nat.mul_add,mul_assoc,mul_one] using eq
    have hh' : x+1=2^s*2^e*u+2^s := by
      dsimp [e]; simpa only [Nat.mul_add,mul_assoc,mul_one] using hx
    rw [pow_add,Nat.mul_sub]; omega
  have hdv : 2^(s+e) ∣ x^e-1 := by
    rw [← hfac] at dvd
    exact (hodd.coprime_two_left.pow_left (s+e)).dvd_of_dvd_mul_left dvd
  have xpos : 1<x^e := one_lt_pow₀ hx1 hepos.ne'
  have hlow : s+e ≤ padicValNat 2 (x^e-1) :=
    (padicValNat_dvd_iff_le (by omega)).mp hdv
  have h1 : padicValNat 2 (x-1)=1 := by
    have dd : x-1 = 2^1*(2*(b-1)+1) := by simp only [pow_one]; omega
    rw [dd,valuation_pow_odd]
  have lift := padicValNat.pow_two_sub_one hx1 (by omega : ¬2∣x) hepos.ne' heven
  rw [hvx,h1] at lift
  have hE : e ≤ padicValNat 2 e := by omega
  have impossible := Nat.le_of_dvd hepos ((padicValNat_dvd_iff_le hepos.ne').mpr hE)
  have strict : e<2^e := Nat.lt_two_pow_self
  omega

theorem mersenne_excludes_odd {x s k : ℕ} (hs : 2≤s) (hx : x+1=2^s)
    (hk : 1<k) (ho : Odd k) : ¬ Shape k (x^k) :=
  mersenne_residue_excludes_odd (u := 0) hs (by simpa using hx) hk ho

theorem shape_unshift_root_many {k x j : ℕ} (hk : 1<k) (h : Shape k ((2^j*x)^k)) :
    Shape k (x^k) := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
    rw [pow_succ',mul_assoc] at h
    exact ih (shape_unshift_root hk h)

private theorem shape_large {k n : ℕ} (hk : 1<k) (h : Shape k n) : 2≤n := by
  induction h with
  | base => exact by simpa only [pow_one] using (Nat.pow_le_pow_right (by decide : 0<2) (by omega : 1≤k-1))
  | odd _ ih => omega
  | shift _ ih => exact ih.trans (Nat.le_mul_of_pos_left _ (by positivity))

/-- The registered conjecture holds at every exponent on every positive base
whose odd part is a Mersenne number, including 1. -/
theorem registered_mersenne {k s j x y : ℕ} (hk : 1<k) (hs : 1≤s) (hx : x+1=2^s) :
    OMA.S_oeis_a163511.a ((2^j*x)^k) ≠ y^k := by
  intro he
  have hpx : 0<x := by
    have hp : 2≤2^s := by simpa only [pow_one] using (Nat.pow_le_pow_right (by decide : 0<2) hs)
    omega
  rcases Nat.even_or_odd k with even|odd
  · obtain ⟨v,hv⟩ := even
    have heq (t : ℕ) : t^k=(t^v)^2 := by rw [← pow_mul]; congr 1; omega
    rw [heq (2^j*x),heq y] at he
    exact noPower2 _ (shape_of_power (by positivity) (by decide) he)
  · have sh := shape_unshift_root_many hk (shape_of_power (by positivity) hk he)
    by_cases hs1 : s=1
    · have hx1 : x=1 := by rw [hs1,pow_one] at hx; omega
      have hh := shape_large hk sh
      rw [hx1,one_pow] at hh
      omega
    · exact mersenne_excludes_odd (by omega) hx hk odd sh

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
