module
public import PackedCounts
@[expose] public section
namespace FiroozCapsule.Packed.Division
open FiroozCapsule.Packed

theorem enc_scale (n c : ℕ) (f : ℕ→ℕ) :
    c*encode n f=encode n (fun i=>c*f i) := by
  induction n generalizing f with
  | zero => simp [encode]
  | succ n ih =>
    rw [encode,encode,←ih]
    ring

private theorem enc_sub (n : ℕ) (f g : ℕ→ℕ) (le : ∀ i < n,g i ≤ f i) :
    encode n f-encode n g=encode n (fun i=>f i-g i) := by
  have sum : encode n f=encode n (fun i=>f i-g i)+encode n g := by
    rw [←encode_add]
    exact encode_congr _ fun i hi=>(Nat.sub_add_cancel (le i hi)).symm
  omega

private theorem enc_lo (n : ℕ) (f : ℕ→ℕ) (fit : f 0 < 2^64) :
    encode (n+1) f%2^64=f 0 := by rw [encode,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt fit]

private theorem enc_hi (n : ℕ) (f : ℕ→ℕ) (fit : f 0 < 2^64) :
    encode (n+1) f>>>64=encode n (fun i=>f (i+1)) := by
  rw [encode,Nat.shiftRight_eq_div_pow,Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt fit,Nat.zero_add]

private theorem enc_and (n : ℕ) (f g : ℕ→ℕ) (fits : ∀ i < n,f i < 2^64 ∧ g i < 2^64) :
    encode n f &&& encode n g = encode n (fun i=>f i &&& g i) := by
  induction n generalizing f g with
  | zero => simp [encode]
  | succ n ih =>
    rw [show encode (n+1) g = g 0+2^64*encode n (fun i=>g (i+1)) from rfl,splitMask _ _ _ (fits 0 (by omega)).2,
      enc_lo _ _ (fits 0 (by omega)).1,enc_hi _ _ (fits 0 (by omega)).1,
      ih _ _ (fun i hi=>fits (i+1) (by omega)),encode]

private theorem select_expr (n : ℕ) (f : ℕ→ℕ) (fit : ∀ i < n,f i < 2^64) :
    selectBits n (encode n f) 63 = encode n (fun i=>f i/2^63%2) := by
  induction n generalizing f with
  | zero => simp [selectBits,unit64_zero,encode]
  | succ n ih =>
    unfold selectBits
    rw [unit64_succ,splitMask _ 1 _ (by decide),Nat.and_one_is_mod,
      Nat.mod_mod_of_dvd _ (by decide : 2∣2^64)]
    have low : (encode (n+1) f>>>63)%2=f 0/2^63%2 := by
      rw [encode,Nat.shiftRight_eq_div_pow,show 2^64=2*2^63 by decide]
      have move (v : ℕ) : 2*2^63*v=(2*v)*2^63 := by ring
      rw [move,Nat.add_mul_div_right _ _ (by decide),Nat.add_mul_mod_self_left]
    rw [low,←Nat.shiftRight_add,Nat.add_comm 63 64,Nat.shiftRight_add,
      enc_hi _ _ (fit 0 (by omega))]
    change _+2^64*selectBits n (encode n (fun i=>f (i+1))) 63=_
    rw [ih _ (fun i h=>fit (i+1) (by omega)),encode]

/-- Every 64-bit lane returns one precisely when its remainder exceeds its divisor or equals it. -/
def carries (n z d : ℕ) := selectBits n (2^63*unit64 n+z-d) 63

private theorem carries_ok (n : ℕ) (z d : ℕ→ℕ)
    (fit : ∀ i < n,z i < 2^63 ∧ d i < 2^63) :
    carries n (encode n z) (encode n d)=encode n (fun i=>if d i ≤ z i then 1 else 0) := by
  unfold carries
  rw [←encode_const,←encode_add,enc_sub _ _ _ (fun i h=>by have :=fit i h;omega),
    select_expr _ _ (fun i h=>by have :=fit i h;omega)]
  apply encode_congr
  intro i hi;have :=fit i hi
  split <;> omega

/-- Subtract the denominator in every lane selected by the comparison bit. -/
def subtractOnce (n z d : ℕ) := z-(d &&& (18446744073709551615*carries n z d))

private theorem subtract_ok (n : ℕ) (z d : ℕ→ℕ)
    (fit : ∀ i < n,z i < 2^63 ∧ d i < 2^63) :
    subtractOnce n (encode n z) (encode n d) =
      encode n (fun i=>if d i ≤ z i then z i-d i else z i) := by
  unfold subtractOnce
  rw [carries_ok _ _ _ fit,enc_scale,enc_and _ _ _ (by
    intro i hi;have :=fit i hi
    constructor
    · omega
    · split <;> decide)]
  have cell (i : ℕ) (hi : i < n) :
      d i &&& (18446744073709551615*(if d i ≤ z i then 1 else 0)) =
        if d i ≤ z i then d i else 0 := by
    split
    · rw [Nat.mul_one,show 18446744073709551615 = 2^64-1 by decide,Nat.and_two_pow_sub_one_eq_mod,
          Nat.mod_eq_of_lt (by have :=fit i hi;omega)]
    · simp
  rw [encode_congr _ cell,enc_sub _ _ _ (fun i _=>by split <;> omega)]
  apply encode_congr
  intro i _;split <;> simp_all

