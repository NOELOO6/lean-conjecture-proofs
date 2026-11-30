module
public import Palindrome
public import Mathlib.Tactic
@[expose] public section
namespace BitPowers
private theorem padded_rule {r z : ℕ} (hz : z<2^r) :
    Nat.digitsAppend 2 r z=Nat.digits 2 z++List.replicate (r-(Nat.digits 2 z).length) 0 := by
  have hlen := (Nat.digits_length_le_iff (b := 2) (by decide) z).mpr hz
  let l := Nat.digits 2 z++List.replicate (r-(Nat.digits 2 z).length) 0
  have llen : l.length=r := by dsimp [l]; simp only [List.length_append,List.length_replicate]; omega
  have good : ∀ i∈l,i<2 := by
    intro i hi
    rcases List.mem_append.mp hi with hd|hz
    · exact Nat.digits_lt_base (by decide) hd
    · have e := (List.mem_replicate.mp hz).2
      omega
  have h := (Nat.setInvOn_digitsAppend_ofDigits (b := 2) (by decide) r).1 (x := l) ⟨llen,good⟩
  simpa only [l,Nat.ofDigits_append_replicate_zero,Nat.ofDigits_digits] using h

private def fastBits : ℕ → ℕ → List ℕ
  | 0,_ => []
  | r+1,x => if x=0 then [] else x%2::fastBits r (x/2)
