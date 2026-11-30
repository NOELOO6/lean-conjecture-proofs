module
public import FreeEdges
public import Mathlib.Tactic
@[expose] public section
namespace BitPowers

/-- A binary palindrome is read the same way from both ends, without leading padding. -/
def Palindrome (x : ℕ) : Prop := (Nat.digits 2 x).reverse=Nat.digits 2 x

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

/-- The highest r bits of a palindrome are the reverse of its r lowest bits. -/
theorem palindrome_prefix {x r z : ℕ} (hp : Palindrome x)
    (hr : r≤(Nat.digits 2 x).length) (hz : z=x%2^r) :
    let top := Nat.ofDigits 2 (Nat.digitsAppend 2 r z).reverse
    let q := (Nat.digits 2 x).length-r
    top*2^q≤x ∧ x<(top+1)*2^q := by
  let L := Nat.digits 2 x
  have hL : Nat.ofDigits 2 L=x := Nat.ofDigits_digits ..
  have hd (l : ℕ) : ∀ a ∈ L.take l, a<2 :=
    fun a ha => Nat.digits_lt_base (by decide) (List.mem_of_mem_take ha)
  have Bound (l : ℕ) : Nat.ofDigits 2 (L.take l)<2^((L.take l).length) :=
    Nat.ofDigits_lt_base_pow_length (by decide) (hd l)
  have decomp (l : ℕ) : x=Nat.ofDigits 2 (L.take l)+2^((L.take l).length)*Nat.ofDigits 2 (L.drop l) := by
    rw [←Nat.ofDigits_append,List.take_append_drop,hL]
  have len : (L.take r).length=r := by rw [List.length_take]; exact Nat.min_eq_left hr
  have dv := decomp r
  have bv := Bound r
  rw [len] at bv dv
  have ez : z=Nat.ofDigits 2 (L.take r) := by
    rw [hz,dv,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt bv]
  have inv := (Nat.setInvOn_digitsAppend_ofDigits (b := 2) (by decide) r).1
    (x := L.take r) (show (L.take r).length=r ∧ ∀ a ∈ L.take r,a<2 from ⟨len,hd r⟩)
  have low : Nat.digitsAppend 2 r z=L.take r := by rw [ez]; exact inv
  have rev : (L.take r).reverse=L.drop (L.length-r) := by rw [List.reverse_take]; exact congrArg (fun T : List ℕ => T.drop (L.length-r)) hp
  have llen : (L.take (L.length-r)).length=L.length-r := by simp
  have ee := decomp (L.length-r)
  have bb := Bound (L.length-r)
  rw [llen] at ee bb
  change Nat.ofDigits 2 (Nat.digitsAppend 2 r z).reverse *2^(L.length-r)≤x ∧
    x<(Nat.ofDigits 2 (Nat.digitsAppend 2 r z).reverse+1)*2^(L.length-r)
  rw [low,rev,Nat.mul_comm _ (2^_),Nat.add_mul,one_mul,Nat.mul_comm (Nat.ofDigits ..)]
  omega

/-- Powers in the language begin with one followed by k-1 zeros. -/
theorem shape_head_bounds {n k : ℕ} (_hk : 1<k) (sh : Shape k n) :
    ∃ v : ℕ, 2^(k-1)*2^v≤n ∧ n<(2^(k-1)+1)*2^v := by
  induction sh with
  | base => exact ⟨0,by simp,by simp⟩
  | @odd t ht ih =>
    obtain ⟨v,lo,hi⟩ := ih
    refine ⟨v+1,?_,?_⟩ <;> rw [pow_succ,←mul_assoc] <;> omega
  | @shift t ht ih =>
    obtain ⟨v,lo,hi⟩ := ih
    refine ⟨k+v,?_,?_⟩
    · rw [pow_add,Nat.mul_left_comm]; exact Nat.mul_le_mul_left _ lo
    · rw [pow_add,Nat.mul_left_comm]; exact Nat.mul_lt_mul_of_pos_left hi (by positivity)

