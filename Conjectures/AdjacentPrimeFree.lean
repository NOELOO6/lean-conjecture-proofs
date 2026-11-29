import Conjectures.A333086

/-! An explicit pair of consecutive primitive Wythoff rows with no prime entries.
Their seeds realize phase shifts 9 and 13 of Vsemirnov's 17-prime cover. -/
namespace Conjectures.AdjacentPrimeFree
open Conjectures.WythoffPrimeRows

def firstIndex : ℕ := 301002015710492190141651019646097650244999300992740978457
def firstFloor : ℕ := 487031492101806192738244086685587887727110497511300095669
private def x (side : Bool) := firstIndex-1 + (if side then 1 else 0)
private def y (side : Bool) := firstFloor + (if side then 1 else 0)
private def seq (side : Bool) (k : ℕ) := Nat.fib k * x side + Nat.fib (k+1) * y side

private lemma cover_step (side : Bool) (p j r q : ℕ) (h1 : p ∣ seq side r) (h2 : p ∣ Nat.fib (j + 1)) :
    p ∣ seq side (r + (j + 1) * q) := by
  induction q with
  | zero => simpa using h1
  | succ q ih =>
    rw [show r + (j + 1) * (q + 1) = r + (j + 1) * q + j + 1 by ring]
    generalize r + (j + 1) * q = x at ih ⊢
    have e : seq side (x + j + 1) = Nat.fib j * seq side x + Nat.fib (j + 1) * seq side (x + 1) := by
      unfold seq
      rw [Nat.fib_add x j, show x + j + 1 + 1 = x + 1 + j + 1 by ring, Nat.fib_add (x + 1) j]
      ring
    rw [e]
    exact dvd_add (ih.mul_left _) (h2.mul_right _)

private lemma use_phase (side : Bool) (k p m r : ℕ) (hk : k % m = r)
    (h : 1 < p ∧ p ≤ 2521 ∧ 0 < m ∧ p ∣ seq side r ∧ p ∣ Nat.fib m) :
    ∃ p, 1 < p ∧ p ≤ 2521 ∧ p ∣ seq side k := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
  have := cover_step side p j r (k / (j + 1)) h4 h5
  rw [← hk, Nat.mod_add_div] at this
  exact ⟨p, h1, h2, this⟩

private lemma cover (side : Bool) (k : ℕ) : ∃ p, 1 < p ∧ p ≤ 2521 ∧ p ∣ seq side k := by
  cases side
  · have h : ∀ j < 720, j % 3 = 2 ∨ j % 4 = 2 ∨ j % 5 = 1 ∨ j % 8 = 4 ∨
        j % 9 = 0 ∨ j % 10 = 3 ∨ j % 16 = 0 ∨ j % 18 = 3 ∨
        j % 15 = 4 ∨ j % 24 = 0 ∨ j % 20 = 5 ∨ j % 30 = 7 ∨
        j % 48 = 40 ∨ j % 36 = 15 ∨ j % 90 = 87 ∨ j % 90 = 69 ∨
        j % 60 = 55 := by decide +kernel
    rcases h (k%720) (Nat.mod_lt _ (by decide)) with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h
    · exact use_phase false k 2 3 2 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 3 4 2 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 5 5 1 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 7 8 4 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 17 9 0 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 11 10 3 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 47 16 0 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 19 18 3 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 61 15 4 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 23 24 0 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 41 20 5 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 31 30 7 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 1103 48 40 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 107 36 15 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 181 90 87 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 541 90 69 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase false k 2521 60 55 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
  · have h : ∀ j < 720, j % 3 = 0 ∨ j % 4 = 2 ∨ j % 5 = 0 ∨ j % 8 = 0 ∨
        j % 9 = 4 ∨ j % 10 = 7 ∨ j % 16 = 4 ∨ j % 18 = 7 ∨
        j % 15 = 8 ∨ j % 24 = 4 ∨ j % 20 = 9 ∨ j % 30 = 11 ∨
        j % 48 = 44 ∨ j % 36 = 19 ∨ j % 90 = 1 ∨ j % 90 = 73 ∨
        j % 60 = 59 := by decide +kernel
    rcases h (k%720) (Nat.mod_lt _ (by decide)) with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h
    · exact use_phase true k 2 3 0 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 3 4 2 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 5 5 0 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 7 8 0 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 17 9 4 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 11 10 7 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 47 16 4 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 19 18 7 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 61 15 8 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 23 24 4 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 41 20 9 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 31 30 11 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 1103 48 44 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 107 36 19 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 181 90 1 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 541 90 73 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])
    · exact use_phase true k 2521 60 59 (by omega) (by norm_num [seq,x,y,firstIndex,firstFloor,Nat.dvd_iff_mod_eq_zero])

