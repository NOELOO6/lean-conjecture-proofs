module
public import PackedCandidates
@[expose] public section
namespace FiroozCapsule.Packed

def onesBefore : ℕ → (ℕ→ℕ) → ℕ
  | 0,_ => 0
  | n+1,f => f 0+onesBefore n (fun i=>f (i+1))

theorem onesBefore_succ (n : ℕ) (f : ℕ→ℕ) : onesBefore (n+1) f=onesBefore n f+f n := by
  induction n generalizing f with
  | zero => simp [onesBefore]
  | succ n ih =>
    change f 0+onesBefore (n+1) (fun i=>f (i+1))=_+_
    rw [ih,onesBefore,Nat.add_assoc]

theorem onesBefore_le (n : ℕ) (f : ℕ→ℕ) (h : ∀ i<n,f i≤1) : onesBefore n f≤n := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    have l:=h 0 (by omega)
    have r:=ih (fun i=>f (i+1)) (fun j hj=>h (j+1) (by omega))
    change f 0+_≤_
    omega

private theorem encode_lt (n : ℕ) (f : ℕ→ℕ) (small : ∀ i<n,f i<2^64) :
    encode n f < (2^64)^n := by
  induction n generalizing f with
  | zero => simp [encode]
  | succ n ih =>
    have l:=small 0 (by omega)
    have r:=ih (fun i=>f (i+1)) (fun j hj=>small (j+1) (by omega))
    rw [encode,pow_succ (2^64) n]
    omega

theorem take_encode {n t : ℕ} (h : t≤n) (f : ℕ→ℕ) (fit : ∀ i<t,f i<2^64) :
    encode n f % (1 <<< (64*t))=encode t f := by
  conv_lhs => lhs;rw [show n=t+(n-t) by omega,encode_append]
  rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.pow_mul,Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt (encode_lt t f fit)]

theorem encode_mod (n : ℕ) (f : ℕ→ℕ) (size : n < 18446744073709551615)
    (low : ∀ i<n,f i≤1) : encode n f % 18446744073709551615 = onesBefore n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    let g := fun i=>f (i+1)
    have bound : ∀ j<n,g j≤1 := fun j hj=>low (j+1) (by omega)
    have older := ih g (by omega) bound
    have top := onesBefore_le n g bound
    have first:=low 0 (by omega)
    change (f 0+2^64*encode n g)%_=f 0+onesBefore n g
    rw [Nat.add_mod,Nat.mul_mod,older,
      show 2^64%18446744073709551615=1 by decide,Nat.one_mul,
      Nat.mod_eq_of_lt (by omega : onesBefore n g<18446744073709551615),
      Nat.mod_eq_of_lt (by omega : f 0<18446744073709551615),
      Nat.mod_eq_of_lt (by omega : f 0+onesBefore n g<18446744073709551615)]

def badAt (a i : ℕ) := if field a i%2^18<2 then 0 else 1

def prefixBad (bits t : ℕ) := bits%(1 <<< (64*t))%18446744073709551615

theorem prefix_bad_ok {n t a : ℕ} (fit : t≤n) (small : t<18446744073709551615) :
    prefixBad (badBits n a) t=onesBefore t (badAt a) := by
  rw [prefixBad,bad_as_encoding,take_encode fit,encode_mod]
  · rfl
  · exact small
  · intro j _;split <;> decide
  · intro j _;split <;> decide

theorem prime_not_bad {a b k i start : ℕ} (hi : i<8*2^k)
    (room : ∀ j<8*2^k,30*start+wheel j<2^64)
    (large : 2^18≤30*start)
    (correct : multiply (8*2^k) a b 18=targets start k)
    (prime : (30*start+wheel i).Prime) : badAt a i=0 := by
  have prod:=congrArg (fun z=>field z i) correct
  simp only [product_field _ _ _ _ hi,targets_field hi room] at prod
  have d : field a i%2^18 ∣ 30*start+wheel i := ⟨_,prod.symm⟩
  have alt:=prime.eq_one_or_self_of_dvd _ d
  have small : field a i%2^18 < 2^18 := Nat.mod_lt _ (by decide)
  have one : field a i%2^18=1 := alt.resolve_right (by omega)
  rw [badAt,one,if_pos (by decide : 1<2)]

end FiroozCapsule.Packed
#print axioms FiroozCapsule.Packed.prime_not_bad
#print axioms FiroozCapsule.Packed.prefix_bad_ok
