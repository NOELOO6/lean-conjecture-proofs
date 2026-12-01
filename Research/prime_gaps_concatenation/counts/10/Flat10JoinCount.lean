import Flat10JoinP5
import Flat10JoinQ4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
theorem rootIndex : (9999999999:ℕ).sqrt=99999 := by decide +kernel
theorem qmatch : qs=(fastList (Nat.sqrt 9999999999)).filter (fun p=>2154<p) :=
  outer_root 9999999999 2154 99999 qs rootIndex qs_ok
theorem subtotal_check : phi210 9999999999-pvSum0+(ps.length+4)-1-qvSum0=Firoozbakht.tabulated 10 := by decide +kernel
theorem natural_count : (9999999999:ℕ).primeCounting=Firoozbakht.tabulated 10 :=
  cached_from_losses (cache:=Small.cache) (pc:=pc) (limit:=4640371) (x:=9999999999) (y:=2154)
    (val:=Firoozbakht.tabulated 10) (removed:=pvSum0) (two:=qvSum0) (ps:=ps) (qs:=qs)
    Small.valid oracle (by decide) (by decide) (by decide) (by rw [rootIndex];decide) (by rw [rootIndex];decide)
    (by decide) ps_ok qmatch pdone0 qdone0 subtotal_check
end FiroozCount.Flat10
