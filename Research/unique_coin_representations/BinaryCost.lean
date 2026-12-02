import Mathlib.Data.Nat.BitIndices
import Mathlib.Algebra.Order.BigOperators.Group.Multiset
import Mathlib.Tactic.Ring
/-!
Partial result towards https://mathoverflow.net/questions/489584, due to JetfiRex.
The definitions of representations and uniqueness are by Sudharsan Rajendiran.
The lemmas up to binary_small are from @masmt555's LeftToSolve reduction
https://github.com/lefttosolve2/open-math-agents/blob/ab17b3d1f602dce5bd63d77f390b46d4253caad3/reductions/mo-489584.R2.lean.

The remaining proof by @NOELOO6 with Codex extends the unique-minimum test.
Let B be the largest binary denomination before the first extra coin z.
Below twice z, at most one extra coin can occur. The remaining binary coins
may include multiple copies of B. Their minimum count is the quotient by B
plus the number of set bits of the remainder. This makes the test valid
through 2z-1. Exclusion of all z is still open.

Replay with lake env lean BinaryCost.lean on the repository toolchain.
-/
namespace OMA.S_mo_489584

/-- `M` is a representation of `n` as a sum of elements of `S`. -/
def IsRep (S : Set ℕ) (n : ℕ) (M : Multiset ℕ) : Prop :=
  (∀ x ∈ M, x ∈ S) ∧ M.sum = n

