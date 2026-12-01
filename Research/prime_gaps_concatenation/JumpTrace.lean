import TraceAccess
namespace FiroozCount

/-- Above the square root, every newly removed integer is one of the intervening primes. -/
theorem square_skip {x p q : ℕ} (qx : q≤p) (px : p<x) (sq : x<(q+1)^2) :
    phi x p.factorial=phi x q.factorial-(p.primeCounting-q.primeCounting) := by
  have sqp : x<(p+1)^2 := sq.trans_le (Nat.pow_le_pow_left (by omega) 2)
  have a:=easyPhi_spec (pc:=Nat.primeCounting) (limit:=x) (a:=q) (fun _ _=>rfl) (le_refl x) sq
  have b:=easyPhi_spec (pc:=Nat.primeCounting) (limit:=x) (a:=p) (fun _ _=>rfl) (le_refl x) sqp
  have qp : q.primeCounting≤p.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ qx)
  have pp : p.primeCounting≤x.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ px.le)
  simp only [easyPhi,if_neg (show x≠0 by omega)] at a b
  omega

def squareNode (quick : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit : ℕ) (rows : ℕ→PhiNode) (i : ℕ) :=
  let n:=rows i
  if n.prev≤n.p ∧ n.p≤limit ∧ n.p<n.x ∧ n.x<(n.prev+1)^2 then
    match readPhi quick rows i n.x n.prev n.left with
    | some a => decide (n.val=a-(pc n.p-pc n.prev))
    | none => false
  else false

theorem square_node_ok {quick : ℕ→ℕ→Option ℕ} {pc : ℕ→ℕ} {limit i : ℕ} {rows : ℕ→PhiNode}
    (leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (ranks : ∀ x≤limit,pc x=x.primeCounting)
    (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (ok : squareNode quick pc limit rows i=true) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  simp only [squareNode] at ok
  split at ok
  · rename_i h
    split at ok
    · rename_i a ha
      have v:=of_decide_eq_true ok
      rw [readPhi_sound leaves past ha,ranks _ h.2.1,ranks _ (h.1.trans h.2.1)] at v
      exact v.trans (square_skip h.1 h.2.2.1 h.2.2.2).symm
    · contradiction
  · contradiction

/-- The maximum 32-bit pointer tags a square-root jump. Ordinary rows retain both child pointers. -/
def mixedNode (quick : ℕ→ℕ→Option ℕ) (adjacent : ℕ→ℕ→Bool) (pc : ℕ→ℕ) (limit : ℕ)
    (rows : ℕ→PhiNode) (i : ℕ) :=
  if (rows i).right=4294967295 then squareNode quick pc limit rows i else linkedNode quick adjacent rows i

theorem ordinary_node_ok {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode} {i : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (ok : linkedNode quick adjacent rows i=true) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  simp only [linkedNode] at ok
  split at ok
  · rename_i guard
    obtain ⟨prime,lt,same⟩:=gaps _ _ guard
    split at ok
    · rename_i a b ha hb
      have left:=readPhi_sound leaf past ha
      have right:=readPhi_sound leaf past hb
      simp only [decide_eq_true_eq] at ok
      rw [ok,left,right,←phi_prime_jump prime lt same]
    · contradiction
  · contradiction

theorem mixed_sound {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode}
    {pc : ℕ→ℕ} {cap limit : ℕ} (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (ranks : ∀ x≤limit,pc x=x.primeCounting)
    (all : ∀ i<cap,mixedNode quick adjacent pc limit rows i=true) (i : ℕ) (hi : i<cap) :
    (rows i).val=phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have past (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    have ok:=all i hi
    unfold mixedNode at ok
    split at ok
    · exact square_node_ok leaf ranks past ok
    · exact ordinary_node_ok leaf gaps past ok

theorem mixed_root {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode}
    {pc : ℕ→ℕ} {cap index x p y v limit : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (ranks : ∀ n≤limit,pc n=n.primeCounting)
    (all : ∀ i<cap,mixedNode quick adjacent pc limit rows i=true) (bound : index<cap)
    (root : (rows index).x=x ∧ (rows index).p=p ∧ (rows index).val=v)
    (lower : p≤y) (within : y≤limit) (flat : pc p=pc y) : phi x y.factorial=v := by
  have eq:=mixed_sound leaf gaps ranks all index bound
  rw [root.1,root.2.1,root.2.2] at eq
  rw [ranks _ (lower.trans within),ranks _ within] at flat
  exact (phi_flat lower flat x).symm.trans eq.symm
end FiroozCount
#print axioms FiroozCount.mixed_root
