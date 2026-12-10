module
public import BottomGap
public import Mathlib.Tactic
@[expose] public section
namespace BitPowers

private theorem power_interval {r t : ℝ} {k : ℕ} (hk : 1≤k) (ht : 0<t) (ht1 : t≤1)
    (hkt : (k : ℝ)*(k+1)*t<1) (lo : 1+t≤r) (hi : (1-t)*r≤1) :
    1+k*t≤r^k ∧ r^k<1+(k+1)*t := by
  have kr : (1:ℝ)≤k := by exact_mod_cast hk
  have r0 : 0≤r := by linarith
  have tpos : 0≤1-t := by linarith
  have kpos : 0 < 1-k*t := by
    have hdim : (k:ℝ) ≤ k*(k+1) := by nlinarith
    have hh := mul_le_mul_of_nonneg_right hdim ht.le
    linarith
  constructor
  · exact (one_add_mul_le_pow (by linarith : (-2:ℝ)≤t) k).trans
      (pow_le_pow_left₀ (by linarith) lo k)
  · have hb : 1-k*t ≤ (1-t)^k := by
      simpa only [mul_neg,← sub_eq_add_neg] using
        (one_add_mul_le_pow (by linarith : (-2:ℝ) ≤ -t) k)
    have hh := mul_le_mul_of_nonneg_right hb (pow_nonneg r0 k)
    have hp := pow_le_pow_left₀ (mul_nonneg tpos r0) hi k
    rw [mul_pow,one_pow] at hp
    have prod : 1<(1-k*t)*(1+(k+1)*t) := by
      have z := mul_pos (sub_pos.mpr hkt) ht
      nlinarith only [z]
    exact (mul_lt_mul_iff_right₀ kpos).mp ((hh.trans hp).trans_lt prod)

private theorem quadratic_lt {k : ℕ} (hk : 5≤k) : k*(k+1)<2^k := by
  induction k, hk using Nat.le_induction with
  | base => decide
  | succ n h ih =>
    rw [pow_succ]
    nlinarith only [ih,h]

/-- A statement in natural numbers of the exact two-digit estimate. The leading bit of x
is A, its next leading bit is C, and all remaining bits sum to at most the geometric tail. -/
theorem edge_power_bounds {x B C k : ℕ} (h5 : 5≤k) (hB : 2^k≤B) (hC : 0<C)
    (lo : B*C+C≤x) (hi : (B-1)*x≤B*(B*C)) :
    (B*C)^k+k*C*(B*C)^(k-1)≤x^k ∧
    x^k<(B*C)^k+(k+1)*C*(B*C)^(k-1) := by
  let A : ℝ := (B:ℝ)*C
  let b : ℝ := B
  let c : ℝ := C
  have bpos : 0<b := by dsimp [b]; exact_mod_cast ((Nat.two_pow_pos k).trans_le hB)
  have cpos : 0<c := by dsimp [c]; exact_mod_cast hC
  have apos : 0<A := mul_pos bpos cpos
  have bnat : 1≤B := (Nat.two_pow_pos k).trans_le hB
  have b1 : (1:ℝ)≤b := by dsimp [b]; exact_mod_cast bnat
  have klo : A+c≤(x:ℝ) := by dsimp [A,c]; exact_mod_cast lo
  have khi : (b-1)*(x:ℝ)≤b*A := by
    have tmp := (show ((B-1 : ℕ):ℝ)*(x:ℝ)≤(B:ℝ)*((B:ℝ)*C) by exact_mod_cast hi)
    rwa [Nat.cast_sub bnat, Nat.cast_one] at tmp
  have hkB : (k:ℝ)*(k+1)<b := by dsimp [b]; exact_mod_cast (quadratic_lt h5).trans_le hB
  have eq : A=b*c := rfl
  have rel : A/b=c := by rw [eq]; field_simp
  have low : 1+1/b≤x/A := by
    apply (le_div_iff₀ apos).mpr
    rw [add_mul,one_mul,one_div,←div_eq_inv_mul,rel]; exact klo
  have high : (1-1/b)*(x/A)≤1 := by
    field_simp [apos.ne', bpos.ne']
    nlinarith only [khi]
  have interval := power_interval (r := x/A) (t := 1/b) (k := k) (by omega)
    (by positivity) ((div_le_one bpos).mpr b1)
    (by rw [←mul_div_assoc,mul_one]; exact (div_lt_one bpos).mpr hkB) low high
  rw [div_pow] at interval
  have hxlo := (le_div_iff₀ (pow_pos apos k)).mp interval.1
  have hxhi := (div_lt_iff₀ (pow_pos apos k)).mp interval.2
  have ac : A^k/b=c*A^(k-1) := by
    rw [show k=(k-1)+1 by omega] at ⊢
    rw [Nat.add_sub_cancel,pow_succ,eq]
    field_simp
  have factor (z : ℝ) : (1+z*(1/b))*A^k=A^k+z*c*A^(k-1) := by
    calc (1+z*(1/b))*A^k = A^k+z*(A^k/b) := by ring
         _ = A^k+z*c*A^(k-1) := by rw [ac]; ring
  rw [factor] at hxlo hxhi
  dsimp [A,c] at hxlo hxhi
  exact_mod_cast And.intro hxlo hxhi

