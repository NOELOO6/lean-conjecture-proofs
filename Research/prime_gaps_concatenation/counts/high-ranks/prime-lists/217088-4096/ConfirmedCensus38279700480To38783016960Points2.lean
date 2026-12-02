module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38279700480To38783016960Boundaries
import ConfirmedCensus38279700480To38783016960Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38279700480To38783016960
theorem c160 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298746880=1642207463 :=
  positive_midpoint (a:=38294937600) (b:=38298746880) (c:=38302433280) (lo:=1642051760) (mid:=1642207463) (hi:=1642358657) (u:=155703) (v:=151194) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296780800=1642127169 :=
  positive_midpoint (a:=38294937600) (b:=38296780800) (c:=38298746880) (lo:=1642051760) (mid:=1642127169) (hi:=1642207463) (u:=75409) (v:=80294) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295797760=1642087059 :=
  positive_midpoint (a:=38294937600) (b:=38295797760) (c:=38296780800) (lo:=1642051760) (mid:=1642087059) (hi:=1642127169) (u:=35299) (v:=40110) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295429120=1642071927 :=
  positive_midpoint (a:=38294937600) (b:=38295429120) (c:=38295797760) (lo:=1642051760) (mid:=1642071927) (hi:=1642087059) (u:=20167) (v:=15132) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295183360=1642061816 :=
  positive_midpoint (a:=38294937600) (b:=38295183360) (c:=38295429120) (lo:=1642051760) (mid:=1642061816) (hi:=1642071927) (u:=10056) (v:=10111) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295060480=1642056851 :=
  positive_midpoint (a:=38294937600) (b:=38295060480) (c:=38295183360) (lo:=1642051760) (mid:=1642056851) (hi:=1642061816) (u:=5091) (v:=4965) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295306240=1642066878 :=
  positive_midpoint (a:=38295183360) (b:=38295306240) (c:=38295429120) (lo:=1642061816) (mid:=1642066878) (hi:=1642071927) (u:=5062) (v:=5049) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295552000=1642076994 :=
  positive_midpoint (a:=38295429120) (b:=38295552000) (c:=38295797760) (lo:=1642071927) (mid:=1642076994) (hi:=1642087059) (u:=5067) (v:=10065) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295542016=1642076572 :=
  positive_midpoint (a:=38295429120) (b:=38295542016) (c:=38295552000) (lo:=1642071927) (mid:=1642076572) (hi:=1642076994) (u:=4645) (v:=422) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295674880=1642082062 :=
  positive_midpoint (a:=38295552000) (b:=38295674880) (c:=38295797760) (lo:=1642076994) (mid:=1642082062) (hi:=1642087059) (u:=5068) (v:=4997) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296289280=1642107279 :=
  positive_midpoint (a:=38295797760) (b:=38296289280) (c:=38296780800) (lo:=1642087059) (mid:=1642107279) (hi:=1642127169) (u:=20220) (v:=19890) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296043520=1642097250 :=
  positive_midpoint (a:=38295797760) (b:=38296043520) (c:=38296289280) (lo:=1642087059) (mid:=1642097250) (hi:=1642107279) (u:=10191) (v:=10029) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38295920640=1642092170 :=
  positive_midpoint (a:=38295797760) (b:=38295920640) (c:=38296043520) (lo:=1642087059) (mid:=1642092170) (hi:=1642097250) (u:=5111) (v:=5080) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296166400=1642102287 :=
  positive_midpoint (a:=38296043520) (b:=38296166400) (c:=38296289280) (lo:=1642097250) (mid:=1642102287) (hi:=1642107279) (u:=5037) (v:=4992) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296535040=1642117232 :=
  positive_midpoint (a:=38296289280) (b:=38296535040) (c:=38296780800) (lo:=1642107279) (mid:=1642117232) (hi:=1642127169) (u:=9953) (v:=9937) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296412160=1642112294 :=
  positive_midpoint (a:=38296289280) (b:=38296412160) (c:=38296535040) (lo:=1642107279) (mid:=1642112294) (hi:=1642117232) (u:=5015) (v:=4938) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296657920=1642122271 :=
  positive_midpoint (a:=38296535040) (b:=38296657920) (c:=38296780800) (lo:=1642117232) (mid:=1642122271) (hi:=1642127169) (u:=5039) (v:=4898) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297763840=1642167358 :=
  positive_midpoint (a:=38296780800) (b:=38297763840) (c:=38298746880) (lo:=1642127169) (mid:=1642167358) (hi:=1642207463) (u:=40189) (v:=40105) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297272320=1642147275 :=
  positive_midpoint (a:=38296780800) (b:=38297272320) (c:=38297763840) (lo:=1642127169) (mid:=1642147275) (hi:=1642167358) (u:=20106) (v:=20083) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297026560=1642137201 :=
  positive_midpoint (a:=38296780800) (b:=38297026560) (c:=38297272320) (lo:=1642127169) (mid:=1642137201) (hi:=1642147275) (u:=10032) (v:=10074) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38296903680=1642132105 :=
  positive_midpoint (a:=38296780800) (b:=38296903680) (c:=38297026560) (lo:=1642127169) (mid:=1642132105) (hi:=1642137201) (u:=4936) (v:=5096) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297149440=1642142247 :=
  positive_midpoint (a:=38297026560) (b:=38297149440) (c:=38297272320) (lo:=1642137201) (mid:=1642142247) (hi:=1642147275) (u:=5046) (v:=5028) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297518080=1642157296 :=
  positive_midpoint (a:=38297272320) (b:=38297518080) (c:=38297763840) (lo:=1642147275) (mid:=1642157296) (hi:=1642167358) (u:=10021) (v:=10062) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297395200=1642152305 :=
  positive_midpoint (a:=38297272320) (b:=38297395200) (c:=38297518080) (lo:=1642147275) (mid:=1642152305) (hi:=1642157296) (u:=5030) (v:=4991) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297640960=1642162316 :=
  positive_midpoint (a:=38297518080) (b:=38297640960) (c:=38297763840) (lo:=1642157296) (mid:=1642162316) (hi:=1642167358) (u:=5020) (v:=5042) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298255360=1642187294 :=
  positive_midpoint (a:=38297763840) (b:=38298255360) (c:=38298746880) (lo:=1642167358) (mid:=1642187294) (hi:=1642207463) (u:=19936) (v:=20169) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298009600=1642177319 :=
  positive_midpoint (a:=38297763840) (b:=38298009600) (c:=38298255360) (lo:=1642167358) (mid:=1642177319) (hi:=1642187294) (u:=9961) (v:=9975) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38297886720=1642172345 :=
  positive_midpoint (a:=38297763840) (b:=38297886720) (c:=38298009600) (lo:=1642167358) (mid:=1642172345) (hi:=1642177319) (u:=4987) (v:=4974) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298132480=1642182349 :=
  positive_midpoint (a:=38298009600) (b:=38298132480) (c:=38298255360) (lo:=1642177319) (mid:=1642182349) (hi:=1642187294) (u:=5030) (v:=4945) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298501120=1642197357 :=
  positive_midpoint (a:=38298255360) (b:=38298501120) (c:=38298746880) (lo:=1642187294) (mid:=1642197357) (hi:=1642207463) (u:=10063) (v:=10106) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298378240=1642192341 :=
  positive_midpoint (a:=38298255360) (b:=38298378240) (c:=38298501120) (lo:=1642187294) (mid:=1642192341) (hi:=1642197357) (u:=5047) (v:=5016) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298624000=1642202420 :=
  positive_midpoint (a:=38298501120) (b:=38298624000) (c:=38298746880) (lo:=1642197357) (mid:=1642202420) (hi:=1642207463) (u:=5063) (v:=5043) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300590080=1642283214 :=
  positive_midpoint (a:=38298746880) (b:=38300590080) (c:=38302433280) (lo:=1642207463) (mid:=1642283214) (hi:=1642358657) (u:=75751) (v:=75443) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299607040=1642243007 :=
  positive_midpoint (a:=38298746880) (b:=38299607040) (c:=38300590080) (lo:=1642207463) (mid:=1642243007) (hi:=1642283214) (u:=35544) (v:=40207) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299238400=1642227870 :=
  positive_midpoint (a:=38298746880) (b:=38299238400) (c:=38299607040) (lo:=1642207463) (mid:=1642227870) (hi:=1642243007) (u:=20407) (v:=15137) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298992640=1642217709 :=
  positive_midpoint (a:=38298746880) (b:=38298992640) (c:=38299238400) (lo:=1642207463) (mid:=1642217709) (hi:=1642227870) (u:=10246) (v:=10161) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38298869760=1642212542 :=
  positive_midpoint (a:=38298746880) (b:=38298869760) (c:=38298992640) (lo:=1642207463) (mid:=1642212542) (hi:=1642217709) (u:=5079) (v:=5167) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299115520=1642222771 :=
  positive_midpoint (a:=38298992640) (b:=38299115520) (c:=38299238400) (lo:=1642217709) (mid:=1642222771) (hi:=1642227870) (u:=5062) (v:=5099) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299361280=1642232916 :=
  positive_midpoint (a:=38299238400) (b:=38299361280) (c:=38299607040) (lo:=1642227870) (mid:=1642232916) (hi:=1642243007) (u:=5046) (v:=10091) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299355422=1642232670 :=
  positive_midpoint (a:=38299238400) (b:=38299355422) (c:=38299361280) (lo:=1642227870) (mid:=1642232670) (hi:=1642232916) (u:=4800) (v:=246) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299484160=1642237913 :=
  positive_midpoint (a:=38299361280) (b:=38299484160) (c:=38299607040) (lo:=1642232916) (mid:=1642237913) (hi:=1642243007) (u:=4997) (v:=5094) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300098560=1642262970 :=
  positive_midpoint (a:=38299607040) (b:=38300098560) (c:=38300590080) (lo:=1642243007) (mid:=1642262970) (hi:=1642283214) (u:=19963) (v:=20244) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299852800=1642252982 :=
  positive_midpoint (a:=38299607040) (b:=38299852800) (c:=38300098560) (lo:=1642243007) (mid:=1642252982) (hi:=1642262970) (u:=9975) (v:=9988) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299729920=1642247918 :=
  positive_midpoint (a:=38299607040) (b:=38299729920) (c:=38299852800) (lo:=1642243007) (mid:=1642247918) (hi:=1642252982) (u:=4911) (v:=5064) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38299975680=1642257990 :=
  positive_midpoint (a:=38299852800) (b:=38299975680) (c:=38300098560) (lo:=1642252982) (mid:=1642257990) (hi:=1642262970) (u:=5008) (v:=4980) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300344320=1642273065 :=
  positive_midpoint (a:=38300098560) (b:=38300344320) (c:=38300590080) (lo:=1642262970) (mid:=1642273065) (hi:=1642283214) (u:=10095) (v:=10149) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300221440=1642267978 :=
  positive_midpoint (a:=38300098560) (b:=38300221440) (c:=38300344320) (lo:=1642262970) (mid:=1642267978) (hi:=1642273065) (u:=5008) (v:=5087) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300467200=1642278178 :=
  positive_midpoint (a:=38300344320) (b:=38300467200) (c:=38300590080) (lo:=1642273065) (mid:=1642278178) (hi:=1642283214) (u:=5113) (v:=5036) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301450240=1642318491 :=
  positive_midpoint (a:=38300590080) (b:=38301450240) (c:=38302433280) (lo:=1642283214) (mid:=1642318491) (hi:=1642358657) (u:=35277) (v:=40166) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301081600=1642303344 :=
  positive_midpoint (a:=38300590080) (b:=38301081600) (c:=38301450240) (lo:=1642283214) (mid:=1642303344) (hi:=1642318491) (u:=20130) (v:=15147) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300835840=1642293157 :=
  positive_midpoint (a:=38300590080) (b:=38300835840) (c:=38301081600) (lo:=1642283214) (mid:=1642293157) (hi:=1642303344) (u:=9943) (v:=10187) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300712960=1642288164 :=
  positive_midpoint (a:=38300590080) (b:=38300712960) (c:=38300835840) (lo:=1642283214) (mid:=1642288164) (hi:=1642293157) (u:=4950) (v:=4993) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38300958720=1642298284 :=
  positive_midpoint (a:=38300835840) (b:=38300958720) (c:=38301081600) (lo:=1642293157) (mid:=1642298284) (hi:=1642303344) (u:=5127) (v:=5060) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301204480=1642308401 :=
  positive_midpoint (a:=38301081600) (b:=38301204480) (c:=38301450240) (lo:=1642303344) (mid:=1642308401) (hi:=1642318491) (u:=5057) (v:=10090) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301115712=1642304773 :=
  positive_midpoint (a:=38301081600) (b:=38301115712) (c:=38301204480) (lo:=1642303344) (mid:=1642304773) (hi:=1642308401) (u:=1429) (v:=3628) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301327360=1642313447 :=
  positive_midpoint (a:=38301204480) (b:=38301327360) (c:=38301450240) (lo:=1642308401) (mid:=1642313447) (hi:=1642318491) (u:=5046) (v:=5044) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301941760=1642338453 :=
  positive_midpoint (a:=38301450240) (b:=38301941760) (c:=38302433280) (lo:=1642318491) (mid:=1642338453) (hi:=1642358657) (u:=19962) (v:=20204) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301696000=1642328519 :=
  positive_midpoint (a:=38301450240) (b:=38301696000) (c:=38301941760) (lo:=1642318491) (mid:=1642328519) (hi:=1642338453) (u:=10028) (v:=9934) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301573120=1642323488 :=
  positive_midpoint (a:=38301450240) (b:=38301573120) (c:=38301696000) (lo:=1642318491) (mid:=1642323488) (hi:=1642328519) (u:=4997) (v:=5031) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38301818880=1642333447 :=
  positive_midpoint (a:=38301696000) (b:=38301818880) (c:=38301941760) (lo:=1642328519) (mid:=1642333447) (hi:=1642338453) (u:=4928) (v:=5006) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302187520=1642348551 :=
  positive_midpoint (a:=38301941760) (b:=38302187520) (c:=38302433280) (lo:=1642338453) (mid:=1642348551) (hi:=1642358657) (u:=10098) (v:=10106) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302064640=1642343519 :=
  positive_midpoint (a:=38301941760) (b:=38302064640) (c:=38302187520) (lo:=1642338453) (mid:=1642343519) (hi:=1642348551) (u:=5066) (v:=5032) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302310400=1642353621 :=
  positive_midpoint (a:=38302187520) (b:=38302310400) (c:=38302433280) (lo:=1642348551) (mid:=1642353621) (hi:=1642358657) (u:=5070) (v:=5036) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank261127FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38295542015:ℕ).primeCounting=1642076572 := c133 h0 h1
theorem rank261101FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38299355421:ℕ).primeCounting=1642232670 := c165 h0 h1
theorem rank261089FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38301115711:ℕ).primeCounting=1642304773 := c181 h0 h1
end ConfirmedCensus38279700480To38783016960
