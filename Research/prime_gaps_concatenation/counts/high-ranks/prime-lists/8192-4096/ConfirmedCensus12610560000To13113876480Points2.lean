module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c160 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622612907=568354597 :=
  positive_midpoint (a:=12620350821) (b:=12622612907) (c:=12625182720) (lo:=568257122) (mid:=568354597) (hi:=568464887) (u:=97475) (v:=110290) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621593275=568310674 :=
  positive_midpoint (a:=12620350821) (b:=12621593275) (c:=12622612907) (lo:=568257122) (mid:=568310674) (hi:=568354597) (u:=53552) (v:=43923) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621127680=568290541 :=
  positive_midpoint (a:=12620350821) (b:=12621127680) (c:=12621593275) (lo:=568257122) (mid:=568290541) (hi:=568310674) (u:=33419) (v:=20133) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12620636160=568269392 :=
  positive_midpoint (a:=12620350821) (b:=12620636160) (c:=12621127680) (lo:=568257122) (mid:=568269392) (hi:=568290541) (u:=12270) (v:=21149) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12620513280=568264082 :=
  positive_midpoint (a:=12620350821) (b:=12620513280) (c:=12620636160) (lo:=568257122) (mid:=568264082) (hi:=568269392) (u:=6960) (v:=5310) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12620390400=568258837 :=
  positive_midpoint (a:=12620350821) (b:=12620390400) (c:=12620513280) (lo:=568257122) (mid:=568258837) (hi:=568264082) (u:=1715) (v:=5245) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12620541952=568265309 :=
  positive_midpoint (a:=12620513280) (b:=12620541952) (c:=12620636160) (lo:=568264082) (mid:=568265309) (hi:=568269392) (u:=1227) (v:=4083) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12620881920=568279890 :=
  positive_midpoint (a:=12620636160) (b:=12620881920) (c:=12621127680) (lo:=568269392) (mid:=568279890) (hi:=568290541) (u:=10498) (v:=10651) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12620759040=568274551 :=
  positive_midpoint (a:=12620636160) (b:=12620759040) (c:=12620881920) (lo:=568269392) (mid:=568274551) (hi:=568279890) (u:=5159) (v:=5339) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621004800=568285183 :=
  positive_midpoint (a:=12620881920) (b:=12621004800) (c:=12621127680) (lo:=568279890) (mid:=568285183) (hi:=568290541) (u:=5293) (v:=5358) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621373440=568301124 :=
  positive_midpoint (a:=12621127680) (b:=12621373440) (c:=12621593275) (lo:=568290541) (mid:=568301124) (hi:=568310674) (u:=10583) (v:=9550) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621250560=568295859 :=
  positive_midpoint (a:=12621127680) (b:=12621250560) (c:=12621373440) (lo:=568290541) (mid:=568295859) (hi:=568301124) (u:=5318) (v:=5265) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621210955=568294131 :=
  positive_midpoint (a:=12621127680) (b:=12621210955) (c:=12621250560) (lo:=568290541) (mid:=568294131) (hi:=568295859) (u:=3590) (v:=1728) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621370252=568300988 :=
  positive_midpoint (a:=12621250560) (b:=12621370252) (c:=12621373440) (lo:=568295859) (mid:=568300988) (hi:=568301124) (u:=5129) (v:=136) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621496320=568306413 :=
  positive_midpoint (a:=12621373440) (b:=12621496320) (c:=12621593275) (lo:=568301124) (mid:=568306413) (hi:=568310674) (u:=5289) (v:=4261) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621465832=568305112 :=
  positive_midpoint (a:=12621373440) (b:=12621465832) (c:=12621496320) (lo:=568301124) (mid:=568305112) (hi:=568306413) (u:=3988) (v:=1301) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621497693=568306474 :=
  positive_midpoint (a:=12621496320) (b:=12621497693) (c:=12621593275) (lo:=568306413) (mid:=568306474) (hi:=568310674) (u:=61) (v:=4200) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622110720=568332899 :=
  positive_midpoint (a:=12621593275) (b:=12622110720) (c:=12622612907) (lo:=568310674) (mid:=568332899) (hi:=568354597) (u:=22225) (v:=21698) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621848167=568321552 :=
  positive_midpoint (a:=12621593275) (b:=12621848167) (c:=12622110720) (lo:=568310674) (mid:=568321552) (hi:=568332899) (u:=10878) (v:=11347) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621742080=568316998 :=
  positive_midpoint (a:=12621593275) (b:=12621742080) (c:=12621848167) (lo:=568310674) (mid:=568316998) (hi:=568321552) (u:=6324) (v:=4554) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621619200=568311808 :=
  positive_midpoint (a:=12621593275) (b:=12621619200) (c:=12621742080) (lo:=568310674) (mid:=568311808) (hi:=568316998) (u:=1134) (v:=5190) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621752581=568317474 :=
  positive_midpoint (a:=12621742080) (b:=12621752581) (c:=12621848167) (lo:=568316998) (mid:=568317474) (hi:=568321552) (u:=476) (v:=4078) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621987840=568327513 :=
  positive_midpoint (a:=12621848167) (b:=12621987840) (c:=12622110720) (lo:=568321552) (mid:=568327513) (hi:=568332899) (u:=5961) (v:=5386) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12621864960=568322288 :=
  positive_midpoint (a:=12621848167) (b:=12621864960) (c:=12621987840) (lo:=568321552) (mid:=568322288) (hi:=568327513) (u:=736) (v:=5225) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622071207=568331207 :=
  positive_midpoint (a:=12621987840) (b:=12622071207) (c:=12622110720) (lo:=568327513) (mid:=568331207) (hi:=568332899) (u:=3694) (v:=1692) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622356480=568343514 :=
  positive_midpoint (a:=12622110720) (b:=12622356480) (c:=12622612907) (lo:=568332899) (mid:=568343514) (hi:=568354597) (u:=10615) (v:=11083) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622233600=568338205 :=
  positive_midpoint (a:=12622110720) (b:=12622233600) (c:=12622356480) (lo:=568332899) (mid:=568338205) (hi:=568343514) (u:=5306) (v:=5309) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622166797=568335337 :=
  positive_midpoint (a:=12622110720) (b:=12622166797) (c:=12622233600) (lo:=568332899) (mid:=568335337) (hi:=568338205) (u:=2438) (v:=2868) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622326118=568342182 :=
  positive_midpoint (a:=12622233600) (b:=12622326118) (c:=12622356480) (lo:=568338205) (mid:=568342182) (hi:=568343514) (u:=3977) (v:=1332) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622479360=568348852 :=
  positive_midpoint (a:=12622356480) (b:=12622479360) (c:=12622612907) (lo:=568343514) (mid:=568348852) (hi:=568354597) (u:=5338) (v:=5745) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622421713=568346339 :=
  positive_midpoint (a:=12622356480) (b:=12622421713) (c:=12622479360) (lo:=568343514) (mid:=568346339) (hi:=568348852) (u:=2825) (v:=2513) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622602240=568354121 :=
  positive_midpoint (a:=12622479360) (b:=12622602240) (c:=12622612907) (lo:=568348852) (mid:=568354121) (hi:=568354597) (u:=5269) (v:=476) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623953920=568412160 :=
  positive_midpoint (a:=12622612907) (b:=12623953920) (c:=12625182720) (lo:=568354597) (mid:=568412160) (hi:=568464887) (u:=57563) (v:=52727) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623339520=568385760 :=
  positive_midpoint (a:=12622612907) (b:=12623339520) (c:=12623953920) (lo:=568354597) (mid:=568385760) (hi:=568412160) (u:=31163) (v:=26400) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622848000=568364723 :=
  positive_midpoint (a:=12622612907) (b:=12622848000) (c:=12623339520) (lo:=568354597) (mid:=568364723) (hi:=568385760) (u:=10126) (v:=21037) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622708506=568358705 :=
  positive_midpoint (a:=12622612907) (b:=12622708506) (c:=12622848000) (lo:=568354597) (mid:=568358705) (hi:=568364723) (u:=4108) (v:=6018) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622644773=568355967 :=
  positive_midpoint (a:=12622612907) (b:=12622644773) (c:=12622708506) (lo:=568354597) (mid:=568355967) (hi:=568358705) (u:=1370) (v:=2738) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622725120=568359456 :=
  positive_midpoint (a:=12622708506) (b:=12622725120) (c:=12622848000) (lo:=568358705) (mid:=568359456) (hi:=568364723) (u:=751) (v:=5267) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623093760=568375310 :=
  positive_midpoint (a:=12622848000) (b:=12623093760) (c:=12623339520) (lo:=568364723) (mid:=568375310) (hi:=568385760) (u:=10587) (v:=10450) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12622970880=568370011 :=
  positive_midpoint (a:=12622848000) (b:=12622970880) (c:=12623093760) (lo:=568364723) (mid:=568370011) (hi:=568375310) (u:=5288) (v:=5299) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623216640=568380506 :=
  positive_midpoint (a:=12623093760) (b:=12623216640) (c:=12623339520) (lo:=568375310) (mid:=568380506) (hi:=568385760) (u:=5196) (v:=5254) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623664575=568399725 :=
  positive_midpoint (a:=12623339520) (b:=12623664575) (c:=12623953920) (lo:=568385760) (mid:=568399725) (hi:=568412160) (u:=13965) (v:=12435) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623462400=568391013 :=
  positive_midpoint (a:=12623339520) (b:=12623462400) (c:=12623664575) (lo:=568385760) (mid:=568391013) (hi:=568399725) (u:=5253) (v:=8712) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623409609=568388756 :=
  positive_midpoint (a:=12623339520) (b:=12623409609) (c:=12623462400) (lo:=568385760) (mid:=568388756) (hi:=568391013) (u:=2996) (v:=2257) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623585280=568396286 :=
  positive_midpoint (a:=12623462400) (b:=12623585280) (c:=12623664575) (lo:=568391013) (mid:=568396286) (hi:=568399725) (u:=5273) (v:=3439) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623831040=568406875 :=
  positive_midpoint (a:=12623664575) (b:=12623831040) (c:=12623953920) (lo:=568399725) (mid:=568406875) (hi:=568412160) (u:=7150) (v:=5285) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623708160=568401628 :=
  positive_midpoint (a:=12623664575) (b:=12623708160) (c:=12623831040) (lo:=568399725) (mid:=568401628) (hi:=568406875) (u:=1903) (v:=5247) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12623855806=568407914 :=
  positive_midpoint (a:=12623831040) (b:=12623855806) (c:=12623953920) (lo:=568406875) (mid:=568407914) (hi:=568412160) (u:=1039) (v:=4246) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624557036=568438067 :=
  positive_midpoint (a:=12623953920) (b:=12624557036) (c:=12625182720) (lo:=568412160) (mid:=568438067) (hi:=568464887) (u:=25907) (v:=26820) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624322560=568427959 :=
  positive_midpoint (a:=12623953920) (b:=12624322560) (c:=12624557036) (lo:=568412160) (mid:=568427959) (hi:=568438067) (u:=15799) (v:=10108) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624174537=568421632 :=
  positive_midpoint (a:=12623953920) (b:=12624174537) (c:=12624322560) (lo:=568412160) (mid:=568421632) (hi:=568427959) (u:=9472) (v:=6327) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624076800=568417415 :=
  positive_midpoint (a:=12623953920) (b:=12624076800) (c:=12624174537) (lo:=568412160) (mid:=568417415) (hi:=568421632) (u:=5255) (v:=4217) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624199680=568422733 :=
  positive_midpoint (a:=12624174537) (b:=12624199680) (c:=12624322560) (lo:=568421632) (mid:=568422733) (hi:=568427959) (u:=1101) (v:=5226) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624445440=568433247 :=
  positive_midpoint (a:=12624322560) (b:=12624445440) (c:=12624557036) (lo:=568427959) (mid:=568433247) (hi:=568438067) (u:=5288) (v:=4820) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624365784=568429875 :=
  positive_midpoint (a:=12624322560) (b:=12624365784) (c:=12624445440) (lo:=568427959) (mid:=568429875) (hi:=568433247) (u:=1916) (v:=3372) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624525161=568436687 :=
  positive_midpoint (a:=12624445440) (b:=12624525161) (c:=12624557036) (lo:=568433247) (mid:=568436687) (hi:=568438067) (u:=3440) (v:=1380) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624814080=568449128 :=
  positive_midpoint (a:=12624557036) (b:=12624814080) (c:=12625182720) (lo:=568438067) (mid:=568449128) (hi:=568464887) (u:=11061) (v:=15759) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624652665=568442172 :=
  positive_midpoint (a:=12624557036) (b:=12624652665) (c:=12624814080) (lo:=568438067) (mid:=568442172) (hi:=568449128) (u:=4105) (v:=6956) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624568320=568438534 :=
  positive_midpoint (a:=12624557036) (b:=12624568320) (c:=12624652665) (lo:=568438067) (mid:=568438534) (hi:=568442172) (u:=467) (v:=3638) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624691200=568443827 :=
  positive_midpoint (a:=12624652665) (b:=12624691200) (c:=12624814080) (lo:=568442172) (mid:=568443827) (hi:=568449128) (u:=1655) (v:=5301) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625059840=568459624 :=
  positive_midpoint (a:=12624814080) (b:=12625059840) (c:=12625182720) (lo:=568449128) (mid:=568459624) (hi:=568464887) (u:=10496) (v:=5263) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12624936960=568454357 :=
  positive_midpoint (a:=12624814080) (b:=12624936960) (c:=12625059840) (lo:=568449128) (mid:=568454357) (hi:=568459624) (u:=5229) (v:=5267) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625098950=568461278 :=
  positive_midpoint (a:=12625059840) (b:=12625098950) (c:=12625182720) (lo:=568459624) (mid:=568461278) (hi:=568464887) (u:=1654) (v:=3609) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank792371FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12620350820:ℕ).primeCounting=568257122 := c128 h0 h1
