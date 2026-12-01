import DivisorParity14End
import DivisorParity15End
import EndpointResidues
namespace Firoozbakht

private theorem from_parities {a b : ℕ} (mono : a ≤ b) (lo : a%2=0) (hi : b%2=1) :
    (b-a)%2=1 := by omega

private theorem at_decade {e x y : ℕ} (a : 10^(e-1)=x+1) (b : 10^e=y+1)
    (mono : x≤y) (lo : x.primeCounting%2=0) (hi : y.primeCounting%2=1) :
    decadeSize e%2=1 := by
  unfold decadeSize below
  rw [a,b]
  exact from_parities (a:=x.primeCounting) (b:=y.primeCounting)
    (Nat.count_monotone _ (Nat.succ_le_succ mono)) lo hi

theorem fifteenth_decade_odd : decadeSize 15%2=1 :=
  at_decade (e:=15) (x:=99999999999999) (y:=999999999999999) (by decide) (by decide) (by decide)
    DivisorParity14End.prime_parity DivisorParity15End.prime_parity

end Firoozbakht
#print axioms Firoozbakht.fifteenth_decade_odd
