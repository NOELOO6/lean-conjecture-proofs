import Std

/-! A truth table is a natural number, with one bit per Boolean assignment.
The kernel's integer operations evaluate each gate on all assignments at once. -/
namespace Erdos778.TruthTables

def row (x : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => row x n + if x n then 2^n else 0

theorem row_lt (x : Nat → Bool) (n : Nat) : row x n < 2^n := by
  induction n with
  | zero => exact Nat.zero_lt_one
  | succ n ih =>
    rw [row,Nat.pow_succ]
    cases x n <;> simp only [Bool.false_eq_true,if_false,if_true] <;> omega

def join (w lo hi : Nat) := (lo % 2^w) ||| (hi <<< w)

theorem low_bit (w lo hi j : Nat) (h : j < w) :
    (join w lo hi).testBit j = lo.testBit j := by
  simp [join,Nat.testBit_mod_two_pow,Nat.not_le.mpr h,h]

theorem high_bit (w lo hi j : Nat) :
    (join w lo hi).testBit (j+w) = hi.testBit j := by
  have h : ¬ j+w < w := by omega
  simp [join,Nat.testBit_mod_two_pow,h]

def stripe : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, i =>
    if i = n then join (2^n) 0 (2^(2^n)-1)
    else let v := stripe n i; join (2^n) v v

theorem stripe_read (d i : Nat) (hi : i < d) (x : Nat → Bool) :
    (stripe d i).testBit (row x d) = x i := by
  induction d with
  | zero => omega
  | succ n ih =>
    have hj := row_lt x n
    by_cases h : i = n
    · subst i
      simp only [stripe,if_pos rfl,row]
      cases eq : x n <;> simp [eq,low_bit _ _ _ _ hj,high_bit,Nat.testBit_two_pow_sub_one,hj]
    · have hlt : i < n := by omega
      simp only [stripe,if_neg h,row]
      cases eq : x n <;> simp [eq,low_bit _ _ _ _ hj,high_bit,ih hlt]

inductive Formula (d : Nat) where
  | atom (v : Fin d)
  | neg (a : Formula d)
  | conj (a b : Formula d)
  | disj (a b : Formula d)

def evaluate {d} (x : Nat → Bool) : Formula d → Bool
  | .atom i => x i.val
  | .neg a => !(evaluate x a)
  | .conj a b => evaluate x a && evaluate x b
  | .disj a b => evaluate x a || evaluate x b

def table {d} (columns : Fin d → Nat) : Formula d → Nat
  | .atom i => columns i
  | .neg a => (2^(2^d)-1) ^^^ table columns a
  | .conj a b => table columns a &&& table columns b
  | .disj a b => table columns a ||| table columns b

theorem table_read {d} (columns : Fin d → Nat)
    (hc : ∀ i, columns i = stripe d i.val)
    (f : Formula d) (x : Nat → Bool) :
    (table columns f).testBit (row x d) = evaluate x f := by
  induction f with
  | atom i => simpa only [table,evaluate,hc] using stripe_read d i i.isLt x
  | neg f ih =>
    simp [table,evaluate,Nat.testBit_xor,row_lt x d,ih]
  | conj f g ih ig => simp [table,evaluate,ih,ig]
  | disj f g ih ig => simp [table,evaluate,ih,ig]

theorem establish {d} (columns : Fin d → Nat) (hc : ∀ i, columns i = stripe d i.val)
    (f : Formula d) (h : table columns f = 2^(2^d)-1) (x : Nat → Bool) :
    evaluate x f = true := by
  rw [← table_read columns hc, h, Nat.testBit_two_pow_sub_one]
  simpa using row_lt x d

end Erdos778.TruthTables
