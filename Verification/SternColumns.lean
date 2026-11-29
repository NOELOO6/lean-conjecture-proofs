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
  have base : Reach 1 1 := ⟨1,by decide,by rw [stern],by change stern (2*1)=1;rw [stern_even 1 (by decide),stern]⟩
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
  have hdm : d≤d*m-1 := by have h := Nat.mul_le_mul_left d hm;omega
  have hq : 0<q := by
    have h : (1:ℤ)<(d:ℤ)*m := by exact_mod_cast (by omega : 1<d*m)
    dsimp [q];omega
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

private def slice (p q start length : ℕ) : List Bool :=
  (List.range' start length).map (bit p q)

private lemma split_slice (p q s k j : ℕ) :
    slice p q s (k+j)=slice p q s k ++ slice p q (s+k) j := by
  unfold slice;rw [← List.range'_append_1,List.map_append]

private lemma constant_slice (d m i length : ℕ) (hd : 0<d) (hm : 2≤m) (he : Even d)
    (bound : ∀ j<length,i+d*j+1≤d*m-1) :
    slice (3*(d*m-1)-d) (d*m-1) (i*m) length=List.replicate length (decide (i%2=1)) := by
  unfold slice
  apply List.eq_replicate_iff.mpr
  refine ⟨by simp,?_⟩
  intro b hb
  obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hb
  obtain ⟨hl,hu⟩ := List.mem_range'_1.mp hs
  have hh := block_bit d m i (s-i*m) hd hm he (bound _ (by omega))
  rwa [Nat.add_sub_of_le hl] at hh

private def word2 (m : ℕ) := List.replicate m false ++ List.replicate (m-1) true

private lemma get_word2 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word2 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 2 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  change (List.range (2*m-1)).map (bit _ _)=_
  rw [List.range_eq_range']
  change slice _ _ 0 (2*m-1)=_
  rw [show (2*m-1)=m+(1*m-1) by omega,split_slice]
  unfold word2
  simp only [List.append_assoc]
  have b0 := constant_slice 2 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 2 m 1 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  simp only [b0,b1]
  <;> rfl

private def word4 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word4 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word4 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 4 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  change (List.range (4*m-1)).map (bit _ _)=_
  rw [List.range_eq_range']
  change slice _ _ 0 (4*m-1)=_
  rw [show (4*m-1)=m+(3*m-1) by omega,split_slice]
  rw [show (3*m-1)=m+(2*m-1) by omega,split_slice]
  rw [show (2*m-1)=m+(1*m-1) by omega,split_slice]
  unfold word4
  simp only [List.append_assoc]
  have b0 := constant_slice 4 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 4 m 1 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  have b2 := constant_slice 4 m 2 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 2*m=0+m+m by omega] at b2
  have b3 := constant_slice 4 m 3 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 3*m=0+m+m+m by omega] at b3
  simp only [b0,b1,b2,b3]
  <;> rfl

private def word6 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word6 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word6 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 6 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  change (List.range (6*m-1)).map (bit _ _)=_
  rw [List.range_eq_range']
  change slice _ _ 0 (6*m-1)=_
  rw [show (6*m-1)=m+(5*m-1) by omega,split_slice]
  rw [show (5*m-1)=m+(4*m-1) by omega,split_slice]
  rw [show (4*m-1)=m+(3*m-1) by omega,split_slice]
  rw [show (3*m-1)=m+(2*m-1) by omega,split_slice]
  rw [show (2*m-1)=m+(1*m-1) by omega,split_slice]
  unfold word6
  simp only [List.append_assoc]
  have b0 := constant_slice 6 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 6 m 1 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  have b2 := constant_slice 6 m 2 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 2*m=0+m+m by omega] at b2
  have b3 := constant_slice 6 m 3 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 3*m=0+m+m+m by omega] at b3
  have b4 := constant_slice 6 m 4 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 4*m=0+m+m+m+m by omega] at b4
  have b5 := constant_slice 6 m 5 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 5*m=0+m+m+m+m+m by omega] at b5
  simp only [b0,b1,b2,b3,b4,b5]
  <;> rfl

