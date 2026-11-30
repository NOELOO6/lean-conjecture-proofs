import Conjectures.LargeRecordPrefix
import Conjectures.LargeRecordTail

namespace Conjectures.LargeRecords

noncomputable def nthRecord (n : ℕ) : ℕ := Nat.nth Record (n-1)

private def sample (i : ℕ) := prefixNumbers.getD i 0

set_option maxRecDepth 8192 in
private theorem ranks_checked : (List.range 152).all (fun i =>
    decide (sample i ≤ 60540480 ∧ sample i ∈ prefixNumbers ∧
       (prefixNumbers.toFinset.filter (· < sample i)).card=i)) = true := by decide +kernel

theorem prefix_rank (i : ℕ) (hi : i<152) : Nat.nth Record i = sample i := by
  classical
  obtain ⟨hb,hm,hc⟩ := of_decide_eq_true (List.all_eq_true.mp ranks_checked i (List.mem_range.mpr hi))
  have hpred : Record (sample i) := (prefix_iff hb).2 hm
  let x := sample i
  have eqset : (Finset.range x).filter Record = prefixNumbers.toFinset.filter (· < x) := by
    ext j
    simp only [Finset.mem_filter,Finset.mem_range,List.mem_toFinset]
    constructor
    · rintro ⟨hj,hr⟩
      exact ⟨(prefix_iff (by change j≤60540480; change j<sample i at hj; omega)).1 hr,hj⟩
    · rintro ⟨hj,lt⟩
      exact ⟨lt,(prefix_iff (by change j≤60540480; change j<sample i at lt; omega)).2 hj⟩
  have hcount : Nat.count Record x = i := by rw [Nat.count_eq_card_filter_range,eqset]; exact hc
  calc
    Nat.nth Record i = Nat.nth Record (Nat.count Record x) := congrArg (Nat.nth Record) hcount.symm
    _ = sample i := Nat.nth_count hpred

private def jump (i : ℕ) : ℕ := if prefixNumbers.contains (sample (i+1)-sample i) then 1 else 2

set_option maxRecDepth 8192 in
private theorem initial_checked : (List.range 150).all (fun i =>
    decide (0<jump i ∧ i+jump i<152 ∧
      sample (i+jump i)-sample i ≤ 60540480 ∧
      sample (i+jump i)-sample i ∈ prefixNumbers)) = true := by decide +kernel

theorem first_zero :
    (∀ n : ℕ, 1≤n → n<151 → ∃ k : ℕ, 1≤k ∧ Record (nthRecord (n+k)-nthRecord n)) ∧
      ∀ k : ℕ, 1≤k → ¬Record (nthRecord (151+k)-nthRecord 151) := by
  constructor
  · intro n hn htop
    let i := n-1
    have hi : i<150 := by dsimp [i]; omega
    obtain ⟨hk,ht,hb,hm⟩ := of_decide_eq_true (List.all_eq_true.mp initial_checked i (List.mem_range.mpr hi))
    refine ⟨jump i,hk,?_⟩
    have hj : n+jump i-1=i+jump i := by dsimp [i]; omega
    change Record (Nat.nth Record (n+jump i-1) - Nat.nth Record i)
    rw [hj,prefix_rank _ ht,prefix_rank i (by omega)]
    exact (prefix_iff hb).2 hm
  · intro k hk hw
    have base : nthRecord 151 = 56548800 := by
      change Nat.nth Record 150 = _
      rw [prefix_rank 150 (by decide)]
      decide
    rw [base] at hw
    let y := nthRecord (151+k)
    have hd : Record (y-56548800) := hw
    have hygt : 56548800<y := by have := hd.1; omega
    have hr : y∈insert 0 (Set.ofPred Record) :=
      Nat.range_nth_subset ⟨151+k-1,rfl⟩
    have hy : Record y := by rcases hr with hz|yes; exact (by change y=0 at hz; omega); exact yes
    apply no_separation hd
    rwa [Nat.sub_add_cancel (Nat.le_of_lt hygt)]

#print axioms first_zero
end Conjectures.LargeRecords