/-- Equal end gaps, with every lower leading digit inside the geometric envelope,
exclude a root at every odd exponent at least five. -/
theorem edge_gaps_exclude {x s d u k : ℕ} (hs : 2≤s) (hk : 5≤k) (ho : Odd k)
    (hu : Odd u) (hx : x=2^s*u+1)
    (hlo : 2^s*2^d+2^d≤x) (hhi : (2^s-1)*x≤2^s*(2^s*2^d)) :
    ¬ Shape k (x^k) := by
  intro sh
  have bot := root_bottom_gap (by omega : 1≤s) (by omega : 1<k) ho hu (hx ▸ sh)
  have hks : k≤s := by have hh := Nat.le_of_dvd (by omega : 0<s-1) bot; omega
  let B := 2^s
  let C := 2^d
  let A := B*C
  let T := C*A^(k-1)
  let l := Nat.log 2 k
  have hB : 2^k≤B := Nat.pow_le_pow_right (by decide) hks
  obtain ⟨low,high⟩ := edge_power_bounds (by omega : 5≤k) hB
    (by dsimp [C]; positivity : 0<C) hlo hhi
  change A^k+k*C*A^(k-1)≤x^k at low
  change x^k<A^k+(k+1)*C*A^(k-1) at high
  have ew : 2^(s+d)=A := pow_add _ _ _
  have etop : 2^((s+d)*k)=A^k := by rw [pow_mul,ew]
  have emid : 2^((s+d)*(k-1)+d+l)=T*2^l := by
    dsimp [T,C]; rw [pow_add,pow_add,pow_mul,ew]; ring
  have emid' : 2^((s+d)*(k-1)+d+l+1)=T*2^(l+1) := by
    rw [pow_succ,emid,pow_succ]; ring
  have part : T*B=A^k := by
    have e : A^k=A^(k-1)*A := by rw [←pow_succ, Nat.sub_add_cancel (by omega : 1≤k)]
    rw [e]; change C*A^(k-1)*B=A^(k-1)*(B*C); ring
  have hb : T*k ≤ T*B := Nat.mul_le_mul_left _ ((Nat.lt_two_pow_self (n := k)).le.trans hB)
  have hb' : T*(k+1)≤T*B := Nat.mul_le_mul_left _ (Nat.lt_two_pow_self.trans_le hB)
  have hL := Nat.mul_le_mul_left T (Nat.pow_log_le_self 2 (by omega : k≠0))
  have hU := Nat.mul_le_mul_left T (Nat.lt_pow_succ_log_self (by decide : 1<2) k)
  have eq1 : k*C*A^(k-1)=T*k := by dsimp [T]; ring
  have eq2 : (k+1)*C*A^(k-1)=T*(k+1) := by dsimp [T]; ring
  rw [eq1] at low; rw [eq2] at high
  rw [part] at hb'
  have topL : 2^((s+d)*k)≤x^k := by rw [etop]; omega
  have topU : x^k<2^((s+d)*k+1) := by rw [pow_succ',etop]; omega
  have midL : 2^((s+d)*(k-1)+d+l)≤x^k-2^((s+d)*k) := by
    rw [emid,etop]; dsimp [l]; omega
  have midU : x^k-2^((s+d)*k)<2^((s+d)*(k-1)+d+l+1) := by
    rw [emid',etop]; change T*(k+1)≤T*2^(l+1) at hU
    omega
  have gap := top_gap_divisible (by omega : 1<k) sh topL topU midL midU
  have expand : (s+d)*k=(s+d)*(k-1)+(s+d) := by
    rw [←Nat.mul_succ, show (k-1).succ=k by omega]
  have hlog : 2≤l := (Nat.le_log_iff_pow_le (by decide) (by omega)).mpr (by omega)
  have less : l<k := Nat.log_lt_of_lt_pow (by omega) Nat.lt_two_pow_self
  rw [expand,show (s+d)*(k-1)+(s+d)-((s+d)*(k-1)+d+l)=s-l by omega] at gap
  have dv := Nat.dvd_sub bot gap
  rw [show s-1-(s-l)=l-1 by omega] at dv
  have hlt := Nat.le_of_dvd (by omega) dv
  omega

end BitPowers
#print axioms BitPowers.edge_gaps_exclude
