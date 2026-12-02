module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32743219200To33246535680Boundaries
import ConfirmedCensus32743219200To33246535680Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32743219200To33246535680
theorem c160 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761405440=1414261468 :=
  positive_midpoint (a:=32757719040) (b:=32761405440) (c:=32764846080) (lo:=1414109034) (mid:=1414261468) (hi:=1414403483) (u:=152434) (v:=142015) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759562240=1414185311 :=
  positive_midpoint (a:=32757719040) (b:=32759562240) (c:=32761405440) (lo:=1414109034) (mid:=1414185311) (hi:=1414261468) (u:=76277) (v:=76157) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758579200=1414144671 :=
  positive_midpoint (a:=32757719040) (b:=32758579200) (c:=32759562240) (lo:=1414109034) (mid:=1414144671) (hi:=1414185311) (u:=35637) (v:=40640) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758208389=1414129249 :=
  positive_midpoint (a:=32757719040) (b:=32758208389) (c:=32758579200) (lo:=1414109034) (mid:=1414129249) (hi:=1414144671) (u:=20215) (v:=15422) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32757964800=1414119161 :=
  positive_midpoint (a:=32757719040) (b:=32757964800) (c:=32758208389) (lo:=1414109034) (mid:=1414119161) (hi:=1414129249) (u:=10127) (v:=10088) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32757841920=1414114097 :=
  positive_midpoint (a:=32757719040) (b:=32757841920) (c:=32757964800) (lo:=1414109034) (mid:=1414114097) (hi:=1414119161) (u:=5063) (v:=5064) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758087680=1414124217 :=
  positive_midpoint (a:=32757964800) (b:=32758087680) (c:=32758208389) (lo:=1414119161) (mid:=1414124217) (hi:=1414129249) (u:=5056) (v:=5032) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758333440=1414134517 :=
  positive_midpoint (a:=32758208389) (b:=32758333440) (c:=32758579200) (lo:=1414129249) (mid:=1414134517) (hi:=1414144671) (u:=5268) (v:=10154) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758210560=1414129331 :=
  positive_midpoint (a:=32758208389) (b:=32758210560) (c:=32758333440) (lo:=1414129249) (mid:=1414129331) (hi:=1414134517) (u:=82) (v:=5186) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758456320=1414139541 :=
  positive_midpoint (a:=32758333440) (b:=32758456320) (c:=32758579200) (lo:=1414134517) (mid:=1414139541) (hi:=1414144671) (u:=5024) (v:=5130) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759070720=1414164927 :=
  positive_midpoint (a:=32758579200) (b:=32759070720) (c:=32759562240) (lo:=1414144671) (mid:=1414164927) (hi:=1414185311) (u:=20256) (v:=20384) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758824960=1414154782 :=
  positive_midpoint (a:=32758579200) (b:=32758824960) (c:=32759070720) (lo:=1414144671) (mid:=1414154782) (hi:=1414164927) (u:=10111) (v:=10145) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758702080=1414149719 :=
  positive_midpoint (a:=32758579200) (b:=32758702080) (c:=32758824960) (lo:=1414144671) (mid:=1414149719) (hi:=1414154782) (u:=5048) (v:=5063) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32758947840=1414159867 :=
  positive_midpoint (a:=32758824960) (b:=32758947840) (c:=32759070720) (lo:=1414154782) (mid:=1414159867) (hi:=1414164927) (u:=5085) (v:=5060) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759316480=1414175050 :=
  positive_midpoint (a:=32759070720) (b:=32759316480) (c:=32759562240) (lo:=1414164927) (mid:=1414175050) (hi:=1414185311) (u:=10123) (v:=10261) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759193600=1414169960 :=
  positive_midpoint (a:=32759070720) (b:=32759193600) (c:=32759316480) (lo:=1414164927) (mid:=1414169960) (hi:=1414175050) (u:=5033) (v:=5090) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759439360=1414180163 :=
  positive_midpoint (a:=32759316480) (b:=32759439360) (c:=32759562240) (lo:=1414175050) (mid:=1414180163) (hi:=1414185311) (u:=5113) (v:=5148) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760545280=1414225863 :=
  positive_midpoint (a:=32759562240) (b:=32760545280) (c:=32761405440) (lo:=1414185311) (mid:=1414225863) (hi:=1414261468) (u:=40552) (v:=35605) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760053760=1414205613 :=
  positive_midpoint (a:=32759562240) (b:=32760053760) (c:=32760545280) (lo:=1414185311) (mid:=1414205613) (hi:=1414225863) (u:=20302) (v:=20250) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759808000=1414195493 :=
  positive_midpoint (a:=32759562240) (b:=32759808000) (c:=32760053760) (lo:=1414185311) (mid:=1414195493) (hi:=1414205613) (u:=10182) (v:=10120) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759685120=1414190447 :=
  positive_midpoint (a:=32759562240) (b:=32759685120) (c:=32759808000) (lo:=1414185311) (mid:=1414190447) (hi:=1414195493) (u:=5136) (v:=5046) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32759930880=1414200571 :=
  positive_midpoint (a:=32759808000) (b:=32759930880) (c:=32760053760) (lo:=1414195493) (mid:=1414200571) (hi:=1414205613) (u:=5078) (v:=5042) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760299520=1414215761 :=
  positive_midpoint (a:=32760053760) (b:=32760299520) (c:=32760545280) (lo:=1414205613) (mid:=1414215761) (hi:=1414225863) (u:=10148) (v:=10102) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760176640=1414210687 :=
  positive_midpoint (a:=32760053760) (b:=32760176640) (c:=32760299520) (lo:=1414205613) (mid:=1414210687) (hi:=1414215761) (u:=5074) (v:=5074) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760422400=1414220796 :=
  positive_midpoint (a:=32760299520) (b:=32760422400) (c:=32760545280) (lo:=1414215761) (mid:=1414220796) (hi:=1414225863) (u:=5035) (v:=5067) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760913920=1414241144 :=
  positive_midpoint (a:=32760545280) (b:=32760913920) (c:=32761405440) (lo:=1414225863) (mid:=1414241144) (hi:=1414261468) (u:=15281) (v:=20324) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760784032=1414235739 :=
  positive_midpoint (a:=32760545280) (b:=32760784032) (c:=32760913920) (lo:=1414225863) (mid:=1414235739) (hi:=1414241144) (u:=9876) (v:=5405) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760668160=1414230892 :=
  positive_midpoint (a:=32760545280) (b:=32760668160) (c:=32760784032) (lo:=1414225863) (mid:=1414230892) (hi:=1414235739) (u:=5029) (v:=4847) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32760791040=1414236049 :=
  positive_midpoint (a:=32760784032) (b:=32760791040) (c:=32760913920) (lo:=1414235739) (mid:=1414236049) (hi:=1414241144) (u:=310) (v:=5095) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761159680=1414251346 :=
  positive_midpoint (a:=32760913920) (b:=32761159680) (c:=32761405440) (lo:=1414241144) (mid:=1414251346) (hi:=1414261468) (u:=10202) (v:=10122) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761036800=1414246255 :=
  positive_midpoint (a:=32760913920) (b:=32761036800) (c:=32761159680) (lo:=1414241144) (mid:=1414246255) (hi:=1414251346) (u:=5111) (v:=5091) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761282560=1414256441 :=
  positive_midpoint (a:=32761159680) (b:=32761282560) (c:=32761405440) (lo:=1414251346) (mid:=1414256441) (hi:=1414261468) (u:=5095) (v:=5027) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763125760=1414332592 :=
  positive_midpoint (a:=32761405440) (b:=32763125760) (c:=32764846080) (lo:=1414261468) (mid:=1414332592) (hi:=1414403483) (u:=71124) (v:=70891) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762142720=1414291994 :=
  positive_midpoint (a:=32761405440) (b:=32762142720) (c:=32763125760) (lo:=1414261468) (mid:=1414291994) (hi:=1414332592) (u:=30526) (v:=40598) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761774080=1414276740 :=
  positive_midpoint (a:=32761405440) (b:=32761774080) (c:=32762142720) (lo:=1414261468) (mid:=1414276740) (hi:=1414291994) (u:=15272) (v:=15254) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761528320=1414266608 :=
  positive_midpoint (a:=32761405440) (b:=32761528320) (c:=32761774080) (lo:=1414261468) (mid:=1414266608) (hi:=1414276740) (u:=5140) (v:=10132) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761428006=1414262418 :=
  positive_midpoint (a:=32761405440) (b:=32761428006) (c:=32761528320) (lo:=1414261468) (mid:=1414262418) (hi:=1414266608) (u:=950) (v:=4190) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761651200=1414271670 :=
  positive_midpoint (a:=32761528320) (b:=32761651200) (c:=32761774080) (lo:=1414266608) (mid:=1414271670) (hi:=1414276740) (u:=5062) (v:=5070) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762019840=1414286909 :=
  positive_midpoint (a:=32761774080) (b:=32762019840) (c:=32762142720) (lo:=1414276740) (mid:=1414286909) (hi:=1414291994) (u:=10169) (v:=5085) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32761896960=1414281820 :=
  positive_midpoint (a:=32761774080) (b:=32761896960) (c:=32762019840) (lo:=1414276740) (mid:=1414281820) (hi:=1414286909) (u:=5080) (v:=5089) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762072005=1414289063 :=
  positive_midpoint (a:=32762019840) (b:=32762072005) (c:=32762142720) (lo:=1414286909) (mid:=1414289063) (hi:=1414291994) (u:=2154) (v:=2931) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762634240=1414312335 :=
  positive_midpoint (a:=32762142720) (b:=32762634240) (c:=32763125760) (lo:=1414291994) (mid:=1414312335) (hi:=1414332592) (u:=20341) (v:=20257) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762388480=1414302183 :=
  positive_midpoint (a:=32762142720) (b:=32762388480) (c:=32762634240) (lo:=1414291994) (mid:=1414302183) (hi:=1414312335) (u:=10189) (v:=10152) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762265600=1414297104 :=
  positive_midpoint (a:=32762142720) (b:=32762265600) (c:=32762388480) (lo:=1414291994) (mid:=1414297104) (hi:=1414302183) (u:=5110) (v:=5079) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762511360=1414307347 :=
  positive_midpoint (a:=32762388480) (b:=32762511360) (c:=32762634240) (lo:=1414302183) (mid:=1414307347) (hi:=1414312335) (u:=5164) (v:=4988) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762880000=1414322471 :=
  positive_midpoint (a:=32762634240) (b:=32762880000) (c:=32763125760) (lo:=1414312335) (mid:=1414322471) (hi:=1414332592) (u:=10136) (v:=10121) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32762757120=1414317377 :=
  positive_midpoint (a:=32762634240) (b:=32762757120) (c:=32762880000) (lo:=1414312335) (mid:=1414317377) (hi:=1414322471) (u:=5042) (v:=5094) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763002880=1414327526 :=
  positive_midpoint (a:=32762880000) (b:=32763002880) (c:=32763125760) (lo:=1414322471) (mid:=1414327526) (hi:=1414332592) (u:=5055) (v:=5066) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763985920=1414368049 :=
  positive_midpoint (a:=32763125760) (b:=32763985920) (c:=32764846080) (lo:=1414332592) (mid:=1414368049) (hi:=1414403483) (u:=35457) (v:=35434) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763494400=1414347918 :=
  positive_midpoint (a:=32763125760) (b:=32763494400) (c:=32763985920) (lo:=1414332592) (mid:=1414347918) (hi:=1414368049) (u:=15326) (v:=20131) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763360080=1414342359 :=
  positive_midpoint (a:=32763125760) (b:=32763360080) (c:=32763494400) (lo:=1414332592) (mid:=1414342359) (hi:=1414347918) (u:=9767) (v:=5559) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763248640=1414337678 :=
  positive_midpoint (a:=32763125760) (b:=32763248640) (c:=32763360080) (lo:=1414332592) (mid:=1414337678) (hi:=1414342359) (u:=5086) (v:=4681) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763371520=1414342831 :=
  positive_midpoint (a:=32763360080) (b:=32763371520) (c:=32763494400) (lo:=1414342359) (mid:=1414342831) (hi:=1414347918) (u:=472) (v:=5087) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763740160=1414358016 :=
  positive_midpoint (a:=32763494400) (b:=32763740160) (c:=32763985920) (lo:=1414347918) (mid:=1414358016) (hi:=1414368049) (u:=10098) (v:=10033) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763617280=1414352979 :=
  positive_midpoint (a:=32763494400) (b:=32763617280) (c:=32763740160) (lo:=1414347918) (mid:=1414352979) (hi:=1414358016) (u:=5061) (v:=5037) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32763863040=1414363017 :=
  positive_midpoint (a:=32763740160) (b:=32763863040) (c:=32763985920) (lo:=1414358016) (mid:=1414363017) (hi:=1414368049) (u:=5001) (v:=5032) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764433553=1414386407 :=
  positive_midpoint (a:=32763985920) (b:=32764433553) (c:=32764846080) (lo:=1414368049) (mid:=1414386407) (hi:=1414403483) (u:=18358) (v:=17076) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764231680=1414378155 :=
  positive_midpoint (a:=32763985920) (b:=32764231680) (c:=32764433553) (lo:=1414368049) (mid:=1414378155) (hi:=1414386407) (u:=10106) (v:=8252) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764108800=1414373087 :=
  positive_midpoint (a:=32763985920) (b:=32764108800) (c:=32764231680) (lo:=1414368049) (mid:=1414373087) (hi:=1414378155) (u:=5038) (v:=5068) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764354560=1414383201 :=
  positive_midpoint (a:=32764231680) (b:=32764354560) (c:=32764433553) (lo:=1414378155) (mid:=1414383201) (hi:=1414386407) (u:=5046) (v:=3206) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764600320=1414393372 :=
  positive_midpoint (a:=32764433553) (b:=32764600320) (c:=32764846080) (lo:=1414386407) (mid:=1414393372) (hi:=1414403483) (u:=6965) (v:=10111) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764477440=1414388247 :=
  positive_midpoint (a:=32764433553) (b:=32764477440) (c:=32764600320) (lo:=1414386407) (mid:=1414388247) (hi:=1414393372) (u:=1840) (v:=5125) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764723200=1414398487 :=
  positive_midpoint (a:=32764600320) (b:=32764723200) (c:=32764846080) (lo:=1414393372) (mid:=1414398487) (hi:=1414403483) (u:=5115) (v:=4996) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank305267FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32758208388:ℕ).primeCounting=1414129249 := c132 h0 h1
theorem rank305243FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32760784031:ℕ).primeCounting=1414235739 := c154 h0 h1
theorem rank305237FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32761428005:ℕ).primeCounting=1414262418 := c161 h0 h1
theorem rank305231FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32762072004:ℕ).primeCounting=1414289063 := c167 h0 h1
theorem rank305219FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32763360079:ℕ).primeCounting=1414342359 := c178 h0 h1
theorem rank305209FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32764433552:ℕ).primeCounting=1414386407 := c188 h0 h1
end ConfirmedCensus32743219200To33246535680
