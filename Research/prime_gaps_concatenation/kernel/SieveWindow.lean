import Legendre
import PackedRank

/-! The periodic mask and its basic test-bit proof follow the earlier
derived Ramanujan prime certificate in this repository. -/
namespace FiroozCount
open Finset Nat
/-- The mask has a set bit at the first 2^h nonnegative multiples of p. -/
def pattern (p : ℕ) : ℕ → ℕ
  | 0 => 1
  | h+1 => let a := pattern p h; a ||| (a <<< (p*2^h))

theorem pattern_spec {p : ℕ} (hp : 0 < p) (h i : ℕ) :
    (pattern p h).testBit i ↔ p ∣ i ∧ i < p*2^h := by
  induction h generalizing i with
  | zero =>
    simp only [pattern, pow_zero, mul_one]
    rw [show (1:ℕ).testBit i = decide (i=0) by cases i <;> simp [Nat.testBit_succ]]
    simp only [decide_eq_true_eq]
    constructor
    · rintro rfl; exact ⟨dvd_zero _,hp⟩
    · rintro ⟨hd,hs⟩
      by_contra hn
      exact hs.not_ge (Nat.le_of_dvd (by omega) hd)
  | succ h ih =>
    let t := p*2^h
    have dt : p ∣ t := dvd_mul_right _ _
    have ht : p*2^(h+1) = t+t := by simp [t,pow_succ]; ring
    simp only [pattern,Nat.testBit_or,Nat.testBit_shiftLeft,Bool.or_eq_true,
      Bool.and_eq_true,decide_eq_true_eq,ih,ht]
    change (p ∣ i ∧ i < t) ∨ (t ≤ i ∧ p ∣ i-t ∧ i-t < t) ↔ _
    by_cases small : i < t
    · constructor
      · rintro (a|a)
        · exact ⟨a.1,by omega⟩
        · omega
      · rintro ⟨hd,_⟩; exact Or.inl ⟨hd,small⟩
    · have le : t ≤ i := by omega
      have eq : i = (i-t)+t := by omega
      constructor
      · rintro (a|a)
        · omega
        · refine ⟨?_,by omega⟩; rw [eq]; exact dvd_add a.2.1 dt
      · rintro ⟨hd,hh⟩
        exact Or.inr ⟨le,Nat.dvd_sub hd dt,by omega⟩

def listPrimes (a : ℕ) := levels a ++ [7,5,3,2]

theorem mem_levels (p a : ℕ) : p ∈ levels a ↔ p.Prime ∧ 7<p ∧ p≤a := by
  induction a with
  | zero => simp [levels]; omega
  | succ a ih =>
    rw [levels]
    split
    · rename_i h
      rw [List.mem_cons,ih]
      constructor
      · rintro (rfl | ⟨hp,hl,hu⟩)
        · exact ⟨h.2,h.1,le_rfl⟩
        · exact ⟨hp,hl,by omega⟩
      · rintro ⟨hp,hl,hu⟩
        by_cases e : p=a+1
        · exact Or.inl e
        · exact Or.inr ⟨hp,hl,by omega⟩
    · rename_i h
      rw [ih]
      constructor
      · rintro ⟨hp,hl,hu⟩; exact ⟨hp,hl,by omega⟩
      · rintro ⟨hp,hl,hu⟩
        have ne : p≠a+1 := fun e => h (e ▸ ⟨hl,hp⟩)
        exact ⟨hp,hl,by omega⟩

theorem mem_listPrimes {p a : ℕ} (ha : 7≤a) : p ∈ listPrimes a ↔ p.Prime ∧ p≤a := by
  have sm : ∀ i : Fin 8, i.val ∈ [7,5,3,2] ↔ i.val.Prime := by decide +kernel
  rw [listPrimes,List.mem_append,mem_levels]
  by_cases lo : p≤7
  · have eq := sm ⟨p,by omega⟩
    change p ∈ [7,5,3,2] ↔ p.Prime at eq
    simp [eq,show ¬7<p by omega,lo.trans ha]
  · have ab : p ∉ [7,5,3,2] := by simp; omega
    simp [ab,show 7<p by omega]

/-- Store the periodic mask once for each prime used within an interval. -/
def rowOf (width p : ℕ) := (p,pattern p ((width/p+2).log2+1))

def rowsOf (width y : ℕ) := (listPrimes y).map (rowOf width)

def mark (base : ℕ) : List (ℕ × ℕ) → ℕ
  | [] => 0
  | (p,m)::xs => (m >>> (base%p)) ||| mark base xs

theorem row_fits {p width : ℕ} (pos : 0<p) :
    width+p ≤ p * 2^((width/p+2).log2+1) := by
  have exp := Nat.lt_log2_self (n:=width/p+2)
  have rem := Nat.mod_lt width pos
  have eq := Nat.div_add_mod width p
  have m := Nat.mul_le_mul_left p (Nat.le_of_lt exp)
  nlinarith only [eq,rem,m]

theorem mark_spec {base width i : ℕ} (ix : i<width) (ps : List ℕ)
    (pos : ∀ p∈ps,0<p) :
    (mark base (ps.map (rowOf width))).testBit i ↔ ∃ p ∈ ps, p ∣ base+i := by
  induction ps with
  | nil => simp [mark]
  | cons p ps ih =>
    have hp := pos p List.mem_cons_self
    have hu := row_fits (width:=width) hp
    have hm := Nat.mod_lt base hp
    have fits : base%p+i < p*2^((width/p+2).log2+1) := by omega
    have div : p ∣ base%p+i ↔ p ∣ base+i := by
      rw [Nat.dvd_iff_mod_eq_zero,Nat.dvd_iff_mod_eq_zero,Nat.mod_add_mod]
    simp only [List.map_cons,rowOf,mark,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftRight,
      pattern_spec hp, fits,and_true,div,ih (fun q h => pos q (List.mem_cons_of_mem _ h)),
      List.exists_mem_cons_iff]

theorem mark_composites {base width y i : ℕ} (seven : 7≤y) (above : y<base)
    (cap : base+i<(y+1)^2) (ix : i<width) :
    (mark base (rowsOf width y)).testBit i ↔ ¬ (base+i).Prime := by
  rw [rowsOf,mark_spec ix _ (fun p h => ((mem_listPrimes seven).mp h).1.pos)]
  constructor
  · rintro ⟨p,hp,d⟩ prime
    obtain ⟨pp,le⟩ := (mem_listPrimes seven).mp hp
    have eq := (Nat.prime_dvd_prime_iff_eq pp prime).mp d
    omega
  · intro hn
    have q := Nat.minFac_prime (by omega : base+i≠1)
    have sq := Nat.minFac_sq_le_self (by omega : 0<base+i) hn
    have le : (base+i).minFac ≤ y := by
      by_contra! h
      exact cap.not_ge ((Nat.pow_le_pow_left h 2).trans sq)
    exact ⟨_,(mem_listPrimes seven).mpr ⟨q,le⟩,Nat.minFac_dvd _⟩

end FiroozCount
