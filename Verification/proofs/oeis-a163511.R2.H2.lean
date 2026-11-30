import OMAReductions.R_oeis_a163511_R2
import Mathlib

namespace BitPowers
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
end BitPowers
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


end BitPowers
theorem OMA.solution : OMA.R_oeis_a163511_R2.H2 := by
  intro p u h5 ho hs
  rcases hs with ⟨s,w,hs,he⟩ | ⟨s,hs,rfl⟩
  · exact BitPowers.mersenne_residue_excludes_odd hs he (by omega) ho
  · exact BitPowers.fermat_excludes_odd hs h5 ho
