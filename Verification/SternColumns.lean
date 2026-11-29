import Mathlib.Data.Int.GCD
import Mathlib.Data.List.Range
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Zify
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.ZMod.Basic

/-!
# OEIS A400888: Contents of the quarter-turn corrected Stern vectors associated with the column words of the Gosper-Lafitte triangle

Source: https://oeis.org/A400888
Credit: @dotneet

Let `s(n)` be Stern's diatomic sequence (OEIS A002487), with `s(0) = 0`, `s(1) = 1`,
`s(2m) = s(m)`, and `s(2m + 1) = s(m) + s(m + 1)`.
For each `n ≥ 0`, let `p = s(n)` and `q = s(n + 1)`. By the modular formula of OEIS A000361,
the top-to-bottom filled-empty word `V(n) = (v_0, ..., v_{q-1})` of column `n` of the
Gosper-Lafitte triangle is given for `0 ≤ j < q` by
`v_j = (((j * p - 1) mod q) + 1 - p) mod 2` (using Euclidean remainder modulo `q` in `ℤ`),
with `1` for filled and `0` for empty.

Starting from `(1, 1)` and reading `V(n)` in order, replace `(P, Q)` by `(P + Q, Q)` on `1`
and by `(P, P + Q)` on `0` to obtain the Stern vector `(p_n, q_n)`. Let `f_n` and `e_n` be the
numbers of `1`s and `0`s in `V(n)`. Then
`a(n) = gcd(p_n - e_n, q_n + f_n)` is the content of the quarter-turn corrected vector
`(p_n, q_n) + (-e_n, f_n)`.

Conjecture (OEIS A400888): the sequence `a(n)` is surjective onto the positive integers.
-/

namespace OMA.S_oeis_a400888

/-- Stern's diatomic sequence (OEIS A002487). -/
def stern : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 =>
    if (n + 2) % 2 = 0 then
      stern ((n + 2) / 2)
    else
      stern ((n + 2) / 2) + stern ((n + 2) / 2 + 1)

/-- The top-to-bottom binary column word `V(n)` of column `n` of the Gosper-Lafitte triangle
(OEIS A000361, read in reverse order), where `true` represents `1` (filled) and `false` represents
`0` (empty). -/
def columnWord (n : ℕ) : List Bool :=
  let p : ℤ := stern n
  let q : ℕ := stern (n + 1)
  (List.range q).map fun j =>
    ((((j : ℤ) * p - 1) % (q : ℤ) + 1 - p) % 2) == 1

/-- The Stern vector `(p_n, q_n)` obtained from a binary word by starting at `(1, 1)` and
applying `(P, Q) ↦ (P + Q, Q)` on `true` (`1`) and `(P, Q) ↦ (P, P + Q)` on `false` (`0`). -/
def sternVector (w : List Bool) : ℕ × ℕ :=
  w.foldl (fun pq b => if b then (pq.1 + pq.2, pq.2) else (pq.1, pq.1 + pq.2)) (1, 1)

/-- `a(n) = gcd(p_n - e_n, q_n + f_n)`, the content of the quarter-turn corrected Stern vector
of column `n` (OEIS A400888). -/
def a (n : ℕ) : ℕ :=
  let w := columnWord n
  let pq := sternVector w
  let f := w.count true
  let e := w.count false
  Int.gcd ((pq.1 : ℤ) - (e : ℤ)) ((pq.2 : ℤ) + (f : ℤ))


private def Reach (p q : ℕ) : Prop := ∃ n, 0<n ∧ stern n=p ∧ stern (n+1)=q

private lemma stern_even (n : ℕ) (h : 0<n) : stern (2*n)=stern n := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  rw [show 2*(k+1)=2*k+2 by omega,stern,if_pos (by omega)]
  congr 1 <;> omega

private lemma stern_odd (n : ℕ) (h : 0<n) : stern (2*n+1)=stern n+stern (n+1) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  rw [show 2*(k+1)+1=(2*k+1)+2 by omega,stern,if_neg (by omega)]
  rw [show (2*k+1+2)/2=k+1 by omega]

private lemma reach_left {p q : ℕ} (h : Reach p q) : Reach p (p+q) := by
  obtain ⟨n,hn,rfl,rfl⟩ := h
  exact ⟨2*n,by omega,stern_even n hn,stern_odd n hn⟩

