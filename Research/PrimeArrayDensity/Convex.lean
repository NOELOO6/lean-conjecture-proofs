module
public import Parity
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351 Finset Filter

theorem col_bound (r : ℕ) : col arr r 0 ≤ 6*r^2+10*r := by
  induction r with
  | zero => simp [col]
  | succ r ih =>
    rw [col_succ]
    by_cases h : 2≤r
    · have hi := cheap (r:=r) (t:=position r 0) h (fun i j _ => admissible i j) le_rfl
      nlinarith
    · interval_cases r <;> rw [Prefix.agrees (h:=by decide)] <;> norm_num [Prefix.tab,Prefix.raw,Prefix.vals,position,col,Finset.sum_range_succ] at * <;> omega

theorem increasing_first {r : ℕ} (rpos : 3≤r) (C : col arr r 0%2=0)
    (next : arr (r+1) 0%2=0) : arr r 0<arr (r+1) 0 := by
  let m := arr (r+1) 0
  have hm : 0<m := (admissible (r+1) 0).1
  have later : position r 0<position (r+1) 0 := before (by omega)
  have fresh := (admissible (r+1) 0).2.1
  have low := col_lower (r:=r) (c:=0) (t:=position r 0) (A:=arr)
    (fun i j _ => admissible i j) (fun i hi => before (by omega))
  have big : 3≤col arr r 0 := by nlinarith
  have comp : ¬(col arr r 0+m).Prime := by
    intro hp
    have h := hp.eq_two_or_odd
    change m%2=0 at next
    omega
  have cand : Eligible arr r 0 m := ⟨hm,fun i j h => fresh _ _ (h.trans later),by omega,
    fun _ => ⟨by change 2≤col arr r 0+m;omega,comp⟩⟩
  exact lt_of_le_of_ne ((least r 0).2 cand) (fresh r 0 later)

theorem convex_witness {m : ℕ} (hm : 0<m) (missing : ∀ r c,arr r c≠m) :
    ∃ q : ℕ→ℕ, StrictMono q ∧ (∀ n, (q n).Prime ∧ q (n+1)-q n<q (n+2)-q (n+1)) ∧
      ∃ N, ∀ n≥N, q n≤45*n^2 := by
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
  refine ⟨q,strictMono_nat_of_lt_succ (fun n => ?_),fun n => ⟨prime n,?_⟩,max (max T m) 1,?_⟩
  · have pos := (admissible (T+n) 0).1
    rw [step];omega
  · have h := increasing_first (r:=T+n) (by dsimp [T];omega) (even n)
      (by simpa only [Nat.add_assoc] using ediff (n+1))
    rw [step (n+1),step n,←Nat.add_assoc T n 1]
    omega
  · intro n hn
    have a : T+n≤2*n := by omega
    have sq := Nat.pow_le_pow_left a 2
    have cb := col_bound (T+n)
    change col arr (T+n) 0+m≤45*n^2
    have nn : n≤n^2 := by nlinarith [Nat.mul_le_mul_left n (show 1≤n by omega)]
    have mn : m≤n := by omega
    nlinarith

/-- Erdős–Graham problem 455 implies the full permutation conjecture A117351. -/
theorem of_erdos455 (grow : ∀ q : ℕ→ℕ, StrictMono q →
    (∀ n, (q n).Prime ∧ q (n+2)-q (n+1)≥q (n+1)-q n) →
    Tendsto (fun n : ℕ => (q n : ℝ)/n^2) atTop atTop) :
    ∀ m : ℕ, 0<m → ∃ i j, arr i j=m := by
  intro m hm
  by_contra! absent
  obtain ⟨q,mono,hq,N,hN⟩ := convex_witness hm absent
  have inf := grow q mono (fun n => ⟨(hq n).1,(hq n).2.le⟩)
  obtain ⟨L,hL⟩ := eventually_atTop.mp (inf.eventually_gt_atTop 45)
  let n := max 1 (max L N)
  have high := hL n (by dsimp [n];omega)
  have low := hN n (by dsimp [n];omega)
  have pos : (0:ℝ)<n := by exact_mod_cast (show 0<n by dsimp [n];omega)
  have high' := (lt_div_iff₀ (sq_pos_of_pos pos)).mp high
  exact (not_lt_of_ge (by exact_mod_cast low : (q n:ℝ)≤45*(n:ℝ)^2)) high'
end PrimeArray
