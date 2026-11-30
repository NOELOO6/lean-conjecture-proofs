module
public import Registered
@[expose] public section
namespace PrimeArray
open OMA.S_oeis_a117351
def base (n : ℕ) := n*(n+1)/2
theorem base_succ (n : ℕ) : base (n+1) = base n+(n+1) := by
  unfold base
  rw [show (n+1)*(n+1+1)=n*(n+1)+(n+1)*2 by ring,Nat.add_mul_div_right _ _ (by decide : 0<2)]
theorem base_mono : Monotone base := monotone_nat_of_le_succ fun n => by rw [base_succ];omega
theorem base_ge (n : ℕ) : n≤base n := by
  induction n with
  | zero => decide
  | succ n ih => rw [base_succ];omega
theorem position_bounds (r c : ℕ) : base (r+c)≤position r c ∧ position r c<base (r+c+1) := by
  rw [base_succ]
  change base (r+c)≤base (r+c)+_ ∧ base (r+c)+_<_
  split <;> omega
theorem before {i j r c : ℕ} (lt : i+j<r+c) : position i j<position r c :=
  (position_bounds i j).2.trans_le ((base_mono lt).trans (position_bounds r c).1)
theorem position_injective {r c i j : ℕ} (he : position r c=position i j) : r=i ∧ c=j := by
  have hs : r+c=i+j := by
    rcases lt_trichotomy (r+c) (i+j) with h|h|h
    · exact False.elim ((before h).ne he)
    · exact h
    · exact False.elim ((before h).ne he.symm)
  unfold position at he
  simp only [hs] at he
  split at he <;> omega

abbrev ArrayFn := ℕ → ℕ → ℕ
noncomputable def pick (t : ℕ) : ArrayFn :=
  Nat.strongRecOn t (fun t rec r c =>
    sInf {m | Eligible (fun i j => if h : position i j<t then rec _ h i j else 0) r c m})

noncomputable def arr (r c : ℕ) := pick (position r c) r c

theorem eligible_congr {A B : ArrayFn} {r c : ℕ}
    (he : ∀ i j, position i j<position r c → A i j=B i j) (m : ℕ) :
    Eligible A r c m ↔ Eligible B r c m := by
  have er : (Finset.range c).sum (A r)=(Finset.range c).sum (B r) :=
    Finset.sum_congr rfl (fun j h => he r j (before (by have := Finset.mem_range.mp h;omega)))
  have ec : (Finset.range r).sum (fun i => A i c)=(Finset.range r).sum (fun i => B i c) :=
    Finset.sum_congr rfl (fun i h => he i c (before (by have := Finset.mem_range.mp h;omega)))
  simp only [Eligible,er,ec]
  constructor <;> rintro ⟨hm,hf,hr,hc⟩
  · exact ⟨hm,fun i j hl => (he i j hl) ▸ hf i j hl,hr,hc⟩
  · exact ⟨hm,fun i j hl => (he i j hl).symm ▸ hf i j hl,hr,hc⟩

theorem greedy_eq (r c : ℕ) : arr r c=sInf {m | Eligible arr r c m} := by
  unfold arr pick
  rw [Nat.strongRecOn_eq]
  congr 1
  ext m
  apply eligible_congr
  intro i j hl
  simp [hl]

theorem greedy_at {r c : ℕ} (h : ∃ m, Eligible arr r c m) :
    IsLeast {m | Eligible arr r c m} (arr r c) := by
  rw [greedy_eq]
  exact ⟨Nat.sInf_mem h,fun _ h => Nat.sInf_le h⟩

end PrimeArray