private def word8 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word8 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word8 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 8 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  change (List.range (8*m-1)).map (bit _ _)=_
  rw [List.range_eq_range']
  change slice _ _ 0 (8*m-1)=_
  rw [show (8*m-1)=m+(7*m-1) by omega,split_slice]
  rw [show (7*m-1)=m+(6*m-1) by omega,split_slice]
  rw [show (6*m-1)=m+(5*m-1) by omega,split_slice]
  rw [show (5*m-1)=m+(4*m-1) by omega,split_slice]
  rw [show (4*m-1)=m+(3*m-1) by omega,split_slice]
  rw [show (3*m-1)=m+(2*m-1) by omega,split_slice]
  rw [show (2*m-1)=m+(1*m-1) by omega,split_slice]
  unfold word8
  simp only [List.append_assoc]
  have b0 := constant_slice 8 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 8 m 1 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  have b2 := constant_slice 8 m 2 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 2*m=0+m+m by omega] at b2
  have b3 := constant_slice 8 m 3 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 3*m=0+m+m+m by omega] at b3
  have b4 := constant_slice 8 m 4 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 4*m=0+m+m+m+m by omega] at b4
  have b5 := constant_slice 8 m 5 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 5*m=0+m+m+m+m+m by omega] at b5
  have b6 := constant_slice 8 m 6 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 6*m=0+m+m+m+m+m+m by omega] at b6
  have b7 := constant_slice 8 m 7 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 7*m=0+m+m+m+m+m+m+m by omega] at b7
  simp only [b0,b1,b2,b3,b4,b5,b6,b7]
  <;> rfl

private def content (w : List Bool) : ℕ :=
  Int.gcd (((w.foldl step (1,1)).1 : ℤ)-w.count false) (((w.foldl step (1,1)).2 : ℤ)+w.count true)

private lemma content_column (n : ℕ) : a n=content (columnWord n) := rfl
private def A2 {R : Type*} [CommRing R] (z : R) : R := (-1) + (1)*z^1
private def B2 {R : Type*} [CommRing R] (z : R) : R := (2)
private lemma content2 (t : ℕ) : content (word2 (t+1)) =
    (t+1)*Int.gcd (A2 ((t+1:ℕ):ℤ)) (B2 ((t+1:ℕ):ℤ)) := by
  unfold content word2
  simp only [List.foldl_append,List.count_append,List.count_replicate,fold_zeros,fold_ones,
    Nat.add_sub_cancel]
  calc
    _ = Int.gcd (((t+1:ℕ):ℤ)*A2 ((t+1:ℕ):ℤ)) (((t+1:ℕ):ℤ)*B2 ((t+1:ℕ):ℤ)) := by
      congr 1 <;> simp [A2,B2] <;> push_cast <;> ring
    _ = _ := by rw [Int.gcd_mul_left];rfl

private lemma bound2 (z : ℤ) : Int.gcd (A2 z) (B2 z) ∣ 2 := by
  have a := Int.gcd_dvd_left (A2 z) (B2 z)
  have b := Int.gcd_dvd_right (A2 z) (B2 z)
  have c := dvd_add (dvd_mul_of_dvd_right a (0)) (dvd_mul_of_dvd_right b ((1)))
  have e : (0)*A2 z + ((1))*B2 z = 2 := by unfold A2 B2;ring
  rw [e] at c
  exact_mod_cast c
private def A4 {R : Type*} [CommRing R] (z : R) : R := (-2) + (2)*z^1 + (1)*z^3
private def B4 {R : Type*} [CommRing R] (z : R) : R := (4) + (1)*z^1 + (1)*z^2
private lemma content4 (t : ℕ) : content (word4 (t+1)) =
    (t+1)*Int.gcd (A4 ((t+1:ℕ):ℤ)) (B4 ((t+1:ℕ):ℤ)) := by
  unfold content word4
  simp only [List.foldl_append,List.count_append,List.count_replicate,fold_zeros,fold_ones,
    Nat.add_sub_cancel]
  calc
    _ = Int.gcd (((t+1:ℕ):ℤ)*A4 ((t+1:ℕ):ℤ)) (((t+1:ℕ):ℤ)*B4 ((t+1:ℕ):ℤ)) := by
      congr 1 <;> simp [A4,B4] <;> push_cast <;> ring
    _ = _ := by rw [Int.gcd_mul_left];rfl

private lemma bound4 (z : ℤ) : Int.gcd (A4 z) (B4 z) ∣ 10 := by
  have a := Int.gcd_dvd_left (A4 z) (B4 z)
  have b := Int.gcd_dvd_right (A4 z) (B4 z)
  have c := dvd_add (dvd_mul_of_dvd_right a ((3) + (1)*z^1)) (dvd_mul_of_dvd_right b ((4) + (-2)*z^1 + (-1)*z^2))
  have e : ((3) + (1)*z^1)*A4 z + ((4) + (-2)*z^1 + (-1)*z^2)*B4 z = 10 := by unfold A4 B4;ring
  rw [e] at c
  exact_mod_cast c
