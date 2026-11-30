module
public import Window
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351
theorem quadratic_upper (k : ℕ) : ∃ R D,∀ n≥R,
    (2*k)*col arr n 0≤(2*k+1)*n^2+D := by
  obtain ⟨R,hR⟩ := first_column_rate k
  refine ⟨R,2*k*col arr R 0,?_⟩
  intro n hn
  induction n,hn using Nat.le_induction with
  | base => omega
  | succ n hn ih =>
    have e := hR n hn
    rw [col_succ]
    nlinarith

/-- In any counterexample, the associated strictly convex prime sequence has q(n)/n² → 1. -/
theorem sharp_witness {m : ℕ} (hm : 0<m) (missing : ∀ r c, arr r c≠m) :
    ∃ q : ℕ→ℕ, StrictMono q ∧ (∀ n, (q n).Prime ∧ q (n+1)-q n<q (n+2)-q (n+1)) ∧
    ∀ k : ℕ, ∃ L,∀ n≥L, k*n^2≤(k+1)*q n ∧ k*q n≤(k+1)*n^2 := by
  obtain ⟨R,hR⟩ := shifted_primes hm missing
  let T := max R 3
  let q := fun n => col arr (T+n) 0+m
  have odd : m%2=1 := by
    by_contra! bad
    obtain ⟨i,j,e⟩ := all_even m hm (by omega)
    exact missing i j e
  have prime (n : ℕ) := (hR (T+n) (by dsimp [T];omega)).1
  have even (n : ℕ) : col arr (T+n) 0%2=0 := by
    have big := (hR (T+n) (by dsimp [T];omega)).2
    have := (prime n).eq_two_or_odd
    omega
  have ediff (n : ℕ) : arr (T+n) 0%2=0 := by
    have b := even (n+1)
    rw [←Nat.add_assoc,col_succ] at b
    have := even n
    omega
  have step (n : ℕ) : q (n+1)=q n+arr (T+n) 0 := by
    dsimp [q]
    rw [←Nat.add_assoc,col_succ];omega
  have dstep (n : ℕ) : arr (T+n) 0+2≤arr (T+(n+1)) 0 := by
    have h := increasing_first (r:=T+n) (by dsimp [T];omega) (even n)
      (by simpa only [Nat.add_assoc] using ediff (n+1))
    rw [Nat.add_assoc] at h
    have := ediff n
    have := ediff (n+1)
    omega
  have dlow (n : ℕ) : 2*n≤arr (T+n) 0 := by
    induction n with
    | zero => omega
    | succ n ih => have := dstep n;omega
  have qlow (n : ℕ) : n^2≤q n+n := by
    induction n with
    | zero => simp
    | succ n ih => rw [step];nlinarith [dlow n]
  refine ⟨q,strictMono_nat_of_lt_succ (fun n => ?_),fun n => ⟨prime n,?_⟩,?_⟩
  · have pos := (admissible (T+n) 0).1
    rw [step];omega
  · rw [step (n+1),step n]
    have := dstep n
    omega
  · intro k
    obtain ⟨K,D,h⟩ := quadratic_upper k
    let a := 2*(2*k+1)*T
    let b := (2*k+1)*T^2+D+2*k*m
    refine ⟨max (max (max K (k+1)) (2*a)) (2*b+1),fun n hn => ?_⟩
    have kn : k+1≤n := by omega
    have an : 2*a≤n := by omega
    have bn : 2*b≤n := by omega
    have npos : 1≤n := by omega
    have n2 : n≤n^2 := by nlinarith [Nat.mul_le_mul_left n npos]
    have upper := h (T+n) (by omega)
    have alow := Nat.mul_le_mul_right n an
    have bl : 2*b≤n^2 := bn.trans n2
    have absorb : a*n+b≤n^2 := by nlinarith
    have kk := Nat.mul_le_mul_right n kn
    have low := Nat.mul_le_mul_left (k+1) (qlow n)
    constructor
    · nlinarith
    · dsimp [q,a,b] at absorb ⊢
      nlinarith
end PrimeArray
