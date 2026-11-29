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

private lemma split_at (p q start total left right : ℕ) (e : total=left+right) :
    slice p q start total = slice p q start left ++ slice p q (start+left) right := by
  rw [e,split_slice]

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

/-- Alternating runs of length m, with a final run of length m-1. The index
counts the number of complete pairs before the last pair. -/
private def alternatingRuns (m : ℕ) : ℕ → List Bool
  | 0 => List.replicate m false ++ List.replicate (m-1) true
  | h+1 => List.replicate m false ++ (List.replicate m true ++ alternatingRuns m h)

private lemma even_slice_tail (m : ℕ) (hm : 2≤m) (k i d : ℕ)
    (hd : d=2*(i+k+1)) :
    slice (3*(d*m-1)-d) (d*m-1) (2*i*m) (2*(k+1)*m-1)=alternatingRuns m k := by
  induction k generalizing i with
  | zero =>
    have pos : 0<d := by omega
    have even : Even d := ⟨d/2,by omega⟩
    have zeros := constant_slice d m (2*i) m pos hm even (by
      intro j hj
      have b := Nat.mul_le_mul_left d (by omega : j+1≤m)
      rw [Nat.mul_succ] at b
      omega)
    have ones := constant_slice d m (2*i+1) (m-1) pos hm even (by
      intro j hj
      have b := Nat.mul_le_mul_left d (by omega : j+2≤m)
      rw [Nat.mul_add,Nat.mul_two] at b
      omega)
    have eo : decide ((2*i+1)%2=1)=true := by simp <;> omega
    have ez : decide ((2*i)%2=1)=false := by simp <;> omega
    rw [show 2*(0+1)*m-1=m+(m-1) by omega,split_slice]
    rw [show 2*i*m+m=(2*i+1)*m by ring]
    simpa [alternatingRuns,eo,ez] using congrArg₂ List.append zeros ones
  | succ k ih =>
    have pos : 0<d := by omega
    have even : Even d := ⟨d/2,by omega⟩
    have zeros := constant_slice d m (2*i) m pos hm even (by
      intro j hj
      have b := Nat.mul_le_mul_left d (by omega : j+1≤m)
      rw [Nat.mul_succ] at b
      omega)
    have ones := constant_slice d m (2*i+1) m pos hm even (by
      intro j hj
      have b := Nat.mul_le_mul_left d (by omega : j+1≤m)
      rw [Nat.mul_succ] at b
      omega)
    have eo : decide ((2*i+1)%2=1)=true := by simp <;> omega
    have ez : decide ((2*i)%2=1)=false := by simp <;> omega
    have id : 2*(k+1+1)*m-1=m+(m+(2*(k+1)*m-1)) := by
      have eq : 2*(k+1+1)*m=2*(k+1)*m+2*m := by ring
      have lb := Nat.mul_le_mul_right m (by omega : 1≤2*(k+1))
      simp only [one_mul] at lb
      omega
    rw [id,split_slice,split_slice _ _ _ m (2*(k+1)*m-1)]
    rw [show 2*i*m+m=(2*i+1)*m by ring,show (2*i+1)*m+m=2*(i+1)*m by ring]
    have tail := ih (i+1) (by omega)
    simpa [alternatingRuns,eo,ez] using congrArg₂ List.append zeros (congrArg₂ List.append ones tail)

private theorem get_alternating (m h : ℕ) (hm : 2≤m) :
    ∃ n,columnWord n=alternatingRuns m h := by
  let d := 2*(h+1)
  obtain ⟨n,_,hp,hq⟩ := witness_pair d m (by dsimp [d];omega) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  simp only [bind_pure_comp]
  change @List.map ℤ Bool _ (@List.map ℕ ℤ (fun k : ℕ => (k:ℤ)) (List.range (d*m-1)))=_
  rw [List.map_map]
  change @List.map ℕ Bool (bit (3*(d*m-1)-d) (d*m-1)) (List.range (d*m-1))=_
  rw [List.range_eq_range']
  change slice _ _ 0 (d*m-1)=_
  simpa [d] using even_slice_tail m hm h 0 d (by dsimp [d];omega)
#print axioms get_alternating

private def word2 (m : ℕ) := List.replicate m false ++ List.replicate (m-1) true

private lemma get_word2 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word2 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 2 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  simp only [bind_pure_comp]
  change @List.map ℤ Bool _ (@List.map ℕ ℤ (fun k : ℕ => (k:ℤ)) (List.range (2*m-1)))=_
  rw [List.map_map]
  change @List.map ℕ Bool (bit (3*(2*m-1)-2) (2*m-1)) (List.range (2*m-1))=_
  rw [List.range_eq_range']
  change slice _ _ 0 (2*m-1)=_
  rw [split_at _ _ _ (2*m-1) m (1*m-1) (by omega)]
  unfold word2
  try simp only [List.append_assoc]
  have b0 := constant_slice 2 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 2 m 1 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  simp only [one_mul,b0,b1]
  <;> rfl

private def word4 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word4 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word4 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 4 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  simp only [bind_pure_comp]
  change @List.map ℤ Bool _ (@List.map ℕ ℤ (fun k : ℕ => (k:ℤ)) (List.range (4*m-1)))=_
  rw [List.map_map]
  change @List.map ℕ Bool (bit (3*(4*m-1)-4) (4*m-1)) (List.range (4*m-1))=_
  rw [List.range_eq_range']
  change slice _ _ 0 (4*m-1)=_
  rw [split_at _ _ _ (4*m-1) m (3*m-1) (by omega)]
  rw [split_at _ _ _ (3*m-1) m (2*m-1) (by omega)]
  rw [split_at _ _ _ (2*m-1) m (1*m-1) (by omega)]
  unfold word4
  try simp only [List.append_assoc]
  have b0 := constant_slice 4 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 4 m 1 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  have b2 := constant_slice 4 m 2 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 2*m=0+m+m by omega] at b2
  have b3 := constant_slice 4 m 3 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 3*m=0+m+m+m by omega] at b3
  simp only [one_mul,b0,b1,b2,b3]
  <;> rfl

private def word6 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word6 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word6 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 6 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  simp only [bind_pure_comp]
  change @List.map ℤ Bool _ (@List.map ℕ ℤ (fun k : ℕ => (k:ℤ)) (List.range (6*m-1)))=_
  rw [List.map_map]
  change @List.map ℕ Bool (bit (3*(6*m-1)-6) (6*m-1)) (List.range (6*m-1))=_
  rw [List.range_eq_range']
  change slice _ _ 0 (6*m-1)=_
  rw [split_at _ _ _ (6*m-1) m (5*m-1) (by omega)]
  rw [split_at _ _ _ (5*m-1) m (4*m-1) (by omega)]
  rw [split_at _ _ _ (4*m-1) m (3*m-1) (by omega)]
  rw [split_at _ _ _ (3*m-1) m (2*m-1) (by omega)]
  rw [split_at _ _ _ (2*m-1) m (1*m-1) (by omega)]
  unfold word6
  try simp only [List.append_assoc]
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
  simp only [one_mul,b0,b1,b2,b3,b4,b5]
  <;> rfl

private def word8 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word8 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word8 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 8 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  simp only [bind_pure_comp]
  change @List.map ℤ Bool _ (@List.map ℕ ℤ (fun k : ℕ => (k:ℤ)) (List.range (8*m-1)))=_
  rw [List.map_map]
  change @List.map ℕ Bool (bit (3*(8*m-1)-8) (8*m-1)) (List.range (8*m-1))=_
  rw [List.range_eq_range']
  change slice _ _ 0 (8*m-1)=_
  rw [split_at _ _ _ (8*m-1) m (7*m-1) (by omega)]
  rw [split_at _ _ _ (7*m-1) m (6*m-1) (by omega)]
  rw [split_at _ _ _ (6*m-1) m (5*m-1) (by omega)]
  rw [split_at _ _ _ (5*m-1) m (4*m-1) (by omega)]
  rw [split_at _ _ _ (4*m-1) m (3*m-1) (by omega)]
  rw [split_at _ _ _ (3*m-1) m (2*m-1) (by omega)]
  rw [split_at _ _ _ (2*m-1) m (1*m-1) (by omega)]
  unfold word8
  try simp only [List.append_assoc]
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
  simp only [one_mul,b0,b1,b2,b3,b4,b5,b6,b7]
  <;> rfl

private def word10 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word10 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word10 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 10 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  simp only [bind_pure_comp]
  change @List.map ℤ Bool _ (@List.map ℕ ℤ (fun k : ℕ => (k:ℤ)) (List.range (10*m-1)))=_
  rw [List.map_map]
  change @List.map ℕ Bool (bit (3*(10*m-1)-10) (10*m-1)) (List.range (10*m-1))=_
  rw [List.range_eq_range']
  change slice _ _ 0 (10*m-1)=_
  rw [split_at _ _ _ (10*m-1) m (9*m-1) (by omega)]
  rw [split_at _ _ _ (9*m-1) m (8*m-1) (by omega)]
  rw [split_at _ _ _ (8*m-1) m (7*m-1) (by omega)]
  rw [split_at _ _ _ (7*m-1) m (6*m-1) (by omega)]
  rw [split_at _ _ _ (6*m-1) m (5*m-1) (by omega)]
  rw [split_at _ _ _ (5*m-1) m (4*m-1) (by omega)]
  rw [split_at _ _ _ (4*m-1) m (3*m-1) (by omega)]
  rw [split_at _ _ _ (3*m-1) m (2*m-1) (by omega)]
  rw [split_at _ _ _ (2*m-1) m (1*m-1) (by omega)]
  unfold word10
  try simp only [List.append_assoc]
  have b0 := constant_slice 10 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 10 m 1 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  have b2 := constant_slice 10 m 2 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 2*m=0+m+m by omega] at b2
  have b3 := constant_slice 10 m 3 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 3*m=0+m+m+m by omega] at b3
  have b4 := constant_slice 10 m 4 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 4*m=0+m+m+m+m by omega] at b4
  have b5 := constant_slice 10 m 5 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 5*m=0+m+m+m+m+m by omega] at b5
  have b6 := constant_slice 10 m 6 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 6*m=0+m+m+m+m+m+m by omega] at b6
  have b7 := constant_slice 10 m 7 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 7*m=0+m+m+m+m+m+m+m by omega] at b7
  have b8 := constant_slice 10 m 8 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 8*m=0+m+m+m+m+m+m+m+m by omega] at b8
  have b9 := constant_slice 10 m 9 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 9*m=0+m+m+m+m+m+m+m+m+m by omega] at b9
  simp only [one_mul,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9]
  <;> rfl

