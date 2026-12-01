import CubicJump
import DirectLoss

namespace FiroozCount

private theorem optional_range {f : ℕ→Option ℕ} {g : ℕ→ℕ} {lo k total : ℕ}
    (sound : ∀ i, lo ≤ i → i < lo+k → ∀ v, f i=some v → v=g i)
    (hit : optionalSum f lo k=some total) : linearSum g lo k=total := by
  induction k generalizing total with
  | zero => simpa [optionalSum,linearSum] using hit
  | succ k ih =>
    cases l : optionalSum f lo k with
    | none => simp [optionalSum,l] at hit
    | some a =>
      cases r : f (lo+k) with
      | none => simp [optionalSum,l,r] at hit
      | some b =>
        rw [linearSum,ih (fun i low high=>sound i low (by omega)) l,
          ←sound (lo+k) (by omega) (by omega) b r]
        simpa [optionalSum,l,r] using hit

/-- Each lookup uses the preceding prime as the exact factorial cutoff. -/
def gridTerms (cache : ℕ→ℕ→Option ℕ) (atPrime : ℕ→ℕ) (x i : ℕ) :=
  cache (atPrime (i-1)) (x/atPrime i)

theorem grid_terms_ok {cache : ℕ→ℕ→Option ℕ} {atPrime : ℕ→ℕ}
    {x p bound i v : ℕ} (cached : CacheSound cache)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (limit : p≤bound) (pos : 0 < i) (inside : i < p.primeCounting)
    (hit : gridTerms cache atPrime x i=some v) : v=primeLoss x p (atPrime i) := by
  let q := Nat.nth Nat.Prime i
  let prev := Nat.nth Nat.Prime (i-1)
  have bd : p.primeCounting ≤ bound.primeCounting := (Nat.count_monotone Nat.Prime) (Nat.succ_le_succ limit)
  have qi : atPrime i=q := checked_nth index (inside.trans_le bd)
  have pi : atPrime (i-1)=prev := checked_nth index (by omega)
  have prior : prev < q := Nat.nth_lt_of_lt_count (show i-1 < Nat.count Nat.Prime q by
    change i-1 < (Nat.nth Nat.Prime i).primeCounting'
    rw [Nat.primeCounting'_nth_eq];omega)
  have last : q≤p := (nth_le_primeCount i p).mp inside
  have eqv : prev.primeCounting=(q-1).primeCounting := by
    have old : prev.primeCounting=(i-1)+1 := by
      change Nat.count Nat.Prime (prev+1)=(i-1)+1
      rw [Nat.count_succ,if_pos (Nat.prime_nth_prime (i-1))]
      change (Nat.nth Nat.Prime (i-1)).primeCounting'+1=_
      rw [Nat.primeCounting'_nth_eq]
    have next : (q-1).primeCounting=i := by
      rw [Nat.primeCounting_sub_one];exact Nat.primeCounting'_nth_eq i
    omega
  unfold gridTerms at hit
  rw [pi,qi] at hit
  have value:=cached prev (x/q) v (Nat.prime_nth_prime _) hit
  rw [qi,primeLoss,Nat.min_eq_right (by omega : q-1≤p)]
  exact value.trans (phi_flat (by omega) eqv _)

/-- Subtract all grid values in an entire prime interval from the same left endpoint. -/
theorem grid_range_loss {cache : ℕ→ℕ→Option ℕ} {pc atPrime : ℕ→ℕ}
    {x a p bound limit value : ℕ} (cached : CacheSound cache)
    (rank : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (ordered : a≤p) (ranked : p≤limit) (indexed : p≤bound) (pos : 0 < pc a)
    (hit : optionalSum (gridTerms cache atPrime x) (pc a) (pc p-pc a)=some value) :
    phi x p.factorial=phi x a.factorial-value := by
  rw [rank a (ordered.trans ranked),rank p ranked] at hit
  rw [rank a (ordered.trans ranked)] at pos
  have mono : a.primeCounting ≤ p.primeCounting := (Nat.count_monotone Nat.Prime) (Nat.succ_le_succ ordered)
  have total:=optional_range (g:=fun i=>primeLoss x p (atPrime i))
    (fun i low high v h=>grid_terms_ok cached index indexed (by omega) (by omega) h) hit
  have math:=direct_sieve_losses (x:=x) ordered (fun t h=>index t (h.trans indexed))
  rw [total] at math
  omega

def gridJumpTest (quick cache : ℕ→ℕ→Option ℕ) (pc atPrime : ℕ→ℕ)
    (limit bound : ℕ) (rows : ℕ→PhiNode) (i : ℕ) :=
  let n:=rows i
  if n.prev≤n.p ∧ n.p≤limit ∧ n.p≤bound ∧ 0 < pc n.prev then
    match hintedRead quick rows i n.x n.prev n.left,
        optionalSum (gridTerms cache atPrime n.x) (pc n.prev) (pc n.p-pc n.prev) with
    | some left,some del => decide (n.val=left-del)
    | _,_ => false
  else false

theorem grid_test_ok {quick cache : ℕ→ℕ→Option ℕ} {pc atPrime : ℕ→ℕ}
    {limit bound i : ℕ} {rows : ℕ→PhiNode}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (cached : CacheSound cache) (rank : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (ok : gridJumpTest quick cache pc atPrime limit bound rows i=true) :
    (rows i).val=phi (rows i).x (rows i).p.factorial := by
  simp only [gridJumpTest] at ok
  split at ok
  · rename_i h
    split at ok
    · rename_i l v left hit
      have result:=of_decide_eq_true ok
      rw [hinted_read_ok leaf past left] at result
      exact result.trans (grid_range_loss cached rank index h.1 h.2.1 h.2.2.1 h.2.2.2 hit).symm
    · contradiction
  · contradiction

def gridNode (quick cache : ℕ→ℕ→Option ℕ) (gate : ℕ→ℕ→Bool) (pc atPrime : ℕ→ℕ)
    (limit bound : ℕ) (rows : ℕ→PhiNode) (i : ℕ) :=
  if (rows i).right=4294967293 then gridJumpTest quick cache pc atPrime limit bound rows i
  else compressedNode quick gate pc atPrime limit bound rows i

theorem grid_sound {quick cache : ℕ→ℕ→Option ℕ} {gate : ℕ→ℕ→Bool} {pc atPrime : ℕ→ℕ}
    {limit bound n : ℕ} {rows : ℕ→PhiNode}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial) (cached : CacheSound cache)
    (gaps : GapSound gate) (rank : ∀ t≤limit,pc t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (all : ∀ i < n,gridNode quick cache gate pc atPrime limit bound rows i=true)
    (i : ℕ) (hi : i < n) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have past (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    have ok:=all i hi
    unfold gridNode at ok
    split at ok
    · exact grid_test_ok leaf cached rank index past ok
    · unfold compressedNode at ok
      split at ok
      · exact cubic_jump_test_ok leaf rank index past ok
      · unfold hintNode at ok
        split at ok
        · exact square_hint_ok leaf rank past ok
        · exact ordinary_hint_ok leaf gaps past ok

end FiroozCount
#print axioms FiroozCount.grid_sound