private def A6 {R : Type*} [CommRing R] (z : R) : R := (-3) + (3)*z^1 + (4)*z^3 + (1)*z^5
private def B6 {R : Type*} [CommRing R] (z : R) : R := (6) + (3)*z^1 + (4)*z^2 + (1)*z^3 + (1)*z^4
private lemma content6 (t : ℕ) : content (word6 (t+1)) =
    (t+1)*Int.gcd (A6 ((t+1:ℕ):ℤ)) (B6 ((t+1:ℕ):ℤ)) := by
  unfold content word6
  simp only [List.foldl_append,List.count_append,List.count_replicate,fold_zeros,fold_ones,
    Nat.add_sub_cancel]
  calc
    _ = Int.gcd (((t+1:ℕ):ℤ)*A6 ((t+1:ℕ):ℤ)) (((t+1:ℕ):ℤ)*B6 ((t+1:ℕ):ℤ)) := by
      congr 1 <;> simp [A6,B6] <;> push_cast <;> ring
    _ = _ := by rw [Int.gcd_mul_left];rfl

private lemma bound6 (z : ℤ) : Int.gcd (A6 z) (B6 z) ∣ 30 := by
  have a := Int.gcd_dvd_left (A6 z) (B6 z)
  have b := Int.gcd_dvd_right (A6 z) (B6 z)
  have c := dvd_add (dvd_mul_of_dvd_right a ((8) + (7)*z^1 + (4)*z^2 + (2)*z^3)) (dvd_mul_of_dvd_right b ((9) + (-5)*z^1 + (-5)*z^2 + (-2)*z^3 + (-2)*z^4))
  have e : ((8) + (7)*z^1 + (4)*z^2 + (2)*z^3)*A6 z + ((9) + (-5)*z^1 + (-5)*z^2 + (-2)*z^3 + (-2)*z^4)*B6 z = 30 := by unfold A6 B6;ring
  rw [e] at c
  exact_mod_cast c
private def A8 {R : Type*} [CommRing R] (z : R) : R := (-4) + (4)*z^1 + (10)*z^3 + (6)*z^5 + (1)*z^7
private def B8 {R : Type*} [CommRing R] (z : R) : R := (8) + (6)*z^1 + (10)*z^2 + (5)*z^3 + (6)*z^4 + (1)*z^5 + (1)*z^6
private lemma content8 (t : ℕ) : content (word8 (t+1)) =
    (t+1)*Int.gcd (A8 ((t+1:ℕ):ℤ)) (B8 ((t+1:ℕ):ℤ)) := by
  unfold content word8
  simp only [List.foldl_append,List.count_append,List.count_replicate,fold_zeros,fold_ones,
    Nat.add_sub_cancel]
  calc
    _ = Int.gcd (((t+1:ℕ):ℤ)*A8 ((t+1:ℕ):ℤ)) (((t+1:ℕ):ℤ)*B8 ((t+1:ℕ):ℤ)) := by
      congr 1 <;> simp [A8,B8] <;> push_cast <;> ring
    _ = _ := by rw [Int.gcd_mul_left];rfl

private lemma bound8 (z : ℤ) : Int.gcd (A8 z) (B8 z) ∣ 1084 := by
  have a := Int.gcd_dvd_left (A8 z) (B8 z)
  have b := Int.gcd_dvd_right (A8 z) (B8 z)
  have c := dvd_add (dvd_mul_of_dvd_right a ((237) + (330)*z^1 + (317)*z^2 + (251)*z^3 + (80)*z^4 + (48)*z^5)) (dvd_mul_of_dvd_right b ((254) + (-144)*z^1 + (-216)*z^2 + (-146)*z^3 + (-219)*z^4 + (-32)*z^5 + (-48)*z^6))
  have e : ((237) + (330)*z^1 + (317)*z^2 + (251)*z^3 + (80)*z^4 + (48)*z^5)*A8 z + ((254) + (-144)*z^1 + (-216)*z^2 + (-146)*z^3 + (-219)*z^4 + (-32)*z^5 + (-48)*z^6)*B8 z = 1084 := by unfold A8 B8;ring
  rw [e] at c
  exact_mod_cast c

end OMA.S_oeis_a400888