private def word16 (m : ℕ) := List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate m true ++ List.replicate m false ++ List.replicate (m-1) true

private lemma get_word16 (m : ℕ) (hm : 2≤m) : ∃ n,columnWord n=word16 m := by
  obtain ⟨n,_,hp,hq⟩ := witness_pair 16 m (by decide) hm
  refine ⟨n,?_⟩
  unfold columnWord;rw [hp,hq]
  simp only [bind_pure_comp]
  change @List.map ℤ Bool _ (@List.map ℕ ℤ (fun k : ℕ => (k:ℤ)) (List.range (16*m-1)))=_
  rw [List.map_map]
  change @List.map ℕ Bool (bit (3*(16*m-1)-16) (16*m-1)) (List.range (16*m-1))=_
  rw [List.range_eq_range']
  change slice _ _ 0 (16*m-1)=_
  rw [split_at _ _ _ (16*m-1) m (15*m-1) (by omega)]
  rw [split_at _ _ _ (15*m-1) m (14*m-1) (by omega)]
  rw [split_at _ _ _ (14*m-1) m (13*m-1) (by omega)]
  rw [split_at _ _ _ (13*m-1) m (12*m-1) (by omega)]
  rw [split_at _ _ _ (12*m-1) m (11*m-1) (by omega)]
  rw [split_at _ _ _ (11*m-1) m (10*m-1) (by omega)]
  rw [split_at _ _ _ (10*m-1) m (9*m-1) (by omega)]
  rw [split_at _ _ _ (9*m-1) m (8*m-1) (by omega)]
  rw [split_at _ _ _ (8*m-1) m (7*m-1) (by omega)]
  rw [split_at _ _ _ (7*m-1) m (6*m-1) (by omega)]
  rw [split_at _ _ _ (6*m-1) m (5*m-1) (by omega)]
  rw [split_at _ _ _ (5*m-1) m (4*m-1) (by omega)]
  rw [split_at _ _ _ (4*m-1) m (3*m-1) (by omega)]
  rw [split_at _ _ _ (3*m-1) m (2*m-1) (by omega)]
  rw [split_at _ _ _ (2*m-1) m (1*m-1) (by omega)]
  unfold word16
  try simp only [List.append_assoc]
  have b0 := constant_slice 16 m 0 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 0*m=0 by omega] at b0
  have b1 := constant_slice 16 m 1 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 1*m=0+m by omega] at b1
  have b2 := constant_slice 16 m 2 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 2*m=0+m+m by omega] at b2
  have b3 := constant_slice 16 m 3 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 3*m=0+m+m+m by omega] at b3
  have b4 := constant_slice 16 m 4 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 4*m=0+m+m+m+m by omega] at b4
  have b5 := constant_slice 16 m 5 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 5*m=0+m+m+m+m+m by omega] at b5
  have b6 := constant_slice 16 m 6 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 6*m=0+m+m+m+m+m+m by omega] at b6
  have b7 := constant_slice 16 m 7 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 7*m=0+m+m+m+m+m+m+m by omega] at b7
  have b8 := constant_slice 16 m 8 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 8*m=0+m+m+m+m+m+m+m+m by omega] at b8
  have b9 := constant_slice 16 m 9 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 9*m=0+m+m+m+m+m+m+m+m+m by omega] at b9
  have b10 := constant_slice 16 m 10 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 10*m=0+m+m+m+m+m+m+m+m+m+m by omega] at b10
  have b11 := constant_slice 16 m 11 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 11*m=0+m+m+m+m+m+m+m+m+m+m+m by omega] at b11
  have b12 := constant_slice 16 m 12 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 12*m=0+m+m+m+m+m+m+m+m+m+m+m+m by omega] at b12
  have b13 := constant_slice 16 m 13 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 13*m=0+m+m+m+m+m+m+m+m+m+m+m+m+m by omega] at b13
  have b14 := constant_slice 16 m 14 m (by decide) hm (by decide) (by intro j h;omega)
  rw [show 14*m=0+m+m+m+m+m+m+m+m+m+m+m+m+m+m by omega] at b14
  have b15 := constant_slice 16 m 15 (m-1) (by decide) hm (by decide) (by intro j h;omega)
  rw [show 15*m=0+m+m+m+m+m+m+m+m+m+m+m+m+m+m+m by omega] at b15
  simp only [one_mul,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,b15]
  <;> rfl

