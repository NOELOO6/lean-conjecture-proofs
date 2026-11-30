module
public import Mersenne
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Tactic

@[expose] public section
namespace BitPowers

/-- Top two set bits of a language word have positions differing by a multiple of k.
A word with just one set bit has its bit position congruent to -1 modulo k. -/
theorem shape_top_bits {k n : ℕ} (hk : 1<k) (h : Shape k n) :
    (∃ a : ℕ, n=2^a ∧ k ∣ a+1) ∨
    (∃ a b z : ℕ, n=2^a+2^b+z ∧ z<2^b ∧ b<a ∧ k ∣ a-b) := by
  induction h with
  | base => exact Or.inl ⟨k-1,rfl, by rw [Nat.sub_add_cancel (by omega : 1≤k)]⟩
  | @odd t ht ih =>
    right
    rcases ih with ⟨a,ha,hd⟩ | ⟨a,b,z,ha,hz,hab,hd⟩
    · refine ⟨a+1,0,0,?_,by decide,by omega,by simpa using hd⟩
      rw [ha,pow_succ']; simp
    · refine ⟨a+1,b+1,2*z+1,?_,?_,by omega,by simpa using hd⟩
      · rw [ha,pow_succ',pow_succ']; omega
      · rw [pow_succ']; omega
  | @shift t ht ih =>
    rcases ih with ⟨a,ha,hd⟩ | ⟨a,b,z,ha,hz,hab,hd⟩
    · left
      refine ⟨k+a,by rw [ha,pow_add],?_⟩
      rw [Nat.add_assoc]; exact dvd_add (dvd_refl _) hd
    · right
      refine ⟨k+a,k+b,2^k*z,?_,?_,by omega,by rwa [show k+a-(k+b)=a-b by omega]⟩
      · rw [ha,pow_add,pow_add]; ring
      · rw [pow_add]; exact Nat.mul_lt_mul_of_pos_left hz (by positivity)

/-- Reading from the other end, each non-pure word ends in a multiple of k zero bits. -/
theorem shape_low_bits {k n : ℕ} (_hk : 1<k) (h : Shape k n) :
    (∃ a : ℕ, n=2^a) ∨ (∃ q w : ℕ, Odd w ∧ n=2^(k*q)*w) := by
  induction h with
  | base => exact Or.inl ⟨_,rfl⟩
  | @odd t ht ih => exact Or.inr ⟨0,2*t+1,⟨t,by omega⟩,by simp⟩
  | @shift t ht ih =>
    rcases ih with ⟨a,rfl⟩ | ⟨q,w,ho,rfl⟩
    · exact Or.inl ⟨k+a,(pow_add ..).symm⟩
    · refine Or.inr ⟨q+1,w,ho,?_⟩
      rw [Nat.mul_succ,Nat.add_comm,pow_add,mul_assoc]

private theorem half_of_odd {k n : ℕ} (hk : 1<k) (h : Shape k (2*n+1)) : Shape k n := by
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

private theorem position_unique {n a b z : ℕ} (h : n=2^a+2^b+z)
    (hz : z<2^b) (hba : b<a) :
    Nat.log 2 n=a ∧ Nat.log 2 (n-2^a)=b := by
  have hgap : 2^(b+1)≤2^a := Nat.pow_le_pow_right (by decide) (by omega)
  rw [pow_succ'] at hgap
  constructor
  · apply Nat.log_eq_of_pow_le_of_lt_pow (by omega)
    rw [pow_succ']; omega
  · apply Nat.log_eq_of_pow_le_of_lt_pow (by omega)
    rw [pow_succ']; omega

/-- If the top two bit positions are A and B, their distance is divisible by k. -/
theorem top_gap_divisible {k n A B : ℕ} (hk : 1<k) (h : Shape k n)
    (hA : 2^A≤n) (hA' : n<2^(A+1)) (hB : 2^B≤n-2^A) (hB' : n-2^A<2^(B+1)) :
    k ∣ A-B := by
  have hL := Nat.log_eq_of_pow_le_of_lt_pow hA hA'
  have hM := Nat.log_eq_of_pow_le_of_lt_pow hB hB'
  rcases shape_top_bits hk h with ⟨a,rfl,_⟩ | ⟨a,b,z,he,hz,hab,hd⟩
  · have he : A=a := hL.symm.trans (Nat.log_pow (by decide) a)
    rw [he,Nat.sub_self] at hB
    have hp : 0<2^B := by positivity
    omega
  · obtain ⟨h1,h2⟩ := position_unique he hz hab
    have ea : A=a := hL.symm.trans h1
    have eb : B=b := by rw [←ea] at h2; exact hM.symm.trans h2
    rwa [ea,eb]

private theorem binomial_remainder (B j : ℕ) (hB : 1≤B) :
    ∃ E : ℕ, (B+1)^(j+2) = B^(j+2)+(j+2)*B^(j+1)+E ∧
      E + (j+3)*B^j ≤ 2^(j+2)*B^j := by
  induction j with
  | zero => refine ⟨1,by ring,by norm_num⟩
  | succ j ih =>
    obtain ⟨E,hE,hb⟩ := ih
    refine ⟨E*B+E+(j+2)*B^(j+1),?_,?_⟩
    · rw [show j+1+2=(j+2)+1 by omega,pow_succ,hE]
      ring
    · have heB : E≤E*B := by simpa only [mul_one] using Nat.mul_le_mul_left E hB
      have bound := Nat.mul_le_mul_right B hb
      rw [show j+1+2=(j+2)+1 by omega, pow_succ 2,pow_succ B j]
      nlinarith only [heB,bound]

private theorem high_digits {B k : ℕ} (hk : 2≤k) (hB : 2^k≤B) :
    B^k+k*B^(k-1) ≤ (B+1)^k ∧ (B+1)^k < B^k+(k+1)*B^(k-1) := by
  obtain ⟨j,hj⟩ : ∃ j,k=j+2 := ⟨k-2,by omega⟩
  subst k
  have hpos : 0<B := (Nat.two_pow_pos _).trans_le hB
  obtain ⟨E,he,hbound⟩ := binomial_remainder B j hpos
  have hlarge := Nat.mul_le_mul_right (B^j) hB
  have q : 0<(j+3)*B^j := by positivity
  have hright : E < B^(j+1) := by rw [pow_succ']; omega
  have hsub : j+2-1=j+1 := by omega
  rw [hsub,he]
  constructor
  · omega
  · nlinarith only [hright]

private theorem low_binomial (B k : ℕ) : ∃ v : ℕ, (B+1)^k=1+B*(k+B*v) := by
  induction k with
  | zero => exact ⟨0,by simp⟩
  | succ k ih =>
    obtain ⟨v,hv⟩ := ih
    exact ⟨k+v*(B+1),by rw [pow_succ,hv]; ring⟩

private theorem valuation_odd_factor {u : ℕ} (hu : Odd u) (b : ℕ) :
    padicValNat 2 (2^b*u)=b := by
  obtain ⟨w,hw⟩ := hu
  rw [padicValNat.mul (by positivity) (by omega),padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd (by omega : ¬2∣u),Nat.add_zero]

private theorem bottom_gap_fermat {s k : ℕ} (hs : 1≤s) (hk : 1<k) (ho : Odd k)
    (h : Shape k ((2^s+1)^k)) : k ∣ s-1 := by
  obtain ⟨v,hv⟩ := low_binomial (2^s) k
  let w := k+2^s*v
  have hw1 : 1<w := by dsimp [w]; omega
  have hd2 : 2 ∣ 2^s*v := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
  have hodd : Odd w := by
    obtain ⟨a,ha⟩ := ho
    obtain ⟨b,hb⟩ := hd2
    exact ⟨a+b,by dsimp [w]; omega⟩
  have he : (2^s+1)^k=2*(2^(s-1)*w)+1 := by
    rw [←mul_assoc,←pow_succ', Nat.sub_add_cancel hs]
    dsimp [w]; omega
  rw [he] at h
  have hhalf := half_of_odd hk h
  rcases shape_low_bits hk hhalf with ⟨a,ha⟩ | ⟨q,u,hu,heq⟩
  · have val := congrArg (padicValNat 2) ha
    rw [valuation_odd_factor hodd, padicValNat.prime_pow] at val
    rw [←val] at ha
    have hfalse : w=1 := Nat.eq_of_mul_eq_mul_left (by positivity : 0<2^(s-1))
      (by simpa only [Nat.mul_one] using ha : 2^(s-1)*w=2^(s-1)*1)
    omega
  · have val := congrArg (padicValNat 2) heq
    rw [valuation_odd_factor hodd, valuation_odd_factor hu] at val
    exact ⟨q,val⟩

private theorem top_gap_fermat {s k : ℕ} (hk : 2≤k) (hks : k≤s)
    (shape : Shape k ((2^s+1)^k)) : k ∣ s-Nat.log 2 k := by
  let B := 2^s
  let l := Nat.log 2 k
  let n := (B+1)^k
  have hB : 2^k≤B := Nat.pow_le_pow_right (by decide) hks
  obtain ⟨hlow,hhigh⟩ := high_digits hk hB
  have hA : 2^(s*k)=B^k := pow_mul .. 
  have hBpos : 2^(s*(k-1)+l) = B^(k-1)*2^l := by rw [pow_add,pow_mul]
  have hBpos' : 2^(s*(k-1)+l+1) = B^(k-1)*2^(l+1) := by rw [Nat.add_assoc,pow_add 2 (s*(k-1)),pow_mul]
  have hspl : B^(k-1)*B=B^k := by rw [←pow_succ,Nat.sub_add_cancel (by omega : 1≤k)]
  have hK : k+1≤B := (Nat.lt_two_pow_self (n := k)).trans_le hB
  have lowB := Nat.mul_le_mul_left (B^(k-1)) (Nat.pow_log_le_self 2 (by omega : k≠0))
  have uppB := Nat.mul_le_mul_left (B^(k-1)) (Nat.lt_pow_succ_log_self (by decide : 1<2) k)
  have uppA := Nat.mul_le_mul_left (B^(k-1)) hK
  rw [hspl, Nat.mul_comm (B^(k-1))] at uppA
  rw [Nat.mul_comm (B^(k-1)) k] at lowB
  rw [Nat.mul_comm (B^(k-1)) (k+1)] at uppB
  have topL : 2^(s*k)≤n := by rw [hA]; dsimp [n]; omega
  have topU : n<2^(s*k+1) := by rw [pow_succ',hA]; dsimp [n]; omega
  have altL : 2^(s*(k-1)+l) ≤ n-2^(s*k) := by rw [hBpos,hA]; dsimp [n,l] at *; omega
  have altU : n-2^(s*k) < 2^(s*(k-1)+l+1) := by rw [hBpos',hA]; dsimp [n,l] at *; omega
  have hh := top_gap_divisible (by omega : 1<k) shape topL topU altL altU
  have hlen : s*k=s*(k-1)+s := by rw [←Nat.mul_succ,show (k-1).succ=k by omega]
  rwa [hlen,show s*(k-1)+s-(s*(k-1)+l)=s-l by omega] at hh

/-- Every Fermat-type base 2^s+1 with s≥2 is excluded at every odd exponent k≥5. -/
theorem fermat_excludes_odd {s k : ℕ} (hs : 2≤s) (hk : 5≤k) (ho : Odd k) :
    ¬ Shape k ((2^s+1)^k) := by
  intro shape
  have hd4 : 4 ∣ 2^s := pow_dvd_pow 2 hs
  have h4 : (2^s+1)%4=1 := by omega
  have hm := root_one_mod_four h4 (by omega) ho shape
  have hdiv : 2^k ∣ 2^s := Nat.modEq_zero_iff_dvd.mp (Nat.ModEq.add_right_cancel' 1
    (show 2^s+1 ≡ 0+1 [MOD 2^k] from hm))
  have hks : k≤s := (Nat.pow_dvd_pow_iff_le_right (by decide : 1<2)).mp hdiv
  have lo := bottom_gap_fermat (by omega) (by omega) ho shape
  have hi := top_gap_fermat (by omega) hks shape
  have big : 2≤Nat.log 2 k := (Nat.le_log_iff_pow_le (by decide) (by omega)).mpr (by omega)
  have small : Nat.log 2 k < k := Nat.log_lt_of_lt_pow (by omega) Nat.lt_two_pow_self
  have dd := Nat.dvd_sub lo hi
  rw [show s-1-(s-Nat.log 2 k)=Nat.log 2 k-1 by omega] at dd
  have := Nat.le_of_dvd (by omega) dd
  omega

/-- At every exponent, the registered conjecture holds on every positive base
with at most two one bits in binary, written as 2^j(2^s+1). -/
theorem registered_fermat (s j : ℕ) {k y : ℕ} (hk : 1<k) :
    OMA.S_oeis_a163511.a ((2^j*(2^s+1))^k) ≠ y^k := by
  cases s with
  | zero =>
    have e : 2^j*(2^0+1)=2^(j+1)*1 := by simp [pow_succ]
    rw [e]
    exact registered_mersenne (s := 1) hk (by decide) (by decide)
  | succ s =>
    cases s with
    | zero =>
      exact registered_mersenne (s := 2) hk (by decide) (by decide)
    | succ s =>
      intro h
      have hpos : 0<2^j*(2^(s+1+1)+1) := by positivity
      rcases Nat.even_or_odd k with even|odd
      · obtain ⟨v,hv⟩ := even
        have sub (t : ℕ) : t^k=(t^v)^2 := by rw [← pow_mul]; congr 1; omega
        rw [sub (2^j*(2^(s+1+1)+1)),sub y] at h
        exact noPower2 _ (shape_of_power (by positivity) (by decide) h)
      · have sh := shape_unshift_root_many hk (shape_of_power (by positivity) hk h)
        by_cases h3 : k=3
        · subst k; exact noPower3 _ sh
        · have h5 : 5≤k := by obtain ⟨t,ht⟩ := odd; omega
          exact fermat_excludes_odd (by omega) h5 odd sh

end BitPowers
