module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Boundaries
import ConfirmedCensus19153674240To19656990720Bounds80
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem c5124 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656744960=867730329 :=
  positive_midpoint (a:=19656253440) (b:=19656744960) (c:=19656990720) (lo:=867709472) (mid:=867730329) (hi:=867740741) (u:=20857) (v:=10412) b5120_5124 b5124_5127 (c5120 h0 h1) (c5127 h0 h1) (by decide) (by decide)
theorem c5122 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656499200=867719940 :=
  positive_midpoint (a:=19656253440) (b:=19656499200) (c:=19656744960) (lo:=867709472) (mid:=867719940) (hi:=867730329) (u:=10468) (v:=10389) b5120_5122 b5122_5124 (c5120 h0 h1) (c5124 h0 h1) (by decide) (by decide)
theorem c5121 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656376320=867714689 :=
  positive_midpoint (a:=19656253440) (b:=19656376320) (c:=19656499200) (lo:=867709472) (mid:=867714689) (hi:=867719940) (u:=5217) (v:=5251) delta5120 delta5121 (c5120 h0 h1) (c5122 h0 h1) (by decide) (by decide)
theorem c5123 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656622080=867725142 :=
  positive_midpoint (a:=19656499200) (b:=19656622080) (c:=19656744960) (lo:=867719940) (mid:=867725142) (hi:=867730329) (u:=5202) (v:=5187) delta5122 delta5123 (c5122 h0 h1) (c5124 h0 h1) (by decide) (by decide)
theorem c5126 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656908323=867737282 :=
  positive_midpoint (a:=19656744960) (b:=19656908323) (c:=19656990720) (lo:=867730329) (mid:=867737282) (hi:=867740741) (u:=6953) (v:=3459) b5124_5126 delta5126 (c5124 h0 h1) (c5127 h0 h1) (by decide) (by decide)
theorem c5125 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656867840=867735546 :=
  positive_midpoint (a:=19656744960) (b:=19656867840) (c:=19656908323) (lo:=867730329) (mid:=867735546) (hi:=867737282) (u:=5217) (v:=1736) delta5124 delta5125 (c5124 h0 h1) (c5126 h0 h1) (by decide) (by decide)
theorem rank508727FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19656908322:ℕ).primeCounting=867737282 := c5126 h0 h1
end ConfirmedCensus19153674240To19656990720
