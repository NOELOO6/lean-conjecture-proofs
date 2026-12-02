module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds33
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c2144 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373381120=897942261 :=
  positive_midpoint (a:=20370186240) (b:=20373381120) (c:=20376821760) (lo:=897807789) (mid:=897942261) (hi:=898087214) (u:=134472) (v:=144953) b2112_2144 b2144_2176 (c2112 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2128 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371783680=897875009 :=
  positive_midpoint (a:=20370186240) (b:=20371783680) (c:=20373381120) (lo:=897807789) (mid:=897875009) (hi:=897942261) (u:=67220) (v:=67252) b2112_2128 b2128_2144 (c2112 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2120 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371046400=897843850 :=
  positive_midpoint (a:=20370186240) (b:=20371046400) (c:=20371783680) (lo:=897807789) (mid:=897843850) (hi:=897875009) (u:=36061) (v:=31159) b2112_2120 b2120_2128 (c2112 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2116 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370554880=897823279 :=
  positive_midpoint (a:=20370186240) (b:=20370554880) (c:=20371046400) (lo:=897807789) (mid:=897823279) (hi:=897843850) (u:=15490) (v:=20571) b2112_2116 b2116_2120 (c2112 h0 h1) (c2120 h0 h1) (by decide) (by decide)
theorem c2114 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370309120=897812967 :=
  positive_midpoint (a:=20370186240) (b:=20370309120) (c:=20370554880) (lo:=897807789) (mid:=897812967) (hi:=897823279) (u:=5178) (v:=10312) b2112_2114 b2114_2116 (c2112 h0 h1) (c2116 h0 h1) (by decide) (by decide)
theorem c2113 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370208164=897808715 :=
  positive_midpoint (a:=20370186240) (b:=20370208164) (c:=20370309120) (lo:=897807789) (mid:=897808715) (hi:=897812967) (u:=926) (v:=4252) delta2112 delta2113 (c2112 h0 h1) (c2114 h0 h1) (by decide) (by decide)
theorem c2115 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370432000=897818163 :=
  positive_midpoint (a:=20370309120) (b:=20370432000) (c:=20370554880) (lo:=897812967) (mid:=897818163) (hi:=897823279) (u:=5196) (v:=5116) delta2114 delta2115 (c2114 h0 h1) (c2116 h0 h1) (by decide) (by decide)
theorem c2118 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370800640=897833578 :=
  positive_midpoint (a:=20370554880) (b:=20370800640) (c:=20371046400) (lo:=897823279) (mid:=897833578) (hi:=897843850) (u:=10299) (v:=10272) b2116_2118 b2118_2120 (c2116 h0 h1) (c2120 h0 h1) (by decide) (by decide)
theorem c2117 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370677760=897828424 :=
  positive_midpoint (a:=20370554880) (b:=20370677760) (c:=20370800640) (lo:=897823279) (mid:=897828424) (hi:=897833578) (u:=5145) (v:=5154) delta2116 delta2117 (c2116 h0 h1) (c2118 h0 h1) (by decide) (by decide)
theorem c2119 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370923520=897838721 :=
  positive_midpoint (a:=20370800640) (b:=20370923520) (c:=20371046400) (lo:=897833578) (mid:=897838721) (hi:=897843850) (u:=5143) (v:=5129) delta2118 delta2119 (c2118 h0 h1) (c2120 h0 h1) (by decide) (by decide)
theorem c2124 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371415040=897859419 :=
  positive_midpoint (a:=20371046400) (b:=20371415040) (c:=20371783680) (lo:=897843850) (mid:=897859419) (hi:=897875009) (u:=15569) (v:=15590) b2120_2124 b2124_2128 (c2120 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2122 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371169280=897849023 :=
  positive_midpoint (a:=20371046400) (b:=20371169280) (c:=20371415040) (lo:=897843850) (mid:=897849023) (hi:=897859419) (u:=5173) (v:=10396) b2120_2122 b2122_2124 (c2120 h0 h1) (c2124 h0 h1) (by decide) (by decide)
theorem c2121 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371121084=897846978 :=
  positive_midpoint (a:=20371046400) (b:=20371121084) (c:=20371169280) (lo:=897843850) (mid:=897846978) (hi:=897849023) (u:=3128) (v:=2045) delta2120 delta2121 (c2120 h0 h1) (c2122 h0 h1) (by decide) (by decide)
theorem c2123 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371292160=897854253 :=
  positive_midpoint (a:=20371169280) (b:=20371292160) (c:=20371415040) (lo:=897849023) (mid:=897854253) (hi:=897859419) (u:=5230) (v:=5166) delta2122 delta2123 (c2122 h0 h1) (c2124 h0 h1) (by decide) (by decide)
theorem c2126 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371660800=897869818 :=
  positive_midpoint (a:=20371415040) (b:=20371660800) (c:=20371783680) (lo:=897859419) (mid:=897869818) (hi:=897875009) (u:=10399) (v:=5191) b2124_2126 b2126_2128 (c2124 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2125 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371537920=897864651 :=
  positive_midpoint (a:=20371415040) (b:=20371537920) (c:=20371660800) (lo:=897859419) (mid:=897864651) (hi:=897869818) (u:=5232) (v:=5167) delta2124 delta2125 (c2124 h0 h1) (c2126 h0 h1) (by decide) (by decide)
theorem c2127 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371702077=897871553 :=
  positive_midpoint (a:=20371660800) (b:=20371702077) (c:=20371783680) (lo:=897869818) (mid:=897871553) (hi:=897875009) (u:=1735) (v:=3456) delta2126 delta2127 (c2126 h0 h1) (c2128 h0 h1) (by decide) (by decide)
theorem c2136 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372643840=897911109 :=
  positive_midpoint (a:=20371783680) (b:=20372643840) (c:=20373381120) (lo:=897875009) (mid:=897911109) (hi:=897942261) (u:=36100) (v:=31152) b2128_2136 b2136_2144 (c2128 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2132 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372275200=897895603 :=
  positive_midpoint (a:=20371783680) (b:=20372275200) (c:=20372643840) (lo:=897875009) (mid:=897895603) (hi:=897911109) (u:=20594) (v:=15506) b2128_2132 b2132_2136 (c2128 h0 h1) (c2136 h0 h1) (by decide) (by decide)
theorem c2130 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372029440=897885259 :=
  positive_midpoint (a:=20371783680) (b:=20372029440) (c:=20372275200) (lo:=897875009) (mid:=897885259) (hi:=897895603) (u:=10250) (v:=10344) b2128_2130 b2130_2132 (c2128 h0 h1) (c2132 h0 h1) (by decide) (by decide)
theorem c2129 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20371906560=897880120 :=
  positive_midpoint (a:=20371783680) (b:=20371906560) (c:=20372029440) (lo:=897875009) (mid:=897880120) (hi:=897885259) (u:=5111) (v:=5139) delta2128 delta2129 (c2128 h0 h1) (c2130 h0 h1) (by decide) (by decide)
theorem c2131 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372152320=897890474 :=
  positive_midpoint (a:=20372029440) (b:=20372152320) (c:=20372275200) (lo:=897885259) (mid:=897890474) (hi:=897895603) (u:=5215) (v:=5129) delta2130 delta2131 (c2130 h0 h1) (c2132 h0 h1) (by decide) (by decide)
theorem c2134 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372449115=897902954 :=
  positive_midpoint (a:=20372275200) (b:=20372449115) (c:=20372643840) (lo:=897895603) (mid:=897902954) (hi:=897911109) (u:=7351) (v:=8155) b2132_2134 b2134_2136 (c2132 h0 h1) (c2136 h0 h1) (by decide) (by decide)
theorem c2133 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372398080=897900842 :=
  positive_midpoint (a:=20372275200) (b:=20372398080) (c:=20372449115) (lo:=897895603) (mid:=897900842) (hi:=897902954) (u:=5239) (v:=2112) delta2132 delta2133 (c2132 h0 h1) (c2134 h0 h1) (by decide) (by decide)
theorem c2135 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372520960=897905940 :=
  positive_midpoint (a:=20372449115) (b:=20372520960) (c:=20372643840) (lo:=897902954) (mid:=897905940) (hi:=897911109) (u:=2986) (v:=5169) delta2134 delta2135 (c2134 h0 h1) (c2136 h0 h1) (by decide) (by decide)
theorem c2140 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373012480=897926629 :=
  positive_midpoint (a:=20372643840) (b:=20373012480) (c:=20373381120) (lo:=897911109) (mid:=897926629) (hi:=897942261) (u:=15520) (v:=15632) b2136_2140 b2140_2144 (c2136 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2138 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372864160=897920325 :=
  positive_midpoint (a:=20372643840) (b:=20372864160) (c:=20373012480) (lo:=897911109) (mid:=897920325) (hi:=897926629) (u:=9216) (v:=6304) b2136_2138 b2138_2140 (c2136 h0 h1) (c2140 h0 h1) (by decide) (by decide)
theorem c2137 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372766720=897916227 :=
  positive_midpoint (a:=20372643840) (b:=20372766720) (c:=20372864160) (lo:=897911109) (mid:=897916227) (hi:=897920325) (u:=5118) (v:=4098) delta2136 delta2137 (c2136 h0 h1) (c2138 h0 h1) (by decide) (by decide)
theorem c2139 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20372889600=897921415 :=
  positive_midpoint (a:=20372864160) (b:=20372889600) (c:=20373012480) (lo:=897920325) (mid:=897921415) (hi:=897926629) (u:=1090) (v:=5214) delta2138 delta2139 (c2138 h0 h1) (c2140 h0 h1) (by decide) (by decide)
theorem c2142 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373258240=897937069 :=
  positive_midpoint (a:=20373012480) (b:=20373258240) (c:=20373381120) (lo:=897926629) (mid:=897937069) (hi:=897942261) (u:=10440) (v:=5192) b2140_2142 b2142_2144 (c2140 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2141 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373135360=897931869 :=
  positive_midpoint (a:=20373012480) (b:=20373135360) (c:=20373258240) (lo:=897926629) (mid:=897931869) (hi:=897937069) (u:=5240) (v:=5200) delta2140 delta2141 (c2140 h0 h1) (c2142 h0 h1) (by decide) (by decide)
theorem c2143 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373362237=897941473 :=
  positive_midpoint (a:=20373258240) (b:=20373362237) (c:=20373381120) (lo:=897937069) (mid:=897941473) (hi:=897942261) (u:=4404) (v:=788) delta2142 delta2143 (c2142 h0 h1) (c2144 h0 h1) (by decide) (by decide)
theorem c2160 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375224320=898019913 :=
  positive_midpoint (a:=20373381120) (b:=20375224320) (c:=20376821760) (lo:=897942261) (mid:=898019913) (hi:=898087214) (u:=77652) (v:=67301) b2144_2160 b2160_2176 (c2144 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2152 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374241280=897978509 :=
  positive_midpoint (a:=20373381120) (b:=20374241280) (c:=20375224320) (lo:=897942261) (mid:=897978509) (hi:=898019913) (u:=36248) (v:=41404) b2144_2152 b2152_2160 (c2144 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2148 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373749760=897957766 :=
  positive_midpoint (a:=20373381120) (b:=20373749760) (c:=20374241280) (lo:=897942261) (mid:=897957766) (hi:=897978509) (u:=15505) (v:=20743) b2144_2148 b2148_2152 (c2144 h0 h1) (c2152 h0 h1) (by decide) (by decide)
theorem c2146 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373626880=897952611 :=
  positive_midpoint (a:=20373381120) (b:=20373626880) (c:=20373749760) (lo:=897942261) (mid:=897952611) (hi:=897957766) (u:=10350) (v:=5155) b2144_2146 b2146_2148 (c2144 h0 h1) (c2148 h0 h1) (by decide) (by decide)
theorem c2145 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373504000=897947446 :=
  positive_midpoint (a:=20373381120) (b:=20373504000) (c:=20373626880) (lo:=897942261) (mid:=897947446) (hi:=897952611) (u:=5185) (v:=5165) delta2144 delta2145 (c2144 h0 h1) (c2146 h0 h1) (by decide) (by decide)
theorem c2147 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373694301=897955423 :=
  positive_midpoint (a:=20373626880) (b:=20373694301) (c:=20373749760) (lo:=897952611) (mid:=897955423) (hi:=897957766) (u:=2812) (v:=2343) delta2146 delta2147 (c2146 h0 h1) (c2148 h0 h1) (by decide) (by decide)
theorem c2150 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373995520=897968103 :=
  positive_midpoint (a:=20373749760) (b:=20373995520) (c:=20374241280) (lo:=897957766) (mid:=897968103) (hi:=897978509) (u:=10337) (v:=10406) b2148_2150 b2150_2152 (c2148 h0 h1) (c2152 h0 h1) (by decide) (by decide)
theorem c2149 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20373872640=897962952 :=
  positive_midpoint (a:=20373749760) (b:=20373872640) (c:=20373995520) (lo:=897957766) (mid:=897962952) (hi:=897968103) (u:=5186) (v:=5151) delta2148 delta2149 (c2148 h0 h1) (c2150 h0 h1) (by decide) (by decide)
theorem c2151 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374118400=897973302 :=
  positive_midpoint (a:=20373995520) (b:=20374118400) (c:=20374241280) (lo:=897968103) (mid:=897973302) (hi:=897978509) (u:=5199) (v:=5207) delta2150 delta2151 (c2150 h0 h1) (c2152 h0 h1) (by decide) (by decide)
theorem c2156 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374732800=897999155 :=
  positive_midpoint (a:=20374241280) (b:=20374732800) (c:=20375224320) (lo:=897978509) (mid:=897999155) (hi:=898019913) (u:=20646) (v:=20758) b2152_2156 b2156_2160 (c2152 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2154 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374487040=897988768 :=
  positive_midpoint (a:=20374241280) (b:=20374487040) (c:=20374732800) (lo:=897978509) (mid:=897988768) (hi:=897999155) (u:=10259) (v:=10387) b2152_2154 b2154_2156 (c2152 h0 h1) (c2156 h0 h1) (by decide) (by decide)
theorem c2153 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374364160=897983631 :=
  positive_midpoint (a:=20374241280) (b:=20374364160) (c:=20374487040) (lo:=897978509) (mid:=897983631) (hi:=897988768) (u:=5122) (v:=5137) delta2152 delta2153 (c2152 h0 h1) (c2154 h0 h1) (by decide) (by decide)
theorem c2155 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374609920=897993979 :=
  positive_midpoint (a:=20374487040) (b:=20374609920) (c:=20374732800) (lo:=897988768) (mid:=897993979) (hi:=897999155) (u:=5211) (v:=5176) delta2154 delta2155 (c2154 h0 h1) (c2156 h0 h1) (by decide) (by decide)
theorem c2158 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374978560=898009506 :=
  positive_midpoint (a:=20374732800) (b:=20374978560) (c:=20375224320) (lo:=897999155) (mid:=898009506) (hi:=898019913) (u:=10351) (v:=10407) b2156_2158 b2158_2160 (c2156 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2157 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20374855680=898004398 :=
  positive_midpoint (a:=20374732800) (b:=20374855680) (c:=20374978560) (lo:=897999155) (mid:=898004398) (hi:=898009506) (u:=5243) (v:=5108) delta2156 delta2157 (c2156 h0 h1) (c2158 h0 h1) (by decide) (by decide)
theorem c2159 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375101440=898014755 :=
  positive_midpoint (a:=20374978560) (b:=20375101440) (c:=20375224320) (lo:=898009506) (mid:=898014755) (hi:=898019913) (u:=5249) (v:=5158) delta2158 delta2159 (c2158 h0 h1) (c2160 h0 h1) (by decide) (by decide)
theorem c2168 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376084480=898056245 :=
  positive_midpoint (a:=20375224320) (b:=20376084480) (c:=20376821760) (lo:=898019913) (mid:=898056245) (hi:=898087214) (u:=36332) (v:=30969) b2160_2168 b2168_2176 (c2160 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2164 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375603882=898035925 :=
  positive_midpoint (a:=20375224320) (b:=20375603882) (c:=20376084480) (lo:=898019913) (mid:=898035925) (hi:=898056245) (u:=16012) (v:=20320) b2160_2164 b2164_2168 (c2160 h0 h1) (c2168 h0 h1) (by decide) (by decide)
theorem c2162 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375470080=898030279 :=
  positive_midpoint (a:=20375224320) (b:=20375470080) (c:=20375603882) (lo:=898019913) (mid:=898030279) (hi:=898035925) (u:=10366) (v:=5646) b2160_2162 b2162_2164 (c2160 h0 h1) (c2164 h0 h1) (by decide) (by decide)
theorem c2161 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375347200=898025020 :=
  positive_midpoint (a:=20375224320) (b:=20375347200) (c:=20375470080) (lo:=898019913) (mid:=898025020) (hi:=898030279) (u:=5107) (v:=5259) delta2160 delta2161 (c2160 h0 h1) (c2162 h0 h1) (by decide) (by decide)
theorem c2163 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375592960=898035463 :=
  positive_midpoint (a:=20375470080) (b:=20375592960) (c:=20375603882) (lo:=898030279) (mid:=898035463) (hi:=898035925) (u:=5184) (v:=462) delta2162 delta2163 (c2162 h0 h1) (c2164 h0 h1) (by decide) (by decide)
theorem c2166 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375838720=898045825 :=
  positive_midpoint (a:=20375603882) (b:=20375838720) (c:=20376084480) (lo:=898035925) (mid:=898045825) (hi:=898056245) (u:=9900) (v:=10420) b2164_2166 b2166_2168 (c2164 h0 h1) (c2168 h0 h1) (by decide) (by decide)
theorem c2165 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375715840=898040655 :=
  positive_midpoint (a:=20375603882) (b:=20375715840) (c:=20375838720) (lo:=898035925) (mid:=898040655) (hi:=898045825) (u:=4730) (v:=5170) delta2164 delta2165 (c2164 h0 h1) (c2166 h0 h1) (by decide) (by decide)
theorem c2167 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20375961600=898051008 :=
  positive_midpoint (a:=20375838720) (b:=20375961600) (c:=20376084480) (lo:=898045825) (mid:=898051008) (hi:=898056245) (u:=5183) (v:=5237) delta2166 delta2167 (c2166 h0 h1) (c2168 h0 h1) (by decide) (by decide)
theorem c2172 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376330240=898066598 :=
  positive_midpoint (a:=20376084480) (b:=20376330240) (c:=20376821760) (lo:=898056245) (mid:=898066598) (hi:=898087214) (u:=10353) (v:=20616) b2168_2172 b2172_2176 (c2168 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2170 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376185130=898060524 :=
  positive_midpoint (a:=20376084480) (b:=20376185130) (c:=20376330240) (lo:=898056245) (mid:=898060524) (hi:=898066598) (u:=4279) (v:=6074) b2168_2170 b2170_2172 (c2168 h0 h1) (c2172 h0 h1) (by decide) (by decide)
theorem c2169 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376102093=898057000 :=
  positive_midpoint (a:=20376084480) (b:=20376102093) (c:=20376185130) (lo:=898056245) (mid:=898057000) (hi:=898060524) (u:=755) (v:=3524) delta2168 delta2169 (c2168 h0 h1) (c2170 h0 h1) (by decide) (by decide)
theorem c2171 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376207360=898061476 :=
  positive_midpoint (a:=20376185130) (b:=20376207360) (c:=20376330240) (lo:=898060524) (mid:=898061476) (hi:=898066598) (u:=952) (v:=5122) delta2170 delta2171 (c2170 h0 h1) (c2172 h0 h1) (by decide) (by decide)
theorem c2174 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376576000=898076902 :=
  positive_midpoint (a:=20376330240) (b:=20376576000) (c:=20376821760) (lo:=898066598) (mid:=898076902) (hi:=898087214) (u:=10304) (v:=10312) b2172_2174 b2174_2176 (c2172 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2173 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376453120=898071767 :=
  positive_midpoint (a:=20376330240) (b:=20376453120) (c:=20376576000) (lo:=898066598) (mid:=898071767) (hi:=898076902) (u:=5169) (v:=5135) delta2172 delta2173 (c2172 h0 h1) (c2174 h0 h1) (by decide) (by decide)
theorem c2175 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376698880=898082094 :=
  positive_midpoint (a:=20376576000) (b:=20376698880) (c:=20376821760) (lo:=898076902) (mid:=898082094) (hi:=898087214) (u:=5192) (v:=5120) delta2174 delta2175 (c2174 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem rank490913FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20370208163:ℕ).primeCounting=897808715 := c2113 h0 h1
theorem rank490891FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20371121083:ℕ).primeCounting=897846978 := c2121 h0 h1
theorem rank490877FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20371702076:ℕ).primeCounting=897871553 := c2127 h0 h1
theorem rank490859FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20372449114:ℕ).primeCounting=897902954 := c2134 h0 h1
theorem rank490849FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20372864159:ℕ).primeCounting=897920325 := c2138 h0 h1
theorem rank490837FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20373362236:ℕ).primeCounting=897941473 := c2143 h0 h1
theorem rank490829FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20373694300:ℕ).primeCounting=897955423 := c2147 h0 h1
theorem rank490783FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20375603881:ℕ).primeCounting=898035925 := c2164 h0 h1
theorem rank490771FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20376102092:ℕ).primeCounting=898057000 := c2169 h0 h1
theorem rank490769FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20376185129:ℕ).primeCounting=898060524 := c2170 h0 h1
end ConfirmedCensus20160307200To20663623680
