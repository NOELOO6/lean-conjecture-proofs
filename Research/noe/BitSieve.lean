import SieveBytes
import SieveRows
open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve
theorem bit_composite {base i : ℕ} (start : 2048 < base) (last : base+i ≤ 4194304) (hi : i<2048) :
    (marks base primes).testBit i ↔ ¬ (base+i).Prime := by
  rw [marks_spec primes (fun r hr => ⟨(row_spec hr).1.pos,(row_spec hr).2.2⟩) base i hi]
  constructor
  · rintro ⟨r,hr,hd⟩ pr
    have eq := (Nat.prime_dvd_prime_iff_eq (row_spec hr).1 pr).mp hd
    have sm := (row_spec hr).2.1; omega
  · intro hn
    have hmin := Nat.minFac_sq_le_self (show 0<base+i by omega) hn
    have hprime := Nat.minFac_prime (show base+i≠1 by omega)
    have hb : (base+i).minFac ≤ 2048 := by
      by_contra! hh
      nlinarith only [hmin,last,sq_nonneg ((base+i).minFac-2049:ℤ),hh]
    obtain ⟨r,hr,he⟩ := in_rows hprime hb
    exact ⟨r,hr,he ▸ Nat.minFac_dvd _⟩

theorem segment_spec (l k : ℕ) (hl : 2048 ≤ l) (hk : k≤2048) (cap : l+k≤4194304) :
    (l+k).primeCounting + countBits (marks (l+1) primes) k = l.primeCounting+k := by
  induction k with
  | zero => simp [countBits]
  | succ k ih =>
    have prev := ih (by omega) (by omega)
    have eq := bit_composite (base:=l+1) (i:=k) (by omega) (by omega) (by omega)
    rw [Nat.add_succ,test_step (by omega),countBits]
    have ts := test_spec (n:=l+k+1) (by omega)
    have id : l+1+k = l+k+1 := by omega
    rw [id] at eq
    have pair : (test (l+k+1)).toNat + ((marks (l+1) primes).testBit k).toNat = 1 := by
      by_cases prime : (l+k+1).Prime
      · have ht := ts.mpr prime
        have hf : (marks (l+1) primes).testBit k = false := by
          cases e : (marks (l+1) primes).testBit k
          · rfl
          · exact (eq.mp e prime).elim
        simp [ht,hf]
      · have ht := eq.mpr prime
        have hf : test (l+k+1) = false := by
          cases e : test (l+k+1)
          · rfl
          · exact (prime (ts.mp e)).elim
        simp [ht,hf]
    omega

def shortLink (l h : Px) := if l.x < 2048 then link l h else
  decide (l.x ≤ h.x ∧ h.x ≤ 4194304 ∧ h.x-l.x ≤ 2048 ∧
    h.p + ones (marks (l.x+1) primes) (h.x-l.x) = l.p + (h.x-l.x))

theorem shortLink_sound {l h : Px} (hl : l.sound) (hm : shortLink l h) : h.sound := by
  by_cases hx : l.x < 2048
  · exact link_sound hl (by simpa [shortLink,hx] using hm)
  · simp only [shortLink,hx,if_false,decide_eq_true_eq] at hm
    obtain ⟨le,cap,len,numeric⟩ := hm
    have result := segment_spec l.x (h.x-l.x) (by omega) len (by omega)
    rw [ones_spec] at numeric
    have add : l.x+(h.x-l.x)=h.x := by omega
    rw [add,← hl] at result; unfold Px.sound; omega

def shortChain (l : Px) : List Px → Bool
  | [] => true
  | h::xs => shortLink l h && shortChain h xs

theorem shortChain_sound {l : Px} {xs : List Px} (start : l.sound) (ok : shortChain l xs) :
    ∀ r ∈ xs, r.sound := by
  induction xs generalizing l with
  | nil => simp
  | cons h xs ih =>
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
    have valid := shortLink_sound start a
    intro r hr
    rcases List.mem_cons.mp hr with e|inTail
    · simpa [e] using valid
    · exact ih valid b r inTail

end Sieve
end NoeDyadic.FiniteCheck
