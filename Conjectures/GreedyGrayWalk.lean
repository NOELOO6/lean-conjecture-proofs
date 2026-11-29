module

public import Conjectures.MergeRulerRows

/-! # The least-unused-bit walk

At step k of the increment ending at j the current value is j−2^k.
A departure toggling bit b from this same value x can only occur in
row x+2^b. Those rows occur in increasing order of b, so all smaller
buttons have been used and the proposed button is fresh.
-/

@[expose] public section
namespace Conjectures.GreedyGray
noncomputable section

theorem next_inside {n : ℕ} (more : button n<level (row n+1)) :
    row (n+1)=row n ∧ button (n+1)=button n+1 := by
  have h:=in_row n
  have e : row (n+1)=row n := row_at (by omega) (by rw [start];unfold button at more;omega)
  exact ⟨e,by simp only [button,e];omega⟩

theorem next_last {n : ℕ} (last : ¬button n<level (row n+1)) :
    row (n+1)=row n+1 ∧ button (n+1)=0 := by
  have lim:=button_le n;have h:=in_row n
  have e : n+1=start (row n+1) := by rw [start];unfold button at last lim;omega
  have r : row (n+1)=row n+1 := row_at e.ge (by rw [e];exact start_strict (Nat.lt_succ_self _))
  exact ⟨r,by rw [button,r,e,Nat.sub_self]⟩

theorem at_zero : row 0=0 ∧ button 0=0 ∧ vertex 0=0 := by
  have a : row 0=0 := row_at (by decide) (by simp [start])
  simp [a,button,vertex]

theorem xor_scale (q k : ℕ) : (q*2^k) ^^^ (2^k)=(q ^^^ 1)*2^k := by
  simpa only [Nat.shiftLeft_eq,one_mul] using (@Nat.shiftLeft_xor_distrib k q 1).symm

theorem quotient (n : ℕ) : ∃ q, row n+1=(q+1)*2^button n ∧ vertex n=q*2^button n := by
  obtain ⟨d,hd⟩:=event_dvd n
  cases d with
  | zero => simp at hd
  | succ q =>
    have e : row n+1=(q+1)*2^button n := by rw [hd,Nat.mul_comm]
    exact ⟨q,e,by rw [vertex,e,Nat.add_mul,one_mul];omega⟩

theorem more_iff {n q : ℕ} (h : row n+1=(q+1)*2^button n) :
    button n<level (row n+1) ↔ Odd q := by
  have p : 0<2^button n := by positivity
  rw [level,← Nat.succ_le_iff,← Nat.prime_two.pow_dvd_iff_le_factorization (Nat.succ_ne_zero _),pow_succ]
  change 2^button n*2∣row n+1 ↔ Odd q
  rw [h]
  rw [Nat.mul_comm (2^button n) 2,Nat.mul_dvd_mul_iff_right p]
  rw [Nat.odd_iff]
  omega

theorem toggle (n : ℕ) : vertex (n+1)=vertex n ^^^ 2^button n := by
  obtain ⟨q,hj,hx⟩:=quotient n
  rw [hx,xor_scale]
  by_cases more : button n<level (row n+1)
  · obtain ⟨r,b⟩:=next_inside more
    rw [vertex,r,b,pow_succ,hj,Nat.xor_one_of_odd ((more_iff hj).mp more),
      Nat.mul_comm (2^button n) 2,← Nat.sub_mul]
    <;> congr 1 <;> omega
  · obtain ⟨r,b⟩:=next_last more
    have ev : Even q := Nat.not_odd_iff_even.mp ((more_iff hj).not.mp more)
    rw [vertex,r,b,pow_zero,Nat.add_sub_cancel,hj,Nat.xor_one_of_even ev]

theorem difference (n : ℕ) : ((vertex (n+1):ℤ)-(vertex n:ℤ)).natAbs=2^button n := by
  obtain ⟨q,hj,hx⟩:=quotient n
  rw [toggle,hx,xor_scale]
  rcases Nat.even_or_odd q with ev|od
  · rw [Nat.xor_one_of_even ev,Nat.add_mul,one_mul,Nat.cast_add,add_sub_cancel_left];rfl
  · obtain ⟨v,e⟩:=od
    rw [Nat.xor_one_of_odd (show Odd q from ⟨v,e⟩)]
    have h : q=(q-1)+1 := by omega
    have e : q*2^button n=(q-1)*2^button n+2^button n := by
      nth_rw 1 [h];rw [Nat.add_mul,one_mul]
    conv_lhs => arg 1;rhs;rw [e]
    rw [Nat.cast_add,sub_add_cancel_left]
    simp

def Used (a b : ℕ → ℕ) (n k : ℕ) := ∃ u,u<n ∧ a u=a n ∧ b u=k
def Greedy (a b : ℕ → ℕ) := a 0=0 ∧ ∀ n,
  a (n+1)=a n ^^^ 2^b n ∧ ¬Used a b n (b n) ∧ ∀ k<b n,Used a b n k

theorem is_greedy : Greedy vertex button :=
  ⟨at_zero.2.2,fun n => ⟨toggle n,fun h => (Nat.lt_irrefl _) ((button_prior ..).mp h),
    fun k h => (button_prior n k).mpr h⟩⟩

theorem greedy_unique {a b : ℕ → ℕ} (g : Greedy a b) : ∀ n,a n=vertex n ∧ b n=button n := by
  intro n
  induction n using Nat.strong_induction_on with | _ n ih
  have v : a n=vertex n := by
    cases n with
    | zero => exact g.1.trans at_zero.2.2.symm
    | succ t =>
      obtain ⟨a',b'⟩:=ih t (by omega)
      rw [(g.2 t).1,a',b',← toggle]
  have seen (k : ℕ) : Used a b n k ↔ k<button n := by
    rw [← button_prior]
    constructor <;> rintro ⟨u,hu,e,f⟩ <;> refine ⟨u,hu,?_,?_⟩ <;>
      simp_all only [v,(ih u hu).1,(ih u hu).2]
  refine ⟨v,le_antisymm ?_ ?_⟩
  · by_contra! h
    exact Nat.lt_irrefl _ ((seen _).mp ((g.2 n).2.2 _ h))
  · by_contra! h
    exact (g.2 n).2.1 ((seen _).mpr h)

end
end Conjectures.GreedyGray