def ordBlock : ℕ → ℕ
  | 0 => 0
  | k+1 =>
    let n:=2^k
    let l:=ordBlock k
    l+((l+n*unit64 n) <<< (64*n))

private theorem ord_value (k : ℕ) : ordBlock k=encode (2^k) (fun i=>i) := by
  induction k with
  | zero => rfl
  | succ k h =>
    have twice : 2^(k+1)=2^k+2^k := by rw [pow_succ];omega
    rw [ordBlock,twice,encode_append,h,Nat.shiftLeft_eq,Nat.pow_mul]
    rw [←encode_const,←encode_add]
    have same := encode_congr (2^k) (f:=fun i=>i+2^k) (g:=fun i=>2^k+i) (fun _ _=>Nat.add_comm _ _)
    rw [same]
    ring

def denominator (k a : ℕ) := ordBlock k+a*unit64 (2^k)

theorem denominator_value (k a : ℕ) : denominator k a=encode (2^k) (fun i=>a+i) := by
  rw [denominator,ord_value,←encode_const,←encode_add]
  exact encode_congr _ fun _ _=>Nat.add_comm _ _

private theorem next_arithmetic (x d : ℕ) (pos : 0 < d) :
    let z:=2*((x/2)%d)+x%2
    (x%d=(if d ≤ z then z-d else z)) ∧ (x/d%2=(if d ≤ z then 1 else 0)) := by
  let z:=2*((x/2)%d)+x%2
  have high : z<2*d := by dsimp [z];have:=Nat.mod_lt (x/2) pos;omega
  have expansion : x=(2*((x/2)/d))*d+z := by
    calc x=2*(x/2)+x%2 := (Nat.div_add_mod x 2).symm
         _=(2*((x/2)/d))*d+z := by
           conv_lhs => arg 1; arg 2; rw [←Nat.div_add_mod (x/2) d]
           dsimp [z];ring
  have rem : x%d=z%d := by conv_lhs => rw [expansion,Nat.mul_add_mod_self_right]
  have quo : x/d=2*((x/2)/d)+z/d := by
    conv_lhs => rw [expansion,Nat.mul_comm (2*((x/2)/d)) d,Nat.mul_add_div pos]
  change x%d=(if d ≤ z then z-d else z) ∧ x/d%2=(if d ≤ z then 1 else 0)
  rw [rem,quo,Nat.mul_add_mod_self_left]
  by_cases large : d ≤ z
  · have eq : z/d=1 := Nat.div_eq_of_lt_le (by simpa using large) (by omega)
    rw [if_pos large,if_pos large,eq]
    exact ⟨by have := Nat.div_add_mod z d;rw [eq] at this;omega,rfl⟩
  · simp [large,Nat.mod_eq_of_lt (by omega : z<d),Nat.div_eq_of_lt (by omega : z<d)]

/-- Restoring binary division applies the same dividend bit to every packed denominator. -/
def remainders (n d : ℕ) : ℕ → ℕ → ℕ
  | 0,x => x*unit64 n
  | k+1,x =>
    let z:=2*remainders n d k (x/2)+(x%2)*unit64 n
    subtractOnce n z d

private theorem dividend (n x : ℕ) (d : ℕ→ℕ) :
    2*encode n (fun i=>x/2%d i)+(x%2)*unit64 n=
      encode n (fun i=>2*(x/2%d i)+x%2) := by
  rw [enc_scale,←encode_const,←encode_add]

theorem remainders_value (n : ℕ) (d : ℕ→ℕ) (k x : ℕ)
    (start : ∀ i < n,x/2^k < d i) (fit : ∀ i < n,d i < 2^62) :
    remainders n (encode n d) k x=encode n (fun i=>x%d i) := by
  induction k generalizing x with
  | zero =>
    rw [remainders,←encode_const]
    apply encode_congr;intro i hi
    exact (Nat.mod_eq_of_lt (by simpa using start i hi)).symm
  | succ k ih =>
    rw [remainders,ih (x/2) (fun i hi=>by rw [Nat.div_div_eq_div_mul,←pow_succ'];exact start i hi),
      dividend,subtract_ok _ _ _ (by
        intro i hi;have p:=start i hi;have h:=fit i hi
        have r:=Nat.mod_lt (x/2) (Nat.zero_lt_of_lt p)
        omega)]
    exact encode_congr _ fun i hi=>(next_arithmetic x (d i) (Nat.zero_lt_of_lt (start i hi))).1.symm

def finalBits (n d k x : ℕ) :=
  carries n (2*remainders n d k (x/2)+(x%2)*unit64 n) d

theorem final_bits_value (n : ℕ) (d : ℕ→ℕ) (k x : ℕ)
    (start : ∀ i < n,x/2/2^k < d i) (fit : ∀ i < n,d i < 2^62) :
    finalBits n (encode n d) k x=encode n (fun i=>x/d i%2) := by
  rw [finalBits,remainders_value n d k (x/2) start fit,dividend,carries_ok _ _ _ (by
    intro i hi;have p:=start i hi;have h:=fit i hi
    have r:=Nat.mod_lt (x/2) (Nat.zero_lt_of_lt p)
    omega)]
  exact encode_congr _ fun i hi=>(next_arithmetic x (d i) (Nat.zero_lt_of_lt (start i hi))).2.symm
end FiroozCapsule.Packed.Division
#print axioms FiroozCapsule.Packed.Division.final_bits_value
