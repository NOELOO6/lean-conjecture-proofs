module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c4128 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936192000=581830253 :=
  positive_midpoint (a:=12933734400) (b:=12936192000) (c:=12938772480) (lo:=581724806) (mid:=581830253) (hi:=581941159) (u:=105447) (v:=110906) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935086080=581782854 :=
  positive_midpoint (a:=12933734400) (b:=12935086080) (c:=12936192000) (lo:=581724806) (mid:=581782854) (hi:=581830253) (u:=58048) (v:=47399) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934348800=581751166 :=
  positive_midpoint (a:=12933734400) (b:=12934348800) (c:=12935086080) (lo:=581724806) (mid:=581751166) (hi:=581782854) (u:=26360) (v:=31688) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934050570=581738325 :=
  positive_midpoint (a:=12933734400) (b:=12934050570) (c:=12934348800) (lo:=581724806) (mid:=581738325) (hi:=581751166) (u:=13519) (v:=12841) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12933950197=581734024 :=
  positive_midpoint (a:=12933734400) (b:=12933950197) (c:=12934050570) (lo:=581724806) (mid:=581734024) (hi:=581738325) (u:=9218) (v:=4301) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12933857280=581730047 :=
  positive_midpoint (a:=12933734400) (b:=12933857280) (c:=12933950197) (lo:=581724806) (mid:=581730047) (hi:=581734024) (u:=5241) (v:=3977) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12933980160=581735275 :=
  positive_midpoint (a:=12933950197) (b:=12933980160) (c:=12934050570) (lo:=581734024) (mid:=581735275) (hi:=581738325) (u:=1251) (v:=3050) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934150945=581742645 :=
  positive_midpoint (a:=12934050570) (b:=12934150945) (c:=12934348800) (lo:=581738325) (mid:=581742645) (hi:=581751166) (u:=4320) (v:=8521) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934103040=581740578 :=
  positive_midpoint (a:=12934050570) (b:=12934103040) (c:=12934150945) (lo:=581738325) (mid:=581740578) (hi:=581742645) (u:=2253) (v:=2067) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934225920=581745895 :=
  positive_midpoint (a:=12934150945) (b:=12934225920) (c:=12934348800) (lo:=581742645) (mid:=581745895) (hi:=581751166) (u:=3250) (v:=5271) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934717440=581766982 :=
  positive_midpoint (a:=12934348800) (b:=12934717440) (c:=12935086080) (lo:=581751166) (mid:=581766982) (hi:=581782854) (u:=15816) (v:=15872) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934594560=581761722 :=
  positive_midpoint (a:=12934348800) (b:=12934594560) (c:=12934717440) (lo:=581751166) (mid:=581761722) (hi:=581766982) (u:=10556) (v:=5260) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934471680=581756437 :=
  positive_midpoint (a:=12934348800) (b:=12934471680) (c:=12934594560) (lo:=581751166) (mid:=581756437) (hi:=581761722) (u:=5271) (v:=5285) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934652841=581764231 :=
  positive_midpoint (a:=12934594560) (b:=12934652841) (c:=12934717440) (lo:=581761722) (mid:=581764231) (hi:=581766982) (u:=2509) (v:=2751) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934963200=581777579 :=
  positive_midpoint (a:=12934717440) (b:=12934963200) (c:=12935086080) (lo:=581766982) (mid:=581777579) (hi:=581782854) (u:=10597) (v:=5275) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12934840320=581772209 :=
  positive_midpoint (a:=12934717440) (b:=12934840320) (c:=12934963200) (lo:=581766982) (mid:=581772209) (hi:=581777579) (u:=5227) (v:=5370) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935054386=581781487 :=
  positive_midpoint (a:=12934963200) (b:=12935054386) (c:=12935086080) (lo:=581777579) (mid:=581781487) (hi:=581782854) (u:=3908) (v:=1367) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935656750=581807373 :=
  positive_midpoint (a:=12935086080) (b:=12935656750) (c:=12936192000) (lo:=581782854) (mid:=581807373) (hi:=581830253) (u:=24519) (v:=22880) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935331840=581793435 :=
  positive_midpoint (a:=12935086080) (b:=12935331840) (c:=12935656750) (lo:=581782854) (mid:=581793435) (hi:=581807373) (u:=10581) (v:=13938) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935221704=581788725 :=
  positive_midpoint (a:=12935086080) (b:=12935221704) (c:=12935331840) (lo:=581782854) (mid:=581788725) (hi:=581793435) (u:=5871) (v:=4710) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935208960=581788176 :=
  positive_midpoint (a:=12935086080) (b:=12935208960) (c:=12935221704) (lo:=581782854) (mid:=581788176) (hi:=581788725) (u:=5322) (v:=549) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935255168=581790067 :=
  positive_midpoint (a:=12935221704) (b:=12935255168) (c:=12935331840) (lo:=581788725) (mid:=581790067) (hi:=581793435) (u:=1342) (v:=3368) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935556352=581803082 :=
  positive_midpoint (a:=12935331840) (b:=12935556352) (c:=12935656750) (lo:=581793435) (mid:=581803082) (hi:=581807373) (u:=9647) (v:=4291) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935454720=581798727 :=
  positive_midpoint (a:=12935331840) (b:=12935454720) (c:=12935556352) (lo:=581793435) (mid:=581798727) (hi:=581803082) (u:=5292) (v:=4355) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935577600=581803990 :=
  positive_midpoint (a:=12935556352) (b:=12935577600) (c:=12935656750) (lo:=581803082) (mid:=581803990) (hi:=581807373) (u:=908) (v:=3383) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935957953=581820198 :=
  positive_midpoint (a:=12935656750) (b:=12935957953) (c:=12936192000) (lo:=581807373) (mid:=581820198) (hi:=581830253) (u:=12825) (v:=10055) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935823360=581814484 :=
  positive_midpoint (a:=12935656750) (b:=12935823360) (c:=12935957953) (lo:=581807373) (mid:=581814484) (hi:=581820198) (u:=7111) (v:=5714) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935700480=581809269 :=
  positive_midpoint (a:=12935656750) (b:=12935700480) (c:=12935823360) (lo:=581807373) (mid:=581809269) (hi:=581814484) (u:=1896) (v:=5215) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12935946240=581819727 :=
  positive_midpoint (a:=12935823360) (b:=12935946240) (c:=12935957953) (lo:=581814484) (mid:=581819727) (hi:=581820198) (u:=5243) (v:=471) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936125295=581827422 :=
  positive_midpoint (a:=12935957953) (b:=12936125295) (c:=12936192000) (lo:=581820198) (mid:=581827422) (hi:=581830253) (u:=7224) (v:=2831) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936069120=581824934 :=
  positive_midpoint (a:=12935957953) (b:=12936069120) (c:=12936125295) (lo:=581820198) (mid:=581824934) (hi:=581827422) (u:=4736) (v:=2488) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936158763=581828799 :=
  positive_midpoint (a:=12936125295) (b:=12936158763) (c:=12936192000) (lo:=581827422) (mid:=581828799) (hi:=581830253) (u:=1377) (v:=1454) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937464180=581884889 :=
  positive_midpoint (a:=12936192000) (b:=12937464180) (c:=12938772480) (lo:=581830253) (mid:=581884889) (hi:=581941159) (u:=54636) (v:=56270) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936806400=581856614 :=
  positive_midpoint (a:=12936192000) (b:=12936806400) (c:=12937464180) (lo:=581830253) (mid:=581856614) (hi:=581884889) (u:=26361) (v:=28275) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936437760=581840790 :=
  positive_midpoint (a:=12936192000) (b:=12936437760) (c:=12936806400) (lo:=581830253) (mid:=581840790) (hi:=581856614) (u:=10537) (v:=15824) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936259171=581833132 :=
  positive_midpoint (a:=12936192000) (b:=12936259171) (c:=12936437760) (lo:=581830253) (mid:=581833132) (hi:=581840790) (u:=2879) (v:=7658) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936225701=581831726 :=
  positive_midpoint (a:=12936192000) (b:=12936225701) (c:=12936259171) (lo:=581830253) (mid:=581831726) (hi:=581833132) (u:=1473) (v:=1406) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936314880=581835528 :=
  positive_midpoint (a:=12936259171) (b:=12936314880) (c:=12936437760) (lo:=581833132) (mid:=581835528) (hi:=581840790) (u:=2396) (v:=5262) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936683520=581851254 :=
  positive_midpoint (a:=12936437760) (b:=12936683520) (c:=12936806400) (lo:=581840790) (mid:=581851254) (hi:=581856614) (u:=10464) (v:=5360) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936560640=581846069 :=
  positive_midpoint (a:=12936437760) (b:=12936560640) (c:=12936683520) (lo:=581840790) (mid:=581846069) (hi:=581851254) (u:=5279) (v:=5185) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936761231=581854647 :=
  positive_midpoint (a:=12936683520) (b:=12936761231) (c:=12936806400) (lo:=581851254) (mid:=581854647) (hi:=581856614) (u:=3393) (v:=1967) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937175040=581872501 :=
  positive_midpoint (a:=12936806400) (b:=12937175040) (c:=12937464180) (lo:=581856614) (mid:=581872501) (hi:=581884889) (u:=15887) (v:=12388) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936929280=581861880 :=
  positive_midpoint (a:=12936806400) (b:=12936929280) (c:=12937175040) (lo:=581856614) (mid:=581861880) (hi:=581872501) (u:=5266) (v:=10621) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12936828175=581857550 :=
  positive_midpoint (a:=12936806400) (b:=12936828175) (c:=12936929280) (lo:=581856614) (mid:=581857550) (hi:=581861880) (u:=936) (v:=4330) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937052160=581867247 :=
  positive_midpoint (a:=12936929280) (b:=12937052160) (c:=12937175040) (lo:=581861880) (mid:=581867247) (hi:=581872501) (u:=5367) (v:=5254) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937297920=581877786 :=
  positive_midpoint (a:=12937175040) (b:=12937297920) (c:=12937464180) (lo:=581872501) (mid:=581877786) (hi:=581884889) (u:=5285) (v:=7103) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937229855=581874863 :=
  positive_midpoint (a:=12937175040) (b:=12937229855) (c:=12937297920) (lo:=581872501) (mid:=581874863) (hi:=581877786) (u:=2362) (v:=2923) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937420800=581883059 :=
  positive_midpoint (a:=12937297920) (b:=12937420800) (c:=12937464180) (lo:=581877786) (mid:=581883059) (hi:=581884889) (u:=5273) (v:=1830) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938133726=581913818 :=
  positive_midpoint (a:=12937464180) (b:=12938133726) (c:=12938772480) (lo:=581884889) (mid:=581913818) (hi:=581941159) (u:=28929) (v:=27341) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937912320=581904338 :=
  positive_midpoint (a:=12937464180) (b:=12937912320) (c:=12938133726) (lo:=581884889) (mid:=581904338) (hi:=581913818) (u:=19449) (v:=9480) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937666560=581893709 :=
  positive_midpoint (a:=12937464180) (b:=12937666560) (c:=12937912320) (lo:=581884889) (mid:=581893709) (hi:=581904338) (u:=8820) (v:=10629) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937543680=581888301 :=
  positive_midpoint (a:=12937464180) (b:=12937543680) (c:=12937666560) (lo:=581884889) (mid:=581888301) (hi:=581893709) (u:=3412) (v:=5408) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937789440=581898954 :=
  positive_midpoint (a:=12937666560) (b:=12937789440) (c:=12937912320) (lo:=581893709) (mid:=581898954) (hi:=581904338) (u:=5245) (v:=5384) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938035200=581909564 :=
  positive_midpoint (a:=12937912320) (b:=12938035200) (c:=12938133726) (lo:=581904338) (mid:=581909564) (hi:=581913818) (u:=5226) (v:=4254) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12937932855=581905227 :=
  positive_midpoint (a:=12937912320) (b:=12937932855) (c:=12938035200) (lo:=581904338) (mid:=581905227) (hi:=581909564) (u:=889) (v:=4337) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938066769=581910960 :=
  positive_midpoint (a:=12938035200) (b:=12938066769) (c:=12938133726) (lo:=581909564) (mid:=581910960) (hi:=581913818) (u:=1396) (v:=2858) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938280960=581920122 :=
  positive_midpoint (a:=12938133726) (b:=12938280960) (c:=12938772480) (lo:=581913818) (mid:=581920122) (hi:=581941159) (u:=6304) (v:=21037) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938167206=581915236 :=
  positive_midpoint (a:=12938133726) (b:=12938167206) (c:=12938280960) (lo:=581913818) (mid:=581915236) (hi:=581920122) (u:=1418) (v:=4886) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938158080=581914831 :=
  positive_midpoint (a:=12938133726) (b:=12938158080) (c:=12938167206) (lo:=581913818) (mid:=581914831) (hi:=581915236) (u:=1013) (v:=405) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938234164=581918153 :=
  positive_midpoint (a:=12938167206) (b:=12938234164) (c:=12938280960) (lo:=581915236) (mid:=581918153) (hi:=581920122) (u:=2917) (v:=1969) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938526720=581930613 :=
  positive_midpoint (a:=12938280960) (b:=12938526720) (c:=12938772480) (lo:=581920122) (mid:=581930613) (hi:=581941159) (u:=10491) (v:=10546) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938403840=581925379 :=
  positive_midpoint (a:=12938280960) (b:=12938403840) (c:=12938526720) (lo:=581920122) (mid:=581925379) (hi:=581930613) (u:=5257) (v:=5234) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12938649600=581935882 :=
  positive_midpoint (a:=12938526720) (b:=12938649600) (c:=12938772480) (lo:=581930613) (mid:=581935882) (hi:=581941159) (u:=5269) (v:=5277) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank773159FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12933950196:ℕ).primeCounting=581734024 := c4098 h0 h1
