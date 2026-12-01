import Bands
import RoughTable
namespace FiroozCount

theorem phi_flat {a b : ℕ} (le : a≤b) (same : a.primeCounting=b.primeCounting) (x : ℕ) :
    phi x a.factorial=phi x b.factorial := by
  apply phi_congr
  intro m
  constructor
  · intro hm
    apply Nat.coprime_of_dvd
    intro q prime qm qb
    have old : ¬q∣a.factorial:=prime.coprime_iff_not_dvd.mp (hm.coprime_dvd_left qm)
    have low : a<q:=by by_contra! h; exact old (prime.dvd_factorial.mpr h)
    have high := prime.dvd_factorial.mp qb
    have before := Nat.count_monotone Nat.Prime (show a+1≤q by omega)
    have after : Nat.count Nat.Prime (q+1)≤Nat.count Nat.Prime (b+1) := Nat.count_monotone _ (Nat.succ_le_succ high)
    have step := Nat.count_succ Nat.Prime q
    rw [if_pos prime] at step
    change Nat.count Nat.Prime (a+1)=Nat.count Nat.Prime (b+1) at same
    omega
  · intro hm;exact hm.coprime_dvd_right (Nat.factorial_dvd_factorial le)

def instantPhi (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit x a : ℕ) : Option ℕ :=
  if x=0 then some 0 else if x≤a then some 1
  else if x≤limit ∧ a≤limit ∧ x<(a+1)*(a+1) then some (easyPhi pc (pc a) x)
  else if fastPrime a then cache a x else none

theorem instantPhi_sound {cache : ℕ→ℕ→Option ℕ} {pc : ℕ→ℕ} {limit x a v : ℕ}
    (valid : CacheSound cache) (oracle : ∀ n≤limit,pc n=n.primeCounting)
    (ok : instantPhi cache pc limit x a=some v) : v=phi x a.factorial := by
  unfold instantPhi at ok
  split at ok
  · rename_i h;subst x;simpa [phi_zero] using ok.symm
  split at ok
  · rename_i h;rw [phi_small (by omega) h];simpa using ok.symm
  split at ok
  · rename_i h;simp only [Option.some.injEq,oracle _ h.2.1] at ok
    exact ok ▸ easyPhi_spec oracle h.1 (by simpa only [pow_two] using h.2.2)
  split at ok
  · rename_i hp; exact valid _ _ _ ((fastPrime_spec _).mp hp) ok
  · contradiction

/-- Both child pointers are indices of previously checked nonterminal rows.
Terminal children use the numerical oracle without reading a pointer. -/
structure PhiNode where
  x : ℕ
  p : ℕ
  prev : ℕ
  val : ℕ
  left : ℕ
  right : ℕ
deriving DecidableEq

def readPhi (quick : ℕ→ℕ→Option ℕ) (rows : ℕ→PhiNode) (i x p ref : ℕ) : Option ℕ :=
  match quick x p with
  | some v => some v
  | none => if ref < i ∧ (rows ref).x=x ∧ (rows ref).p=p then some (rows ref).val else none

theorem readPhi_sound {quick : ℕ→ℕ→Option ℕ} {rows : ℕ→PhiNode} {i x p ref v : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (past : ∀ j < i,(rows j).val=phi (rows j).x (rows j).p.factorial)
    (ok : readPhi quick rows i x p ref=some v) : v=phi x p.factorial := by
  unfold readPhi at ok
  split at ok
  · rename_i _ hit;simp only [Option.some.injEq] at ok;subst v
    exact leaf _ _ _ hit
  · split at ok
    · rename_i h
      simp only [Option.some.injEq] at ok
      rw [←ok,←h.2.1,←h.2.2];exact past _ h.1
    · contradiction

def linkedNode (quick : ℕ→ℕ→Option ℕ) (adjacent : ℕ→ℕ→Bool)
    (rows : ℕ→PhiNode) (i : ℕ) : Bool :=
  let n:=rows i
  if adjacent n.p n.prev then
    match readPhi quick rows i n.x n.prev n.left, readPhi quick rows i (n.x/n.p) n.prev n.right with
    | some l,some r => decide (n.val=l-r)
    | _,_ => false
  else false

def checkedGap (pc : ℕ→ℕ) (limit p b : ℕ) : Bool :=
  fastPrime p && decide (b<p ∧ p≤limit ∧ pc b=pc (p-1))

def GapSound (adjacent : ℕ→ℕ→Bool) :=
  ∀ p b,adjacent p b=true → p.Prime ∧ b<p ∧ b.primeCounting=(p-1).primeCounting

theorem checkedGap_sound {pc : ℕ→ℕ} {limit : ℕ} (oracle : ∀ n≤limit,pc n=n.primeCounting) :
    GapSound (checkedGap pc limit) := by
  intro p b h
  simp only [checkedGap,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨hp,lt,within,eq⟩:=h
  exact ⟨(fastPrime_spec _).mp hp,lt,by rwa [oracle _ (by omega),oracle _ (by omega)] at eq⟩

theorem phi_prime_jump {p b : ℕ} (hp : p.Prime) (lt : b<p) (gap : b.primeCounting=(p-1).primeCounting) (x : ℕ) :
    phi x p.factorial=phi x b.factorial-phi (x/p) b.factorial := by
  cases p with
  | zero => exact (Nat.not_prime_zero hp).elim
  | succ a =>
    simp only [Nat.succ_sub_one] at gap
    have e:=phi_diff hp x
    rw [←phi_flat (by omega) gap,←phi_flat (by omega) gap] at e
    omega

theorem phiDag_sound {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode} {cap : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent)
    (all : ∀ i<cap,linkedNode quick adjacent rows i=true) (i : ℕ) (hi : i<cap) :
    (rows i).val=phi (rows i).x (rows i).p.factorial := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have ok := all i hi
    have earlier (j : ℕ) (hj : j < i) := ih j hj (hj.trans hi)
    simp only [linkedNode] at ok
    split at ok
    · rename_i guard
      obtain ⟨prime,lt,same⟩:=gaps _ _ guard
      split at ok
      · rename_i l r lhs rhs
        have left:=readPhi_sound leaf earlier lhs
        have right:=readPhi_sound leaf earlier rhs
        simp only [decide_eq_true_eq] at ok
        rw [ok,left,right,←phi_prime_jump prime lt same]
      · contradiction
    · contradiction

end FiroozCount
#print axioms FiroozCount.phiDag_sound