private lemma reach_right {p q : ℕ} (h : Reach p q) : Reach (p+q) q := by
  obtain ⟨n,hn,rfl,rfl⟩ := h
  exact ⟨2*n+1,by omega,stern_odd n hn,by rw [show 2*n+1+1=2*(n+1) by omega,stern_even _ (by omega)]⟩

private lemma reach_right_iter {p q : ℕ} (h : Reach p q) (k : ℕ) : Reach (p+k*q) q := by
  induction k with
  | zero => simpa using h
  | succ k ih => simpa [Nat.succ_mul,Nat.add_assoc] using reach_right ih

private lemma witness_pair (d m : ℕ) (hd : 2≤d) (hm : 2≤m) :
    Reach (3*(d*m-1)-d) (d*m-1) := by
  obtain ⟨e,rfl⟩ := Nat.exists_eq_add_of_le hd
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hm
  have base : Reach 1 1 := ⟨1,by decide,by decide,by decide⟩
  have a : Reach (1+e) 1 := by simpa using reach_right_iter base e
  have b : Reach (1+e) (2+e) := by simpa [Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using reach_left a
  have c := reach_right_iter b k
  have z := reach_right_iter (reach_left c) 2
  convert z using 1 <;> simp [Nat.add_mul,Nat.mul_add,Nat.mul_comm] <;> omega

private def bit (p q : ℕ) (j : ℕ) : Bool :=
  ((((j : ℤ)*(p:ℤ)-1)%(q:ℤ)+1-(p:ℤ))%2)==1

private lemma block_bit (d m i j : ℕ) (hd : 0<d) (hm : 2≤m) (he : Even d)
    (hs : i+d*j+1≤d*m-1) :
    bit (3*(d*m-1)-d) (d*m-1) (i*m+j) = decide (i%2=1) := by
  let q : ℤ := (d:ℤ)*m-1
  have hdm : d≤d*m-1 := by nlinarith [Nat.mul_le_mul_left d hm]
  have hq : 0<q := by dsimp [q];exact_mod_cast (by omega : 1<d*m)
  have hp : d≤3*(d*m-1) := by omega
  have r0 : 0≤q-(i+(d:ℤ)*j+1) := by
    dsimp [q];zify [show 1≤d*m by omega] at hs;linarith
  have rlt : q-(i+(d:ℤ)*j+1)<q := by have := Int.mul_nonneg (Int.natCast_nonneg d) (Int.natCast_nonneg j); omega
  unfold bit
  push_cast [Nat.cast_sub hp,Nat.cast_sub (show 1≤d*m by omega)]
  change (((((i:ℤ)*m+j)*(3*q-d)-1)%q+1-(3*q-d))%2 == 1) = _
  have rewriteArg : ((i:ℤ)*m+j)*(3*q-d)-1 =
      (q-(i+d*j+1))+(3*((i:ℤ)*m+j)-i-1)*q := by dsimp [q];ring
  rw [rewriteArg,Int.add_mul_emod_self_right,Int.emod_eq_of_lt r0 rlt]
  obtain ⟨u,hu⟩ := he
  have ed : (d:ℤ)=2*u := by exact_mod_cast (by omega : d=2*u)
  have v : q-(i+(d:ℤ)*j+1)+1-(3*q-d)= -(i:ℤ)+2*(u-u*j-q) := by rw [ed];ring
  rw [v,Int.add_mul_emod_self_left]
  apply Bool.eq_iff_iff.mpr; simp only [beq_iff_eq,decide_eq_true_eq]
  omega

private def step (s : ℕ × ℕ) (b : Bool) : ℕ × ℕ :=
  if b then (s.1+s.2,s.2) else (s.1,s.1+s.2)

private lemma fold_zeros (k : ℕ) (x y : ℕ) :
    (List.replicate k false).foldl step (x,y)=(x,k*x+y) := by
  induction k generalizing y with
  | zero => simp
  | succ k ih => rw [List.replicate_succ,List.foldl_cons];change _=(x,_)
                 rw [show step (x,y) false=(x,x+y) by rfl,ih];congr 1 <;> ring

private lemma fold_ones (k : ℕ) (x y : ℕ) :
    (List.replicate k true).foldl step (x,y)=(x+k*y,y) := by
  induction k generalizing x with
  | zero => simp
  | succ k ih => rw [List.replicate_succ,List.foldl_cons]
                 rw [show step (x,y) true=(x+y,y) by rfl,ih];congr 1 <;> ring

end OMA.S_oeis_a400888
