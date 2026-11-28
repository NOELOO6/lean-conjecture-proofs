module

public import Conjectures.StaircaseWidths

/-! # Diagonal coordinates of the symmetric path

Each up or left unit step decreases x−y by one. At a fixed distance
t from the diagonal, the y-coordinate counts the up steps already
taken. Clipping the cumulative counts at t computes this coordinate.
-/

@[expose] public section
namespace Conjectures.DivisorStaircase
open Finset

def climb (v : Bool) : List ℕ → ℕ → ℕ
  | [],_ => 0
  | d::ds,s => (if v then min d s else 0)+climb (!v) ds (s-d)

def clipped (t : ℕ) : List ℕ → ℤ
  | [] => 0
  | d::ds => ((d+ds.sum-t:ℕ):ℤ)-clipped t ds

theorem climb_clip (ds : List ℕ) (t : ℕ) (v : Bool) :
    (climb v ds (ds.sum-t):ℤ)=if v then clipped t ds else (ds.sum-t:ℕ)-clipped t ds := by
  induction ds generalizing v with
  | nil => cases v <;> simp [climb,clipped]
  | cons d ds ih =>
    have e : d+ds.sum-t-d=ds.sum-t := by omega
    have h : min d (d+ds.sum-t)+(ds.sum-t)=d+ds.sum-t := by omega
    cases v <;> simp only [List.sum_cons,climb,clipped,Bool.false_eq_true,if_false,if_true,
      Bool.not_true,Bool.not_false,e,Nat.cast_add,ih] <;> omega

theorem signed_clip {n k m : ℕ} (hk : 0<k) (he : levels n (k+m)=0) (t : ℕ) :
    turnSign k*clipped t (entries n k m)=
      ∑ j∈range m, turnSign (k+j)*((levels n (k+j)-t:ℕ):ℤ) := by
  induction m generalizing k with
  | zero => simp [entries,clipped]
  | succ m ih =>
    have u : k+(m+1)=k+1+m := by omega
    have e := ih (k:=k+1) (by omega) (u ▸ he)
    have sum := entry_sum (n:=n) (k:=k) (m:=m+1) hk
    rw [he,Nat.add_zero] at sum
    change run n k+(entries n (k+1) m).sum=levels n k at sum
    rw [sum_range_succ']
    simp only [entries,clipped,sum,Nat.add_zero]
    rw [show (∑ j∈range m, turnSign (k+(j+1))*((levels n (k+(j+1))-t:ℕ):ℤ))=
      ∑ j∈range m, turnSign (k+1+j)*((levels n (k+1+j)-t:ℕ):ℤ) by
        apply sum_congr rfl; intro j _; rw [show k+(j+1)=k+1+j by omega],←e,turn_next]
    ring

theorem width_columns (n t : ℕ) :
    width n t=∑ k∈Icc 1 n,turnSign k*((levels n k-t:ℕ):ℤ) := by
  rw [width,sum_counted]
  apply sum_congr rfl
  intro k _
  simp only [partWidth,Prod.fst,Prod.snd]
  rw [←sum_filter]
  have eq : (Icc 1 (levels n k)).filter (fun a => t<a)=Icc (t+1) (levels n k) := by
    ext a; simp only [mem_filter,mem_Icc]; omega
  rw [eq,sum_const,Nat.card_Icc]
  rw [show levels n k+1-(t+1)=levels n k-t by omega]
  simp [nsmul_eq_mul,mul_comm]

def halfRuns (n : ℕ) := entries n 1 (rank n)
def yVertex (n t : ℕ) := climb true (halfRuns n) (n-t)

theorem half_sum (n : ℕ) : (halfRuns n).sum=n := by
  have he : levels n (1+rank n)=0 := level_zero (by omega) (by rw [Nat.add_comm]; exact rank_lt n)
  have s := entry_sum (n:=n) (k:=1) (m:=rank n) (by decide)
  rw [he,Nat.add_zero] at s
  simpa [levels,base,halfRuns] using s

theorem ordinate (n t : ℕ) : (yVertex n t:ℤ)=width n t := by
  have he : levels n (1+rank n)=0 := level_zero (by omega) (by rw [Nat.add_comm]; exact rank_lt n)
  have h := signed_clip (k:=1) (by decide) he t
  rw [show turnSign 1=1 by decide,one_mul,shift_sum (rank n)
    (fun k => turnSign k*((levels n k-t:ℕ):ℤ))] at h
  have a := climb_clip (halfRuns n) t true
  rw [half_sum n,if_pos rfl] at a
  rw [yVertex,a,width_columns]
  change clipped t (entries n 1 (rank n))=_
  rw [h]
  apply sum_subset
  · exact Icc_subset_Icc le_rfl ((le_tri _).trans (rank_le n))
  · intro k hk hn
    have hp := (mem_Icc.mp hk).1
    have notr : ¬k≤rank n := fun h => hn (mem_Icc.mpr ⟨hp,h⟩)
    have hz := level_zero hp (show n<tri k by have := le_rank (n:=n) (k:=k); omega)
    simp [hz]

theorem vertex_nesting (n t : ℕ) : yVertex n t≤yVertex (n+1) t := by
  exact_mod_cast (show (yVertex n t:ℤ)≤(yVertex (n+1) t:ℤ) by
    rw [ordinate,ordinate]; exact width_mono n t)

end Conjectures.DivisorStaircase
