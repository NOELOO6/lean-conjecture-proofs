module

public import Conjectures.StaircaseLevels
public import Mathlib.Data.Nat.Sqrt

/-! # The rightmost inversion in the consecutive-partition staircase

Index a row of length r backwards from r+1. At reverse offset q,
the triangular number T(q) determines which side of the next change
contains a given row. The first change gives the last inversion.
-/

@[expose] public section
namespace Conjectures.DivisorStaircase

theorem rank_sqrt (n : ℕ) : rank n=((8*n+1).sqrt-1)/2 := by
  have a := rank_le n
  have b := rank_lt n
  have c := twice_tri (rank n)
  have d := twice_tri (rank n+1)
  have l := Nat.sqrt_le (8*n+1)
  have u := Nat.lt_succ_sqrt (8*n+1)
  have h₁ : 2*rank n+1≤(8*n+1).sqrt := by
    by_contra! h
    have hh := Nat.mul_self_le_mul_self (show (8*n+1).sqrt+1≤2*rank n+1 by omega)
    nlinarith
  have h₂ : (8*n+1).sqrt<2*rank n+3 := by
    by_contra! h
    have hh := Nat.mul_self_le_mul_self h
    nlinarith
  omega

def gap (n : ℕ) := tri (rank n+1)-1-n
def rightmost (n : ℕ) := rank n-rank (gap n)

theorem gap_eq (n : ℕ) : n+gap n+1=tri (rank n+1) := by
  have := rank_lt n
  unfold gap
  omega

theorem gap_le (n : ℕ) : gap n≤rank n := by
  have h := gap_eq n
  rw [tri_succ] at h
  have := rank_le n
  omega

private theorem low_level {n i q : ℕ} (hi : 0 < i) (hr : i+q=rank n+1)
    (hq : tri q≤gap n) : levels n i=q := by
  have g := gap_eq n
  rw [←hr,tri_add] at g
  have h := gap_le n
  have hq' := le_tri q
  apply levels_eq hi <;> simp only [Nat.mul_add,Nat.mul_one] at * <;> omega

private theorem high_level {n i q : ℕ} (hi : 0 < i) (hr : i+q=rank n+1)
    (hq : gap n<tri q) (hq' : tri q≤gap n+i) : levels n i=q+1 := by
  have g := gap_eq n
  rw [←hr,tri_add] at g
  apply levels_eq hi <;> simp only [Nat.mul_add,Nat.mul_one] at * <;> omega

theorem room {n : ℕ} (hn : 231<n) : 3*(rank (gap n)+1)<rank n := by
  have r : 21≤rank n := le_rank.mpr (by change 231≤n; omega)
  have h := gap_le n
  have t := rank_le (gap n)
  have d := twice_tri (rank (gap n))
  by_cases a : rank n=21
  · have g := gap_eq n
    rw [a] at g
    change n+gap n+1=253 at g
    have b : rank (gap n)<6 := by
      by_contra! v
      have := le_rank.mp v
      change 21≤gap n at this
      omega
    omega
  · by_cases b : rank (gap n)≤6
    · omega
    · obtain ⟨x,hx⟩ := Nat.exists_eq_add_of_le (show 7≤rank (gap n) by omega)
      rw [hx] at d t ⊢
      nlinarith [Nat.zero_le (x*x)]

theorem cutoff {n : ℕ} (hn : 231<n) : n≤rightmost n*(rightmost n+1) := by
  let z := rank (gap n)
  have h := room hn
  change 3*(z+1)<rank n at h
  obtain ⟨u,hu⟩ := Nat.exists_eq_add_of_le (show 3*(z+1)+1≤rank n by omega)
  have k : rightmost n=2*z+4+u := by unfold rightmost; change rank n-z=_; omega
  have g := gap_eq n
  have d := twice_tri (rank n+1)
  have e := twice_tri z
  have t : tri z≤gap n := rank_le _
  rw [hu] at d g
  rw [k]
  nlinarith [Nat.zero_le (z*u),Nat.zero_le (u*u)]

theorem last_step {n : ℕ} (hn : 231<n) :
    2≤rightmost n ∧ rightmost n≤rank n ∧
    run n (rightmost n-1)=1 ∧ run n (rightmost n)=2 ∧
    ∀ i, rightmost n < i → i≤rank n → run n i=1 := by
  let z := rank (gap n)
  let k := rightmost n
  have room' := room hn
  change 3*(z+1)<rank n at room'
  have eq : k+z=rank n := by change rank n-z+z=rank n; omega
  have hz : tri z≤gap n := rank_le _
  have hz' : gap n<tri (z+1) := rank_lt _
  have low := low_level (n:=n) (i:=k+1) (q:=z) (by omega) (by omega) hz
  have high := high_level (n:=n) (i:=k) (q:=z+1) (by omega) (by omega) hz'
    (by rw [tri_succ]; omega)
  have prev := high_level (n:=n) (i:=k-1) (q:=z+1+1) (by omega) (by omega)
    (by rw [tri_succ]; omega) (by rw [tri_succ,tri_succ]; omega)
  change 2≤k ∧ k≤rank n ∧ run n (k-1)=1 ∧ run n k=2 ∧ _
  refine ⟨by omega,by omega,?_,?_,?_⟩
  · unfold run
    rw [show k-1+1=k by omega,prev,high]
    omega
  · unfold run
    rw [high,low]
    omega
  · intro i hi hr
    let q := rank n-i
    have e : i+q=rank n := by dsimp [q]; omega
    have h₁ := low_level (n:=n) (i:=i) (q:=q+1) (by omega) (by omega)
      ((tri_mono (show q+1≤z by omega)).trans hz)
    have h₂ := low_level (n:=n) (i:=i+1) (q:=q) (by omega) (by omega)
      ((tri_mono (show q≤z by omega)).trans hz)
    unfold run
    omega

end Conjectures.DivisorStaircase