set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

private def content (w : List Bool) : ℕ :=
  Int.gcd (((w.foldl step (1,1)).1 : ℤ)-w.count false) (((w.foldl step (1,1)).2 : ℤ)+w.count true)

private lemma content_column (n : ℕ) : a n=content (columnWord n) := rfl
private def pairBlock (m : ℕ) := List.replicate m false ++ List.replicate m true

private def fullRuns (m : ℕ) : ℕ → List Bool
  | 0 => []
  | h+1 => pairBlock m ++ fullRuns m h

private lemma fullRuns_snoc (m h : ℕ) : fullRuns m (h+1)=fullRuns m h ++ pairBlock m := by
  induction h with
  | zero => simp [fullRuns]
  | succ h ih =>
    change pairBlock m ++ fullRuns m (h+1) = (pairBlock m ++ fullRuns m h) ++ pairBlock m
    rw [List.append_assoc,ih]

private lemma restore_last (t h : ℕ) :
    alternatingRuns (t+1) h ++ [true]=fullRuns (t+1) (h+1) := by
  induction h with
  | zero => simp [alternatingRuns,fullRuns,pairBlock,List.replicate_succ',List.append_assoc]
  | succ h ih =>
    simp only [alternatingRuns,fullRuns,pairBlock,List.append_assoc] at ih ⊢
    rw [ih]

private def normalized (m : ℕ) : ℕ → ℕ × ℕ
  | 0 => (0,0)
  | h+1 =>
    let v := normalized m h
    let y := v.2+1+m*v.1
    (v.1+1+m*y,y)

private def cycleSix (j : Fin 12) : Fin 6 × Fin 6 :=
  match j.val with
  | 0 => (0,0)
  | 1 => (2,1)
  | 2 => (1,4)
  | 3 => (2,0)
  | 4 => (0,3)
  | 5 => (5,4)
  | 6 => (4,4)
  | 7 => (2,3)
  | 8 => (3,0)
  | 9 => (2,4)
  | 10 => (4,1)
  | _ => (5, 0)

private lemma cycleSix_step : ∀ j : Fin 12,
    let v := cycleSix j
    let y := v.2+1+v.1
    cycleSix (j+1)=(v.1+1+y,y) := by decide

private lemma normalized_cycle (m h : ℕ) (hm : m%6=1) :
    (((normalized m h).1:Fin 6), ((normalized m h).2:Fin 6))=cycleSix (h:Fin 12) := by
  have castm : (m:Fin 6)=1 := Fin.ext (by exact hm)
  induction h with
  | zero => rfl
  | succ h ih =>
    have hx := congrArg Prod.fst ih
    have hy := congrArg Prod.snd ih
    change ((normalized m h).1:Fin 6)=(cycleSix (h:Fin 12)).1 at hx
    change ((normalized m h).2:Fin 6)=(cycleSix (h:Fin 12)).2 at hy
    simp only [normalized,Nat.cast_add,Nat.cast_mul,Nat.cast_one,hx,hy,castm,one_mul,Nat.cast_succ]
    exact (cycleSix_step (h:Fin 12)).symm

/-- A target congruent to 3 modulo 18 cannot be obtained from any number
of these alternating pairs at one third of the target length. -/
theorem no_triple_factor (m h : ℕ) (hm : m%6=1) :
    Int.gcd (((normalized m h).1:ℤ)-(normalized m h).2-(h:ℤ))
        (((normalized m h).2:ℤ)+(h:ℤ))≠3 := by
  intro bad
  let x := (normalized m h).1
  let y := (normalized m h).2
  have g3 : 3 ∣ Int.gcd ((x:ℤ)-y-h) ((y:ℤ)+h) := by rw [bad]
  obtain ⟨ha,hb⟩ := Int.dvd_gcd_iff.mp g3
  have c := normalized_cycle m h hm
  let j : Fin 12 := h
  have hx := congrArg (fun p : Fin 6 × Fin 6 => p.1.val) c
  have hy := congrArg (fun p : Fin 6 × Fin 6 => p.2.val) c
  change x%6=(cycleSix j).1.val at hx
  change y%6=(cycleSix j).2.val at hy
  have jval : j.val=h%12 := rfl
  have test : ∀ i : Fin 12,
      (3:ℤ) ∣ ((cycleSix i).1.val:ℤ)-(cycleSix i).2.val-i.val →
      (3:ℤ) ∣ ((cycleSix i).2.val:ℤ)+i.val → i.val=0 := by decide
  have hz := test j (by omega) (by omega)
  have key : j=0 := Fin.ext hz
  rw [key] at hx hy
  change x%6=0 at hx
  change y%6=0 at hy
  have g2 : 2 ∣ Int.gcd ((x:ℤ)-y-h) ((y:ℤ)+h) := Int.dvd_gcd (by omega) (by omega)
  rw [bad] at g2
  omega
#print axioms no_triple_factor

private def normalizedInvariant {R : Type*} [CommRing R] (z x y : R) : R :=
  2*x-2*y+z*(x^2-y^2-x-y)-z^2*x*y

private lemma normalized_invariant (m h : ℕ) :
    normalizedInvariant (m:ℤ) ((normalized m h).1:ℤ) ((normalized m h).2:ℤ)=0 := by
  induction h with
  | zero => simp [normalized,normalizedInvariant]
  | succ h ih =>
    let x : ℤ := (normalized m h).1
    let y : ℤ := (normalized m h).2
    have step_inv (z x y : ℤ) :
        normalizedInvariant z (x+1+z*(y+1+z*x)) (y+1+z*x)=normalizedInvariant z x y := by
      unfold normalizedInvariant;ring
    simp only [normalized, Nat.cast_add, Nat.cast_one, Nat.cast_mul, step_inv]
    exact ih

/-- Any divisor of the excess factor divides h times the linear expression
2-(h-1)m. This holds for every run count and every run length. -/
theorem alternating_obstruction (m h d : ℕ)
    (hd : d ∣ Int.gcd (((normalized m h).1:ℤ)-(normalized m h).2-(h:ℤ))
        (((normalized m h).2:ℤ)+(h:ℤ))) :
    (d:ℤ) ∣ (h:ℤ)*(2-((h:ℤ)-1)*(m:ℤ)) := by
  obtain ⟨ha,hb⟩ := Int.dvd_gcd_iff.mp hd
  let x : ZMod d := (normalized m h).1
  let y : ZMod d := (normalized m h).2
  have eqA : x-y-(h:ZMod d)=0 := by
    simpa [x,y] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).mpr ha
  have eqB : y+(h:ZMod d)=0 := by
    simpa [y] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).mpr hb
  have hx : x=0 := by linear_combination eqA+eqB
  have hy : y=-(h:ZMod d) := by linear_combination eqB
  have inv : normalizedInvariant (m:ZMod d) x y=0 := by
    have v := congrArg (fun z : ℤ => (z:ZMod d)) (normalized_invariant m h)
    simpa [x,y,normalizedInvariant] using v
  rw [hx,hy] at inv
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).mp
  push_cast
  unfold normalizedInvariant at inv
  linear_combination inv

