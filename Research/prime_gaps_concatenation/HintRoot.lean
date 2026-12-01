import HintedTrace
namespace FiroozCount
theorem hint_root {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode}
    {pc : ℕ→ℕ} {cap index x p y v limit : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (ranks : ∀ n≤limit,pc n=n.primeCounting)
    (all : ∀ i<cap,hintNode quick adjacent pc limit rows i=true) (bound : index<cap)
    (root : (rows index).x=x ∧ (rows index).p=p ∧ (rows index).val=v)
    (lower : p≤y) (within : y≤limit) (flat : pc p=pc y) : phi x y.factorial=v := by
  have eq:=hint_sound leaf gaps ranks all index bound
  rw [root.1,root.2.1,root.2.2] at eq
  rw [ranks _ (lower.trans within),ranks _ within] at flat
  exact (phi_flat lower flat x).symm.trans eq.symm
end FiroozCount
#print axioms FiroozCount.hint_root
