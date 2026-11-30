import Conjectures.LightsModFib

namespace LightsObstruction
open LightsBits LightsModFib LightsRank LightsOut Polynomial
open scoped Polynomial

abbrev ZeroCheck (g x : Bits) (i : ℕ) : Prop := i<4096 ∧ same (remFib g x i) []=true

theorem zero_sound {g x : Bits} {i : ℕ} (check : ZeroCheck g x i) :
    fibEval (atRoot g x) i=0 := by
  rw [←remFib_ok _ _ _ check.1]
  unfold atRoot
  rw [(same_iff ..).mp check.2]
  exact map_zero _

abbrev PeriodCheck (g : Bits) (d m : ℕ) : Prop :=
  0<m ∧ ZeroCheck g var m ∧ ∀ p : Fin (m+1), p.val ∣ m → p.val.Prime →
    let s := remFib g var (m/p.val)
    s.length≤d ∧ same s []=false

theorem period_sound {g : Bits} {d m : ℕ} (hd : (poly g).natDegree=d)
    (check : PeriodCheck g d m) (N : ℕ) :
    poly g ∣ fibP N ↔ m ∣ N := by
  rw [←AdjoinRoot.mk_eq_zero,mk_fibP]
  apply certify_period _ m check.1 (zero_sound check.2.1) _ N
  intro p hp pm
  have le := Nat.le_of_dvd check.1 pm
  obtain ⟨small,nz⟩ := check.2.2 ⟨p,by omega⟩ pm hp
  rw [←remFib_ok _ _ _ (lt_of_le_of_lt (Nat.div_le_self ..) check.2.1.1)]
  exact short_ne d hd small nz

abbrev ObstructionCheck (w : Bits) (d m : ℕ) : Prop :=
  d<(degreeCode w).getD 0 ∧ ZeroCheck w var m ∧ ZeroCheck w varShift m

theorem obstruction_sound {w : Bits} {d m N : ℕ} (hn : common N≠0)
    (hd : (common N).natDegree=d) (check : ObstructionCheck w d m) : ¬m ∣ N := by
  intro dvd
  have a : poly w ∣ fibP N := by
    rw [←AdjoinRoot.mk_eq_zero,mk_fibP]
    exact multiple_zero _ (zero_sound check.2.1) dvd
  have b : poly w ∣ translate (fibP N) := by
    rw [←AdjoinRoot.mk_eq_zero,mk_shifted]
    exact multiple_zero _ (zero_sound check.2.2) dvd
  have le := natDegree_le_of_dvd (show poly w ∣ common N from dvd_gcd a b) hn
  have lt := check.1
  cases h : degreeCode w with
  | none => simp [h] at lt
  | some k =>
    have he := natDegree_of_some h
    simp [h] at lt
    omega

#print axioms period_sound
#print axioms obstruction_sound
end LightsObstruction