/-- Every positive integer has an SSR, unique up to permutation. -/
def UniqueSSR (S : Set ℕ) : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ M : Multiset ℕ, IsRep S n M ∧
    (∀ M' : Multiset ℕ, IsRep S n M' → Multiset.card M ≤ Multiset.card M') ∧
    (∀ M' : Multiset ℕ, IsRep S n M' → Multiset.card M' = Multiset.card M → M' = M)

end OMA.S_mo_489584
-- Binary weight and expansion lemmas below are from @masmt555, MO489584.R2.
namespace OMA.CoinWindow489584
open OMA.S_mo_489584

private def weight (n : ℕ) := n.bitIndices.length

@[simp] private theorem weight_zero : weight 0 = 0 := by simp [weight]
@[simp] private theorem weight_even (v : ℕ) : weight (2*v)=weight v := by simp [weight]
@[simp] private theorem weight_odd (v : ℕ) : weight (2*v+1)=weight v+1 := by simp [weight]

private theorem weight_succ (v : ℕ) : weight (v+1) ≤ weight v+1 := by
  induction v using Nat.strong_induction_on with
  | h v ih =>
    rcases Nat.even_or_odd v with ⟨m,hm⟩|⟨m,hm⟩
    · rw [show v=2*m by omega]; simp
    · have hi := ih m (by omega)
      rw [hm,show 2*m+1+1=2*(m+1) by ring]; simp; omega

private theorem weight_increment (v i : ℕ) : weight (v+2^i) ≤ weight v+1 := by
  induction i generalizing v with
  | zero => simpa using weight_succ v
  | succ i ih =>
    rcases Nat.even_or_odd v with ⟨m,hm⟩|⟨m,hm⟩
    · rw [show v=2*m by omega, show 2*m+2^(i+1)=2*(m+2^i) by ring]
      simpa using ih m
    · rw [hm, show 2*m+1+2^(i+1)=2*(m+2^i)+1 by ring]; simp; exact ih m

private theorem weight_high {v k : ℕ} (hv : v<2^k) : weight (2^k+v)=1+weight v := by
  induction k generalizing v with
  | zero =>
    have h:v=0 := by simpa using hv
    subst v
    decide
  | succ k ih =>
    rw [pow_succ] at hv
    rcases Nat.even_or_odd v with ⟨m,hm⟩|⟨m,hm⟩
    · rw [show v=2*m by omega, show 2^(k+1)+2*m=2*(2^k+m) by ring]
      simpa using ih (v:=m) (by omega)
    · rw [hm,show 2^(k+1)+(2*m+1)=2*(2^k+m)+1 by ring]; simp; rw [ih (by omega)]; omega

private theorem binary_count (M : Multiset ℕ) (hm : ∀ v ∈ M, ∃ i : ℕ, v=2^i) :
    weight M.sum ≤ M.card := by
  induction M using Multiset.induction_on with
  | empty => simp
  | cons v M ih =>
    obtain ⟨i,rfl⟩ := hm v (by simp)
    have hi := ih (fun x h => hm x (by simp [h]))
    simpa only [Multiset.sum_cons,Multiset.card_cons,add_comm (2^i)] using
      (weight_increment M.sum i).trans (Nat.add_le_add_right hi 1)

private def binary (n : ℕ) : Multiset ℕ := ↑(n.bitIndices.map fun i => 2^i)

@[simp] private theorem binary_sum (n : ℕ) : (binary n).sum = n := by simp [binary]
@[simp] private theorem binary_card (n : ℕ) : (binary n).card = weight n := by simp [binary,weight]
private theorem binary_small {n c : ℕ} (h : c ∈ binary n) : c ≤ n := by
  have h' : ∃ i ∈ n.bitIndices, 2^i=c := by simpa [binary] using h
  obtain ⟨i,hi,rfl⟩ := h'
  exact Nat.two_pow_le_of_mem_bitIndices hi

-- Credit @NOELOO6 with Codex. Capped binary denominations allow repeated top coins.
def cost (k n : ℕ) := n / 2^k + weight (n % 2^k)

theorem cost_shift (k n a : ℕ) :
    cost k (n + 2^k*a) = cost k n + a := by
  have pos : 0 < 2^k := by exact pow_pos (by decide) _
  unfold cost
  rw [Nat.add_mul_div_left _ _ pos, Nat.add_mul_mod_self_left]
  omega

theorem cost_under (k n : ℕ) (hn : n<2^k) : cost k n = weight n := by
  simp [cost,Nat.div_eq_of_lt hn,Nat.mod_eq_of_lt hn]

theorem cost_twice (k n : ℕ) (hn : n < 2*2^k) : cost k n = weight n := by
  by_cases h : n < 2^k
  · exact cost_under k n h
  let v := n-2^k
  have hv : v<2^k := by dsimp [v]; omega
  have hw := weight_high hv
  have hc := cost_shift k v 1
  rw [cost_under k v hv, mul_one,add_comm v] at hc
  have he : 2^k+v=n := by dsimp [v]; omega
  rw [he] at hw hc
  omega

theorem cost_increment (k i n : ℕ) (hi : i≤k) : cost k (n+2^i) ≤ cost k n+1 := by
  have hh : 2^i ≤ (2:ℕ)^k := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mpr hi
  have hn := Nat.mod_lt n (show 0<2^k by exact pow_pos (by decide) _)
  have he := Nat.mod_add_div n (2^k)
  have h := weight_increment (n%2^k) i
  rw [show n+2^i = (n%2^k+2^i)+2^k*(n/2^k) by omega, cost_shift,
      cost_twice _ _ (by omega)]
  unfold cost
  omega

end OMA.CoinWindow489584
#print axioms OMA.CoinWindow489584.cost_increment

namespace OMA.CoinWindow489584
open OMA.S_mo_489584

theorem lower_cost (k : ℕ) (M : Multiset ℕ) (h : ∀ x ∈ M, ∃ i ≤ k, x=2^i) :
    cost k M.sum ≤ M.card := by
  induction M using Multiset.induction_on with
  | empty => simp [cost]
  | cons x M ih =>
    obtain ⟨i,hi,rfl⟩ := h x (by simp)
    have hi' := ih (fun y hy => h y (by simp [hy]))
    have hd := cost_increment k i M.sum hi
    rw [Multiset.sum_cons,add_comm,Multiset.card_cons]
    omega

def pack (k t : ℕ) : Multiset ℕ :=
  Multiset.replicate (t/2^k) (2^k) + binary (t%2^k)

theorem pack_sum (k t : ℕ) : (pack k t).sum = t := by
  have aux (a : ℕ) (T : Multiset ℕ) : (Multiset.replicate a (2^k)+T).sum = T.sum+2^k*a := by
    induction a with
    | zero => simp
    | succ a ih =>
      rw [Multiset.replicate_succ,Multiset.cons_add,Multiset.sum_cons,ih,Nat.mul_succ]
      omega
  rw [pack,aux,binary_sum,Nat.mod_add_div]

theorem pack_card (k t : ℕ) : (pack k t).card = cost k t := by simp [pack,cost]

theorem pack_mem {k t x : ℕ} (h : x ∈ pack k t) : ∃ i ≤ k, x=2^i := by
  rcases Multiset.mem_add.mp h with h|h
  · exact ⟨k,le_refl _,(Multiset.mem_replicate.mp h).2⟩
  obtain ⟨i,hi,rfl⟩ : ∃ i ∈ (t%2^k).bitIndices, 2^i=x := by simpa [binary] using h
  refine ⟨i, (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp ?_,rfl⟩
  exact (Nat.two_pow_le_of_mem_bitIndices hi).trans (Nat.mod_lt _ (pow_pos (by decide) _)).le

def candidate (S : Set ℕ) (k t j : ℕ) := j = 0 ∨ (2^k < j ∧ j ∈ S ∧ j ≤ t)
def choosePack (k t j : ℕ) := if j=0 then pack k t else j ::ₘ pack k (t-j)
def score (k t j : ℕ) := if j=0 then cost k t else cost k (t-j)+1

theorem pack_valid {S : Set ℕ} {k t : ℕ} (hp : ∀ i ≤ k, 2^i ∈ S) : IsRep S t (pack k t) := by
  refine ⟨fun x hx => ?_,pack_sum _ _⟩
  obtain ⟨i,hi,rfl⟩ := pack_mem hx
  exact hp i hi

theorem choose_valid {S : Set ℕ} {k t j : ℕ} (hp : ∀ i ≤ k, 2^i ∈ S)
    (hj : candidate S k t j) : IsRep S t (choosePack k t j) := by
  have hk : 0 < (2:ℕ)^k := pow_pos (by decide) _
  rcases hj with rfl|⟨big,mem,le⟩
  · exact pack_valid hp
  rw [choosePack,if_neg (by omega)]
  refine ⟨fun x hx => ?_,by rw [Multiset.sum_cons,pack_sum];omega⟩
  rcases Multiset.mem_cons.mp hx with rfl|hx
  · exact mem
  · exact (pack_valid hp).1 _ hx

theorem choose_card (k t j : ℕ) : (choosePack k t j).card = score k t j := by
  by_cases h : j=0 <;> simp [choosePack,score,h,pack_card]

theorem choose_big {k t j x : ℕ} (large : 2^k<x) (mem : x ∈ choosePack k t j) : x=j := by
  have small (v) (h : x ∈ pack k v) : False := by
    obtain ⟨i,hi,rfl⟩ := pack_mem h
    exact (Nat.not_lt_of_ge ((Nat.pow_le_pow_iff_right (by decide : 1<2)).mpr hi)) large
  unfold choosePack at mem
  split at mem
  · exact (small _ mem).elim
  rcases Multiset.mem_cons.mp mem with h|h
  · exact h
  · exact (small _ h).elim

theorem choose_injective {S : Set ℕ} {k t j l : ℕ}
    (hj : candidate S k t j) (hl : candidate S k t l)
    (he : choosePack k t j = choosePack k t l) : j=l := by
  have hk : 0 < (2:ℕ)^k := pow_pos (by decide) _
  rcases hj with rfl|⟨hj,_,_⟩
  · rcases hl with rfl|⟨hl,_,_⟩
    · rfl
    exact (choose_big hl (he.symm ▸ (show l ∈ choosePack k t l by
      simp [choosePack,show l ≠ 0 by omega]))).symm
  exact choose_big hj (he ▸ (show j ∈ choosePack k t j by
    simp [choosePack,show j ≠ 0 by omega]))

end OMA.CoinWindow489584
namespace OMA.CoinWindow489584
open OMA.S_mo_489584

/-- Up to twice the first nonbinary coin, a minimum uses at most one
coin greater than the top binary denomination. The zero code means none. -/
theorem double_window {S : Set ℕ} {k z t : ℕ} (hu : UniqueSSR S)
    (hp : ∀ i ≤ k, 2^i ∈ S)
    (hb : ∀ x ∈ S, x < z → ∃ i ≤ k, x=2^i) (hz : 2^k<z)
    (ht : 1 ≤ t) (hend : t < 2*z) :
    ∃! j, candidate S k t j ∧
      ∀ l, candidate S k t l → score k t j ≤ score k t l := by
  obtain ⟨M,hm,hmin,heq⟩ := hu t ht
  have bound (j : ℕ) (h : candidate S k t j) : M.card ≤ score k t j := by
    rw [← choose_card]
    exact hmin _ (choose_valid hp h)
  have found : ∃ j, candidate S k t j ∧ score k t j ≤ M.card := by
    by_cases big : ∃ x ∈ M, z ≤ x
    · obtain ⟨x,hx,hxz⟩ := big
      obtain ⟨U,eq⟩ := Multiset.exists_cons_of_mem hx
      have hs := hm.2
      rw [eq,Multiset.sum_cons] at hs
      have small (y) (hy : y ∈ U) : ∃ i ≤ k, y=2^i := by
        apply hb _ (hm.1 y (eq ▸ Multiset.mem_cons_of_mem hy))
        obtain ⟨V,hv⟩ := Multiset.exists_cons_of_mem hy
        rw [hv,Multiset.sum_cons] at hs
        omega
      refine ⟨x,Or.inr ⟨hz.trans_le hxz,hm.1 x hx,by omega⟩,?_⟩
      have hn : x ≠ 0 := Nat.ne_of_gt ((Nat.zero_le _).trans_lt (hz.trans_le hxz))
      rw [score,if_neg hn,show t-x=U.sum by omega,eq,Multiset.card_cons]
      exact Nat.add_le_add_right (lower_cost k U small) 1
    · push Not at big
      refine ⟨0,Or.inl rfl,?_⟩
      change cost k t ≤ M.card
      rw [← hm.2]
      exact lower_cost k M (fun x hx => hb _ (hm.1 _ hx) (big _ hx))
  obtain ⟨j,hj,hle⟩ := found
  refine ⟨j,⟨hj,fun l hl => hle.trans (bound l hl)⟩,?_⟩
  rintro l ⟨hl,hbest⟩
  have hl' := (hbest j hj).trans hle
  have eql := heq _ (choose_valid hp hl) ((choose_card _ _ _).trans (le_antisymm hl' (bound l hl)))
  have eqj := heq _ (choose_valid hp hj) ((choose_card _ _ _).trans (le_antisymm hle (bound j hj)))
  exact choose_injective hl hj (eql.trans eqj.symm)
end OMA.CoinWindow489584
#print axioms OMA.CoinWindow489584.double_window
