import Conjectures.BinomialVectorRows
import Conjectures.BinomialVectorDigits

namespace Conjectures.BinomialVector
open Finset

def result (e : ℕ) (st : VecState) : ℕ :=
  (∑ s ∈ Icc 1 (e+1),st.1 s)+e*st.1 2

def input (i : ℕ) (st : VecState) : ℕ → ℕ := if i=0 then fun _ => 1 else st.2.1

lemma head_slot (v : List ℕ) (i e : ℕ) (l : List ℕ) (h : v.drop i=e::l) :
    v.getD i 0 = e := by
  have hh := congrArg (fun s : List ℕ => s[0]?) h
  simp only [List.getElem?_drop,Nat.add_zero,List.getElem?_cons_zero] at hh
  simp [List.getD_eq_getElem?_getD,hh]

lemma step_rows (v : List ℕ) (i e : ℕ) (st : VecState) (hg : v.getD i 0=e) :
    iStep v st i =
      let x := input i st
      let r := rows x st.2.2 e
      (r.1,if i+1<v.length then fun j => r.2.1 (j+e-v.getD (i+1) 0) else x,r.2.2) := by
  simp only [iStep,input,rows,hg]

/-- A suffix of the outer loop rebuilds the original integer one binary digit at a time. -/
theorem loop_correct (a : ℕ → ℕ) (ha : ∀ m k, a (2^m*(2*k+1)) =
    ∑ i ∈ range (m+1),(m+1).choose i*a (2^i*k))
    (v : List ℕ) (t : List ℕ) (i e b : ℕ) (st : VecState)
    (hd : v.drop i=e::t) (hs : (e::t).Pairwise (· ≥ ·))
    (hp : ∀ k∈e::t,0<k) (hx : ∀ j,j≤e → input i st (j+1)=a (2^j*b)) :
    result ((e::t).getLastD 0) ((List.range' i (t.length+1)).foldl (iStep v) st) =
      a ((e::t).foldl grow (2^e*b)) := by
  induction t generalizing i e b st with
  | nil =>
    simp only [List.length_nil,List.range'_succ,List.range'_zero,List.foldl_cons,List.foldl_nil,
      List.getLastD_eq_getLast?,List.getLast?_singleton,Option.getD_some]
    rw [step_rows v i e st (head_slot _ _ _ _ hd)]
    dsimp only [result]
    rw [rows_output _ _ e (hp e (by simp)),rows_correct a ha _ _ e b hx _ le_rfl]
    congr 1
    simp [grow];ring
  | cons f t ih =>
    have htail : v.drop (i+1)=f::t := by rw [List.drop_add_one_eq_tail_drop,hd];rfl
    have hlen := congrArg List.length hd
    simp only [List.length_drop,List.length_cons] at hlen
    have hnext : i+1<v.length := by omega
    have hfe : f≤e := (List.pairwise_cons.mp hs).1 f (by simp)
    have hsort := (List.pairwise_cons.mp hs).2
    have hpow : 2^(e-f)*2^f=2^e := by rw [←pow_add, Nat.sub_add_cancel hfe]
    let c := 2^(e-f)*(2*b+1)
    have hc : 2^f*c=grow (2^e*b) e := by
      unfold c grow
      rw [←mul_assoc,Nat.mul_comm (2^f),hpow];ring
    have hv : ∀ j,j≤f → input (i+1) (iStep v st i) (j+1)=a (2^j*c) := by
      intro j hj
      rw [step_rows v i e st (head_slot _ _ _ _ hd)]
      simp only [input, Nat.succ_ne_zero,if_false,hnext,if_true,head_slot _ _ _ _ htail]
      rw [show j+1+e-f=(j+(e-f))+1 by omega]
      change (rows (input i st) st.2.2 e).2.1 ((j+(e-f))+1) = _
      rw [rows_correct a ha (input i st) st.2.2 e b hx (j+(e-f)) (by omega)]
      simp only [c,pow_add,Nat.mul_assoc]
    have hh := ih (i+1) f c (iStep v st i) htail hsort (fun z hz => hp z (by simp [hz])) hv
    rw [hc] at hh
    simpa only [List.length_cons,List.range'_succ,List.foldl_cons,List.getLastD_eq_getLast?,
      List.getLast?_cons_cons] using hh

end Conjectures.BinomialVector