private lemma adjacent_coprime (side : Bool) (k : ℕ) : Nat.Coprime (seq side k) (seq side (k + 1)) := by
  induction k with
  | zero =>
    unfold Nat.Coprime nicol
    cases side <;> norm_num [seq,x,y,firstIndex,firstFloor]
  | succ k ih =>
    have h : seq side (k + 1 + 1) = seq side k + seq side (k + 1) := by
      have a : Nat.fib (k + 1 + 1) = Nat.fib k + Nat.fib (k + 1) := Nat.fib_add_two
      have b : Nat.fib (k + 1 + 1 + 1) = Nat.fib (k + 1) + Nat.fib (k + 1 + 1) := Nat.fib_add_two
      unfold seq
      rw [b, a]
      ring
    rw [h, Nat.coprime_add_self_right]
    exact ih.symm

private lemma exact_floor (side : Bool) :
    ⌊((x side + 1 : ℕ) : ℝ) * ((1 + Real.sqrt 5) / 2)⌋₊ = y side := by
  have s : Real.sqrt (5 * ((x side + 1 : ℕ) : ℝ)^2) = Real.sqrt 5 * ((x side + 1 : ℕ) : ℝ) := by
    rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (Nat.cast_nonneg _)]
  have l : 2 * (y side : ℝ) - ((x side + 1 : ℕ) : ℝ) ≤ Real.sqrt (5 * ((x side + 1 : ℕ) : ℝ)^2) :=
    (le_abs_self _).trans (Real.abs_le_sqrt (by cases side <;> norm_num [x,y,firstIndex,firstFloor]))
  have u : Real.sqrt (5 * ((x side + 1 : ℕ) : ℝ)^2) < 2*(y side : ℝ)+2-((x side+1:ℕ):ℝ) :=
    (Real.sqrt_lt' (by cases side <;> norm_num [x,y,firstIndex,firstFloor])).2
      (by cases side <;> norm_num [x,y,firstIndex,firstFloor])
  rw [s] at l u
  rw [Nat.floor_eq_iff (by positivity)]
  constructor <;> linarith

private lemma position (side : Bool) (c : ℕ) : entry (x side+1) c = seq side (c+1) := by
  unfold entry seq
  rw [exact_floor, Nat.add_sub_cancel];ring

private lemma one_row (side : Bool) : IsPrimitive (x side+1) ∧
    ∀ c, ¬Nat.Prime (entry (x side+1) c) := by
  constructor
  · intro c; rw [position,position]; exact adjacent_coprime side (c+1)
  · intro c hc
    rw [position] at hc
    obtain ⟨p,h₁,h₂,hp⟩ := cover side (c+1)
    have hbig : 2521 < seq side (c+1) := by
      have hf : 1 ≤ Nat.fib (c+1+1) := Nat.fib_pos.2 (by omega)
      unfold seq; cases side <;> simp only [x,y,firstFloor,firstIndex,ite_false,ite_true] <;> omega
    rcases hc.eq_one_or_self_of_dvd p hp with h|h <;> omega

theorem two_consecutive_primefree :
    (IsPrimitive firstIndex ∧ ∀ c, ¬Nat.Prime (entry firstIndex c)) ∧
    (IsPrimitive (firstIndex+1) ∧ ∀ c, ¬Nat.Prime (entry (firstIndex+1) c)) :=
  ⟨one_row false,one_row true⟩

end Conjectures.AdjacentPrimeFree
