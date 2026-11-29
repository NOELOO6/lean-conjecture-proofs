module

public import Conjectures.DeletionRows

/-! # Coupling two vacancy maps while an entire triangular row is processed -/

@[expose] public section
namespace Conjectures.ColumnDeletion

theorem match_moves {w v : Word} {a b l : ℕ} {f : ℕ → ℕ}
    (init : ∀ x,vacancy w a x=f (vacancy v b x))
    (labels : ∀ j<l,w (a+j)=v (b+j)) :
    ∀ j≤l, ∀ x,vacancy w (a+j) x=f (vacancy v (b+j) x) := by
  intro j;induction j with
  | zero => intro _ x;exact init x
  | succ j ih =>
    intro le x
    change vacancy w (a+j) (skip (w (a+j)) x)=f (vacancy v (b+j) (skip (v (b+j)) x))
    rw [labels j (by omega)];exact ih (by omega) _

theorem constant_moves {w : Word} {a l k : ℕ} (h : ∀ j<l,w (a+j)=k) :
    ∀ j≤l, ∀ x,vacancy w (a+j) x=vacancy w a (if x<k then x else x+j) := by
  intro j;induction j with
  | zero => intro _ x;simp
  | succ j ih =>
    intro le x
    change vacancy w (a+j) (skip (w (a+j)) x)=_
    rw [h j (by omega),ih (by omega),skip]
    by_cases lt : x<k
    · simp [lt]
    · simp [lt,show ¬x+1<k by omega];congr 1;omega

theorem short_labels {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w) (t : ℕ) :
    ∀ j<r*(t+1),erase r w j≤t := by
  intro j hj
  have q : j/r<t+1 := (Nat.div_lt_iff_lt_mul hr).mpr (by simpa [mul_comm] using hj)
  exact le_trans (by simpa only [erase,kept_decomp hr] using (h (j/r)).1 (j%r) (Nat.mod_lt _ hr)) (by omega)

theorem prefix_match {w : Word} {r t : ℕ} (hr : 0<r)
    (h : ∀ x,vacancy w (rowStart r t) x=embed (r+1) t (vacancy (erase r w) (r*t) x)) :
    ∀ j≤r, ∀ x,vacancy w (rowStart r t+j) x=
      embed (r+1) t (vacancy (erase r w) (r*t+j) x) := by
  apply match_moves h
  intro j hj;rw [erase,kept_at hj]

theorem insertion_boundary {r t : ℕ} {v : Word}
    (tail : ∀ x,t≤x → vacancy v (r*(t+1)) x=r*(t+1)+x) (x : ℕ) :
    embed (r+1) t (vacancy v (r*(t+1)) (if x<t+1 then x else x+(t+1)))=
      embed (r+1) (t+1) (vacancy v (r*(t+1)) x) := by
  have e : (r+1)*(t+1)=r*(t+1)+(t+1) := by ring
  by_cases h : x<t+1
  · rw [if_pos h]
    have ub:=(vacancy_bounds v (r*(t+1)) x).2
    have b : vacancy v (r*(t+1)) x<(r+1)*(t+1) := by omega
    rw [embed_low (by omega) b,embed_low (by omega) (show vacancy v (r*(t+1)) x<(r+1)*(t+1+1) by nlinarith)]
  · rw [if_neg h,tail (x+(t+1)) (by omega),tail x (by omega)]
    have a : (r+1)*t≤r*(t+1)+(x+(t+1)) := by nlinarith
    have b : (r+1)*(t+1)≤r*(t+1)+x := by omega
    rw [embed_high (by omega) a,embed_high (by omega) b,tri];omega

theorem row_match {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w) (t : ℕ) :
    ∀ x,vacancy w (rowStart r t) x=embed (r+1) t (vacancy (erase r w) (r*t) x) := by
  induction t with
  | zero => intro x;simp [rowStart,vacancy,embed,tri]
  | succ t ih =>
    intro x
    have m:=prefix_match hr ih r le_rfl
    have b:=constant_moves ((h t).2) (t+1) le_rfl x
    rw [start_succ,show rowStart r t+r+t+1=(rowStart r t+r)+(t+1) by omega,b,m,
      show r*t+r=r*(t+1) by ring]
    exact insertion_boundary (vacancy_tail (short_labels hr h t)) x

theorem small_address {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w)
    (t : ℕ) {u : ℕ} (hu : u<r) :
    address w (rowStart r t+u)=kept (r+1) (address (erase r w) (r*t+u)) := by
  have word : w (rowStart r t+u)=erase r w (r*t+u) := by rw [erase,kept_at hu]
  unfold address;rw [prefix_match hr (row_match hr h t) u hu.le,word]
  apply embed_low (by omega)
  have b:=(vacancy_bounds (erase r w) (r*t+u) (erase r w (r*t+u))).2
  have a:=short_labels hr h t (r*t+u) (by nlinarith)
  nlinarith

theorem block_address {w : Word} {r : ℕ} (hr : 0<r) (h : Layout r w) (t : ℕ) {j : ℕ} (hj : j<t+1) :
    address w (rowStart r t+r+j)=rowStart (r+1) t+(r+1)+j := by
  rw [address,(h t).2 j hj,constant_moves ((h t).2) j hj.le,
    if_neg (by omega : ¬t+1<t+1),prefix_match hr (row_match hr h t) r le_rfl,
    show r*t+r=r*(t+1) by ring,vacancy_tail (short_labels hr h t) (t+1+j) (by omega)]
  rw [embed_high (by omega) (show (r+1)*t≤r*(t+1)+(t+1+j) by nlinarith)]
  unfold rowStart;ring

end Conjectures.ColumnDeletion
