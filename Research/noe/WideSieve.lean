import Stripes
import BitSieve
open Nat
namespace NoeDyadic.FiniteCheck.Sieve
theorem marks_spec_general {width : ℕ} (xs : List Row) (valid : ∀ r ∈ xs, 0 < r.1 ∧ width+r.1 ≤ r.1*2^r.2)
    (base i : ℕ) (hi : i < width) : (marks base xs).testBit i ↔ ∃ r ∈ xs, r.1 ∣ base+i := by
  induction xs with
  | nil => simp [marks]
  | cons r rs ih =>
    obtain ⟨p,h⟩ := r
    obtain ⟨hp,cap⟩ := valid (p,h) (by simp)
    change 0<p at hp
    change width+p ≤ p*2^h at cap
    have bound := Nat.mod_lt base hp
    have equiv : p ∣ base%p+i ↔ p ∣ base+i := by
      rw [Nat.dvd_iff_mod_eq_zero,Nat.dvd_iff_mod_eq_zero,Nat.mod_add_mod]
    simp only [marks,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftRight,
      pattern_spec hp,ih (fun r hr => valid r (by simp [hr]))]
    have fits : base%p+i < p*2^h := by omega
    simp [fits,equiv]


def wideRows := primes.map (fun r => (r.1,r.2+4))
theorem wide_spec {base i : ℕ} (start : 2048 < base) (last : base+i ≤ 4194304) (hi : i<32768) :
    (marks base wideRows).testBit i ↔ ¬ (base+i).Prime := by
  have rv : ∀ r ∈ wideRows, 0<r.1 ∧ 32768+r.1 ≤ r.1*2^r.2 := by
    intro r hr
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
    have H := row_spec hs
    refine ⟨H.1.pos,?_⟩
    change 32768 + s.1 ≤ s.1 * 2^(s.2+4)
    rw [pow_add,← Nat.mul_assoc]
    have := H.2.2
    change _ ≤ _ * 16; omega
  rw [marks_spec_general wideRows rv base i hi]
  constructor
  · rintro ⟨r,hr,d⟩ pr
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
    have eq := (Nat.prime_dvd_prime_iff_eq (row_spec hs).1 pr).mp d
    have sm := (row_spec hs).2.1; omega
  · intro hn
    have hmin := Nat.minFac_sq_le_self (show 0<base+i by omega) hn
    have hprime := Nat.minFac_prime (show base+i≠1 by omega)
    have hb : (base+i).minFac ≤ 2048 := by
      by_contra! hh
      nlinarith only [hmin,last,sq_nonneg ((base+i).minFac-2049:ℤ),hh]
    obtain ⟨r,hr,he⟩ := in_rows hprime hb
    exact ⟨(r.1,r.2+4),List.mem_map.mpr ⟨r,hr,rfl⟩,he ▸ Nat.minFac_dvd _⟩
theorem wide_segment (l k : ℕ) (hl : 2048 ≤ l) (hk : k≤32768) (cap : l+k≤4194304) :
    (l+k).primeCounting + countBits (marks (l+1) wideRows) k = l.primeCounting+k := by
  induction k with
  | zero => simp [countBits]
  | succ k ih =>
    have prev := ih (by omega) (by omega)
    have eq := wide_spec (base:=l+1) (i:=k) (by omega) (by omega) (by omega)
    rw [Nat.add_succ,test_step (by omega),countBits]
    have ts := test_spec (n:=l+k+1) (by omega)
    have id : l+1+k = l+k+1 := by omega
    rw [id] at eq
    have pair : (test (l+k+1)).toNat + ((marks (l+1) wideRows).testBit k).toNat = 1 := by
      by_cases prime : (l+k+1).Prime
      · have ht := ts.mpr prime
        have hf : (marks (l+1) wideRows).testBit k = false := by
          cases e : (marks (l+1) wideRows).testBit k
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


def hit (l h : Px) (mask : ℕ) := decide (
  l.x ≤ h.x ∧ h.x ≤ 4194304 ∧ h.x-l.x ≤ 32768 ∧
  h.p + wideOnes mask (h.x-l.x) = l.p + (h.x-l.x))
def wideBatch (l : Px) (xs : List Px) :=
  if l.x < 2048 then shortChain l xs else xs.all (fun r => hit l r (marks (l.x+1) wideRows))
theorem wideBatch_sound {l : Px} {xs : List Px} (start : l.sound) (ok : wideBatch l xs) :
    ∀ r ∈ xs, r.sound := by
  by_cases small : l.x < 2048
  · exact shortChain_sound start (by simpa [wideBatch,small] using ok)
  · simp only [wideBatch,small,if_false] at ok
    intro r hr
    obtain ⟨le,cap,len,numeric⟩ := of_decide_eq_true (List.all_eq_true.mp ok r hr)
    have res := wide_segment l.x (r.x-l.x) (by omega) len (by omega)
    rw [wideOnes_spec _ _ len] at numeric
    have add : l.x+(r.x-l.x)=r.x := by omega
    rw [add,← start] at res; unfold Px.sound; omega
end NoeDyadic.FiniteCheck.Sieve
