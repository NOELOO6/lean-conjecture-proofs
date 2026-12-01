import WideSieve
open Nat
namespace NoeDyadic.FiniteCheck.Sieve
def primeMask (xs : List Row) : ℕ := xs.foldr (fun r acc => (1 <<< r.1) ||| acc) 0

theorem primeMask_spec (xs : List Row) (i : ℕ) :
    (primeMask xs).testBit i ↔ ∃ r ∈ xs, r.1 = i := by
  induction xs with
  | nil => simp [primeMask]
  | cons r rs ih =>
    change (((1:ℕ) <<< r.1) ||| primeMask rs).testBit i = true ↔ _
    rw [Nat.testBit_or,Bool.or_eq_true,ih]
    simp [Nat.one_shiftLeft,Nat.testBit_two_pow,List.mem_cons,eq_comm]

def lowMask : ℕ := 0x8028020808a20808200000a00028000208200200a28820008000808008020028820000820820200a00200a20000028820000200828228220008808808220800808008008228a00800828808228800200800020208200000000828008a20a08a00008020020a08220020208200808028000020820208228800020a00a00828028220020808208800208220200808800008a20008a20008028a00a00200800220220808820808020200808220028208a00800a20828208020a08200820000a00208808808008a20208828028020220208820808228020800228800200a20a08208028228800800a28028208820a00a08800228a20208828828208a20a08a28ac
set_option maxRecDepth 8192 in
private theorem maskChecked : lowMask = primeMask primes := by decide +kernel

theorem low_spec (n : ℕ) (hn : n≤2048) : lowMask.testBit n ↔ n.Prime := by
  rw [maskChecked,primeMask_spec]
  constructor
  · rintro ⟨r,hr,rfl⟩; exact (row_spec hr).1
  · exact fun h => in_rows h hn

theorem low_count (n : ℕ) (hn : n≤2048) :
    countBits (lowMask >>> 1) n = n.primeCounting := by
  induction n with
  | zero => simp [countBits]
  | succ n ih =>
    rw [countBits,ih (by omega),test_step (by omega),Nat.testBit_shiftRight]
    have eq : lowMask.testBit (n+1) = test (n+1) := by
      apply Bool.eq_iff_iff.mpr
      exact (low_spec _ hn).trans (test_spec (by omega)).symm
    rw [Nat.add_comm 1 n,eq]

def batch (l : Px) (xs : List Px) := if l.x < 2048 then
  xs.all (fun r => decide (r.x ≤ 2048 ∧ r.p = columnOnes (lowMask >>> 1) r.x))
  else wideBatch l xs

theorem batch_sound {l : Px} {xs : List Px} (start : l.sound) (ok : batch l xs) :
    ∀ r ∈ xs, r.sound := by
  by_cases small : l.x < 2048
  · simp only [batch,small,if_true] at ok
    intro r hr
    obtain ⟨bound,num⟩ := of_decide_eq_true (List.all_eq_true.mp ok r hr)
    change r.p = r.x.primeCounting
    exact num.trans ((columnOnes_spec _ _ bound).trans (low_count _ bound))
  · exact wideBatch_sound start (by simpa [batch,small] using ok)
end NoeDyadic.FiniteCheck.Sieve
