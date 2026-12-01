module
public import PackedProducts
@[expose] public section
namespace FiroozCapsule.Packed

def field (z i : ℕ) := (z >>> (64*i)) % (2^64)

theorem field_succ (z i : ℕ) : field z (i+1)=field (z>>>64) i := by
  simp only [field,show 64*(i+1)=64+64*i by omega,Nat.shiftRight_add]

theorem low_product (a b : ℕ) : a%2^18*(b%2^46)<2^64 :=
  lt_of_le_of_lt (Nat.mul_le_mul (show a%2^18≤2^18-1 by omega) (show b%2^46≤2^46-1 by omega)) (by decide)

theorem product_field (a b n i : ℕ) (fit : i<n) :
    field (multiply n a b 18) i = (field a i % 2^18) * (field b i % 2^46) := by
  induction n generalizing a b i with
  | zero => omega
  | succ n ih =>
    rw [product_split]
    have low := low_product a b
    cases i with
    | zero =>
      simp only [field,Nat.mul_zero,Nat.shiftRight_zero,Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt low,Nat.mod_mod_of_dvd _ (by decide : 2^18 ∣ 2^64),
        Nat.mod_mod_of_dvd _ (by decide : 2^46 ∣ 2^64)]
    | succ i =>
      rw [field_succ,field_succ a,field_succ b]
      have peel : (a % 2^18 * (b % 2^46) + 2^64 * multiply n (a>>>64) (b>>>64) 18) >>> 64 =
          multiply n (a>>>64) (b>>>64) 18 := by
        rw [Nat.shiftRight_eq_div_pow,Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt low,Nat.zero_add]
      rw [peel,ih _ _ _ (by omega)]

def encode : ℕ → (ℕ→ℕ) → ℕ
  | 0,_ => 0
  | n+1,f => f 0+2^64*encode n (fun i=>f (i+1))

theorem encode_congr (n : ℕ) {f g : ℕ→ℕ} (same : ∀ i<n,f i=g i) : encode n f=encode n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => rw [encode,encode,same 0 (by omega),ih (fun i hi=>same (i+1) (by omega))]

theorem encode_field (n : ℕ) (f : ℕ→ℕ) (fit : ∀ i<n, f i<2^64) (i : ℕ) (hi : i<n) :
    field (encode n f) i=f i := by
  induction n generalizing i f with
  | zero => omega
  | succ n ih =>
    have low := fit 0 (by omega)
    rw [encode]
    cases i with
    | zero => simp only [field,Nat.mul_zero,Nat.shiftRight_zero,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt low]
    | succ i =>
      rw [field_succ]
      have peel : (f 0+2^64*encode n (fun i=>f (i+1)))>>>64=encode n (fun i=>f (i+1)) := by
        rw [Nat.shiftRight_eq_div_pow,Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt low,Nat.zero_add]
      rw [peel,ih _ (fun j hj=>fit (j+1) (by omega)) _ (by omega)]

theorem encode_add (n : ℕ) (f g : ℕ→ℕ) :
    encode n (fun i=>f i+g i)=encode n f+encode n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    rw [encode,encode,encode,ih (fun i=>f (i+1)) (fun i=>g (i+1))]
    ring

end FiroozCapsule.Packed
#print axioms FiroozCapsule.Packed.product_field