theorem rank792359FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12620541951:ℕ).primeCounting=568265309 := c131 h0 h1
theorem rank792317FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12621210954:ℕ).primeCounting=568294131 := c137 h0 h1
theorem rank792307FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12621370251:ℕ).primeCounting=568300988 := c139 h0 h1
theorem rank792301FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12621465831:ℕ).primeCounting=568305112 := c141 h0 h1
theorem rank792299FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12621497692:ℕ).primeCounting=568306474 := c143 h0 h1
theorem rank792293FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12621593274:ℕ).primeCounting=568310674 := c144 h0 h1
theorem rank792283FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12621752580:ℕ).primeCounting=568317474 := c147 h0 h1
theorem rank792277FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12621848166:ℕ).primeCounting=568321552 := c148 h0 h1
theorem rank792263FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12622071206:ℕ).primeCounting=568331207 := c151 h0 h1
theorem rank792257FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12622166796:ℕ).primeCounting=568335337 := c153 h0 h1
theorem rank792247FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12622326117:ℕ).primeCounting=568342182 := c155 h0 h1
theorem rank792241FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12622421712:ℕ).primeCounting=568346339 := c157 h0 h1
theorem rank792229FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12622612906:ℕ).primeCounting=568354597 := c160 h0 h1
theorem rank792227FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12622644772:ℕ).primeCounting=568355967 := c161 h0 h1
theorem rank792223FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12622708505:ℕ).primeCounting=568358705 := c162 h0 h1
theorem rank792179FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12623409608:ℕ).primeCounting=568388756 := c169 h0 h1
theorem rank792163FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12623664574:ℕ).primeCounting=568399725 := c172 h0 h1
theorem rank792151FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12623855805:ℕ).primeCounting=568407914 := c175 h0 h1
theorem rank792131FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12624174536:ℕ).primeCounting=568421632 := c178 h0 h1
theorem rank792119FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12624365783:ℕ).primeCounting=568429875 := c181 h0 h1
theorem rank792109FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12624525160:ℕ).primeCounting=568436687 := c183 h0 h1
theorem rank792107FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12624557035:ℕ).primeCounting=568438067 := c184 h0 h1
theorem rank792101FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12624652664:ℕ).primeCounting=568442172 := c186 h0 h1
theorem rank792073FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625098949:ℕ).primeCounting=568461278 := c191 h0 h1
end ConfirmedCensus12610560000To13113876480