private theorem band_excludes {n e : ℕ} (lo : 17*2^e≤n) (hi : n<32*2^e) :
    ¬Shape 5 n := by
  intro sh
  obtain ⟨v,lv,uv⟩ := shape_head_bounds (by decide) sh
  norm_num at lv uv
  by_cases h : v≤e
  · have hh := Nat.pow_le_pow_right (by decide : 0<2) h
    omega
  · have hh := Nat.pow_le_pow_right (by decide : 0<2) (by omega : e+1≤v)
    rw [pow_succ'] at hh
    omega

private def sfx5 (z : ℕ) : Prop :=
  z^5%64=3 ∨ z^5%128=7 ∨ z^5%256=15 ∨ z^5%32=31

private instance (z : ℕ) : Decidable (sfx5 z) := by unfold sfx5; infer_instance

private theorem suffix_five {x : ℕ} (hx : x%4=3) (sh : Shape 5 (x^5)) : sfx5 (x%256) := by
  obtain ⟨t,w,eq⟩ := shape_suffix_block (by decide : 1<5) sh
  norm_num at eq
  have h4 : x^5%4=3 := by rw [Nat.pow_mod,hx]
  have cm (m : ℕ) (hd : m ∣ 256) : (x%256)^5%m=x^5%m :=
    ((Nat.mod_modEq x 256).of_dvd hd).pow 5
  unfold sfx5
  rw [cm 64 (by decide),cm 128 (by decide),cm 256 (by decide),cm 32 (by decide)]
  by_cases h : 5≤t
  · right; right; right
    have dv : 32 ∣ 2^t*(16*w+1) := dvd_mul_of_dvd_left (pow_dvd_pow 2 h) _
    omega
  · interval_cases t <;> norm_num at eq <;> omega

private def fitsBand (a b : ℕ) : Prop := ∃ e : Fin 48, 17*2^e.val≤a ∧ b≤32*2^e.val
private instance (a b : ℕ) : Decidable (fitsBand a b) := by unfold fitsBand; infer_instance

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
private def rev8 (z : ℕ) : ℕ := Nat.ofDigits 2 ((fastBits 8 z)++List.replicate (8-(fastBits 8 z).length) 0).reverse
private theorem rev8_eq (z : ℕ) (hz : z<256) :
    rev8 z=Nat.ofDigits 2 (Nat.digitsAppend 2 8 z).reverse := by
  rw [rev8,fastBits_eq 8 z hz,padded_rule hz]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
private theorem five_table : ∀ z : Fin 256, z.val%4=3 → sfx5 z.val →
    fitsBand ((rev8 z.val)^5) ((rev8 z.val+1)^5) ∧
      ((fastBits 8 z.val).reverse=fastBits 8 z.val → fitsBand (z.val^5) (z.val^5+1)) := by
  decide +kernel

/-- Fifth powers are excluded for every binary palindrome ending in two ones. -/
theorem palindrome_five_three {x : ℕ} (hp : Palindrome x) (hx : x%4=3) :
    ¬ Shape 5 (x^5) := by
  intro sh
  have h4 : x%256%4=3 := by omega
  have tab := five_table ⟨x%256,Nat.mod_lt _ (by decide)⟩ h4 (suffix_five hx sh)
  by_cases len : 8≤(Nat.digits 2 x).length
  · let q := (Nat.digits 2 x).length-8
    let z := rev8 (x%256)
    obtain ⟨lo,hi⟩ := palindrome_prefix hp len (z := x%256) (by rfl)
    rw [←rev8_eq _ (Nat.mod_lt _ (by decide : 0<256))] at lo hi
    change z*2^q≤x at lo
    change x<(z+1)*2^q at hi
    have ll := Nat.pow_le_pow_left lo 5
    have hh := Nat.pow_lt_pow_left hi (by decide : 5≠0)
    rw [mul_pow,←pow_mul] at ll hh
    obtain ⟨e,low,high⟩ := tab.1
    have hl := Nat.mul_le_mul_right (2^(q*5)) low
    have hu := Nat.mul_le_mul_right (2^(q*5)) high
    change (17*2^e.val)*_≤z^5*_ at hl
    change (z+1)^5*_≤(32*2^e.val)*_ at hu
    rw [mul_assoc,←pow_add] at hl hu
    exact band_excludes (hl.trans ll) (hh.trans_le hu) sh
  · have small := (Nat.digits_length_le_iff (b := 2) (n := x) (by decide : 1<2)).mp (show (Nat.digits 2 x).length ≤ 8 by omega)
    change x<256 at small
    have short := tab.2
    change (fastBits 8 (x%256)).reverse=fastBits 8 (x%256) → fitsBand _ _ at short
    simp only [Nat.mod_eq_of_lt small,fastBits_eq 8 x small] at short
    obtain ⟨e,low,high⟩ := short hp
    exact band_excludes low (Nat.lt_of_succ_le high) sh

private theorem digits_two_ones {s : ℕ} (hs : 1≤s) :
    Nat.digits 2 (2^s+1)=[1]++List.replicate (s-1) 0++[1] := by
  have h := Nat.digits_append_zeroes_append_digits (b := 2) (k := s-1) (m := 1) (n := 1)
    (by decide) (by decide)
  rw [Nat.digits_of_lt 2 1 (by decide) (by decide)] at h
  simp only [List.length_singleton,mul_one] at h
  rw [show 1+(s-1)=s by omega,Nat.add_comm 1 (2^s)] at h
  exact h.symm

/-- For palindromes congruent to one modulo four the equal outer bit gaps are automatic. -/
theorem palindrome_one_mod_four {x k : ℕ} (hp : Palindrome x) (hx : x%4=1) (hgt : 1<x)
    (hk : 5≤k) (ho : Odd k) : ¬ Shape k (x^k) := by
  obtain ⟨s,u,hu,eq⟩ := Nat.exists_eq_two_pow_mul_odd (by omega : x-1≠0)
  have hxu : x=2^s*u+1 := by omega
  obtain ⟨b,hb⟩ := hu
  have hs : 2≤s := by
    by_contra! less
    interval_cases s <;> norm_num at hxu <;> omega
  have hs' : 1≤s := by omega
  have eu : 0<u := by omega
  have bound : 2^s<x := by
    have hh := Nat.le_mul_of_pos_right (2^s) eu
    omega
  have length : s+1≤(Nat.digits 2 x).length := by
    by_contra! less
    have small := (Nat.digits_length_le_iff (b := 2) (by decide) x).mp (by omega : (Nat.digits 2 x).length≤s)
    omega
  have hi : 2^s+1<2^(s+1) := by
    have h2 := Nat.pow_le_pow_right (by decide : 0<2) hs
    rw [pow_succ']; norm_num at h2; omega
  have rem : 2^s+1=x%2^(s+1) := by
    have split : x=(2^s+1)+2^(s+1)*b := by rw [hxu,hb,pow_succ']; ring
    rw [split,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi]
  let q := (Nat.digits 2 x).length-(s+1)
  have reverse : (Nat.digitsAppend 2 (s+1) (2^s+1)).reverse=Nat.digits 2 (2^s+1) := by
    rw [padded_rule hi,digits_two_ones hs']
    simp
    omega
  obtain ⟨lo,hi'⟩ := palindrome_prefix hp length rem
  rw [reverse,Nat.ofDigits_digits] at lo hi'
  change (2^s+1)*2^q≤x at lo
  change x<(2^s+1+1)*2^q at hi'
  apply free_edges_exclude hs hk ho ⟨b,hb⟩ hxu (d := q)
  · simpa only [add_mul,one_mul] using lo
  · simp only [add_mul,one_mul] at hi'; omega

/-- The exact registered conjecture at exponent five for every binary palindrome,
including any dyadic multiple; no restriction on its size. -/
theorem registered_palindrome_five {x y : ℕ} (j : ℕ) (hpos : 0<x) (hp : Palindrome x) :
    OMA.S_oeis_a163511.a ((2^j*x)^5) ≠ y^5 := by
  intro he
  have sh := shape_unshift_root_many (by decide : 1<5) (shape_of_power (by positivity) (by decide) he)
  by_cases h1 : x=1
  · have ex : ¬Shape 5 1 := by intro h; obtain ⟨v,lo,hi⟩ := shape_head_bounds (by decide) h; norm_num at lo; have := Nat.two_pow_pos v; omega
    exact ex (by simpa [h1] using sh)
  by_cases h4 : x%4=1
  · exact palindrome_one_mod_four hp h4 (by omega) (by decide) (by decide) sh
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
  exact palindrome_five_three hp (by obtain ⟨v,hv⟩ := odd; omega) sh

end BitPowers
#print axioms BitPowers.registered_palindrome_five