#print axioms alternating_obstruction

private lemma fold_fullRuns (m h : ℕ) :
    (fullRuns m h).foldl step (1,1)=(1+m*(normalized m h).1,1+m*(normalized m h).2) := by
  induction h with
  | zero => rfl
  | succ h ih =>
    rw [fullRuns_snoc,List.foldl_append,ih]
    simp only [pairBlock,List.foldl_append,fold_zeros,fold_ones,normalized]
    congr 1 <;> ring

private lemma count_fullRuns (m h : ℕ) (b : Bool) : (fullRuns m h).count b=h*m := by
  induction h with
  | zero => simp [fullRuns]
  | succ h ih => cases b <;> simp [fullRuns,pairBlock,ih,Nat.succ_mul,Nat.add_comm,List.count_replicate]

/-- Every run count supplies an actual column of the sequence. The gcd
of the two normalized coordinates gives its exact excess factor. -/
theorem alternating_witness (m h : ℕ) (hm : 2≤m) :
    ∃ n, a n=m*Int.gcd (((normalized m (h+1)).1:ℤ)-(normalized m (h+1)).2-(h+1))
      (((normalized m (h+1)).2:ℤ)+(h+1)) := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : m≠0)
  obtain ⟨n,hw⟩ := get_alternating (t+1) h hm
  refine ⟨n,?_⟩
  rw [content_column,hw]
  let w := alternatingRuns (t+1) h
  let v := normalized (t+1) (h+1)
  let u := w.foldl step (1,1)
  have restore : w ++ [true]=fullRuns (t+1) (h+1) := restore_last t h
  have fold := fold_fullRuns (t+1) (h+1)
  rw [←restore,List.foldl_append] at fold
  change (u.1+u.2,u.2)=(1+(t+1)*v.1,1+(t+1)*v.2) at fold
  have px := congrArg Prod.fst fold
  have py := congrArg Prod.snd fold
  change u.1+u.2=1+(t+1)*v.1 at px
  change u.2=1+(t+1)*v.2 at py
  have zeros := count_fullRuns (t+1) (h+1) false
  have ones := count_fullRuns (t+1) (h+1) true
  rw [←restore,List.count_append] at zeros ones
  rw [show List.count false [true]=0 by decide,Nat.add_zero] at zeros
  rw [show List.count true [true]=1 by decide] at ones
  change Int.gcd ((u.1:ℤ)-w.count false) ((u.2:ℤ)+w.count true)=
    (t+1)*Int.gcd ((v.1:ℤ)-v.2-(h+1)) ((v.2:ℤ)+(h+1))
  calc
    _ = Int.gcd (((t+1:ℕ):ℤ)*((v.1:ℤ)-v.2-(h+1))) (((t+1:ℕ):ℤ)*((v.2:ℤ)+(h+1))) := by
      congr 1 <;> zify at px py zeros ones <;> push_cast at * <;> nlinarith
    _ = _ := by rw [Int.gcd_mul_left]; rfl

#print axioms alternating_witness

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
private def A10 {R : Type*} [CommRing R] (z : R) : R := (-5) + (5)*z^1 + (20)*z^3 + (21)*z^5 + (8)*z^7 + (1)*z^9
private def B10 {R : Type*} [CommRing R] (z : R) : R := (10) + (10)*z^1 + (20)*z^2 + (15)*z^3 + (21)*z^4 + (7)*z^5 + (8)*z^6 + (1)*z^7 + (1)*z^8
private lemma content10 (t : ℕ) : content (word10 (t+1)) =
    (t+1)*Int.gcd (A10 ((t+1:ℕ):ℤ)) (B10 ((t+1:ℕ):ℤ)) := by
  unfold content word10
  simp only [List.foldl_append,List.count_append,List.count_replicate,fold_zeros,fold_ones,
    Nat.add_sub_cancel]
  calc
    _ = Int.gcd (((t+1:ℕ):ℤ)*A10 ((t+1:ℕ):ℤ)) (((t+1:ℕ):ℤ)*B10 ((t+1:ℕ):ℤ)) := by
      congr 1 <;> simp [A10,B10] <;> push_cast <;> ring
    _ = _ := by rw [Int.gcd_mul_left];rfl

private lemma bound10 (z : ℤ) : Int.gcd (A10 z) (B10 z) ∣ 1230 := by
  have a := Int.gcd_dvd_left (A10 z) (B10 z)
  have b := Int.gcd_dvd_right (A10 z) (B10 z)
  have c := dvd_add (dvd_mul_of_dvd_right a ((224) + (426)*z^1 + (562)*z^2 + (599)*z^3 + (340)*z^4 + (271)*z^5 + (57)*z^6 + (38)*z^7)) (dvd_mul_of_dvd_right b ((235) + (-134)*z^1 + (-268)*z^2 + (-246)*z^3 + (-492)*z^4 + (-126)*z^5 + (-252)*z^6 + (-19)*z^7 + (-38)*z^8))
  have e : ((224) + (426)*z^1 + (562)*z^2 + (599)*z^3 + (340)*z^4 + (271)*z^5 + (57)*z^6 + (38)*z^7)*A10 z + ((235) + (-134)*z^1 + (-268)*z^2 + (-246)*z^3 + (-492)*z^4 + (-126)*z^5 + (-252)*z^6 + (-19)*z^7 + (-38)*z^8)*B10 z = 1230 := by unfold A10 B10;ring
  rw [e] at c
  exact_mod_cast c
private def A16 {R : Type*} [CommRing R] (z : R) : R := (-8) + (8)*z^1 + (84)*z^3 + (252)*z^5 + (330)*z^7 + (220)*z^9 + (78)*z^11 + (14)*z^13 + (1)*z^15
private def B16 {R : Type*} [CommRing R] (z : R) : R := (16) + (28)*z^1 + (84)*z^2 + (126)*z^3 + (252)*z^4 + (210)*z^5 + (330)*z^6 + (165)*z^7 + (220)*z^8 + (66)*z^9 + (78)*z^10 + (13)*z^11 + (14)*z^12 + (1)*z^13 + (1)*z^14
private lemma content16 (t : ℕ) : content (word16 (t+1)) =
    (t+1)*Int.gcd (A16 ((t+1:ℕ):ℤ)) (B16 ((t+1:ℕ):ℤ)) := by
  unfold content word16
  simp only [List.foldl_append,List.count_append,List.count_replicate,fold_zeros,fold_ones,
    Nat.add_sub_cancel]
  calc
    _ = Int.gcd (((t+1:ℕ):ℤ)*A16 ((t+1:ℕ):ℤ)) (((t+1:ℕ):ℤ)*B16 ((t+1:ℕ):ℤ)) := by
      congr 1 <;> simp [A16,B16] <;> push_cast <;> ring
    _ = _ := by rw [Int.gcd_mul_left];rfl

