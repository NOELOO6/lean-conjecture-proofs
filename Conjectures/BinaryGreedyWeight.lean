module

public import Mathlib.Data.Nat.Digits.Lemmas
public import Mathlib.Tactic

/-! # Binary weights and the greedy sequence of Sycamore

The sequence definitions follow Sudharsan Rajendiran’s LeftToSolve #58006.
-/

@[expose] public section
namespace Conjectures.BinaryGreedy

/-- The binary weight (number of 1 bits). -/
def wt (v : ℕ) : ℕ := (Nat.digits 2 v).sum

open Classical in
/-- The term at index `n`, given the earlier terms `l`. -/
noncomputable def next (n : ℕ) (l : List ℕ) : ℕ :=
  if ∃ k : ℕ, n = 2 ^ k then n
  else sInf {v | v ∉ l ∧ v ≠ n ∧ wt v = wt n ∧ 1 < Nat.gcd n v}

/-- `terms k = [a k, ..., a 1]`, newest first. -/
noncomputable def terms : ℕ → List ℕ
  | 0 => []
  | k + 1 => next (k + 1) (terms k) :: terms k

/-- A380739(n) for `n ≥ 1`. -/
noncomputable def a (n : ℕ) : ℕ := (terms n).headD 0

def PowTwo (n : ℕ) := ∃ k : ℕ, n=2^k

theorem wt_double (n : ℕ) : wt (2*n)=wt n := by
  rcases eq_or_ne n 0 with rfl|hn
  · rfl
  · simp [wt,Nat.digits_base_mul (b:=2) (by decide) (Nat.pos_of_ne_zero hn)]

theorem wt_odd (n : ℕ) : wt (2*n+1)=wt n+1 := by
  unfold wt
  rw [add_comm (2*n) 1,Nat.digits_add 2 (by decide)]
  all_goals simp <;> omega

theorem wt_shift (t n : ℕ) : wt (2^t*n)=wt n := by
  induction t with
  | zero => simp
  | succ t ih => rw [pow_succ',mul_assoc,wt_double,ih]

theorem wt_pos {n : ℕ} (hn : 0 < n) : 0 < wt n := by
  induction n using Nat.binaryRec' with
  | zero => omega
  | bit b k hn' ih =>
    cases b
    · change 0 < wt (2*k)
      rw [wt_double]
      exact ih (by change 0 < 2*k at hn;omega)
    · change 0 < wt (2*k+1)
      rw [wt_odd];omega

theorem power_iff (n : ℕ) : PowTwo n ↔ wt n=1 := by
  constructor
  · rintro ⟨k,rfl⟩
    simpa only [mul_one,show wt 1=1 by decide] using wt_shift k 1
  · induction n using Nat.binaryRec' with
    | zero => intro h; contradiction
    | bit b k hn ih =>
      cases b
      · change wt (2*k)=1 → _
        rw [wt_double]
        rintro hk
        obtain ⟨t,e⟩:=ih hk
        exact ⟨t+1,by change 2*k=_;rw [e,pow_succ']⟩
      · change wt (2*k+1)=1 → _
        rw [wt_odd]
        intro h
        have eq : k=0 := by
          by_contra ne
          have := wt_pos (Nat.pos_of_ne_zero ne)
          omega
        exact ⟨0,by subst k;rfl⟩

theorem a_succ (k : ℕ) : a (k+1)=next (k+1) (terms k) := rfl

theorem mem_terms {k v : ℕ} : v∈terms k ↔ ∃ i, 0 < i ∧ i ≤ k ∧ a i=v := by
  induction k with
  | zero => simp [terms]
  | succ k ih =>
    rw [terms,List.mem_cons,← a_succ,ih]
    constructor
    · rintro (e|⟨i,hi,hle,e⟩)
      · exact ⟨k+1,by omega,by omega,e.symm⟩
      · exact ⟨i,hi,by omega,e⟩
    · rintro ⟨i,hi,h,e⟩
      rcases lt_or_eq_of_le h with lt|rfl
      · exact Or.inr ⟨i,hi,by omega,e⟩
      · exact Or.inl e.symm

theorem specs {k : ℕ} (hp : ¬ PowTwo (k+1)) :
    let n:=k+1
    a n ∉ terms k ∧ a n ≠ n ∧ wt (a n)=wt n ∧ 1 < Nat.gcd n (a n) := by
  classical
  let n:=k+1
  let B:=(terms k).sum+n+1
  let v:=2^B*n
  have grow : B < v := lt_of_lt_of_le (Nat.lt_two_pow_self) (Nat.le_mul_of_pos_right _ (by dsimp [n];omega))
  have fresh : v∉terms k := by
    intro h
    have := List.le_sum_of_mem h
    dsimp [B] at grow
    omega
  have ne : v≠n := by dsimp [B] at grow;omega
  have hn : 1 < n := by
    by_contra! le
    have eq : n=1 := by dsimp [n] at *;omega
    exact hp ⟨0,eq⟩
  have div : n∣v := ⟨2^B,Nat.mul_comm _ _⟩
  have ex : ∃ v, v∉terms k ∧ v≠n ∧ wt v=wt n ∧ 1 < Nat.gcd n v :=
    ⟨v,fresh,ne,wt_shift _ _,by rwa [Nat.gcd_eq_left div]⟩
  change _ ∉ _ ∧ _ ≠ _ ∧ _ = _ ∧ _ < _
  unfold PowTwo at hp
  simp only [a_succ,next,if_neg hp]
  exact Nat.sInf_mem ex

theorem fixed_power {k : ℕ} (h : PowTwo (k+1)) : a (k+1)=k+1 := by
  unfold PowTwo at h
  rw [a_succ,next,if_pos h]

end Conjectures.BinaryGreedy
