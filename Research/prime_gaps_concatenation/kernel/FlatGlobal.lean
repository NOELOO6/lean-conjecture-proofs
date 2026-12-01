import FlatRank
import RoughRank

set_option maxHeartbeats 2000000
namespace FiroozCount

def blockQuery (bits pref start : ℕ→ℕ) (width n : ℕ) :=
  start (n/width) + flatQuery (bits (n/width)) (pref (n/width)) (n%width)

theorem block_oracle {P : ℕ→Prop} [DecidablePred P] {bits pref start : ℕ→ℕ} {bytes cap : ℕ}
    (pos : 0<bytes) (bound : 8*bytes≤524288)
    (source : RoughRank.source P bits (8*bytes) cap)
    (tables : ∀ j, j*(8*bytes)≤cap → pref j=bytePrefixes (bits j) 0 bytes)
    (zero : start 0=0)
    (step : ∀ j, (j+1)*(8*bytes)≤cap →
      start (j+1) = start j + flatQuery (bits j) (pref j) (8*bytes))
    (n : ℕ) (fits : n≤cap) :
    blockQuery bits pref start (8*bytes) n=Nat.count P n := by
  let w := 8*bytes
  have B : w≤524288 := bound
  have small : 8*bytes<2^32 := by omega
  have first : ∀ j, j*w≤cap → start j=Nat.count P (j*w) := by
    intro j
    induction j with
    | zero => simp [zero]
    | succ j ih =>
      intro safe
      have prev : j*w≤cap := le_trans (Nat.mul_le_mul_right _ (Nat.le_succ j)) safe
      have z : j*w+w≤cap := (Nat.succ_mul j w) ▸ safe
      have got := RoughRank.leaf_rank (w:=w) source B j w le_rfl z
      rw [step j safe,flatQuery_spec (tables j prev) small w le_rfl,←rankPrefix_spec _ _ B,ih prev]
      rw [Nat.succ_mul j w]; exact got.symm
  have div : n/w*w+n%w=n := by rw [Nat.mul_comm];exact Nat.div_add_mod _ _
  have within : n%w < w := Nat.mod_lt _ (by dsimp [w];omega)
  have prev : n/w*w ≤ cap := by omega
  have localH := RoughRank.leaf_rank source bound (n/w) (n%w) within.le (by rw [div];exact fits)
  rw [div] at localH
  change start (n/w)+flatQuery (bits (n/w)) (pref (n/w)) (n%w) = _
  rw [first _ prev,flatQuery_spec (tables _ prev) small _ within.le,
      ←rankPrefix_spec _ _ (within.le.trans B),←localH]

theorem flat_primeCounting {bits pref start : ℕ→ℕ} {bytes limit : ℕ}
    (pos : 0<bytes) (bound : 8*bytes≤524288)
    (source : bitSource bits (8*bytes) (limit+1))
    (tables : ∀ j, j*(8*bytes)≤limit+1 → pref j=bytePrefixes (bits j) 0 bytes)
    (zero : start 0=0)
    (step : ∀ j, (j+1)*(8*bytes)≤limit+1 →
      start (j+1)=start j+flatQuery (bits j) (pref j) (8*bytes)) :
    ∀ n≤limit,blockQuery bits pref start (8*bytes) (n+1)=n.primeCounting := by
  intro n hn
  exact block_oracle pos bound source tables zero step (n+1) (by omega)

end FiroozCount
#print axioms FiroozCount.flat_primeCounting