private lemma bound16 (z : ℤ) : Int.gcd (A16 z) (B16 z) ∣ 273103216 := by
  have a := Int.gcd_dvd_left (A16 z) (B16 z)
  have b := Int.gcd_dvd_right (A16 z) (B16 z)
  have c := dvd_add (dvd_mul_of_dvd_right a ((32547130) + (111131104)*z^1 + (261124654)*z^2 + (483219660)*z^3 + (590870238)*z^4 + (792599052)*z^5 + (564995757)*z^6 + (616900422)*z^7 + (259693752)*z^8 + (245211584)*z^9 + (56779309)*z^10 + (48081758)*z^11 + (4739193)*z^12 + (3686039)*z^13)) (dvd_mul_of_dvd_right b ((33342516) + (-19057416)*z^1 + (-66700956)*z^2 + (-105619136)*z^3 + (-369666976)*z^4 + (-193435844)*z^5 + (-677025454)*z^6 + (-160488164)*z^7 + (-561708574)*z^8 + (-66522284)*z^9 + (-232827994)*z^10 + (-13436744)*z^11 + (-47028604)*z^12 + (-1053154)*z^13 + (-3686039)*z^14))
  have e : ((32547130) + (111131104)*z^1 + (261124654)*z^2 + (483219660)*z^3 + (590870238)*z^4 + (792599052)*z^5 + (564995757)*z^6 + (616900422)*z^7 + (259693752)*z^8 + (245211584)*z^9 + (56779309)*z^10 + (48081758)*z^11 + (4739193)*z^12 + (3686039)*z^13)*A16 z + ((33342516) + (-19057416)*z^1 + (-66700956)*z^2 + (-105619136)*z^3 + (-369666976)*z^4 + (-193435844)*z^5 + (-677025454)*z^6 + (-160488164)*z^7 + (-561708574)*z^8 + (-66522284)*z^9 + (-232827994)*z^10 + (-13436744)*z^11 + (-47028604)*z^12 + (-1053154)*z^13 + (-3686039)*z^14)*B16 z = 273103216 := by unfold A16 B16;ring
  rw [e] at c
  exact_mod_cast c

