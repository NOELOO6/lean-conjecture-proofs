import RevealedTrace
import DirectLoss
namespace FiroozCount

def gapTest (previous pc : ℕ → ℕ) (flag : ℕ → Bool) (bound p : ℕ) :=
  decide (previous p = 0) || tableGap pc flag bound p (previous p)

theorem covered_gaps {previous pc : ℕ → ℕ} {flag : ℕ → Bool} {bound : ℕ}
    (rank : ∀ t ≤ bound, pc t = t.primeCounting)
    (bits : ∀ t ≤ bound, flag t = decide t.Prime)
    (ok : ∀ p ≤ bound, gapTest previous pc flag bound p = true) :
    GapSound (prevGate previous bound) := by
  intro p b h
  obtain ⟨le, nz, eq⟩ := of_decide_eq_true h
  have g := ok p le
  simp only [gapTest,nz,decide_false,Bool.false_or] at g
  exact eq ▸ table_gap_ok rank bits _ _ g

def rankLeaf (pc : ℕ → ℕ) (limit : ℕ) (r : PhiReceipt) :=
  decide (r.x ≤ limit ∧ r.p ≤ limit ∧ r.x < (r.p+1)^2 ∧ r.val = easyPhi pc (pc r.p) r.x)

theorem rank_leaf_ok {pc : ℕ → ℕ} {limit : ℕ} (rank : ∀ t ≤ limit, pc t = t.primeCounting)
    {r : PhiReceipt} (h : rankLeaf pc limit r = true) : r.val = phi r.x r.p.factorial := by
  obtain ⟨hx,hp,sq,v⟩ := of_decide_eq_true h
  rw [v, rank _ hp, easyPhi_spec rank hx sq]

def gridLeaf (cache : ℕ → ℕ → Option ℕ) (flag : ℕ → Bool) (bound : ℕ) (r : PhiReceipt) :=
  decide (r.p ≤ bound) && flag r.p && decide (cache r.p r.x = some r.val)

theorem grid_leaf_ok {cache : ℕ → ℕ → Option ℕ} {flag : ℕ → Bool} {bound : ℕ}
    (valid : CacheSound cache) (bits : ∀ t ≤ bound, flag t = decide t.Prime)
    {r : PhiReceipt} (h : gridLeaf cache flag bound r = true) : r.val = phi r.x r.p.factorial := by
  simp only [gridLeaf,Bool.and_eq_true,decide_eq_true_eq] at h
  have pr := h.1.2
  rw [bits _ h.1.1] at pr
  exact valid _ _ _ (of_decide_eq_true pr) h.2
end FiroozCount
#print axioms FiroozCount.covered_gaps
#print axioms FiroozCount.grid_leaf_ok