private theorem fastBits_eq (r z : ℕ) (hz : z<2^r) : fastBits r z=Nat.digits 2 z := by
  induction r generalizing z with
  | zero =>
    have h0 : z=0 := by simpa using hz
    subst z; simp [fastBits]
  | succ r ih =>
    by_cases h : z=0
    · simp [fastBits,h]
    · have hd : z/2<2^r := (Nat.div_lt_iff_lt_mul (by decide : 0<2)).mpr (by simpa [pow_succ] using hz)
      rw [fastBits,if_neg h,ih _ hd,←Nat.digits_def' (by decide) (by omega)]
private def rev11 (z : ℕ) : ℕ := Nat.ofDigits 2 ((fastBits 11 z)++List.replicate (11-(fastBits 11 z).length) 0).reverse
private theorem rev11_eq (z : ℕ) (hz : z<2048) :
    rev11 z=Nat.ofDigits 2 (Nat.digitsAppend 2 11 z).reverse := by
  rw [rev11,fastBits_eq 11 z hz,padded_rule hz]

private def compatible (k z : ℕ) : Prop := ∃ t : Fin 12, z^k%2048=2^t.val-1
private instance (k z : ℕ) : Decidable (compatible k z) := by unfold compatible; infer_instance

private theorem compatible_of_shape {x k : ℕ} (hk : 12≤k) (sh : Shape k (x^k)) :
    compatible k (x%2048) := by
  obtain ⟨t,w,h⟩ := shape_suffix_block (by omega) sh
  have half : 2048 ∣ 2^(k-1) := pow_dvd_pow 2 (by omega : 11≤k-1)
  have hd : 2048 ∣ 2^t*(2^(k-1)*w) := dvd_mul_of_dvd_right (dvd_mul_of_dvd_left half _) _
  rw [Nat.mul_add,mul_one] at h
  have eq : (x%2048)^k%2048=x^k%2048 := (Nat.mod_modEq x 2048).pow k
  by_cases big : 11≤t
  · refine ⟨11,?_⟩
    have hbig : 2048 ∣ 2^t := pow_dvd_pow 2 big
    rw [eq]; norm_num; omega
  · refine ⟨⟨t,by omega⟩,?_⟩
    have sm := Nat.pow_lt_pow_right (by decide : 1<2) (by omega : t<11)
    have pos := Nat.two_pow_pos t
    change _=2^t-1; rw [eq]; norm_num at sm; omega

private def fitsK (k a b : ℕ) : Prop :=
  let e := a.log2+1-k
  (2^(k-1)+1)*2^e≤a ∧ b≤2^k*2^e
private instance (k a b : ℕ) : Decidable (fitsK k a b) := by unfold fitsK; infer_instance

private def goodK (k : ℕ) : Prop := ∀ z : Fin 2048, z.val%4=3 → compatible k z.val →
  fitsK k ((rev11 z.val)^k) ((rev11 z.val+1)^k) ∧
  ((fastBits 11 z.val).reverse=fastBits 11 z.val → fitsK k (z.val^k) (z.val^k+1))
private instance (k : ℕ) : Decidable (goodK k) := by unfold goodK; infer_instance

private theorem excluded_band {k n e : ℕ} (hk : 1<k)
    (lo : (2^(k-1)+1)*2^e≤n) (hi : n<2^k*2^e) : ¬Shape k n := by
  intro sh
  obtain ⟨v,lv,uv⟩ := shape_head_bounds hk sh
  by_cases h : v≤e
  · have hle := Nat.mul_le_mul_left (2^(k-1)+1) (Nat.pow_le_pow_right (by decide : 0<2) h)
    omega
  · have hle := Nat.mul_le_mul_left (2^(k-1)) (Nat.pow_le_pow_right (by decide : 0<2) (by omega : e+1≤v))
    rw [pow_succ',←mul_assoc,←pow_succ,Nat.sub_add_cancel (by omega : 1≤k)] at hle
    omega

private theorem table_excludes {x k : ℕ} (hk : 12≤k) (hp : Palindrome x) (h4 : x%4=3)
    (good : goodK k) : ¬Shape k (x^k) := by
  intro sh
  have tab := good ⟨x%2048,Nat.mod_lt _ (by decide)⟩ (by change x%2048%4=3; omega) (compatible_of_shape hk sh)
  by_cases len : 11≤(Nat.digits 2 x).length
  · let q := (Nat.digits 2 x).length-11
    let z := rev11 (x%2048)
    obtain ⟨lo,hi⟩ := palindrome_prefix hp len (z := x%2048) (by rfl)
    rw [←rev11_eq _ (Nat.mod_lt _ (by decide : 0<2048))] at lo hi
    change z*2^q≤x at lo
    change x<(z+1)*2^q at hi
    have ll := Nat.pow_le_pow_left lo k
    have hh := Nat.pow_lt_pow_left hi (by omega : k≠0)
    rw [mul_pow,←pow_mul] at ll hh
    let e := (z^k).log2+1-k
    have hl := Nat.mul_le_mul_right (2^(q*k)) tab.1.1
    have hu := Nat.mul_le_mul_right (2^(q*k)) tab.1.2
    change ((2^(k-1)+1)*2^e)*_≤z^k*_ at hl
    change (z+1)^k*_≤(2^k*2^e)*_ at hu
    rw [mul_assoc,←pow_add] at hl hu
    exact excluded_band (by omega) (hl.trans ll) (hh.trans_le hu) sh
  · have small := (Nat.digits_length_le_iff (b := 2) (n := x) (by decide : 1<2)).mp
      (show (Nat.digits 2 x).length ≤ 11 by omega)
    change x<2048 at small
    have short := tab.2
    change (fastBits 11 (x%2048)).reverse=fastBits 11 (x%2048) → fitsK _ _ _ at short
    simp only [Nat.mod_eq_of_lt small,fastBits_eq 11 x small] at short
    obtain ⟨low,high⟩ := short hp
    exact excluded_band (by omega) low (Nat.lt_of_succ_le high) sh

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Additional odd prime cases outside the previously certified global exponent list. -/
theorem registered_palindrome_11bit {x k y : ℕ} (j : ℕ) (hpos : 0<x) (hp : Palindrome x)
    (hk : k∈([71,89,107,109,139] : List ℕ)) :
    OMA.S_oeis_a163511.a ((2^j*x)^k) ≠ y^k := by
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
  have h10 : 12≤k := by omega
  have oddk : Odd k := by rcases hk with h|h|h|h|h <;> rw [h] <;> decide
  intro he
  have sh := shape_unshift_root_many (by omega : 1<k) (shape_of_power (by positivity) (by omega) he)
  by_cases h1 : x=1
  · have impossible : ¬Shape k 1 := by
      intro h
      obtain ⟨v,lo,hi⟩ := shape_head_bounds (by omega) h
      have hv := Nat.le_mul_of_pos_right (2^(k-1)) (Nat.two_pow_pos v)
      have hh := Nat.pow_le_pow_right (by decide : 0<2) (by omega : 1≤k-1)
      norm_num at hh; omega
    exact impossible (by simpa [h1] using sh)
  by_cases hx : x%4=1
  · exact palindrome_one_mod_four hp hx (by omega) (by omega) oddk sh
  have odd : Odd x := by
    have ll := Nat.length_digits 2 x (by decide) hpos.ne'
    have len : 1≤(Nat.digits 2 x).length := by omega
    by_contra no
    have mod0 : 0=x%2 := by
      have em := Nat.even_or_odd x
      rcases em with ⟨v,hv⟩|h
      · omega
      · contradiction
    obtain ⟨_,hh⟩ := palindrome_prefix hp len (z := 0) (by simpa using mod0)
    have ee : Nat.ofDigits 2 (Nat.digitsAppend 2 1 0).reverse=0 := by rw [padded_rule (by decide)]; simp
    rw [ee,zero_add,one_mul,ll,Nat.add_sub_cancel] at hh
    exact (not_lt_of_ge (Nat.pow_log_le_self 2 hpos.ne')) hh
  apply table_excludes h10 hp (by obtain ⟨v,hv⟩ := odd; omega) _ sh
  rcases hk with h|h|h|h|h <;> rw [h] <;> decide +kernel

end BitPowers
#print axioms BitPowers.registered_palindrome_11bit
