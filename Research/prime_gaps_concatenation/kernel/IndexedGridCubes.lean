import IndexedJumps
import GridPrimeJump

namespace FiroozCount

/-- In a consecutive cube jump, the prime rank before each divisor is its loop index. -/
def indexedCubeTest (quick : ℕ → ℕ → Option ℕ) (pc atPrime : ℕ → ℕ)
    (limit bound : ℕ) (rows : ℕ → PhiNode) (i : ℕ) : Bool :=
  let n := rows i
  let t := n.x / (n.prev + 1)
  if n.prev ≤ n.p ∧ n.p ≤ limit ∧ n.p ≤ bound ∧ t ≤ limit ∧ t < (n.prev + 1)^2 then
    match hintedRead quick rows i n.x n.prev n.left with
    | some v => decide (n.val = v - indexedJump pc pc atPrime ⟨i, n.x, n.prev, n.p, 0⟩)
    | none => false
  else false

theorem indexed_cube_test_ok {quick : ℕ → ℕ → Option ℕ} {pc atPrime : ℕ → ℕ}
    {limit bound i : ℕ} {rows : ℕ → PhiNode}
    (leaf : ∀ x a v, quick x a = some v → v = phi x a.factorial)
    (rank : ∀ t ≤ limit, pc t = t.primeCounting)
    (idx : ∀ t ≤ bound, t.Prime → atPrime (t.primeCounting - 1) = t)
    (past : ∀ j < i, (rows j).val = phi (rows j).x (rows j).p.factorial)
    (ok : indexedCubeTest quick pc atPrime limit bound rows i = true) :
    (rows i).val = phi (rows i).x (rows i).p.factorial := by
  simp only [indexedCubeTest] at ok
  split at ok
  · rename_i h
    obtain ⟨ordered, ranked, indexed, fits, square⟩ := h
    split at ok
    · rename_i v found
      have result := of_decide_eq_true ok
      rw [hinted_read_ok leaf past found] at result
      let r : JumpReceipt := ⟨i, (rows i).x, (rows i).prev, (rows i).p, 0⟩
      have fast := indexed_jump_ok (bound := (rows i).p) r rank
        (fun t ht => rank t (ht.trans ranked)) (fun t ht => idx t (ht.trans indexed))
        ordered le_rfl fits
      have math := jump_loss_ok (pc := Nat.primeCounting) (limit := limit)
        (fun _ _ => rfl) idx ordered ranked indexed fits square
      exact result.trans ((congrArg (fun z => phi (rows i).x (rows i).prev.factorial - z) fast).trans math.symm)
    · contradiction
  · contradiction

/-- Use the checked grid and square jumps together with the indexed cube calculation. -/
def indexedGridNode (quick cache : ℕ → ℕ → Option ℕ) (gap : ℕ → ℕ → Bool)
    (pc atPrime : ℕ → ℕ) (limit bound : ℕ) (rows : ℕ → PhiNode) (i : ℕ) :=
  if (rows i).right = 4294967294 then indexedCubeTest quick pc atPrime limit bound rows i
  else if (rows i).right = 4294967293 then gridJumpTest quick cache pc atPrime limit bound rows i
  else hintNode quick gap pc limit rows i

theorem indexed_grid_sound {quick cache : ℕ → ℕ → Option ℕ} {gap : ℕ → ℕ → Bool}
    {pc atPrime : ℕ → ℕ} {limit bound n : ℕ} {rows : ℕ → PhiNode}
    (leaf : ∀ x a v, quick x a = some v → v = phi x a.factorial) (cached : CacheSound cache)
    (gaps : GapSound gap) (rank : ∀ t ≤ limit, pc t = t.primeCounting)
    (idx : ∀ t ≤ bound, t.Prime → atPrime (t.primeCounting - 1) = t)
    (all : ∀ i < n, indexedGridNode quick cache gap pc atPrime limit bound rows i = true)
    (i : ℕ) (hi : i < n) : (rows i).val = phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have past (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    have ok := all i hi
    unfold indexedGridNode at ok
    split at ok
    · exact indexed_cube_test_ok leaf rank idx past ok
    · split at ok
      · exact grid_test_ok leaf cached rank idx past ok
      · unfold hintNode at ok
        split at ok
        · exact square_hint_ok leaf rank past ok
        · exact ordinary_hint_ok leaf gaps past ok

end FiroozCount
#print axioms FiroozCount.indexed_grid_sound
