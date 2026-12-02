module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds33
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c2144 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869204480=876692007 :=
  positive_midpoint (a:=19866132480) (b:=19869204480) (c:=19872300597) (lo:=876562387) (mid:=876692007) (hi:=876822427) (u:=129620) (v:=130420) b2112_2144 b2144_2176 (c2112 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2128 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867607040=876624498 :=
  positive_midpoint (a:=19866132480) (b:=19867607040) (c:=19869204480) (lo:=876562387) (mid:=876624498) (hi:=876692007) (u:=62111) (v:=67509) b2112_2128 b2128_2144 (c2112 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2120 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866852356=876592693 :=
  positive_midpoint (a:=19866132480) (b:=19866852356) (c:=19867607040) (lo:=876562387) (mid:=876592693) (hi:=876624498) (u:=30306) (v:=31805) b2112_2120 b2120_2128 (c2112 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2116 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866501120=876577924 :=
  positive_midpoint (a:=19866132480) (b:=19866501120) (c:=19866852356) (lo:=876562387) (mid:=876577924) (hi:=876592693) (u:=15537) (v:=14769) b2112_2116 b2116_2120 (c2112 h0 h1) (c2120 h0 h1) (by decide) (by decide)
theorem c2114 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866255360=876567542 :=
  positive_midpoint (a:=19866132480) (b:=19866255360) (c:=19866501120) (lo:=876562387) (mid:=876567542) (hi:=876577924) (u:=5155) (v:=10382) b2112_2114 b2114_2116 (c2112 h0 h1) (c2116 h0 h1) (by decide) (by decide)
theorem c2113 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866141936=876562795 :=
  positive_midpoint (a:=19866132480) (b:=19866141936) (c:=19866255360) (lo:=876562387) (mid:=876562795) (hi:=876567542) (u:=408) (v:=4747) delta2112 delta2113 (c2112 h0 h1) (c2114 h0 h1) (by decide) (by decide)
theorem c2115 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866378240=876572669 :=
  positive_midpoint (a:=19866255360) (b:=19866378240) (c:=19866501120) (lo:=876567542) (mid:=876572669) (hi:=876577924) (u:=5127) (v:=5255) delta2114 delta2115 (c2114 h0 h1) (c2116 h0 h1) (by decide) (by decide)
theorem c2118 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866624000=876583008 :=
  positive_midpoint (a:=19866501120) (b:=19866624000) (c:=19866852356) (lo:=876577924) (mid:=876583008) (hi:=876592693) (u:=5084) (v:=9685) b2116_2118 b2118_2120 (c2116 h0 h1) (c2120 h0 h1) (by decide) (by decide)
theorem c2117 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866536608=876579378 :=
  positive_midpoint (a:=19866501120) (b:=19866536608) (c:=19866624000) (lo:=876577924) (mid:=876579378) (hi:=876583008) (u:=1454) (v:=3630) delta2116 delta2117 (c2116 h0 h1) (c2118 h0 h1) (by decide) (by decide)
theorem c2119 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866746880=876588205 :=
  positive_midpoint (a:=19866624000) (b:=19866746880) (c:=19866852356) (lo:=876583008) (mid:=876588205) (hi:=876592693) (u:=5197) (v:=4488) delta2118 delta2119 (c2118 h0 h1) (c2120 h0 h1) (by decide) (by decide)
theorem c2124 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867238400=876608975 :=
  positive_midpoint (a:=19866852356) (b:=19867238400) (c:=19867607040) (lo:=876592693) (mid:=876608975) (hi:=876624498) (u:=16282) (v:=15523) b2120_2124 b2124_2128 (c2120 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2122 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866992640=876598579 :=
  positive_midpoint (a:=19866852356) (b:=19866992640) (c:=19867238400) (lo:=876592693) (mid:=876598579) (hi:=876608975) (u:=5886) (v:=10396) b2120_2122 b2122_2124 (c2120 h0 h1) (c2124 h0 h1) (by decide) (by decide)
theorem c2121 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866869760=876593410 :=
  positive_midpoint (a:=19866852356) (b:=19866869760) (c:=19866992640) (lo:=876592693) (mid:=876593410) (hi:=876598579) (u:=717) (v:=5169) delta2120 delta2121 (c2120 h0 h1) (c2122 h0 h1) (by decide) (by decide)
theorem c2123 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867115520=876603771 :=
  positive_midpoint (a:=19866992640) (b:=19867115520) (c:=19867238400) (lo:=876598579) (mid:=876603771) (hi:=876608975) (u:=5192) (v:=5204) delta2122 delta2123 (c2122 h0 h1) (c2124 h0 h1) (by decide) (by decide)
theorem c2126 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867361280=876614203 :=
  positive_midpoint (a:=19867238400) (b:=19867361280) (c:=19867607040) (lo:=876608975) (mid:=876614203) (hi:=876624498) (u:=5228) (v:=10295) b2124_2126 b2126_2128 (c2124 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2125 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867325997=876612705 :=
  positive_midpoint (a:=19867238400) (b:=19867325997) (c:=19867361280) (lo:=876608975) (mid:=876612705) (hi:=876614203) (u:=3730) (v:=1498) delta2124 delta2125 (c2124 h0 h1) (c2126 h0 h1) (by decide) (by decide)
theorem c2127 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867484160=876619333 :=
  positive_midpoint (a:=19867361280) (b:=19867484160) (c:=19867607040) (lo:=876614203) (mid:=876619333) (hi:=876624498) (u:=5130) (v:=5165) delta2126 delta2127 (c2126 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2136 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868467200=876660782 :=
  positive_midpoint (a:=19867607040) (b:=19868467200) (c:=19869204480) (lo:=876624498) (mid:=876660782) (hi:=876692007) (u:=36284) (v:=31225) b2128_2136 b2136_2144 (c2128 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2132 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868098560=876645285 :=
  positive_midpoint (a:=19867607040) (b:=19868098560) (c:=19868467200) (lo:=876624498) (mid:=876645285) (hi:=876660782) (u:=20787) (v:=15497) b2128_2132 b2132_2136 (c2128 h0 h1) (c2136 h0 h1) (by decide) (by decide)
theorem c2130 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867852800=876634863 :=
  positive_midpoint (a:=19867607040) (b:=19867852800) (c:=19868098560) (lo:=876624498) (mid:=876634863) (hi:=876645285) (u:=10365) (v:=10422) b2128_2130 b2130_2132 (c2128 h0 h1) (c2132 h0 h1) (by decide) (by decide)
theorem c2129 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867729920=876629632 :=
  positive_midpoint (a:=19867607040) (b:=19867729920) (c:=19867852800) (lo:=876624498) (mid:=876629632) (hi:=876634863) (u:=5134) (v:=5231) delta2128 delta2129 (c2128 h0 h1) (c2130 h0 h1) (by decide) (by decide)
theorem c2131 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19867975680=876640094 :=
  positive_midpoint (a:=19867852800) (b:=19867975680) (c:=19868098560) (lo:=876634863) (mid:=876640094) (hi:=876645285) (u:=5231) (v:=5191) delta2130 delta2131 (c2130 h0 h1) (c2132 h0 h1) (by decide) (by decide)
theorem c2134 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868221440=876650514 :=
  positive_midpoint (a:=19868098560) (b:=19868221440) (c:=19868467200) (lo:=876645285) (mid:=876650514) (hi:=876660782) (u:=5229) (v:=10268) b2132_2134 b2134_2136 (c2132 h0 h1) (c2136 h0 h1) (by decide) (by decide)
theorem c2133 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868194399=876649380 :=
  positive_midpoint (a:=19868098560) (b:=19868194399) (c:=19868221440) (lo:=876645285) (mid:=876649380) (hi:=876650514) (u:=4095) (v:=1134) delta2132 delta2133 (c2132 h0 h1) (c2134 h0 h1) (by decide) (by decide)
theorem c2135 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868344320=876655662 :=
  positive_midpoint (a:=19868221440) (b:=19868344320) (c:=19868467200) (lo:=876650514) (mid:=876655662) (hi:=876660782) (u:=5148) (v:=5120) delta2134 delta2135 (c2134 h0 h1) (c2136 h0 h1) (by decide) (by decide)
theorem c2140 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868835840=876676358 :=
  positive_midpoint (a:=19868467200) (b:=19868835840) (c:=19869204480) (lo:=876660782) (mid:=876676358) (hi:=876692007) (u:=15576) (v:=15649) b2136_2140 b2140_2144 (c2136 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2138 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868712960=876671114 :=
  positive_midpoint (a:=19868467200) (b:=19868712960) (c:=19868835840) (lo:=876660782) (mid:=876671114) (hi:=876676358) (u:=10332) (v:=5244) b2136_2138 b2138_2140 (c2136 h0 h1) (c2140 h0 h1) (by decide) (by decide)
theorem c2137 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868590080=876665957 :=
  positive_midpoint (a:=19868467200) (b:=19868590080) (c:=19868712960) (lo:=876660782) (mid:=876665957) (hi:=876671114) (u:=5175) (v:=5157) delta2136 delta2137 (c2136 h0 h1) (c2138 h0 h1) (by decide) (by decide)
theorem c2139 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868747057=876672580 :=
  positive_midpoint (a:=19868712960) (b:=19868747057) (c:=19868835840) (lo:=876671114) (mid:=876672580) (hi:=876676358) (u:=1466) (v:=3778) delta2138 delta2139 (c2138 h0 h1) (c2140 h0 h1) (by decide) (by decide)
theorem c2142 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868983921=876682657 :=
  positive_midpoint (a:=19868835840) (b:=19868983921) (c:=19869204480) (lo:=876676358) (mid:=876682657) (hi:=876692007) (u:=6299) (v:=9350) b2140_2142 b2142_2144 (c2140 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2141 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19868958720=876681588 :=
  positive_midpoint (a:=19868835840) (b:=19868958720) (c:=19868983921) (lo:=876676358) (mid:=876681588) (hi:=876682657) (u:=5230) (v:=1069) delta2140 delta2141 (c2140 h0 h1) (c2142 h0 h1) (by decide) (by decide)
theorem c2143 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869081600=876686714 :=
  positive_midpoint (a:=19868983921) (b:=19869081600) (c:=19869204480) (lo:=876682657) (mid:=876686714) (hi:=876692007) (u:=4057) (v:=5293) delta2142 delta2143 (c2142 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2160 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870879029=876762493 :=
  positive_midpoint (a:=19869204480) (b:=19870879029) (c:=19872300597) (lo:=876692007) (mid:=876762493) (hi:=876822427) (u:=70486) (v:=59934) b2144_2160 b2160_2176 (c2144 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2152 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870064640=876728317 :=
  positive_midpoint (a:=19869204480) (b:=19870064640) (c:=19870879029) (lo:=876692007) (mid:=876728317) (hi:=876762493) (u:=36310) (v:=34176) b2144_2152 b2152_2160 (c2144 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2148 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869573120=876707569 :=
  positive_midpoint (a:=19869204480) (b:=19869573120) (c:=19870064640) (lo:=876692007) (mid:=876707569) (hi:=876728317) (u:=15562) (v:=20748) b2144_2148 b2148_2152 (c2144 h0 h1) (c2152 h0 h1) (by decide) (by decide)
theorem c2146 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869378705=876699365 :=
  positive_midpoint (a:=19869204480) (b:=19869378705) (c:=19869573120) (lo:=876692007) (mid:=876699365) (hi:=876707569) (u:=7358) (v:=8204) b2144_2146 b2146_2148 (c2144 h0 h1) (c2148 h0 h1) (by decide) (by decide)
theorem c2145 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869327360=876697150 :=
  positive_midpoint (a:=19869204480) (b:=19869327360) (c:=19869378705) (lo:=876692007) (mid:=876697150) (hi:=876699365) (u:=5143) (v:=2215) delta2144 delta2145 (c2144 h0 h1) (c2146 h0 h1) (by decide) (by decide)
theorem c2147 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869450240=876702341 :=
  positive_midpoint (a:=19869378705) (b:=19869450240) (c:=19869573120) (lo:=876699365) (mid:=876702341) (hi:=876707569) (u:=2976) (v:=5228) delta2146 delta2147 (c2146 h0 h1) (c2148 h0 h1) (by decide) (by decide)
theorem c2150 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869818880=876717987 :=
  positive_midpoint (a:=19869573120) (b:=19869818880) (c:=19870064640) (lo:=876707569) (mid:=876717987) (hi:=876728317) (u:=10418) (v:=10330) b2148_2150 b2150_2152 (c2148 h0 h1) (c2152 h0 h1) (by decide) (by decide)
theorem c2149 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869696000=876712760 :=
  positive_midpoint (a:=19869573120) (b:=19869696000) (c:=19869818880) (lo:=876707569) (mid:=876712760) (hi:=876717987) (u:=5191) (v:=5227) delta2148 delta2149 (c2148 h0 h1) (c2150 h0 h1) (by decide) (by decide)
theorem c2151 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19869941760=876723156 :=
  positive_midpoint (a:=19869818880) (b:=19869941760) (c:=19870064640) (lo:=876717987) (mid:=876723156) (hi:=876728317) (u:=5169) (v:=5161) delta2150 delta2151 (c2150 h0 h1) (c2152 h0 h1) (by decide) (by decide)
theorem c2156 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870433280=876743805 :=
  positive_midpoint (a:=19870064640) (b:=19870433280) (c:=19870879029) (lo:=876728317) (mid:=876743805) (hi:=876762493) (u:=15488) (v:=18688) b2152_2156 b2156_2160 (c2152 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2154 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870187520=876733348 :=
  positive_midpoint (a:=19870064640) (b:=19870187520) (c:=19870433280) (lo:=876728317) (mid:=876733348) (hi:=876743805) (u:=5031) (v:=10457) b2152_2154 b2154_2156 (c2152 h0 h1) (c2156 h0 h1) (by decide) (by decide)
theorem c2153 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870168321=876732557 :=
  positive_midpoint (a:=19870064640) (b:=19870168321) (c:=19870187520) (lo:=876728317) (mid:=876732557) (hi:=876733348) (u:=4240) (v:=791) delta2152 delta2153 (c2152 h0 h1) (c2154 h0 h1) (by decide) (by decide)
theorem c2155 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870310400=876738537 :=
  positive_midpoint (a:=19870187520) (b:=19870310400) (c:=19870433280) (lo:=876733348) (mid:=876738537) (hi:=876743805) (u:=5189) (v:=5268) delta2154 delta2155 (c2154 h0 h1) (c2156 h0 h1) (by decide) (by decide)
theorem c2158 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870679040=876754167 :=
  positive_midpoint (a:=19870433280) (b:=19870679040) (c:=19870879029) (lo:=876743805) (mid:=876754167) (hi:=876762493) (u:=10362) (v:=8326) b2156_2158 b2158_2160 (c2156 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2157 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870556160=876748966 :=
  positive_midpoint (a:=19870433280) (b:=19870556160) (c:=19870679040) (lo:=876743805) (mid:=876748966) (hi:=876754167) (u:=5161) (v:=5201) delta2156 delta2157 (c2156 h0 h1) (c2158 h0 h1) (by decide) (by decide)
theorem c2159 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870801920=876759289 :=
  positive_midpoint (a:=19870679040) (b:=19870801920) (c:=19870879029) (lo:=876754167) (mid:=876759289) (hi:=876762493) (u:=5122) (v:=3204) delta2158 delta2159 (c2158 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2168 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871589787=876792555 :=
  positive_midpoint (a:=19870879029) (b:=19871589787) (c:=19872300597) (lo:=876762493) (mid:=876792555) (hi:=876822427) (u:=30062) (v:=29872) b2160_2168 b2168_2176 (c2160 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2164 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871293440=876780140 :=
  positive_midpoint (a:=19870879029) (b:=19871293440) (c:=19871589787) (lo:=876762493) (mid:=876780140) (hi:=876792555) (u:=17647) (v:=12415) b2160_2164 b2164_2168 (c2160 h0 h1) (c2168 h0 h1) (by decide) (by decide)
theorem c2162 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871047680=876769640 :=
  positive_midpoint (a:=19870879029) (b:=19871047680) (c:=19871293440) (lo:=876762493) (mid:=876769640) (hi:=876780140) (u:=7147) (v:=10500) b2160_2162 b2162_2164 (c2160 h0 h1) (c2164 h0 h1) (by decide) (by decide)
theorem c2161 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19870924800=876764452 :=
  positive_midpoint (a:=19870879029) (b:=19870924800) (c:=19871047680) (lo:=876762493) (mid:=876764452) (hi:=876769640) (u:=1959) (v:=5188) delta2160 delta2161 (c2160 h0 h1) (c2162 h0 h1) (by decide) (by decide)
theorem c2163 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871170560=876774867 :=
  positive_midpoint (a:=19871047680) (b:=19871170560) (c:=19871293440) (lo:=876769640) (mid:=876774867) (hi:=876780140) (u:=5227) (v:=5273) delta2162 delta2163 (c2162 h0 h1) (c2164 h0 h1) (by decide) (by decide)
theorem c2166 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871510812=876789246 :=
  positive_midpoint (a:=19871293440) (b:=19871510812) (c:=19871589787) (lo:=876780140) (mid:=876789246) (hi:=876792555) (u:=9106) (v:=3309) b2164_2166 b2166_2168 (c2164 h0 h1) (c2168 h0 h1) (by decide) (by decide)
theorem c2165 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871416320=876785284 :=
  positive_midpoint (a:=19871293440) (b:=19871416320) (c:=19871510812) (lo:=876780140) (mid:=876785284) (hi:=876789246) (u:=5144) (v:=3962) delta2164 delta2165 (c2164 h0 h1) (c2166 h0 h1) (by decide) (by decide)
theorem c2167 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871539200=876790441 :=
  positive_midpoint (a:=19871510812) (b:=19871539200) (c:=19871589787) (lo:=876789246) (mid:=876790441) (hi:=876792555) (u:=1195) (v:=2114) delta2166 delta2167 (c2166 h0 h1) (c2168 h0 h1) (by decide) (by decide)
theorem c2172 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871907840=876805970 :=
  positive_midpoint (a:=19871589787) (b:=19871907840) (c:=19872300597) (lo:=876792555) (mid:=876805970) (hi:=876822427) (u:=13415) (v:=16457) b2168_2172 b2172_2176 (c2168 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2170 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871747741=876799249 :=
  positive_midpoint (a:=19871589787) (b:=19871747741) (c:=19871907840) (lo:=876792555) (mid:=876799249) (hi:=876805970) (u:=6694) (v:=6721) b2168_2170 b2170_2172 (c2168 h0 h1) (c2172 h0 h1) (by decide) (by decide)
theorem c2169 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871662080=876795621 :=
  positive_midpoint (a:=19871589787) (b:=19871662080) (c:=19871747741) (lo:=876792555) (mid:=876795621) (hi:=876799249) (u:=3066) (v:=3628) delta2168 delta2169 (c2168 h0 h1) (c2170 h0 h1) (by decide) (by decide)
theorem c2171 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19871784960=876800809 :=
  positive_midpoint (a:=19871747741) (b:=19871784960) (c:=19871907840) (lo:=876799249) (mid:=876800809) (hi:=876805970) (u:=1560) (v:=5161) delta2170 delta2171 (c2170 h0 h1) (c2172 h0 h1) (by decide) (by decide)
theorem c2174 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19872153600=876816277 :=
  positive_midpoint (a:=19871907840) (b:=19872153600) (c:=19872300597) (lo:=876805970) (mid:=876816277) (hi:=876822427) (u:=10307) (v:=6150) b2172_2174 b2174_2176 (c2172 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2173 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19872030720=876811146 :=
  positive_midpoint (a:=19871907840) (b:=19872030720) (c:=19872153600) (lo:=876805970) (mid:=876811146) (hi:=876816277) (u:=5176) (v:=5131) delta2172 delta2173 (c2172 h0 h1) (c2174 h0 h1) (by decide) (by decide)
theorem c2175 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19872276480=876821421 :=
  positive_midpoint (a:=19872153600) (b:=19872276480) (c:=19872300597) (lo:=876816277) (mid:=876821421) (hi:=876822427) (u:=5144) (v:=1006) delta2174 delta2175 (c2174 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem rank503369FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19866141935:ℕ).primeCounting=876562795 := c2113 h0 h1
theorem rank503359FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19866536607:ℕ).primeCounting=876579378 := c2117 h0 h1
theorem rank503351FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19866852355:ℕ).primeCounting=876592693 := c2120 h0 h1
theorem rank503339FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19867325996:ℕ).primeCounting=876612705 := c2125 h0 h1
theorem rank503317FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19868194398:ℕ).primeCounting=876649380 := c2133 h0 h1
theorem rank503303FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19868747056:ℕ).primeCounting=876672580 := c2139 h0 h1
theorem rank503297FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19868983920:ℕ).primeCounting=876682657 := c2142 h0 h1
theorem rank503287FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19869378704:ℕ).primeCounting=876699365 := c2146 h0 h1
theorem rank503267FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19870168320:ℕ).primeCounting=876732557 := c2153 h0 h1
theorem rank503249FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19870879028:ℕ).primeCounting=876762493 := c2160 h0 h1
theorem rank503233FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19871510811:ℕ).primeCounting=876789246 := c2166 h0 h1
theorem rank503231FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19871589786:ℕ).primeCounting=876792555 := c2168 h0 h1
theorem rank503227FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19871747740:ℕ).primeCounting=876799249 := c2170 h0 h1
end ConfirmedCensus19656990720To20160307200