theorem rank773153FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12934050569:ℕ).primeCounting=581738325 := c4100 h0 h1
theorem rank773147FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12934150944:ℕ).primeCounting=581742645 := c4102 h0 h1
theorem rank773117FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12934652840:ℕ).primeCounting=581764231 := c4107 h0 h1
theorem rank773093FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12935054385:ℕ).primeCounting=581781487 := c4111 h0 h1
theorem rank773083FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12935221703:ℕ).primeCounting=581788725 := c4114 h0 h1
theorem rank773081FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12935255167:ℕ).primeCounting=581790067 := c4115 h0 h1
theorem rank773063FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12935556351:ℕ).primeCounting=581803082 := c4118 h0 h1
theorem rank773057FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12935656749:ℕ).primeCounting=581807373 := c4120 h0 h1
theorem rank773039FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12935957952:ℕ).primeCounting=581820198 := c4124 h0 h1
theorem rank773029FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12936125294:ℕ).primeCounting=581827422 := c4126 h0 h1
theorem rank773027FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12936158762:ℕ).primeCounting=581828799 := c4127 h0 h1
theorem rank773023FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12936225700:ℕ).primeCounting=581831726 := c4129 h0 h1
theorem rank773021FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12936259170:ℕ).primeCounting=581833132 := c4130 h0 h1
theorem rank772991FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12936761230:ℕ).primeCounting=581854647 := c4135 h0 h1
theorem rank772987FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12936828174:ℕ).primeCounting=581857550 := c4137 h0 h1
theorem rank772963FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12937229854:ℕ).primeCounting=581874863 := c4141 h0 h1
theorem rank772949FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12937464179:ℕ).primeCounting=581884889 := c4144 h0 h1
theorem rank772921FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12937932854:ℕ).primeCounting=581905227 := c4149 h0 h1
theorem rank772913FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12938066768:ℕ).primeCounting=581910960 := c4151 h0 h1
theorem rank772909FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12938133725:ℕ).primeCounting=581913818 := c4152 h0 h1
theorem rank772907FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12938167205:ℕ).primeCounting=581915236 := c4154 h0 h1
theorem rank772903FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12938234163:ℕ).primeCounting=581918153 := c4155 h0 h1
end ConfirmedCensus12610560000To13113876480
