import JumpTrace
namespace FiroozCount

def guardedCache (limit : ℕ) (cache : ℕ→ℕ→Option ℕ) (p x : ℕ) :=
  if x≤limit then cache p x else none

theorem guarded_cache_ok {cache : ℕ→ℕ→Option ℕ} (limit : ℕ) (valid : CacheSound cache) :
    CacheSound (guardedCache limit cache) := by
  intro p x v prime h
  unfold guardedCache at h
  split at h
  · exact valid _ _ _ prime h
  · contradiction

/-- A checked primality table is enough for the final partial-sieve lookup. -/
def knownQuick (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (flag : ℕ→Bool) (limit bound x a : ℕ) :=
  if x=0 then some 0 else if x≤a then some 1
  else if x≤limit ∧ a≤limit ∧ x<(a+1)*(a+1) then some (easyPhi pc (pc a) x)
  else if a≤bound && flag a then cache a x else none

theorem known_quick_ok {cache : ℕ→ℕ→Option ℕ} {pc : ℕ→ℕ} {flag : ℕ→Bool} {limit bound x a v : ℕ}
    (valid : CacheSound cache) (oracle : ∀ t≤limit,pc t=t.primeCounting)
    (flags : ∀ n≤bound,flag n=decide n.Prime) (ok : knownQuick cache pc flag limit bound x a=some v) :
    v=phi x a.factorial := by
  unfold knownQuick at ok
  split at ok
  · rename_i h;subst x;simpa [phi_zero] using ok.symm
  split at ok
  · rename_i h;rw [phi_small (by omega) h];simpa using ok.symm
  split at ok
  · rename_i h;simp only [Option.some.injEq,oracle _ h.2.1] at ok
    exact ok ▸ easyPhi_spec oracle h.1 (by simpa only [pow_two] using h.2.2)
  split at ok
  · rename_i h
    obtain ⟨le,on⟩:=Bool.and_eq_true_iff.mp h
    rw [flags _ (of_decide_eq_true le)] at on
    exact valid _ _ _ (of_decide_eq_true on) ok
  · contradiction

/-- Nonzero child hints go straight to their certified predecessor. A zero hint
can denote either a direct lookup or the first trace row. -/
def hintedRead (quick : ℕ→ℕ→Option ℕ) (rows : ℕ→PhiNode) (i x p ref : ℕ) :=
  if ref=0 then readPhi quick rows i x p ref
  else if ref< i ∧ (rows ref).x=x ∧ (rows ref).p=p then some (rows ref).val else none

theorem hinted_read_ok {quick : ℕ→ℕ→Option ℕ} {rows : ℕ→PhiNode} {i x p ref v : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (h : hintedRead quick rows i x p ref=some v) : v=phi x p.factorial := by
  unfold hintedRead at h
  split at h
  · exact readPhi_sound leaf past h
  · split at h
    · rename_i g
      have t:=past ref g.1
      rw [g.2.1,g.2.2] at t
      exact (Option.some.inj h).symm.trans t
    · contradiction

def linkedHint (quick : ℕ→ℕ→Option ℕ) (adjacent : ℕ→ℕ→Bool)
    (rows : ℕ→PhiNode) (i : ℕ) : Bool :=
  let n:=rows i
  if adjacent n.p n.prev then
    match hintedRead quick rows i n.x n.prev n.left, hintedRead quick rows i (n.x/n.p) n.prev n.right with
    | some l,some r => decide (n.val=l-r)
    | _,_ => false
  else false

def squareHint (quick : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit : ℕ) (rows : ℕ→PhiNode) (i : ℕ) :=
  let n:=rows i
  if n.prev≤n.p ∧ n.p≤limit ∧ n.p<n.x ∧ n.x<(n.prev+1)^2 then
    match hintedRead quick rows i n.x n.prev n.left with
    | some a => decide (n.val=a-(pc n.p-pc n.prev))
    | none => false
  else false

theorem square_hint_ok {quick : ℕ→ℕ→Option ℕ} {pc : ℕ→ℕ} {limit i : ℕ} {rows : ℕ→PhiNode}
    (leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (ranks : ∀ x≤limit,pc x=x.primeCounting)
    (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (ok : squareHint quick pc limit rows i=true) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  simp only [squareHint] at ok
  split at ok
  · rename_i h
    split at ok
    · rename_i a ha
      have v:=of_decide_eq_true ok
      rw [hinted_read_ok leaves past ha,ranks _ h.2.1,ranks _ (h.1.trans h.2.1)] at v
      exact v.trans (square_skip h.1 h.2.2.1 h.2.2.2).symm
    · contradiction
  · contradiction

/-- The maximum 32-bit pointer tags a square-root jump. Ordinary rows retain both child pointers. -/
def hintNode (quick : ℕ→ℕ→Option ℕ) (adjacent : ℕ→ℕ→Bool) (pc : ℕ→ℕ) (limit : ℕ)
    (rows : ℕ→PhiNode) (i : ℕ) :=
  if (rows i).right=4294967295 then squareHint quick pc limit rows i else linkedHint quick adjacent rows i

theorem ordinary_hint_ok {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode} {i : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (ok : linkedHint quick adjacent rows i=true) : (rows i).val=phi (rows i).x (rows i).p.factorial := by
  simp only [linkedHint] at ok
  split at ok
  · rename_i guard
    obtain ⟨prime,lt,same⟩:=gaps _ _ guard
    split at ok
    · rename_i a b ha hb
      have left:=hinted_read_ok leaf past ha
      have right:=hinted_read_ok leaf past hb
      simp only [decide_eq_true_eq] at ok
      rw [ok,left,right,←phi_prime_jump prime lt same]
    · contradiction
  · contradiction

theorem hint_sound {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode}
    {pc : ℕ→ℕ} {cap limit : ℕ} (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (ranks : ∀ x≤limit,pc x=x.primeCounting)
    (all : ∀ i<cap,hintNode quick adjacent pc limit rows i=true) (i : ℕ) (hi : i<cap) :
    (rows i).val=phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have past (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    have ok:=all i hi
    unfold hintNode at ok
    split at ok
    · exact square_hint_ok leaf ranks past ok
    · exact ordinary_hint_ok leaf gaps past ok

end FiroozCount
#print axioms FiroozCount.hint_sound
#print axioms FiroozCount.known_quick_ok
