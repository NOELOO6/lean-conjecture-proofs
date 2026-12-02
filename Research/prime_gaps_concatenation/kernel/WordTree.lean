import WheelByteRanks

namespace FiroozCount.Wheel30

/-- Zero-copy inductive binary dispatch tree for packed 30-wheel byte-rank pages.
Because subtrees take no lambda argument, Lean's kernel traverses nodes via O(1)
projection with zero AST substitution/copying per lookup. -/
inductive WordTree where
  | leaf (data : ℕ)
  | node (cut : ℕ) (left right : WordTree)

def WordTree.get : WordTree → ℕ → ℕ
  | .leaf data, _ => data
  | .node cut left right, p =>
    match Nat.blt p cut with
    | true => left.get p
    | false => right.get p

theorem wordTree_oracle {tree : WordTree} {word : ℕ → ℕ} {size pages cap : ℕ}
    (agree : ∀ p < pages, tree.get p = word p)
    (orig : ∀ n ≤ cap, bytePrimeCount word size n = n.primeCounting)
    (bound : ∀ n ≤ cap, (n + 1) / 30 / size < pages)
    (n : ℕ) (hn : n ≤ cap) :
    bytePrimeCount tree.get size n = n.primeCounting := by
  have eq : bytePrimeCount tree.get size n = bytePrimeCount word size n := by
    unfold bytePrimeCount
    dsimp only
    rw [agree _ (bound n hn)]
  exact eq.trans (orig n hn)

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.wordTree_oracle
