import PrimeBits

namespace FiroozCount

inductive RankTree
  | leaf (bits : ℕ)
  | fork (count : ℕ) (left right : RankTree)

def RankTree.total (w : ℕ) : RankTree → ℕ
  | leaf b => rankPrefix b w
  | fork n _ _ => n

def build (gen : ℕ → ℕ) (w : ℕ) : ℕ → ℕ → RankTree
  | 0,j => .leaf (gen j)
  | d+1,j =>
    let l := build gen w d (2*j)
    let r := build gen w d (2*j+1)
    .fork (l.total w + r.total w) l r

def RankTree.rankAt (w : ℕ) : ℕ → RankTree → ℕ → ℕ
  | 0,leaf b,k => rankPrefix b k
  | d+1,fork _ l r,k =>
    let half := 2^d*w
    if k≤half then rankAt w d l k else l.total w + rankAt w d r (k-half)
  | _,_,_ => 0

def bitSource (gen : ℕ → ℕ) (w cap : ℕ) :=
  ∀ j i : ℕ, i<w → j*w+i<cap → ((gen j).testBit i = true ↔ (j*w+i).Prime)

theorem leaf_rank {gen : ℕ → ℕ} {w cap : ℕ} (sound : bitSource gen w cap)
    (bound : w≤524288) (j k : ℕ) (within : k≤w) (safe : j*w+k≤cap) :
    Nat.count Nat.Prime (j*w+k) = Nat.count Nat.Prime (j*w) + rankPrefix (gen j) k := by
  rw [rankPrefix_spec _ _ (within.trans bound)]
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    have prev := ih (by omega) (by omega)
    rw [show j*w+(k+1)=j*w+k+1 by omega,step_count]
    have eq := sound j k (by omega) (by omega)
    have one : (if (j*w+k).Prime then 1 else 0) = ((gen j).testBit k).toNat := by
      by_cases prime : (j*w+k).Prime
      · simp [prime,eq.mpr prime]
      · have z : (gen j).testBit k = false := by cases e : (gen j).testBit k <;> simp_all
        simp [prime,z]
    simp only [ones,Finset.sum_range_succ] at prev ⊢
    omega

theorem tree_total {gen : ℕ → ℕ} {w cap : ℕ} (sound : bitSource gen w cap)
    (bound : w≤524288) (d j : ℕ) (safe : (j+1)*(2^d*w)≤cap) :
    Nat.count Nat.Prime ((j+1)*(2^d*w)) =
      Nat.count Nat.Prime (j*(2^d*w)) + (build gen w d j).total w := by
  induction d generalizing j with
  | zero =>
    simp only [pow_zero,one_mul] at safe ⊢
    rw [Nat.add_mul,Nat.one_mul] at safe ⊢
    exact leaf_rank sound bound j w le_rfl safe
  | succ d ih =>
    let h := 2^d*w
    have dbl : 2^(d+1)*w = 2*h := by simp [h,pow_succ]; ring
    rw [dbl] at safe ⊢
    have le : (2*j+1)*h ≤ (j+1)*(2*h) := by nlinarith
    have a := ih (2*j) (le.trans safe)
    have last : (2*j+1+1)*h = (j+1)*(2*h) := by ring
    have b := ih (2*j+1) (last ▸ safe)
    change Nat.count Nat.Prime ((2*j+1)*h) = Nat.count Nat.Prime ((2*j)*h) + _ at a
    change Nat.count Nat.Prime ((2*j+1+1)*h) = Nat.count Nat.Prime ((2*j+1)*h) + _ at b
    rw [last,a,show 2*j*h=j*(2*h) by ring] at b
    simpa only [build,RankTree.total,Nat.add_assoc] using b

theorem tree_prefix {gen : ℕ→ℕ} {w cap : ℕ} (sound : bitSource gen w cap)
    (bound : w≤524288) (d j k : ℕ) (fit : k≤2^d*w) (safe : j*(2^d*w)+k≤cap) :
    Nat.count Nat.Prime (j*(2^d*w)+k) =
      Nat.count Nat.Prime (j*(2^d*w)) + RankTree.rankAt w d (build gen w d j) k := by
  induction d generalizing j k with
  | zero =>
    simp only [pow_zero,one_mul] at fit safe ⊢
    exact leaf_rank sound bound j k fit safe
  | succ d ih =>
    let h := 2^d*w
    have dbl : 2^(d+1)*w = 2*h := by simp [h,pow_succ]; ring
    have first : (2*j)*h = j*(2*h) := by ring
    have mid : (2*j+1)*h=j*(2*h)+h := by ring
    rw [dbl] at fit safe ⊢
    rw [build,RankTree.rankAt]
    by_cases small : k≤h
    · rw [if_pos small]
      have left := ih (2*j) k small (first ▸ safe)
      simpa only [←first] using left
    · rw [if_neg small]
      have total := tree_total sound bound d (2*j) (by change (2*j+1)*h≤cap;rw [mid];omega)
      have endp : (2*j+1)*h+(k-h)=j*(2*h)+k := by rw [mid];omega
      have right := ih (2*j+1) (k-h) (by omega) (endp ▸ safe)
      change Nat.count Nat.Prime ((2*j+1)*h) = Nat.count Nat.Prime ((2*j)*h) + _ at total
      change Nat.count Nat.Prime ((2*j+1)*h+(k-h)) = Nat.count Nat.Prime ((2*j+1)*h) + _ at right
      rw [endp,total,first,Nat.add_assoc] at right
      exact right

end FiroozCount
#print axioms FiroozCount.tree_prefix
