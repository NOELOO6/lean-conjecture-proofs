import LowerSieveCutoffs
import ResidueBalance
import AssembleCount

noncomputable section
namespace FiroozCount.ModularEndpoint
set_option maxRecDepth 8192
open Finset
open scoped BigOperators
abbrev R := ZMod 11

abbrev X : ℕ := 9999999999999999
abbrev lowerPhi := phi X (215443 : ℕ).factorial
abbrev upperPhi := phi X (861772 : ℕ).factorial
def upperLoss := linearSum (fun i => primeLoss X 861772 (Nat.nth Nat.Prime i)) 19244 49229
def correction (x y : ℕ) := ∑ p ∈ outer x y, ((x/p).primeCounting - (p-1).primeCounting)
abbrev pairLoss := correction X 861772

private theorem counting_equation (x y : ℕ) (hx : 1≤x) (hy : y≤x) (cut : x<(y+1)^3) :
    phi x y.factorial+y.primeCounting=x.primeCounting+1+correction x y := meissel hx hy cut

private theorem at_index (q : ℕ) (hp : q.Prime) : Nat.nth Nat.Prime (q.primeCounting-1)=q := by
  have add := Nat.count_succ Nat.Prime q
  rw [if_pos hp] at add
  have eq : q.primeCounting-1=Nat.count Nat.Prime q := by change Nat.count Nat.Prime (q+1)-1=_; omega
  rw [eq]; exact Nat.nth_count hp

theorem upper_partition : upperPhi + upperLoss = lowerPhi := by
  have h:=direct_sieve_losses (x:=X) (a:=215443) (y:=861772) (atPrime:=Nat.nth Nat.Prime)
    (by decide) (fun q _ hp => at_index q hp)
  rw [lower_cutoff_rank,upper_cutoff_rank] at h
  change (upperPhi:ℤ)=(lowerPhi:ℤ)-(upperLoss:ℤ) at h
  omega

/-- The lower, upper and semiprime totals may all be certified directly modulo eleven. -/
theorem sixteenth_residue (lo : (lowerPhi : R)=6) (up : (upperLoss : R)=8)
    (pairs : (pairLoss : R)=(134415413869943 : R)) : (Firoozbakht.below 16 : R)=9 := by
  have total:=counting_equation X 861772 (by decide) (by decide) (by decide)
  rw [upper_cutoff_rank] at total
  have a:=congrArg (fun z : ℕ => (z:R)) total
  have b:=congrArg (fun z : ℕ => (z:R)) upper_partition
  simp only [Nat.cast_add,Nat.cast_ofNat,Nat.cast_one] at a b
  rw [up,lo] at b
  rw [pairs] at a
  have count : (X.primeCounting:R) = (6-8)+68473-1-134415413869943 := by
    have ph : (upperPhi:R)=6-8 := eq_sub_of_add_eq b
    calc
      _ = ((X.primeCounting:R)+1+134415413869943)-1-134415413869943 := by ring
      _ = _ := by rw [←a,ph]
  have boundary:=count_boundary 16 X X.primeCounting (by decide) rfl
  rw [boundary,count]
  decide

theorem global_balance (fourteen : (Firoozbakht.below 14 : R)=0)
    (fifteen : (Firoozbakht.below 15 : R)=2)
    (sixteen : (Firoozbakht.below 16 : R)=9) :
    Firoozbakht.offsetResidue (Firoozbakht.below 16+10*(Firoozbakht.below 14+Firoozbakht.below 15)) := by
  left
  apply (ZMod.natCast_eq_natCast_iff' _ 7 11).mp
  simp only [Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,sixteen,fourteen,fifteen]
  decide

end FiroozCount.ModularEndpoint
#print axioms FiroozCount.ModularEndpoint.sixteenth_residue
#print axioms FiroozCount.ModularEndpoint.global_balance
