import Obstruction
import Mathlib.NumberTheory.PrimeCounting

namespace Firoozbakht

theorem block_add' (s a b : ℕ) : block s (a+b) = block s a ++ block (s+a) b := by
  induction a generalizing s with
  | zero => simp [block]
  | succ a ih =>
    rw [Nat.succ_add]
    simp only [block,List.cons_append,List.cons.injEq,true_and]
    simpa only [Nat.succ_eq_add_one,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using ih (s+1)

theorem scan_append' (w : ℕ) (u : Aff) (xs ys : List ℕ) :
    scan w u (xs++ys) = scan w (scan w u xs) ys := by
  induction xs generalizing u with
  | nil => rfl
  | cons p ps ih => exact ih _

theorem initial_add (s h w : ℕ) (hs : 1 ≤ s) :
    initial (s+h) w = scan w (initial s w) (block s h) := by
  unfold initial
  rw [show s+h-1 = (s-1)+h by omega, block_add', scan_append', show 1+(s-1)=s by omega]

theorem mem_block_bounds {s n p : ℕ} (h : p ∈ block s n) :
    ∃ i, s ≤ i ∧ i < s+n ∧ p = primeAt i := by
  induction n generalizing s with
  | zero => simp [block] at h
  | succ n ih =>
    rcases List.mem_cons.mp h with e|hh
    · exact ⟨s, le_rfl, by omega,e⟩
    · obtain ⟨i,hi,hu,eq⟩ := ih hh
      exact ⟨i,by omega,by omega,eq⟩

def below (d : ℕ) := Nat.count Nat.Prime (10^d)

theorem width_in_decade {e p : ℕ} (lo : 10^e ≤ p) (hi : p < 10^(e+1)) : width p = e+1 := by
  have hp : p ≠ 0 := (lt_of_lt_of_le (Nat.pow_pos (by decide : 0 < 10)) lo).ne'
  have h₁ := (Nat.digits_length_le_iff (b:=10) (k:=e+1) (by decide) p).2 hi
  have h₂ := (Nat.lt_digits_length_iff (b:=10) (k:=e) (by decide) p).2 lo
  simp [width,hp]; omega

theorem block_width {e s h : ℕ} (lo : below e ≤ s) (hi : s+h ≤ below (e+1)) :
    ∀ p ∈ block s h, width p = e+1 := by
  intro p hp
  obtain ⟨i,hi',hj,rfl⟩ := mem_block_bounds hp
  exact width_in_decade ((Nat.count_le_iff_le_nth Nat.infinite_setOfPred_prime).1 (lo.trans hi'))
    ((Nat.lt_nth_iff_count_lt Nat.infinite_setOfPred_prime).1 (hj.trans_le hi))

-- Acting on a separator coefficient with a block of a single decimal width.
def gapRun (w e : ℕ) (s : R) (n : ℕ) : R :=
  if sign w * sign e = 1 then s + (n : R)*sign e
  else if Even n then s else -s + sign e

theorem sign_cases' (e : ℕ) : sign e = 1 ∨ sign e = -1 := by
  induction e with
  | zero => simp [sign]
  | succ e ih => rcases ih with h|h <;> change (-1:R)^e = _ at h <;> simp [sign, pow_succ,h]

theorem scan_gap_run {w e : ℕ} {ps : List ℕ} (hw : ∀ p ∈ ps, width p = e) (u : Aff) :
    (scan w u ps).gap = gapRun w e u.gap ps.length := by
  induction ps generalizing u with
  | nil => simp [scan,gapRun]
  | cons p ps ih =>
    have hp := hw p List.mem_cons_self
    rw [scan, ih (fun q hq => hw q (List.mem_cons_of_mem _ hq))]
    rcases sign_cases' w with h|h <;> rcases sign_cases' e with k|k <;>
      by_cases even : Even ps.length <;>
      simp [gapRun, advance,hp,h,k,Nat.even_add_one,even,show (-1:R) ≠ 1 by decide] <;> ring

theorem boundary_transition (e w : ℕ) (hs : 1 ≤ below e) :
    (initial (below (e+1)) w).gap =
      gapRun w (e+1) (initial (below e) w).gap (below (e+1)-below e) := by
  have le : below e ≤ below (e+1) := Nat.count_monotone _ (Nat.pow_le_pow_right (by decide) (by omega))
  have he : below e + (below (e+1)-below e) = below (e+1) := by omega
  have a := initial_add (below e) (below (e+1)-below e) w hs
  rw [he] at a
  rw [a, scan_gap_run (e:=e+1) (block_width (le_refl _) he.le),block_length]

end Firoozbakht
