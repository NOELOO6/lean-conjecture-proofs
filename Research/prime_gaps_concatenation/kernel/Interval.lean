import Pratt
import Mathlib.FieldTheory.Finite.Basic
import Boundary

namespace FiroozCert

def wheel : ℕ := 6469693230

def fermat (a p : ℕ) := modPower a (p-1) p

theorem fermat_sound {p a : ℕ} (hp : p.Prime) (ha : 0 < a) (hlt : a < p) : fermat a p = 1 := by
  haveI : Fact p.Prime := ⟨hp⟩
  have na : (a : ZMod p) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]
    exact Nat.not_dvd_of_pos_of_lt ha hlt
  have eq : (modPower a (p-1) p : ZMod p) = (1:ℕ) := by
    rw [cast_modPower, ZMod.pow_card_sub_one_eq_one na, Nat.cast_one]
  have hm := (ZMod.natCast_eq_natCast_iff _ _ _).mp eq
  simpa only [fermat, Nat.ModEq, Nat.mod_eq_of_lt (modPower_lt _ _ _ hp.pos),
    Nat.mod_eq_of_lt hp.one_lt] using hm

def composite (n : ℕ) : Bool :=
  n.gcd wheel != 1 || fermat 2 n != 1 || fermat 3 n != 1 || fermat 5 n != 1

theorem composite_sound {n : ℕ} (hn : wheel < n) (h : composite n = true) : ¬ n.Prime := by
  intro hp
  have hcop := hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt (by decide : 0 < wheel) hn)
  have h5 : 5 < n := lt_trans (by decide : 5 < wheel) hn
  simp [composite, show n.gcd wheel = 1 from hcop, fermat_sound hp (a:=2) (by decide) (by omega),
    fermat_sound hp (a:=3) (by decide) (by omega),fermat_sound hp (a:=5) (by decide) h5] at h

def clear (lo : ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => composite (lo+k) && clear lo k

theorem clear_sound {lo k : ℕ} (hl : wheel < lo) (h : clear lo k = true) :
    ∀ x, lo ≤ x → x < lo+k → ¬x.Prime := by
  induction k with
  | zero => omega
  | succ k ih =>
    simp only [clear,Bool.and_eq_true] at h
    intro x h₁ h₂
    by_cases eq : x=lo+k
    · subst x; exact composite_sound (by omega) h.1
    · exact ih h.2 x h₁ (by omega)

/-- Prime enumeration without relying on reducibility of `Nat.nth`. -/
def psFrom : ℕ → ℕ → List ℕ
  | _,0 => []
  | lo,k+1 => if lo.Prime then lo :: psFrom (lo+1) k else psFrom (lo+1) k

theorem psFrom_add (lo k h : ℕ) : psFrom lo (k+h) = psFrom lo k ++ psFrom (lo+k) h := by
  induction k generalizing lo with
  | zero => simp [psFrom]
  | succ k ih =>
    rw [Nat.succ_add]
    simp only [psFrom,ih]
    by_cases hp : lo.Prime <;> simp [hp, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem psFrom_empty {lo k : ℕ} (h : ∀ x, lo ≤ x → x < lo+k → ¬ x.Prime) : psFrom lo k = [] := by
  induction k generalizing lo with
  | zero => rfl
  | succ k ih =>
    rw [psFrom, if_neg (h lo le_rfl (by omega))]
    exact ih (fun x hl hu => h x (by omega) (by omega))

theorem actual_block (lo n : ℕ) :
    Firoozbakht.block (Nat.count Nat.Prime lo) (psFrom lo n).length = psFrom lo n := by
  induction n generalizing lo with
  | zero => rfl
  | succ n ih =>
    have step := ih (lo+1)
    rw [Nat.count_succ] at step
    by_cases hp : lo.Prime
    · simpa only [psFrom,if_pos hp,List.length_cons,Firoozbakht.block,Nat.nth_count hp,
        Firoozbakht.primeAt] using congrArg (lo :: ·) (show
          Firoozbakht.block (Nat.count Nat.Prime lo+1) (psFrom (lo+1) n).length = psFrom (lo+1) n
          by simpa [hp] using step)
    · simpa only [psFrom,if_neg hp, Nat.add_zero] using (show
          Firoozbakht.block (Nat.count Nat.Prime lo) (psFrom (lo+1) n).length = psFrom (lo+1) n
          by simpa [hp] using step)
end FiroozCert
