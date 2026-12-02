import PortableJumps
import JoinLossBands
namespace FiroozCount

theorem upper_nth_loss {x y q i t r value : ℕ} (prime : q.Prime)
    (small : (q-1).primeCounting=i) (quotient : x/q=t) (count : t.primeCounting=r)
    (fits : q≤y) (large : x<q^3) (positive : 0<t) (arith : 1+(r-i)=value) :
    primeLoss x y (Nat.nth Nat.Prime i)=value := by
  have indexed : Nat.nth Nat.Prime i=q := by
    rw [←small,Nat.primeCounting_sub_one]
    exact Nat.nth_count prime
  rw [indexed,upper_direct_loss (pc:=Nat.primeCounting) (cap:=x+y)
    (fun _ _=>rfl) prime.pos fits ((Nat.div_le_self _ _).trans (by omega)) (by omega) large]
  rw [easyPhi,quotient,if_neg (by omega : ¬t=0),count,small]
  exact arith

end FiroozCount
#print axioms FiroozCount.upper_nth_loss
