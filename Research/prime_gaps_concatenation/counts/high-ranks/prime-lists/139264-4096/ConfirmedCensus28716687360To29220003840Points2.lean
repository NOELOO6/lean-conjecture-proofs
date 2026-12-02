module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28716687360To29220003840Boundaries
import ConfirmedCensus28716687360To29220003840Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28716687360To29220003840
theorem c160 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734627840=1247509628 :=
  positive_midpoint (a:=28731187200) (b:=28734627840) (c:=28737699840) (lo:=1247366769) (mid:=1247509628) (hi:=1247637365) (u:=142859) (v:=127737) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732907520=1247438482 :=
  positive_midpoint (a:=28731187200) (b:=28732907520) (c:=28734627840) (lo:=1247366769) (mid:=1247438482) (hi:=1247509628) (u:=71713) (v:=71146) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732047360=1247402518 :=
  positive_midpoint (a:=28731187200) (b:=28732047360) (c:=28732907520) (lo:=1247366769) (mid:=1247402518) (hi:=1247438482) (u:=35749) (v:=35964) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731555840=1247382261 :=
  positive_midpoint (a:=28731187200) (b:=28731555840) (c:=28732047360) (lo:=1247366769) (mid:=1247382261) (hi:=1247402518) (u:=15492) (v:=20257) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731310080=1247371899 :=
  positive_midpoint (a:=28731187200) (b:=28731310080) (c:=28731555840) (lo:=1247366769) (mid:=1247371899) (hi:=1247382261) (u:=5130) (v:=10362) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731256447=1247369669 :=
  positive_midpoint (a:=28731187200) (b:=28731256447) (c:=28731310080) (lo:=1247366769) (mid:=1247369669) (hi:=1247371899) (u:=2900) (v:=2230) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731432960=1247377014 :=
  positive_midpoint (a:=28731310080) (b:=28731432960) (c:=28731555840) (lo:=1247371899) (mid:=1247377014) (hi:=1247382261) (u:=5115) (v:=5247) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731801600=1247392442 :=
  positive_midpoint (a:=28731555840) (b:=28731801600) (c:=28732047360) (lo:=1247382261) (mid:=1247392442) (hi:=1247402518) (u:=10181) (v:=10076) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731678720=1247387369 :=
  positive_midpoint (a:=28731555840) (b:=28731678720) (c:=28731801600) (lo:=1247382261) (mid:=1247387369) (hi:=1247392442) (u:=5108) (v:=5073) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731924480=1247397521 :=
  positive_midpoint (a:=28731801600) (b:=28731924480) (c:=28732047360) (lo:=1247392442) (mid:=1247397521) (hi:=1247402518) (u:=5079) (v:=4997) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732416000=1247417968 :=
  positive_midpoint (a:=28732047360) (b:=28732416000) (c:=28732907520) (lo:=1247402518) (mid:=1247417968) (hi:=1247438482) (u:=15450) (v:=20514) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732170240=1247407635 :=
  positive_midpoint (a:=28732047360) (b:=28732170240) (c:=28732416000) (lo:=1247402518) (mid:=1247407635) (hi:=1247417968) (u:=5117) (v:=10333) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732081956=1247403966 :=
  positive_midpoint (a:=28732047360) (b:=28732081956) (c:=28732170240) (lo:=1247402518) (mid:=1247403966) (hi:=1247407635) (u:=1448) (v:=3669) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732293120=1247412813 :=
  positive_midpoint (a:=28732170240) (b:=28732293120) (c:=28732416000) (lo:=1247407635) (mid:=1247412813) (hi:=1247417968) (u:=5178) (v:=5155) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732661760=1247428140 :=
  positive_midpoint (a:=28732416000) (b:=28732661760) (c:=28732907520) (lo:=1247417968) (mid:=1247428140) (hi:=1247438482) (u:=10172) (v:=10342) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732538880=1247423036 :=
  positive_midpoint (a:=28732416000) (b:=28732538880) (c:=28732661760) (lo:=1247417968) (mid:=1247423036) (hi:=1247428140) (u:=5068) (v:=5104) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28732784640=1247433308 :=
  positive_midpoint (a:=28732661760) (b:=28732784640) (c:=28732907520) (lo:=1247428140) (mid:=1247433308) (hi:=1247438482) (u:=5168) (v:=5174) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733767680=1247473967 :=
  positive_midpoint (a:=28732907520) (b:=28733767680) (c:=28734627840) (lo:=1247438482) (mid:=1247473967) (hi:=1247509628) (u:=35485) (v:=35661) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733276160=1247453811 :=
  positive_midpoint (a:=28732907520) (b:=28733276160) (c:=28733767680) (lo:=1247438482) (mid:=1247453811) (hi:=1247473967) (u:=15329) (v:=20156) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733072629=1247445409 :=
  positive_midpoint (a:=28732907520) (b:=28733072629) (c:=28733276160) (lo:=1247438482) (mid:=1247445409) (hi:=1247453811) (u:=6927) (v:=8402) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733030400=1247443674 :=
  positive_midpoint (a:=28732907520) (b:=28733030400) (c:=28733072629) (lo:=1247438482) (mid:=1247443674) (hi:=1247445409) (u:=5192) (v:=1735) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733153280=1247448762 :=
  positive_midpoint (a:=28733072629) (b:=28733153280) (c:=28733276160) (lo:=1247445409) (mid:=1247448762) (hi:=1247453811) (u:=3353) (v:=5049) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733521920=1247463889 :=
  positive_midpoint (a:=28733276160) (b:=28733521920) (c:=28733767680) (lo:=1247453811) (mid:=1247463889) (hi:=1247473967) (u:=10078) (v:=10078) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733399040=1247458842 :=
  positive_midpoint (a:=28733276160) (b:=28733399040) (c:=28733521920) (lo:=1247453811) (mid:=1247458842) (hi:=1247463889) (u:=5031) (v:=5047) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733644800=1247468865 :=
  positive_midpoint (a:=28733521920) (b:=28733644800) (c:=28733767680) (lo:=1247463889) (mid:=1247468865) (hi:=1247473967) (u:=4976) (v:=5102) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734228501=1247493092 :=
  positive_midpoint (a:=28733767680) (b:=28734228501) (c:=28734627840) (lo:=1247473967) (mid:=1247493092) (hi:=1247509628) (u:=19125) (v:=16536) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734013440=1247484189 :=
  positive_midpoint (a:=28733767680) (b:=28734013440) (c:=28734228501) (lo:=1247473967) (mid:=1247484189) (hi:=1247493092) (u:=10222) (v:=8903) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28733890560=1247479115 :=
  positive_midpoint (a:=28733767680) (b:=28733890560) (c:=28734013440) (lo:=1247473967) (mid:=1247479115) (hi:=1247484189) (u:=5148) (v:=5074) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734136320=1247489256 :=
  positive_midpoint (a:=28734013440) (b:=28734136320) (c:=28734228501) (lo:=1247484189) (mid:=1247489256) (hi:=1247493092) (u:=5067) (v:=3836) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734382080=1247499378 :=
  positive_midpoint (a:=28734228501) (b:=28734382080) (c:=28734627840) (lo:=1247493092) (mid:=1247499378) (hi:=1247509628) (u:=6286) (v:=10250) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734259200=1247494358 :=
  positive_midpoint (a:=28734228501) (b:=28734259200) (c:=28734382080) (lo:=1247493092) (mid:=1247494358) (hi:=1247499378) (u:=1266) (v:=5020) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734504960=1247504532 :=
  positive_midpoint (a:=28734382080) (b:=28734504960) (c:=28734627840) (lo:=1247499378) (mid:=1247504532) (hi:=1247509628) (u:=5154) (v:=5096) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736225280=1247576106 :=
  positive_midpoint (a:=28734627840) (b:=28736225280) (c:=28737699840) (lo:=1247509628) (mid:=1247576106) (hi:=1247637365) (u:=66478) (v:=61259) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735488000=1247545478 :=
  positive_midpoint (a:=28734627840) (b:=28735488000) (c:=28736225280) (lo:=1247509628) (mid:=1247545478) (hi:=1247576106) (u:=35850) (v:=30628) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734996480=1247524954 :=
  positive_midpoint (a:=28734627840) (b:=28734996480) (c:=28735488000) (lo:=1247509628) (mid:=1247524954) (hi:=1247545478) (u:=15326) (v:=20524) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734750720=1247514776 :=
  positive_midpoint (a:=28734627840) (b:=28734750720) (c:=28734996480) (lo:=1247509628) (mid:=1247514776) (hi:=1247524954) (u:=5148) (v:=10178) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734723903=1247513642 :=
  positive_midpoint (a:=28734627840) (b:=28734723903) (c:=28734750720) (lo:=1247509628) (mid:=1247513642) (hi:=1247514776) (u:=4014) (v:=1134) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28734873600=1247519855 :=
  positive_midpoint (a:=28734750720) (b:=28734873600) (c:=28734996480) (lo:=1247514776) (mid:=1247519855) (hi:=1247524954) (u:=5079) (v:=5099) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735242240=1247535310 :=
  positive_midpoint (a:=28734996480) (b:=28735242240) (c:=28735488000) (lo:=1247524954) (mid:=1247535310) (hi:=1247545478) (u:=10356) (v:=10168) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735119360=1247530197 :=
  positive_midpoint (a:=28734996480) (b:=28735119360) (c:=28735242240) (lo:=1247524954) (mid:=1247530197) (hi:=1247535310) (u:=5243) (v:=5113) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735365120=1247540416 :=
  positive_midpoint (a:=28735242240) (b:=28735365120) (c:=28735488000) (lo:=1247535310) (mid:=1247540416) (hi:=1247545478) (u:=5106) (v:=5062) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735856640=1247560713 :=
  positive_midpoint (a:=28735488000) (b:=28735856640) (c:=28736225280) (lo:=1247545478) (mid:=1247560713) (hi:=1247576106) (u:=15235) (v:=15393) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735610880=1247550590 :=
  positive_midpoint (a:=28735488000) (b:=28735610880) (c:=28735856640) (lo:=1247545478) (mid:=1247550590) (hi:=1247560713) (u:=5112) (v:=10123) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735549611=1247548054 :=
  positive_midpoint (a:=28735488000) (b:=28735549611) (c:=28735610880) (lo:=1247545478) (mid:=1247548054) (hi:=1247550590) (u:=2576) (v:=2536) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735733760=1247555712 :=
  positive_midpoint (a:=28735610880) (b:=28735733760) (c:=28735856640) (lo:=1247550590) (mid:=1247555712) (hi:=1247560713) (u:=5122) (v:=5001) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736102400=1247570979 :=
  positive_midpoint (a:=28735856640) (b:=28736102400) (c:=28736225280) (lo:=1247560713) (mid:=1247570979) (hi:=1247576106) (u:=10266) (v:=5127) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28735979520=1247565866 :=
  positive_midpoint (a:=28735856640) (b:=28735979520) (c:=28736102400) (lo:=1247560713) (mid:=1247565866) (hi:=1247570979) (u:=5153) (v:=5113) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736210212=1247575493 :=
  positive_midpoint (a:=28736102400) (b:=28736210212) (c:=28736225280) (lo:=1247570979) (mid:=1247575493) (hi:=1247576106) (u:=4514) (v:=613) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736962560=1247606834 :=
  positive_midpoint (a:=28736225280) (b:=28736962560) (c:=28737699840) (lo:=1247576106) (mid:=1247606834) (hi:=1247637365) (u:=30728) (v:=30531) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736593920=1247591453 :=
  positive_midpoint (a:=28736225280) (b:=28736593920) (c:=28736962560) (lo:=1247576106) (mid:=1247591453) (hi:=1247606834) (u:=15347) (v:=15381) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736471040=1247586295 :=
  positive_midpoint (a:=28736225280) (b:=28736471040) (c:=28736593920) (lo:=1247576106) (mid:=1247586295) (hi:=1247591453) (u:=10189) (v:=5158) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736348160=1247581213 :=
  positive_midpoint (a:=28736225280) (b:=28736348160) (c:=28736471040) (lo:=1247576106) (mid:=1247581213) (hi:=1247586295) (u:=5107) (v:=5082) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736540523=1247589245 :=
  positive_midpoint (a:=28736471040) (b:=28736540523) (c:=28736593920) (lo:=1247586295) (mid:=1247589245) (hi:=1247591453) (u:=2950) (v:=2208) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736716800=1247596564 :=
  positive_midpoint (a:=28736593920) (b:=28736716800) (c:=28736962560) (lo:=1247591453) (mid:=1247596564) (hi:=1247606834) (u:=5111) (v:=10270) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736705682=1247596111 :=
  positive_midpoint (a:=28736593920) (b:=28736705682) (c:=28736716800) (lo:=1247591453) (mid:=1247596111) (hi:=1247596564) (u:=4658) (v:=453) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28736839680=1247601685 :=
  positive_midpoint (a:=28736716800) (b:=28736839680) (c:=28736962560) (lo:=1247596564) (mid:=1247601685) (hi:=1247606834) (u:=5121) (v:=5149) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737208320=1247617054 :=
  positive_midpoint (a:=28736962560) (b:=28737208320) (c:=28737699840) (lo:=1247606834) (mid:=1247617054) (hi:=1247637365) (u:=10220) (v:=20311) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737085440=1247611896 :=
  positive_midpoint (a:=28736962560) (b:=28737085440) (c:=28737208320) (lo:=1247606834) (mid:=1247611896) (hi:=1247617054) (u:=5062) (v:=5158) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737036005=1247609838 :=
  positive_midpoint (a:=28736962560) (b:=28737036005) (c:=28737085440) (lo:=1247606834) (mid:=1247609838) (hi:=1247611896) (u:=3004) (v:=2058) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737201170=1247616758 :=
  positive_midpoint (a:=28737085440) (b:=28737201170) (c:=28737208320) (lo:=1247611896) (mid:=1247616758) (hi:=1247617054) (u:=4862) (v:=296) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737454080=1247627233 :=
  positive_midpoint (a:=28737208320) (b:=28737454080) (c:=28737699840) (lo:=1247617054) (mid:=1247627233) (hi:=1247637365) (u:=10179) (v:=10132) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737331200=1247622108 :=
  positive_midpoint (a:=28737208320) (b:=28737331200) (c:=28737454080) (lo:=1247617054) (mid:=1247622108) (hi:=1247627233) (u:=5054) (v:=5125) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737576960=1247632283 :=
  positive_midpoint (a:=28737454080) (b:=28737576960) (c:=28737699840) (lo:=1247627233) (mid:=1247632283) (hi:=1247637365) (u:=5050) (v:=5082) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank348053FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28731256446:ℕ).primeCounting=1247369669 := c129 h0 h1
theorem rank348043FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28732081955:ℕ).primeCounting=1247403966 := c137 h0 h1
theorem rank348031FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28733072628:ℕ).primeCounting=1247445409 := c146 h0 h1
theorem rank348017FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28734228500:ℕ).primeCounting=1247493092 := c156 h0 h1
theorem rank348011FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28734723902:ℕ).primeCounting=1247513642 := c161 h0 h1
theorem rank348001FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28735549610:ℕ).primeCounting=1247548054 := c169 h0 h1
theorem rank347993FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28736210211:ℕ).primeCounting=1247575493 := c175 h0 h1
theorem rank347989FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28736540522:ℕ).primeCounting=1247589245 := c179 h0 h1
theorem rank347987FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28736705681:ℕ).primeCounting=1247596111 := c181 h0 h1
theorem rank347983FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28737036004:ℕ).primeCounting=1247609838 := c185 h0 h1
theorem rank347981FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28737201169:ℕ).primeCounting=1247616758 := c187 h0 h1
end ConfirmedCensus28716687360To29220003840
