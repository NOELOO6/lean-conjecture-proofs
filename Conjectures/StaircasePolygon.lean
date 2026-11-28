module

public import Conjectures.StaircaseLevels

/-! # Shoelace area of the actual staircase polygon

Starting on the horizontal axis, follow the given lengths, alternately
up and left. The final vertex lies on the diagonal. The edges to the
origin at the beginning and end contribute zero to the shoelace sum.
-/

@[expose] public section
namespace Conjectures.DivisorStaircase
open Finset

def entries (n k : ℕ) : ℕ → List ℕ
  | 0 => []
  | m+1 => run n k :: entries n (k+1) m

theorem level_zero {n k : ℕ} (hk : 0<k) (h : n<tri k) : levels n k=0 := by
  have a := level_ge (n:=n) (a:=1) hk (by decide)
  rw [Nat.mul_one] at a
  rw [←base_next,base_succ] at h
  omega

theorem level_down (n k : ℕ) (hk : 0<k) : levels n (k+1)≤levels n k := by
  by_cases h : tri k≤n
  · exact (positive_run hk h).le
  · rw [level_zero (Nat.zero_lt_succ k) (by have := tri_mono (Nat.le_succ k); omega)]
    exact Nat.zero_le _

theorem entry_sum {n k m : ℕ} (hk : 0<k) :
    (entries n k m).sum+levels n (k+m)=levels n k := by
  induction m generalizing k with
  | zero => simp [entries]
  | succ m ih =>
    have t := ih (Nat.zero_lt_succ k)
    have h := level_down n k hk
    simp only [entries,List.sum_cons,run]
    rw [show k+(m+1)=k+1+m by omega]
    change (levels n k-levels n (k+1))+(entries n (k+1) m).sum+levels n (k+1+m)=_
    change (entries n (k+1) m).sum+levels n (k+1+m)=levels n (k+1) at t
    omega

abbrev Point := ℤ×ℤ
def moved (p : Point) (v : Bool) (d : ℕ) : Point :=
  if v then (p.1,p.2+d) else (p.1-d,p.2)
def vertices (p : Point) (v : Bool) : List ℕ → List Point
  | [] => []
  | d::ds => moved p v d :: vertices (moved p v d) (!v) ds
def det (p q : Point) := p.1*q.2-p.2*q.1
def edgeSum (p : Point) : List Point → ℤ
  | [] => 0
  | q::qs => det p q+edgeSum q qs
def squareAlt : List ℕ → ℤ
  | [] => 0
  | d::ds => ((d+ds.sum:ℕ):ℤ)^2-squareAlt ds

theorem shoelace_walk (ds : List ℕ) (v : Bool) (y : ℤ) :
    let c : ℤ := ds.sum
    let p : Point := (y+c,y)
    edgeSum p (vertices p v ds)=y*c+(if v then squareAlt ds else c^2-squareAlt ds) := by
  induction ds generalizing v y with
  | nil => cases v <;> simp [vertices,edgeSum,squareAlt]
  | cons d ds ih =>
    cases v
    · have h := ih true y
      simp only [vertices,edgeSum,moved,Bool.false_eq_true,if_false,Bool.not_false,
        List.sum_cons,Nat.cast_add,Bool.true_eq_false,if_true,squareAlt,det] at h ⊢
      rw [show y+(d+ds.sum)-d=y+ds.sum by ring,h]
      ring
    · have h := ih false (y+d)
      simp only [vertices,edgeSum,moved,if_true,Bool.not_true,List.sum_cons,Nat.cast_add,
        Bool.false_eq_true,if_false,squareAlt,det] at h ⊢
      rw [show y+(d+ds.sum)=y+d+ds.sum by ring,h]
      ring

def turnSign (k : ℕ) : ℤ := -(-1:ℤ)^k
theorem turn_next (k : ℕ) : turnSign (k+1)= -turnSign k := by simp [turnSign,pow_succ]
theorem signed_squares {n k m : ℕ} (hk : 0<k) (he : levels n (k+m)=0) :
    turnSign k*squareAlt (entries n k m)=
      ∑ j∈range m, turnSign (k+j)*(levels n (k+j):ℤ)^2 := by
  induction m generalizing k with
  | zero => simp [entries,squareAlt]
  | succ m ih =>
    have u : k+(m+1)=k+1+m := by omega
    have e := ih (k:=k+1) (by omega) (u ▸ he)
    have sum := entry_sum (n:=n) (k:=k) (m:=m+1) hk
    rw [he,Nat.add_zero] at sum
    change run n k+(entries n (k+1) m).sum=levels n k at sum
    rw [sum_range_succ']
    simp only [entries,squareAlt,sum,Nat.add_zero]
    rw [show (∑ j∈range m, turnSign (k+(j+1))*(levels n (k+(j+1)):ℤ)^2)=
      ∑ j∈range m, turnSign (k+1+j)*(levels n (k+1+j):ℤ)^2 by
        apply sum_congr rfl; intro j _; rw [show k+(j+1)=k+1+j by omega],←e,turn_next]
    ring

@[simp] theorem edge_close (p : Point) (qs : List Point) :
    edgeSum p (qs++[(0,0)])=edgeSum p qs := by
  induction qs generalizing p with
  | nil => simp [edgeSum,det]
  | cons q qs ih => simp [edgeSum,ih]

def polygon (n : ℕ) : List Point :=
  ((n:ℤ),0)::vertices (n,0) true (entries n 1 (rank n))++[(0,0)]
def twiceArea (n : ℕ) : ℤ := |edgeSum (0,0) (polygon n)|

theorem polygon_sum (n : ℕ) : edgeSum (0,0) (polygon n)=
    ∑ j∈range (rank n), turnSign (1+j)*(levels n (1+j):ℤ)^2 := by
  have terminal : levels n (1+rank n)=0 := level_zero (by omega) (by
    rw [Nat.add_comm]; exact rank_lt n)
  have start : levels n 1=n := by simp [levels,base]
  have sum := entry_sum (n:=n) (k:=1) (m:=rank n) (by decide)
  rw [terminal,start,Nat.add_zero] at sum
  have h := shoelace_walk (entries n 1 (rank n)) true 0
  simp only [sum,zero_add,zero_mul,if_true] at h
  have h' := signed_squares (k:=1) (by decide) terminal
  rw [show turnSign 1=1 by decide,one_mul] at h'
  simpa [polygon,edgeSum,det] using h.trans h'

end Conjectures.DivisorStaircase
