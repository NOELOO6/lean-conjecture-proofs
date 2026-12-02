module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35763118080To36266434560Boundaries
import ConfirmedCensus35763118080To36266434560Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35763118080To36266434560
theorem c160 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781058560=1538746376 :=
  positive_midpoint (a:=35777372160) (b:=35781058560) (c:=35784867840) (lo:=1538594668) (mid:=1538746376) (hi:=1538903270) (u:=151708) (v:=156894) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779338240=1538675690 :=
  positive_midpoint (a:=35777372160) (b:=35779338240) (c:=35781058560) (lo:=1538594668) (mid:=1538675690) (hi:=1538746376) (u:=81022) (v:=70686) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778355200=1538635079 :=
  positive_midpoint (a:=35777372160) (b:=35778355200) (c:=35779338240) (lo:=1538594668) (mid:=1538635079) (hi:=1538675690) (u:=40411) (v:=40611) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35777863680=1538615000 :=
  positive_midpoint (a:=35777372160) (b:=35777863680) (c:=35778355200) (lo:=1538594668) (mid:=1538615000) (hi:=1538635079) (u:=20332) (v:=20079) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35777617920=1538604801 :=
  positive_midpoint (a:=35777372160) (b:=35777617920) (c:=35777863680) (lo:=1538594668) (mid:=1538604801) (hi:=1538615000) (u:=10133) (v:=10199) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35777495040=1538599793 :=
  positive_midpoint (a:=35777372160) (b:=35777495040) (c:=35777617920) (lo:=1538594668) (mid:=1538599793) (hi:=1538604801) (u:=5125) (v:=5008) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35777740800=1538609897 :=
  positive_midpoint (a:=35777617920) (b:=35777740800) (c:=35777863680) (lo:=1538604801) (mid:=1538609897) (hi:=1538615000) (u:=5096) (v:=5103) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778109440=1538624985 :=
  positive_midpoint (a:=35777863680) (b:=35778109440) (c:=35778355200) (lo:=1538615000) (mid:=1538624985) (hi:=1538635079) (u:=9985) (v:=10094) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35777986560=1538620019 :=
  positive_midpoint (a:=35777863680) (b:=35777986560) (c:=35778109440) (lo:=1538615000) (mid:=1538620019) (hi:=1538624985) (u:=5019) (v:=4966) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778232320=1538630019 :=
  positive_midpoint (a:=35778109440) (b:=35778232320) (c:=35778355200) (lo:=1538624985) (mid:=1538630019) (hi:=1538635079) (u:=5034) (v:=5060) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778846720=1538655398 :=
  positive_midpoint (a:=35778355200) (b:=35778846720) (c:=35779338240) (lo:=1538635079) (mid:=1538655398) (hi:=1538675690) (u:=20319) (v:=20292) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778600960=1538645179 :=
  positive_midpoint (a:=35778355200) (b:=35778600960) (c:=35778846720) (lo:=1538635079) (mid:=1538645179) (hi:=1538655398) (u:=10100) (v:=10219) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778478080=1538640178 :=
  positive_midpoint (a:=35778355200) (b:=35778478080) (c:=35778600960) (lo:=1538635079) (mid:=1538640178) (hi:=1538645179) (u:=5099) (v:=5001) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778723840=1538650266 :=
  positive_midpoint (a:=35778600960) (b:=35778723840) (c:=35778846720) (lo:=1538645179) (mid:=1538650266) (hi:=1538655398) (u:=5087) (v:=5132) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779092480=1538665445 :=
  positive_midpoint (a:=35778846720) (b:=35779092480) (c:=35779338240) (lo:=1538655398) (mid:=1538665445) (hi:=1538675690) (u:=10047) (v:=10245) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35778969600=1538660362 :=
  positive_midpoint (a:=35778846720) (b:=35778969600) (c:=35779092480) (lo:=1538655398) (mid:=1538660362) (hi:=1538665445) (u:=4964) (v:=5083) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779215360=1538670516 :=
  positive_midpoint (a:=35779092480) (b:=35779215360) (c:=35779338240) (lo:=1538665445) (mid:=1538670516) (hi:=1538675690) (u:=5071) (v:=5174) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780321280=1538716193 :=
  positive_midpoint (a:=35779338240) (b:=35780321280) (c:=35781058560) (lo:=1538675690) (mid:=1538716193) (hi:=1538746376) (u:=40503) (v:=30183) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779829760=1538695898 :=
  positive_midpoint (a:=35779338240) (b:=35779829760) (c:=35780321280) (lo:=1538675690) (mid:=1538695898) (hi:=1538716193) (u:=20208) (v:=20295) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779584000=1538685771 :=
  positive_midpoint (a:=35779338240) (b:=35779584000) (c:=35779829760) (lo:=1538675690) (mid:=1538685771) (hi:=1538695898) (u:=10081) (v:=10127) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779461120=1538680732 :=
  positive_midpoint (a:=35779338240) (b:=35779461120) (c:=35779584000) (lo:=1538675690) (mid:=1538680732) (hi:=1538685771) (u:=5042) (v:=5039) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779706880=1538690856 :=
  positive_midpoint (a:=35779584000) (b:=35779706880) (c:=35779829760) (lo:=1538685771) (mid:=1538690856) (hi:=1538695898) (u:=5085) (v:=5042) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780075520=1538705986 :=
  positive_midpoint (a:=35779829760) (b:=35780075520) (c:=35780321280) (lo:=1538695898) (mid:=1538705986) (hi:=1538716193) (u:=10088) (v:=10207) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35779952640=1538701020 :=
  positive_midpoint (a:=35779829760) (b:=35779952640) (c:=35780075520) (lo:=1538695898) (mid:=1538701020) (hi:=1538705986) (u:=5122) (v:=4966) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780198400=1538711112 :=
  positive_midpoint (a:=35780075520) (b:=35780198400) (c:=35780321280) (lo:=1538705986) (mid:=1538711112) (hi:=1538716193) (u:=5126) (v:=5081) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780689920=1538731199 :=
  positive_midpoint (a:=35780321280) (b:=35780689920) (c:=35781058560) (lo:=1538716193) (mid:=1538731199) (hi:=1538746376) (u:=15006) (v:=15177) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780567040=1538726200 :=
  positive_midpoint (a:=35780321280) (b:=35780567040) (c:=35780689920) (lo:=1538716193) (mid:=1538726200) (hi:=1538731199) (u:=10007) (v:=4999) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780444160=1538721196 :=
  positive_midpoint (a:=35780321280) (b:=35780444160) (c:=35780567040) (lo:=1538716193) (mid:=1538721196) (hi:=1538726200) (u:=5003) (v:=5004) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780607627=1538727871 :=
  positive_midpoint (a:=35780567040) (b:=35780607627) (c:=35780689920) (lo:=1538726200) (mid:=1538727871) (hi:=1538731199) (u:=1671) (v:=3328) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780863679=1538738368 :=
  positive_midpoint (a:=35780689920) (b:=35780863679) (c:=35781058560) (lo:=1538731199) (mid:=1538738368) (hi:=1538746376) (u:=7169) (v:=8008) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780812800=1538736284 :=
  positive_midpoint (a:=35780689920) (b:=35780812800) (c:=35780863679) (lo:=1538731199) (mid:=1538736284) (hi:=1538738368) (u:=5085) (v:=2084) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35780935680=1538741392 :=
  positive_midpoint (a:=35780863679) (b:=35780935680) (c:=35781058560) (lo:=1538738368) (mid:=1538741392) (hi:=1538746376) (u:=3024) (v:=4984) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783024640=1538827503 :=
  positive_midpoint (a:=35781058560) (b:=35783024640) (c:=35784867840) (lo:=1538746376) (mid:=1538827503) (hi:=1538903270) (u:=81127) (v:=75767) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782041600=1538786987 :=
  positive_midpoint (a:=35781058560) (b:=35782041600) (c:=35783024640) (lo:=1538746376) (mid:=1538786987) (hi:=1538827503) (u:=40611) (v:=40516) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781550080=1538766585 :=
  positive_midpoint (a:=35781058560) (b:=35781550080) (c:=35782041600) (lo:=1538746376) (mid:=1538766585) (hi:=1538786987) (u:=20209) (v:=20402) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781304320=1538756525 :=
  positive_midpoint (a:=35781058560) (b:=35781304320) (c:=35781550080) (lo:=1538746376) (mid:=1538756525) (hi:=1538766585) (u:=10149) (v:=10060) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781181440=1538751437 :=
  positive_midpoint (a:=35781058560) (b:=35781181440) (c:=35781304320) (lo:=1538746376) (mid:=1538751437) (hi:=1538756525) (u:=5061) (v:=5088) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781427200=1538761562 :=
  positive_midpoint (a:=35781304320) (b:=35781427200) (c:=35781550080) (lo:=1538756525) (mid:=1538761562) (hi:=1538766585) (u:=5037) (v:=5023) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781795840=1538776841 :=
  positive_midpoint (a:=35781550080) (b:=35781795840) (c:=35782041600) (lo:=1538766585) (mid:=1538776841) (hi:=1538786987) (u:=10256) (v:=10146) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781672960=1538771753 :=
  positive_midpoint (a:=35781550080) (b:=35781672960) (c:=35781795840) (lo:=1538766585) (mid:=1538771753) (hi:=1538776841) (u:=5168) (v:=5088) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35781918720=1538781939 :=
  positive_midpoint (a:=35781795840) (b:=35781918720) (c:=35782041600) (lo:=1538776841) (mid:=1538781939) (hi:=1538786987) (u:=5098) (v:=5048) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782533120=1538807199 :=
  positive_midpoint (a:=35782041600) (b:=35782533120) (c:=35783024640) (lo:=1538786987) (mid:=1538807199) (hi:=1538827503) (u:=20212) (v:=20304) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782287360=1538797037 :=
  positive_midpoint (a:=35782041600) (b:=35782287360) (c:=35782533120) (lo:=1538786987) (mid:=1538797037) (hi:=1538807199) (u:=10050) (v:=10162) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782164480=1538792045 :=
  positive_midpoint (a:=35782041600) (b:=35782164480) (c:=35782287360) (lo:=1538786987) (mid:=1538792045) (hi:=1538797037) (u:=5058) (v:=4992) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782410240=1538802088 :=
  positive_midpoint (a:=35782287360) (b:=35782410240) (c:=35782533120) (lo:=1538797037) (mid:=1538802088) (hi:=1538807199) (u:=5051) (v:=5111) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782778880=1538817406 :=
  positive_midpoint (a:=35782533120) (b:=35782778880) (c:=35783024640) (lo:=1538807199) (mid:=1538817406) (hi:=1538827503) (u:=10207) (v:=10097) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782656000=1538812306 :=
  positive_midpoint (a:=35782533120) (b:=35782656000) (c:=35782778880) (lo:=1538807199) (mid:=1538812306) (hi:=1538817406) (u:=5107) (v:=5100) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35782901760=1538822462 :=
  positive_midpoint (a:=35782778880) (b:=35782901760) (c:=35783024640) (lo:=1538817406) (mid:=1538822462) (hi:=1538827503) (u:=5056) (v:=5041) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784007680=1538867881 :=
  positive_midpoint (a:=35783024640) (b:=35784007680) (c:=35784867840) (lo:=1538827503) (mid:=1538867881) (hi:=1538903270) (u:=40378) (v:=35389) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783516160=1538847683 :=
  positive_midpoint (a:=35783024640) (b:=35783516160) (c:=35784007680) (lo:=1538827503) (mid:=1538847683) (hi:=1538867881) (u:=20180) (v:=20198) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783270400=1538837594 :=
  positive_midpoint (a:=35783024640) (b:=35783270400) (c:=35783516160) (lo:=1538827503) (mid:=1538837594) (hi:=1538847683) (u:=10091) (v:=10089) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783147520=1538832535 :=
  positive_midpoint (a:=35783024640) (b:=35783147520) (c:=35783270400) (lo:=1538827503) (mid:=1538832535) (hi:=1538837594) (u:=5032) (v:=5059) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783393280=1538842597 :=
  positive_midpoint (a:=35783270400) (b:=35783393280) (c:=35783516160) (lo:=1538837594) (mid:=1538842597) (hi:=1538847683) (u:=5003) (v:=5086) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783761920=1538857710 :=
  positive_midpoint (a:=35783516160) (b:=35783761920) (c:=35784007680) (lo:=1538847683) (mid:=1538857710) (hi:=1538867881) (u:=10027) (v:=10171) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783639040=1538852741 :=
  positive_midpoint (a:=35783516160) (b:=35783639040) (c:=35783761920) (lo:=1538847683) (mid:=1538852741) (hi:=1538857710) (u:=5058) (v:=4969) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35783884800=1538862837 :=
  positive_midpoint (a:=35783761920) (b:=35783884800) (c:=35784007680) (lo:=1538857710) (mid:=1538862837) (hi:=1538867881) (u:=5127) (v:=5044) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784448795=1538886056 :=
  positive_midpoint (a:=35784007680) (b:=35784448795) (c:=35784867840) (lo:=1538867881) (mid:=1538886056) (hi:=1538903270) (u:=18175) (v:=17214) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784253440=1538878041 :=
  positive_midpoint (a:=35784007680) (b:=35784253440) (c:=35784448795) (lo:=1538867881) (mid:=1538878041) (hi:=1538886056) (u:=10160) (v:=8015) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784130560=1538872961 :=
  positive_midpoint (a:=35784007680) (b:=35784130560) (c:=35784253440) (lo:=1538867881) (mid:=1538872961) (hi:=1538878041) (u:=5080) (v:=5080) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784376320=1538883090 :=
  positive_midpoint (a:=35784253440) (b:=35784376320) (c:=35784448795) (lo:=1538878041) (mid:=1538883090) (hi:=1538886056) (u:=5049) (v:=2966) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784622080=1538893228 :=
  positive_midpoint (a:=35784448795) (b:=35784622080) (c:=35784867840) (lo:=1538886056) (mid:=1538893228) (hi:=1538903270) (u:=7172) (v:=10042) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784499200=1538888186 :=
  positive_midpoint (a:=35784448795) (b:=35784499200) (c:=35784622080) (lo:=1538886056) (mid:=1538888186) (hi:=1538893228) (u:=2130) (v:=5042) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784744960=1538898256 :=
  positive_midpoint (a:=35784622080) (b:=35784744960) (c:=35784867840) (lo:=1538893228) (mid:=1538898256) (hi:=1538903270) (u:=5028) (v:=5014) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank279481FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35780607626:ℕ).primeCounting=1538727871 := c155 h0 h1
theorem rank279479FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35780863678:ℕ).primeCounting=1538738368 := c158 h0 h1
theorem rank279451FromCounts (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : (35784448794:ℕ).primeCounting=1538886056 := c188 h0 h1
end ConfirmedCensus35763118080To36266434560
