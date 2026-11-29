module

public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Tactic

/-! # Indexing the variable-length rows of the mergesort ruler

Row j, numbered from one, lists the exponents 0 through the
2-adic valuation of j. These are the sizes of the successive merges
forced on insertion of item j, with a singleton counted first.
-/

@[expose] public section
namespace Conjectures.GreedyGray
noncomputable section

def level (j : ℕ) := j.factorization 2
def start : ℕ → ℕ
  | 0 => 0
  | r+1 => start r+level (r+1)+1
theorem start_strict : StrictMono start := strictMono_nat_of_lt_succ fun r => by rw [start];omega
theorem start_ge (r : ℕ) : r≤start r := by
  induction r with
  | zero => simp [start]
  | succ r ih => rw [start];omega

theorem next_exists (n : ℕ) : ∃ r,n<start (r+1) :=
  ⟨n,by have :=start_ge (n+1);omega⟩

def row (n : ℕ) := Nat.find (next_exists n)
def button (n : ℕ) := n-start (row n)
def vertex (n : ℕ) := row n+1-2^button n

theorem in_row (n : ℕ) : start (row n)≤n ∧ n<start (row n+1) := by
  refine ⟨?_,Nat.find_spec (next_exists n)⟩
  cases h : row n with
  | zero => simp [start]
  | succ r =>
    have e : r<row n := by omega
    exact Nat.le_of_not_gt (Nat.find_min (next_exists n) e)

theorem row_at {n r : ℕ} (lo : start r≤n) (hi : n<start (r+1)) : row n=r := by
  have h:=in_row n
  apply le_antisymm
  · exact Nat.find_min' (next_exists n) hi
  · by_contra! bad
    have :=start_strict.monotone (show row n+1≤r by omega)
    omega

theorem button_le (n : ℕ) : button n≤level (row n+1) := by
  obtain ⟨a,b⟩:=in_row n
  rw [start] at b
  unfold button
  omega

theorem event_dvd (n : ℕ) : 2^button n∣row n+1 :=
  (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.succ_ne_zero _)).mpr (button_le n)

theorem event_pow_le (n : ℕ) : 2^button n≤row n+1 :=
  Nat.le_of_dvd (Nat.succ_pos _) (event_dvd n)

theorem event_sum (n : ℕ) : vertex n+2^button n=row n+1 := by
  have :=event_pow_le n;unfold vertex;omega

theorem event_vertex_dvd (n : ℕ) : 2^button n∣vertex n := by
  rw [vertex];exact Nat.dvd_sub (event_dvd n) (dvd_refl _)

theorem earlier_row {u n : ℕ} (h : row u<row n) : u<n := by
  have a:=in_row u;have b:=in_row n
  have := start_strict.monotone (show row u+1≤row n by omega)
  omega

theorem event_at {j k : ℕ} (hj : 0<j) (hk : 2^k∣j) :
    ∃ n,row n+1=j ∧ button n=k ∧ vertex n=j-2^k := by
  let r:=j-1
  have e : r+1=j := by dsimp [r];omega
  have lim : k≤level j := (Nat.prime_two.pow_dvd_iff_le_factorization hj.ne').mp hk
  let n:= start r+k
  have h : row n=r := row_at (by dsimp [n];omega) (by rw [start,e];dsimp [n];omega)
  have b : button n=k := by simp [button,h,n]
  exact ⟨n,h ▸ e,b,by rw [vertex,h,e,b]⟩

theorem button_prior (n b : ℕ) :
    (∃ u,u<n ∧ vertex u=vertex n ∧ button u=b) ↔ b<button n := by
  constructor
  · rintro ⟨u,hu,hv,hb⟩
    have a:=event_sum u;rw [hv,hb] at a
    have c:=event_sum n
    by_contra! h
    by_cases eq : b=button n
    · have r : row u=row n := by rw [eq] at a;omega
      have su:=in_row u;have sn:=in_row n
      unfold button at hb eq
      rw [r] at hb su;omega
    · have lt : 2^button n<2^b := Nat.pow_lt_pow_right (by decide) (by omega)
      have := earlier_row (u:=n) (n:=u) (by omega)
      omega
  · intro lt
    let j:=vertex n+2^b
    have small : 2^b∣vertex n := (pow_dvd_pow 2 lt.le).trans (event_vertex_dvd n)
    obtain ⟨u,hr,hb,hv⟩:=event_at (j:=j) (k:=b) (by dsimp [j];positivity)
      (dvd_add small (dvd_refl _))
    have a:=event_sum n
    have ls : 2^b<2^button n := Nat.pow_lt_pow_right (by decide) lt
    refine ⟨u,earlier_row (by dsimp [j] at hr;omega),?_,hb⟩
    simpa [j] using hv

end
end Conjectures.GreedyGray
