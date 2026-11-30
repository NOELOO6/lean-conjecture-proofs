import Conjectures.CypressModel

namespace Conjectures.KurkovCypress

/-- Value of a binary word whose least significant digit comes first. -/
def readLow : List Bool → ℕ
  | [] => 0
  | b::w => b.toNat + 2 * readLow w

lemma read_append (u v : List Bool) :
    readLow (u++v) = readLow u + 2^u.length * readLow v := by
  induction u with
  | nil => simp [readLow]
  | cons b u ih => simp only [List.cons_append, readLow, ih, List.length_cons, pow_succ]; ring

lemma read_ones (m : ℕ) : readLow (List.replicate m true)+1 = 2^m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [List.replicate_succ, readLow, pow_succ, ←ih]; simp; omega

lemma read_flip (u : List Bool) : readLow (u.map (!·)) + readLow u + 1 = 2^u.length := by
  induction u with
  | nil => rfl
  | cons b u ih => cases b <;> simp [readLow, pow_succ] <;> omega

@[simp] lemma lowBits_length (d n : ℕ) : (lowBits d n).length = d := by
  induction d generalizing n with
  | zero => rfl
  | succ d ih => simp [lowBits, ih]

theorem lowBits_value (d n : ℕ) : readLow (lowBits d n) + 2^d * (n/2^d) = n := by
  induction d generalizing n with
  | zero => simp [lowBits, readLow]
  | succ d ih =>
    have hh := ih (n/2)
    rw [Nat.div_div_eq_div_mul] at hh
    have hu : (decide (n%2=1)).toNat = n%2 := by
      by_cases he : n%2=1 <;> simp [he] <;> omega
    simp only [lowBits, readLow, hu, pow_succ]
    rw [Nat.mul_comm 2 (2^d)] at hh
    nlinarith [Nat.div_add_mod n 2]

/-- Reversal inside the dyadic block containing the positive argument. -/
def reverseBlock (n : ℕ) : ℕ := 3*2^n.log2-n-1

/-- The original arithmetic definition of g from MathOverflow 437509. -/
def gArg (n m : ℕ) :=
  2*(reverseBlock (n+2^(n.log2+1)) + 2^(n.log2+2)*(2^m-1))

/-- The formal statement's word z encodes precisely the original integer argument g(n,m). -/
theorem numeric_argument (n m : ℕ) (hn : 0 < n) :
    let w := true :: lowBits n.log2 n
    readLow (w.map (!·) ++ [false] ++ List.replicate (m+1) true) = gArg n m := by
  let b := n.log2
  let P := 2^b
  let w := true :: lowBits b n
  have hP : 0 < P := Nat.two_pow_pos _
  have hL : P ≤ n := (Nat.le_log2 hn.ne').mp (le_refl _)
  have hU : n < 2*P := by have h := Nat.lt_log2_self (n:=n); rw [pow_succ] at h; dsimp [P,b]; omega
  have hd : n/P = 1 := Nat.div_eq_of_lt_le (by simpa) (by omega)
  have hb : (n+2^(b+1)).log2 = b+1 := by
    apply (Nat.log2_eq_iff (by omega)).2
    dsimp only [P] at *
    simp only [pow_succ]
    omega
  have hl : w.length = b+1 := by simp [w]
  have htail := lowBits_value b n
  change readLow (lowBits b n)+P*(n/P)=n at htail
  rw [hd, Nat.mul_one] at htail
  have hw : readLow w = 1+2*readLow (lowBits b n) := rfl
  have hf := read_flip w
  rw [hl, pow_succ] at hf
  have hones := read_ones (m+1)
  rw [pow_succ] at hones
  have hm : 1 ≤ 2^m := Nat.two_pow_pos _
  change readLow (w.map (!·) ++ [false] ++ List.replicate (m+1) true) =
    2*(reverseBlock (n+2^(b+1))+2^(b+2)*(2^m-1))
  simp only [read_append, List.length_append, List.length_map, List.length_cons, List.length_nil,
    hl, readLow, Bool.toNat_false, Nat.mul_zero, Nat.zero_add, Nat.add_zero,
    reverseBlock, hb, pow_succ]
  rw [show (n + 2^b*2).log2 = b+1 by simpa [pow_succ] using hb, pow_succ]
  change readLow (w.map (!·)) + P*2*2 * readLow (List.replicate (m+1) true) =
    2*(3*(P*2)-(n+P*2)-1 + P*2*2*(2^m-1))
  have hsub : 3*(P*2)-(n+P*2)-1+ (n+P*2)+1 = 3*(P*2) := by omega
  have hpow : 2^m-1+1 = 2^m := by omega
  change readLow (w.map (!·)) + readLow w +1 = P*2 at hf
  nlinarith [congrArg (fun t : ℕ => P*t) hones, congrArg (fun t : ℕ => P*t) hpow]

end Conjectures.KurkovCypress