set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
private lemma good2 (m : ℕ) (h2 : m%2≠1) :
    Int.gcd (A2 (m:ℤ)) (B2 (m:ℤ))=1 := by
  by_contra hn
  obtain ⟨p,hp,hpg⟩ := Nat.exists_prime_and_dvd hn
  have pc := dvd_trans hpg (bound2 m)
  have pi : (p:ℤ) ∣ (Int.gcd (A2 (m:ℤ)) (B2 (m:ℤ)) : ℤ) := by exact_mod_cast hpg
  have ha := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_left _ _))
  have hb := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_right _ _))
  have cases : p=2 := by
    exact ((Nat.dvd_prime (by decide : Nat.Prime 2)).mp pc).resolve_left hp.ne_one
  subst p
  have ha' : A2 (m:ZMod 2)=0 := by simpa [A2] using ha
  have hb' : B2 (m:ZMod 2)=0 := by simpa [B2] using hb
  have lookup : ∀ x : ZMod 2, A2 x=0 → B2 x=0 → x=1 := by decide
  exact h2 (by simpa using (ZMod.natCast_eq_natCast_iff' m 1 2).mp (by simpa using lookup m ha' hb'))

private lemma good4 (m : ℕ) (h2 : m%2≠0) (h5 : m%5≠2) :
    Int.gcd (A4 (m:ℤ)) (B4 (m:ℤ))=1 := by
  by_contra hn
  obtain ⟨p,hp,hpg⟩ := Nat.exists_prime_and_dvd hn
  have pc := dvd_trans hpg (bound4 m)
  have pi : (p:ℤ) ∣ (Int.gcd (A4 (m:ℤ)) (B4 (m:ℤ)) : ℤ) := by exact_mod_cast hpg
  have ha := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_left _ _))
  have hb := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_right _ _))
  have cases : p=2 ∨ p=5 := by
    rw [show 10=2*5 by decide] at pc
    rcases hp.dvd_mul.mp pc with pc | pc
    all_goals first | (left; exact ((Nat.dvd_prime (by decide)).mp pc).resolve_left hp.ne_one) | (right;exact ((Nat.dvd_prime (by decide)).mp pc).resolve_left hp.ne_one) | (right;left;exact ((Nat.dvd_prime (by decide)).mp pc).resolve_left hp.ne_one) | (right;right;exact ((Nat.dvd_prime (by decide)).mp pc).resolve_left hp.ne_one)
  rcases cases with rfl | rfl
  · have ha' : A4 (m:ZMod 2)=0 := by simpa [A4] using ha
    have hb' : B4 (m:ZMod 2)=0 := by simpa [B4] using hb
    have lookup : ∀ x : ZMod 2, A4 x=0 → B4 x=0 → x=0 := by decide
    exact h2 (by simpa using (ZMod.natCast_eq_natCast_iff' m 0 2).mp (by simpa using lookup m ha' hb'))
  · have ha' : A4 (m:ZMod 5)=0 := by simpa [A4] using ha
    have hb' : B4 (m:ZMod 5)=0 := by simpa [B4] using hb
    have lookup : ∀ x : ZMod 5, A4 x=0 → B4 x=0 → x=2 := by decide
    exact h5 (by simpa using (ZMod.natCast_eq_natCast_iff' m 2 5).mp (by simpa using lookup m ha' hb'))

private lemma good6 (m : ℕ) (h3 : m%3≠0) (h5 : m%5≠1) :
    Int.gcd (A6 (m:ℤ)) (B6 (m:ℤ))=1 := by
  by_contra hn
  obtain ⟨p,hp,hpg⟩ := Nat.exists_prime_and_dvd hn
  have pc := dvd_trans hpg (bound6 m)
  have pi : (p:ℤ) ∣ (Int.gcd (A6 (m:ℤ)) (B6 (m:ℤ)) : ℤ) := by exact_mod_cast hpg
  have ha := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_left _ _))
  have hb := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_right _ _))
  have cases : p=2 ∨ p=3 ∨ p=5 := by
    rw [show 30=2*(3*5) by decide] at pc
    rcases hp.dvd_mul.mp pc with pc | pc
    · exact Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 2)).mp pc).resolve_left hp.ne_one)
    · rcases hp.dvd_mul.mp pc with pc | pc
      · exact Or.inr (Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 3)).mp pc).resolve_left hp.ne_one))
      · exact Or.inr (Or.inr (((Nat.dvd_prime (by decide : Nat.Prime 5)).mp pc).resolve_left hp.ne_one))

  rcases cases with rfl | rfl | rfl
  · have ha' : A6 (m:ZMod 2)=0 := by simpa [A6] using ha
    have hb' : B6 (m:ZMod 2)=0 := by simpa [B6] using hb
    have lookup : ∀ x : ZMod 2, A6 x=0 → B6 x=0 → False := by decide
    exact lookup m ha' hb'
  · have ha' : A6 (m:ZMod 3)=0 := by simpa [A6] using ha
    have hb' : B6 (m:ZMod 3)=0 := by simpa [B6] using hb
    have lookup : ∀ x : ZMod 3, A6 x=0 → B6 x=0 → x=0 := by decide
    exact h3 (by simpa using (ZMod.natCast_eq_natCast_iff' m 0 3).mp (by simpa using lookup m ha' hb'))
  · have ha' : A6 (m:ZMod 5)=0 := by simpa [A6] using ha
    have hb' : B6 (m:ZMod 5)=0 := by simpa [B6] using hb
    have lookup : ∀ x : ZMod 5, A6 x=0 → B6 x=0 → x=1 := by decide
    exact h5 (by simpa using (ZMod.natCast_eq_natCast_iff' m 1 5).mp (by simpa using lookup m ha' hb'))

private lemma good8 (m : ℕ) (h2 : m%2≠0) (h271 : m%271≠91) :
    Int.gcd (A8 (m:ℤ)) (B8 (m:ℤ))=1 := by
  by_contra hn
  obtain ⟨p,hp,hpg⟩ := Nat.exists_prime_and_dvd hn
  have pc := dvd_trans hpg (bound8 m)
  have pi : (p:ℤ) ∣ (Int.gcd (A8 (m:ℤ)) (B8 (m:ℤ)) : ℤ) := by exact_mod_cast hpg
  have ha := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_left _ _))
  have hb := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_right _ _))
  have cases : p=2 ∨ p=271 := by
    rw [show 1084=2*(2*271) by decide] at pc
    rcases hp.dvd_mul.mp pc with pc | pc
    · exact Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 2)).mp pc).resolve_left hp.ne_one)
    · rcases hp.dvd_mul.mp pc with pc | pc
      · exact Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 2)).mp pc).resolve_left hp.ne_one)
      · exact Or.inr (((Nat.dvd_prime (by decide : Nat.Prime 271)).mp pc).resolve_left hp.ne_one)

  rcases cases with rfl | rfl
  · have ha' : A8 (m:ZMod 2)=0 := by simpa [A8] using ha
    have hb' : B8 (m:ZMod 2)=0 := by simpa [B8] using hb
    have lookup : ∀ x : ZMod 2, A8 x=0 → B8 x=0 → x=0 := by decide
    exact h2 (by simpa using (ZMod.natCast_eq_natCast_iff' m 0 2).mp (by simpa using lookup m ha' hb'))
  · have ha' : A8 (m:ZMod 271)=0 := by simpa [A8] using ha
    have hb' : B8 (m:ZMod 271)=0 := by simpa [B8] using hb
    have lookup : ∀ x : ZMod 271, A8 x=0 → B8 x=0 → x=91 := by decide
    exact h271 (by simpa using (ZMod.natCast_eq_natCast_iff' m 91 271).mp (by simpa using lookup m ha' hb'))

private lemma good10 (m : ℕ) (h3 : m%3≠2) (h5 : m%5≠0) (h41 : m%41≠21) :
    Int.gcd (A10 (m:ℤ)) (B10 (m:ℤ))=1 := by
  by_contra hn
  obtain ⟨p,hp,hpg⟩ := Nat.exists_prime_and_dvd hn
  have pc := dvd_trans hpg (bound10 m)
  have pi : (p:ℤ) ∣ (Int.gcd (A10 (m:ℤ)) (B10 (m:ℤ)) : ℤ) := by exact_mod_cast hpg
  have ha := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_left _ _))
  have hb := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_trans pi (Int.gcd_dvd_right _ _))
  have cases : p=2 ∨ p=3 ∨ p=5 ∨ p=41 := by
    rw [show 1230=2*(3*(5*41)) by decide,hp.dvd_mul,hp.dvd_mul,hp.dvd_mul] at pc
    rcases pc with pc | pc | pc | pc
    · exact Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 2)).mp pc).resolve_left hp.ne_one)
    · exact Or.inr (Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 3)).mp pc).resolve_left hp.ne_one))
    · exact Or.inr (Or.inr (Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 5)).mp pc).resolve_left hp.ne_one)))
    · exact Or.inr (Or.inr (Or.inr (((Nat.dvd_prime (by decide : Nat.Prime 41)).mp pc).resolve_left hp.ne_one)))

  rcases cases with rfl | rfl | rfl | rfl
  · have ha' : A10 (m:ZMod 2)=0 := by simpa [A10] using ha
    have hb' : B10 (m:ZMod 2)=0 := by simpa [B10] using hb
    have lookup : ∀ x : ZMod 2, A10 x=0 → B10 x=0 → False := by decide
    exact lookup m ha' hb'
  · have ha' : A10 (m:ZMod 3)=0 := by simpa [A10] using ha
    have hb' : B10 (m:ZMod 3)=0 := by simpa [B10] using hb
    have lookup : ∀ x : ZMod 3, A10 x=0 → B10 x=0 → x=2 := by decide
    exact h3 (by simpa using (ZMod.natCast_eq_natCast_iff' m 2 3).mp (by simpa using lookup m ha' hb'))
  · have ha' : A10 (m:ZMod 5)=0 := by simpa [A10] using ha
    have hb' : B10 (m:ZMod 5)=0 := by simpa [B10] using hb
    have lookup : ∀ x : ZMod 5, A10 x=0 → B10 x=0 → x=0 := by decide
    exact h5 (by simpa using (ZMod.natCast_eq_natCast_iff' m 0 5).mp (by simpa using lookup m ha' hb'))
  · have ha' : A10 (m:ZMod 41)=0 := by simpa [A10] using ha
    have hb' : B10 (m:ZMod 41)=0 := by simpa [B10] using hb
    have lookup : ∀ x : ZMod 41, A10 x=0 → B10 x=0 → x=21 := by decide
    exact h41 (by simpa using (ZMod.natCast_eq_natCast_iff' m 21 41).mp (by simpa using lookup m ha' hb'))
theorem outside_residue (m : ℕ) (hm : 0<m) (hex : m%8130≠7137) : ∃ n, a n=m := by
  by_cases one : m=1
  · subst m
    have s1 : stern 1=1 := by rw [stern]
    have s2 : stern 2=1 := (stern_even 1 (by decide)).trans s1
    have s3 : stern (2+1)=2 := by simpa only [s1,s2] using stern_odd 1 (by decide)
    use 2
    unfold a columnWord
    simp only [s2,s3]
    decide
  have atLeast : 2≤m := by omega
  obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : m≠0)
  by_cases h2 : (t+1)%2≠1
  · obtain ⟨n,hw⟩ := get_word2 _ atLeast
    exact ⟨n,by rw [content_column,hw,content2,good2 _ h2,Nat.mul_one]⟩
  by_cases h4 : (t+1)%5≠2
  · obtain ⟨n,hw⟩ := get_word4 _ atLeast
    exact ⟨n,by rw [content_column,hw,content4,good4 _ (by omega) h4,Nat.mul_one]⟩
  by_cases h6 : (t+1)%3≠0
  · obtain ⟨n,hw⟩ := get_word6 _ atLeast
    exact ⟨n,by rw [content_column,hw,content6,good6 _ h6 (by omega),Nat.mul_one]⟩
  obtain ⟨n,hw⟩ := get_word8 _ atLeast
  exact ⟨n,by rw [content_column,hw,content8,good8 _ (by omega) (by omega),Nat.mul_one]⟩

#print axioms outside_residue


/-- Surjectivity is equivalent to finding witnesses in one explicit progression. -/
theorem remaining_progression :
    (∀ m : ℕ, 0<m → ∃ n, a n=m) ↔ ∀ k : ℕ, ∃ n, a n=8130*k+7137 := by
  constructor
  · intro h k;exact h _ (by omega)
  · intro h m hm
    by_cases e : m%8130=7137
    · simpa only [show 8130*(m/8130)+7137=m by omega] using h (m/8130)
    · exact outside_residue m hm e

/-- The smallest member of the remaining progression has a witness from the
six-block construction, using the shorter run length 2379. -/
theorem first_exception : ∃ n, a n=7137 := by
  obtain ⟨n,hw⟩ := get_word6 2379 (by decide)
  refine ⟨n,?_⟩
  rw [content_column,hw,show 2379=2378+1 by decide,content6]
  decide

theorem initial_coverage (m : ℕ) (hm : 0<m) (h : m<15267) : ∃ n,a n=m := by
  by_cases ex : m%8130=7137
  · have : m=7137 := by omega
    simpa only [this] using first_exception
  · exact outside_residue m hm ex
#print axioms remaining_progression
#print axioms initial_coverage

/-- Ten runs give a fifth independent family of witnesses. -/
theorem five_families (m : ℕ) (hm : 0<m) (he : m%333330≠185997) : ∃ n,a n=m := by
  by_cases small : m%8130≠7137
  · exact outside_residue m hm small
  have hl : 2≤m := by omega
  obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : m≠0)
  obtain ⟨n,hw⟩ := get_word10 _ hl
  exact ⟨n,by rw [content_column,hw,content10,good10 _ (by omega) (by omega) (by omega),Nat.mul_one]⟩

theorem five_family_reduction :
    (∀ m : ℕ, 0<m → ∃ n,a n=m) ↔ ∀ k : ℕ, ∃ n,a n=333330*k+185997 := by
  constructor
  · intro h k;exact h _ (by omega)
  · intro h m hm
    by_cases e : m%333330=185997
    · simpa only [show 333330*(m/333330)+185997=m by omega] using h (m/333330)
    · exact five_families m hm e

#print axioms five_family_reduction

private theorem six_factor_three (t : ℕ) (h3 : t%3=0) (h5 : t%5≠1) :
    Int.gcd (A6 (t:ℤ)) (B6 (t:ℤ))=3 := by
  let g := Int.gcd (A6 (t:ℤ)) (B6 (t:ℤ))
  have bound : g ∣ 30 := bound6 _
  have z3 : (t:ZMod 3)=0 := (ZMod.natCast_eq_zero_iff t 3).mpr (Nat.dvd_of_mod_eq_zero h3)
  have has3 : 3 ∣ g := by
    apply Int.dvd_gcd
    · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp
      push_cast [A6];rw [z3];decide
    · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp
      push_cast [B6];rw [z3];decide
  have chk (p : ℕ) (h : p ∣ g) :
      A6 (t:ZMod p)=0 ∧ B6 (t:ZMod p)=0 := by
    obtain ⟨ha,hb⟩ := Int.dvd_gcd_iff.mp h
    exact ⟨by simpa [A6] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr ha,
      by simpa [B6] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr hb⟩
  have no2 : ¬ 2 ∣ g := by
    intro h
    have test : ∀ x : ZMod 2, ¬ (A6 x=0 ∧ B6 x=0) := by decide
    exact test t (chk 2 h)
  have no5 : ¬ 5 ∣ g := by
    intro h
    have test : ∀ x : ZMod 5, A6 x=0 ∧ B6 x=0 → x=1 := by decide
    exact h5 (by simpa using (ZMod.natCast_eq_natCast_iff' t 1 5).mp (by simpa using test t (chk 5 h)))
  have possibilities : ∀ k : Fin 31, k.val ∣ 30 → 3 ∣ k.val → ¬ 2 ∣ k.val → ¬ 5 ∣ k.val → k.val=3 := by decide
  exact possibilities ⟨g,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) bound)⟩ bound has3 no2 no5

/-- In the remaining progression, all multiples of nine have shorter six-run witnesses. -/
theorem multiple_nine (m : ℕ) (hm : 0<m) (h : 9∣m) : ∃ n, a n=m := by
  by_cases e : m%8130≠7137
  · exact outside_residue m hm e
  let r := m/3
  have hr : 2≤r := by dsimp [r];omega
  obtain ⟨n,hw⟩ := get_word6 r hr
  refine ⟨n,?_⟩
  have id : r-1+1=r := by omega
  rw [content_column,hw,←id,content6,id,six_factor_three _ (by dsimp [r];omega) (by dsimp [r];omega)]
  dsimp [r];omega

/-- Only two out of 999990 residue classes remain. -/
theorem final_coverage (m : ℕ) (hm : 0<m)
    (h : m%333330≠185997 ∨ 9∣m) : ∃ n, a n=m :=
  h.elim (five_families m hm) (multiple_nine m hm)
#print axioms final_coverage


/-- The ten-run construction at one third of the desired length covers the
second of the three classes modulo nine. -/
private lemma ten_factor_three (t : ℕ) (h3 : t%3=2) (h5 : t%5≠0) (h41 : t%41≠21) :
    Int.gcd (A10 (t:ℤ)) (B10 (t:ℤ))=3 := by
  let g := Int.gcd (A10 (t:ℤ)) (B10 (t:ℤ))
  have bound : g ∣ 1230 := bound10 _
  have z3 : (t:ZMod 3)=2 := (ZMod.natCast_eq_natCast_iff' t 2 3).mpr (by simpa using h3)
  have has3 : 3 ∣ g := by
    apply Int.dvd_gcd
    · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp
      push_cast [A10];rw [z3];decide
    · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp
      push_cast [B10];rw [z3];decide
  have chk (p : ℕ) (h : p ∣ g) :
      A10 (t:ZMod p)=0 ∧ B10 (t:ZMod p)=0 := by
    obtain ⟨ha,hb⟩ := Int.dvd_gcd_iff.mp h
    exact ⟨by simpa [A10] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr ha,
      by simpa [B10] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr hb⟩
  have no2 : ¬ 2 ∣ g := by
    intro h
    have test : ∀ x : ZMod 2, ¬ (A10 x=0 ∧ B10 x=0) := by decide
    exact test t (chk 2 h)
  have no5 : ¬ 5 ∣ g := by
    intro h
    have test : ∀ x : ZMod 5, A10 x=0 ∧ B10 x=0 → x=0 := by decide
    exact h5 (by simpa using (ZMod.natCast_eq_natCast_iff' t 0 5).mp (by simpa using test t (chk 5 h)))
  have no41 : ¬ 41 ∣ g := by
    intro h
    have test : ∀ x : ZMod 41, A10 x=0 ∧ B10 x=0 → x=21 := by decide
    exact h41 (by simpa using (ZMod.natCast_eq_natCast_iff' t 21 41).mp (by simpa using test t (chk 41 h)))
  have possibilities : ∀ k : Fin 1231, k.val ∣ 1230 → 3 ∣ k.val → ¬ 2 ∣ k.val →
      ¬ 5 ∣ k.val → ¬ 41 ∣ k.val → k.val=3 := by decide
  exact possibilities ⟨g,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) bound)⟩ bound has3 no2 no5 no41

private lemma realize_ten_triple (r : ℕ) (hr : 2≤r) (h3 : r%3=2) (h5 : r%5≠0)
    (h41 : r%41≠21) : ∃ n, a n=r*3 := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r≠0)
  obtain ⟨n,hw⟩ := get_word10 (t+1) hr
  exact ⟨n,by rw [content_column,hw,content10,ten_factor_three _ h3 h5 h41]⟩

theorem third_length_ten_runs (m : ℕ) (hm : 0<m) (h : m%9=6) : ∃ n, a n=m := by
  by_cases e : m%333330≠185997
  · exact five_families m hm e
  let k := m/333330
  let r := 111110*k+61999
  have back : r*3=m := by dsimp [r,k];omega
  have h3 : r%3=2 := by omega
  have h5 : r%5≠0 := by dsimp [r];omega
  have h41 : r%41≠21 := by dsimp [r];omega
  simpa only [back] using realize_ten_triple r (by dsimp [r];omega) h3 h5 h41

theorem single_class (m : ℕ) (hm : 0<m) (h : m%999990≠185997) : ∃ n, a n=m := by
  by_cases e : m%333330≠185997
  · exact five_families m hm e
  by_cases d : 9∣m
  · exact multiple_nine m hm d
  exact third_length_ten_runs m hm (by omega)
#print axioms single_class


/-- A sixteen-run witness can fail on an odd target only if one of two
particular odd primes divides the linear expression seven times the target minus two. -/
private lemma sixteen_unit (m : ℕ) (ho : m%2=1) (h37 : m%37≠32)
    (h461323 : m%461323≠395420) : Int.gcd (A16 (m:ℤ)) (B16 (m:ℤ))=1 := by
  by_contra hn
  obtain ⟨p,hp,hpg⟩ := Nat.exists_prime_and_dvd hn
  have pc := dvd_trans hpg (bound16 m)
  obtain ⟨dA,dB⟩ := Int.dvd_gcd_iff.mp hpg
  have ha : A16 (m:ZMod p)=0 := by simpa [A16] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr dA
  have hb : B16 (m:ZMod p)=0 := by simpa [B16] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr dB
  have inv (z : ZMod p) :
      let x := A16 z + B16 z
      let y := B16 z - 8
      2*x-2*y+z*(x^2-y^2-x-y)-z^2*x*y=0 := by
    dsimp [A16,B16]; ring
  have linear := inv (m:ZMod p)
  simp only [ha,hb,zero_add,zero_sub] at linear
  have eqz : (((16-56*(m:ℤ)):ℤ):ZMod p)=0 := by
    push_cast
    linear_combination linear
  have dvdlinear := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp eqz
  have cases : p=2 ∨ p=37 ∨ p=461323 := by
    rw [show 273103216=2^4*(37*461323) by decide,hp.dvd_mul,hp.dvd_mul] at pc
    rcases pc with pc | pc | pc
    · exact Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 2)).mp (hp.dvd_of_dvd_pow pc)).resolve_left hp.ne_one)
    · exact Or.inr (Or.inl (((Nat.dvd_prime (by decide : Nat.Prime 37)).mp pc).resolve_left hp.ne_one))
    · exact Or.inr (Or.inr (((Nat.dvd_prime (by decide : Nat.Prime 461323)).mp pc).resolve_left hp.ne_one))
  rcases cases with rfl | rfl | rfl
  · have test : ∀ x : ZMod 2, A16 x=0 → B16 x=0 → x=0 := by decide
    have hh := (ZMod.natCast_eq_natCast_iff' m 0 2).mp (by simpa using test m ha hb)
    omega
  · obtain ⟨k,hk⟩ := dvdlinear
    have eq : (m:ℤ)=37*(35*k+53*(m:ℤ)+(-16))+32 := by
      push_cast at hk
      linarith
    omega
  · obtain ⟨k,hk⟩ := dvdlinear
    have eq : (m:ℤ)=461323*(90617*k+11*(m:ℤ)+(-4))+395420 := by
      push_cast at hk
      linarith
    omega

/-- An affirmative answer is equivalent to coverage of these two progressions
inside the last class modulo 999990. -/
theorem sixteen_coverage (m : ℕ) (hm : 0<m)
    (h : m%999990≠185997 ∨ (m%37≠32 ∧ m%461323≠395420)) : ∃ n, a n=m := by
  by_cases ex : m%999990≠185997
  · exact single_class m hm ex
  obtain ⟨hp,hq⟩ := h.resolve_left ex
  obtain ⟨n,hw⟩ := get_word16 m (by omega)
  have id : m-1+1=m := by omega
  exact ⟨n,by rw [content_column,hw,←id,content16,id,sixteen_unit m (by omega) hp hq,Nat.mul_one]⟩
#print axioms sixteen_coverage

/-- A finite certificate on 30 indices, together with the infinite construction,
supplies witnesses for the first ten million positive targets. -/
theorem first_ten_million (m : ℕ) (hm : 0<m) (hi : m≤10000000) : ∃ n,a n=m := by
  by_cases e : m%333330=185997
  · let k := m/333330
    have hk : k<30 := by dsimp [k];omega
    have recover : 333330*k+185997=m := by dsimp [k];omega
    by_cases one : k=1
    · have special : m=519327 := by omega
      rw [special]
      obtain ⟨n,hw⟩ := get_word6 173109 (by decide)
      refine ⟨n,?_⟩
      rw [content_column,hw,show 173109=173108+1 by decide,content6]
      decide
    · have table : ∀ j : Fin 30, j.val≠1 →
          Int.gcd (A16 ((333330*j.val+185997:ℕ):ℤ)) (B16 ((333330*j.val+185997:ℕ):ℤ))=1 := by decide
      have unit := table ⟨k,hk⟩ one
      change Int.gcd (A16 ((333330*k+185997:ℕ):ℤ)) (B16 ((333330*k+185997:ℕ):ℤ))=1 at unit
      rw [recover] at unit
      have hl : 2≤m := by omega
      obtain ⟨n,hw⟩ := get_word16 _ hl
      have id : m-1+1=m := by omega
      exact ⟨n,by rw [content_column,hw,←id,content16,id,unit,Nat.mul_one]⟩
  · exact five_families m hm e
#print axioms first_ten_million

/-- The index step recorded in OEIS preserves the entire column word. -/
theorem repeat_column (n : ℕ) : columnWord (4*n+3)=columnWord n := by
  by_cases hn : n=0
  · subst n;decide
  have hp : stern (4*n+3)=stern n+2*stern (n+1) := by
    rw [show 4*n+3=2*(2*n+1)+1 by omega,stern_odd _ (by omega),
      show 2*n+1+1=2*(n+1) by omega,stern_even _ (by omega),stern_odd _ (by omega)]
    omega
  have hq : stern (4*n+3+1)=stern (n+1) := by
    rw [show 4*n+3+1=2*(2*(n+1)) by omega,stern_even _ (by omega),stern_even _ (by omega)]
  unfold columnWord
  rw [hp,hq]
  simp only [bind_pure_comp]
  congr 1
  funext j
  push_cast
  let p : ℤ := stern n
  let q : ℤ := stern (n+1)
  change (((j*(p+2*q)-1)%q+1-(p+2*q))%2 == 1) = (((j*p-1)%q+1-p)%2 == 1)
  rw [show j*(p+2*q)-1=j*p-1+(2*j)*q by ring,Int.add_mul_emod_self_right]
  rw [show (j*p-1)%q+1-(p+2*q)=(j*p-1)%q+1-p+(-q)*2 by ring,Int.add_mul_emod_self_right]

theorem occurrence_above (n B : ℕ) : ∃ k, B≤k ∧ a k=a n := by
  induction B with
  | zero => exact ⟨n,Nat.zero_le n,rfl⟩
  | succ B ih =>
    obtain ⟨k,hk,he⟩ := ih
    refine ⟨4*k+3,by omega,?_⟩
    rw [content_column,repeat_column,←content_column,he]
#print axioms occurrence_above

end OMA.S_oeis_a400888
