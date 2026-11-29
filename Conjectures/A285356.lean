/-
Exactly 59 nonincreasing rows

Exactly which rows of Höft’s divisor staircase are nonincreasing?

Höft listed 59 row numbers and tested his conjectured classification up to five million.
The proof gives the exact list for every positive n. Its largest element is 155. For
every n > 231 it locates the rightmost inversion and proves that all subsequent entries
are 1. It also certifies the two exceptions at 174 and 231 to the stronger bound on the
inversion column. The classification covers all four conjectures in the companion entry.
Höft’s 2017 note illustrates the position formula. LeftToSolve lists A237591, and its
signed proof includes this companion theorem.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A285356.md
-/

module

public import Conjectures.StaircaseInversions

/-! # The 59 rows with nonincreasing staircase lengths

Hartmut Höft posed four conjectures on OEIS A285356 and illustrated
the rightmost-inversion formula. The triangular-level inequalities
apply above 231. Only the remaining 231 rows need a finite check.
-/

@[expose] public section
namespace Conjectures.DivisorStaircase

def listed : List ℕ :=
  [1,2,3,4,5,6,7,8,9,10,11,12,13,15,16,17,18,19,21,22,23,24,26,28,29,30,
   31,32,36,37,38,40,41,45,46,47,48,51,55,57,58,59,66,67,70,71,78,79,80,
   84,92,93,94,108,109,120,136,137,155]

def rowSize (n : ℕ) := ((8*n+1).sqrt-1)/2
def noninc (n : ℕ) := ∀ j, 2≤j → j≤rank n → run n j≤run n (j-1)
def good (n : ℕ) := (List.range (rowSize n-1)).all fun j => decide (run n (j+2)≤run n (j+1))

theorem good_iff (n : ℕ) : good n=true ↔ noninc n := by
  rw [good,List.all_eq_true]
  simp only [List.mem_range,decide_eq_true_eq]
  unfold noninc
  rw [rank_sqrt]
  change (∀ j, j<rowSize n-1 → _) ↔ ∀ j, 2≤j → j≤rowSize n → _
  constructor
  · intro h j hj hr
    obtain ⟨v,rfl⟩ := Nat.exists_eq_add_of_le hj
    simpa only [show 2+v=v+2 by omega,show v+2-1=v+1 by omega] using h v (by omega)
  · intro h j hj
    simpa only [show j+2-1=j+1 by omega] using h (j+2) (by omega) (by omega)

def position (n : ℕ) := rowSize n-rowSize (tri (rowSize n+1)-1-n)

theorem position_eq (n : ℕ) : position n=rightmost n := by
  simp only [position,rowSize,rightmost,gap,rank_sqrt]

def candidate (n : ℕ) := if n=174 then 12 else if n=231 then 14 else position n

def validStep (n k : ℕ) := 2≤k ∧ k≤rowSize n ∧ run n (k-1)=1 ∧ run n k=2
def allowed (n k : ℕ) := n≤k*(k+1) ∨ (n=174 ∧ k=12) ∨ (n=231 ∧ k=14)

instance (n k : ℕ) : Decidable (validStep n k) := by unfold validStep; infer_instance
instance (n k : ℕ) : Decidable (allowed n k) := by unfold allowed; infer_instance

set_option maxRecDepth 20000 in
set_option maxHeartbeats 1200000 in
private theorem finite_good : ∀ n : Fin 232,
    (0<n.val ∧ good n.val=true) ↔ n.val∈listed := by decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 1200000 in
private theorem finite_step : ∀ n : Fin 232, 155<n.val →
    validStep n.val (candidate n.val) ∧ allowed n.val (candidate n.val) := by decide +kernel

theorem count_list : listed.length=59 ∧ listed.Nodup := by decide +kernel

theorem classification (n : ℕ) : (0<n ∧ noninc n) ↔ n∈listed := by
  by_cases h : n≤231
  · simpa only [good_iff] using finite_good ⟨n,by omega⟩
  have ⟨lo,hi,h₁,h₂,_⟩ := last_step (show 231<n by omega)
  have outside : n∉listed := by
    intro hm
    have bound : ∀ a∈listed, a≤155 := by decide +kernel
    have := bound n hm
    omega
  constructor
  · rintro ⟨_,non⟩
    have := non _ lo hi
    omega
  · exact fun hn => (outside hn).elim

theorem inversion_above {n : ℕ} (h : 155<n) : ∃ k, validStep n k ∧ allowed n k := by
  by_cases hn : n≤231
  · exact ⟨_,finite_step ⟨n,by omega⟩ h⟩
  have ⟨a,b,c,d,_⟩ := last_step (show 231<n by omega)
  exact ⟨rightmost n,⟨a,(show rightmost n≤rowSize n from b.trans (rank_sqrt n).le),c,d⟩,Or.inl (cutoff (by omega))⟩

theorem exceptions :
    (∀ k : Fin 22, validStep 174 k → 174≤k.val*(k.val+1) → False) ∧
    (∀ k : Fin 22, validStep 231 k → 231≤k.val*(k.val+1) → False) := by decide +kernel

end Conjectures.DivisorStaircase
