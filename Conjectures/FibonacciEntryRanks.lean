module

public import Mathlib.Data.Nat.Fib.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Tactic

/-! # Positive entry ranks for Fibonacci divisibility

The Fibonacci step (u,v) ↦ (v,u+v) is a permutation modulo any
positive modulus. Some positive iterate therefore returns to (0,1).
The gcd identity for Fibonacci numbers then characterizes every
divisible term using the least positive such index.
-/

@[expose] public section
namespace Conjectures.FibonacciRecords
noncomputable section

def move (m : ℕ) : Equiv.Perm (ZMod m × ZMod m) where
  toFun p := (p.2,p.1+p.2)
  invFun p := (p.2-p.1,p.1)
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp

theorem move_fib (m n : ℕ) : ((move m)^n) (0,1)=((Nat.fib n:ZMod m),(Nat.fib (n+1):ZMod m)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ',Equiv.Perm.mul_apply,ih]
    change (_,_) = (_,_)
    rw [show n+1+1=n+2 by omega,Nat.fib_add_two,Nat.cast_add]

theorem entry_exists {m : ℕ} (hm : 0<m) : ∃ n,0<n ∧ m∣Nat.fib n := by
  letI : NeZero m:=⟨hm.ne'⟩
  let g:=move m
  have h:=move_fib m (orderOf g)
  change (g^orderOf g) (0,1)=_ at h
  rw [pow_orderOf_eq_one] at h
  exact ⟨orderOf g,orderOf_pos g,(ZMod.natCast_eq_zero_iff _ _).mp (congrArg Prod.fst h).symm⟩

def entry (m : ℕ) := if h : 0<m then Nat.find (entry_exists h) else 0
theorem entry_spec {m : ℕ} (h : 0<m) : 0<entry m ∧ m∣Nat.fib (entry m) := by
  simpa only [entry,dif_pos h] using Nat.find_spec (entry_exists h)

theorem entry_le {m n : ℕ} (hm : 0<m) (hn : 0<n) (h : m∣Nat.fib n) : entry m≤n := by
  rw [entry,dif_pos hm];exact Nat.find_min' (entry_exists hm) ⟨hn,h⟩

theorem entry_dvd_iff {m : ℕ} (hm : 0<m) (n : ℕ) : entry m∣n ↔ m∣Nat.fib n := by
  obtain ⟨er,em⟩:=entry_spec hm
  constructor
  · intro h;exact em.trans (Nat.fib_dvd _ _ h)
  · intro h
    have hg : m∣Nat.fib ((entry m).gcd n) := by rw [Nat.fib_gcd];exact Nat.dvd_gcd em h
    have lo:=entry_le hm (Nat.gcd_pos_of_pos_left _ er) hg
    have hi:=Nat.gcd_le_left n er
    exact (le_antisymm lo hi) ▸ Nat.gcd_dvd_right (entry m) n

end
end Conjectures.FibonacciRecords
