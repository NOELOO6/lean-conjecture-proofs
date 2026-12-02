module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Boundaries
import ConfirmedCensus25193472000To25696788480Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem c160 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211412480=1100816644 :=
  positive_midpoint (a:=25207848960) (b:=25211412480) (c:=25214607360) (lo:=1100667351) (mid:=1100816644) (hi:=1100949920) (u:=149293) (v:=133276) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209692160=1100744502 :=
  positive_midpoint (a:=25207848960) (b:=25209692160) (c:=25211412480) (lo:=1100667351) (mid:=1100744502) (hi:=1100816644) (u:=77151) (v:=72142) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208832000=1100708589 :=
  positive_midpoint (a:=25207848960) (b:=25208832000) (c:=25209692160) (lo:=1100667351) (mid:=1100708589) (hi:=1100744502) (u:=41238) (v:=35913) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208340480=1100687965 :=
  positive_midpoint (a:=25207848960) (b:=25208340480) (c:=25208832000) (lo:=1100667351) (mid:=1100687965) (hi:=1100708589) (u:=20614) (v:=20624) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208094720=1100677758 :=
  positive_midpoint (a:=25207848960) (b:=25208094720) (c:=25208340480) (lo:=1100667351) (mid:=1100677758) (hi:=1100687965) (u:=10407) (v:=10207) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25207971840=1100672555 :=
  positive_midpoint (a:=25207848960) (b:=25207971840) (c:=25208094720) (lo:=1100667351) (mid:=1100672555) (hi:=1100677758) (u:=5204) (v:=5203) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208217600=1100682847 :=
  positive_midpoint (a:=25208094720) (b:=25208217600) (c:=25208340480) (lo:=1100677758) (mid:=1100682847) (hi:=1100687965) (u:=5089) (v:=5118) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208586240=1100698229 :=
  positive_midpoint (a:=25208340480) (b:=25208586240) (c:=25208832000) (lo:=1100687965) (mid:=1100698229) (hi:=1100708589) (u:=10264) (v:=10360) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208463360=1100693084 :=
  positive_midpoint (a:=25208340480) (b:=25208463360) (c:=25208586240) (lo:=1100687965) (mid:=1100693084) (hi:=1100698229) (u:=5119) (v:=5145) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208709120=1100703491 :=
  positive_midpoint (a:=25208586240) (b:=25208709120) (c:=25208832000) (lo:=1100698229) (mid:=1100703491) (hi:=1100708589) (u:=5262) (v:=5098) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209300216=1100728179 :=
  positive_midpoint (a:=25208832000) (b:=25209300216) (c:=25209692160) (lo:=1100708589) (mid:=1100728179) (hi:=1100744502) (u:=19590) (v:=16323) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209077760=1100718837 :=
  positive_midpoint (a:=25208832000) (b:=25209077760) (c:=25209300216) (lo:=1100708589) (mid:=1100718837) (hi:=1100728179) (u:=10248) (v:=9342) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25208954880=1100713699 :=
  positive_midpoint (a:=25208832000) (b:=25208954880) (c:=25209077760) (lo:=1100708589) (mid:=1100713699) (hi:=1100718837) (u:=5110) (v:=5138) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209200640=1100723947 :=
  positive_midpoint (a:=25209077760) (b:=25209200640) (c:=25209300216) (lo:=1100718837) (mid:=1100723947) (hi:=1100728179) (u:=5110) (v:=4232) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209446400=1100734285 :=
  positive_midpoint (a:=25209300216) (b:=25209446400) (c:=25209692160) (lo:=1100728179) (mid:=1100734285) (hi:=1100744502) (u:=6106) (v:=10217) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209323520=1100729141 :=
  positive_midpoint (a:=25209300216) (b:=25209323520) (c:=25209446400) (lo:=1100728179) (mid:=1100729141) (hi:=1100734285) (u:=962) (v:=5144) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209569280=1100739397 :=
  positive_midpoint (a:=25209446400) (b:=25209569280) (c:=25209692160) (lo:=1100734285) (mid:=1100739397) (hi:=1100744502) (u:=5112) (v:=5105) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210552320=1100780682 :=
  positive_midpoint (a:=25209692160) (b:=25210552320) (c:=25211412480) (lo:=1100744502) (mid:=1100780682) (hi:=1100816644) (u:=36180) (v:=35962) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210062849=1100759985 :=
  positive_midpoint (a:=25209692160) (b:=25210062849) (c:=25210552320) (lo:=1100744502) (mid:=1100759985) (hi:=1100780682) (u:=15483) (v:=20697) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209937920=1100754811 :=
  positive_midpoint (a:=25209692160) (b:=25209937920) (c:=25210062849) (lo:=1100744502) (mid:=1100754811) (hi:=1100759985) (u:=10309) (v:=5174) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25209815040=1100749662 :=
  positive_midpoint (a:=25209692160) (b:=25209815040) (c:=25209937920) (lo:=1100744502) (mid:=1100749662) (hi:=1100754811) (u:=5160) (v:=5149) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210060800=1100759894 :=
  positive_midpoint (a:=25209937920) (b:=25210060800) (c:=25210062849) (lo:=1100754811) (mid:=1100759894) (hi:=1100759985) (u:=5083) (v:=91) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210306560=1100770259 :=
  positive_midpoint (a:=25210062849) (b:=25210306560) (c:=25210552320) (lo:=1100759985) (mid:=1100770259) (hi:=1100780682) (u:=10274) (v:=10423) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210183680=1100765105 :=
  positive_midpoint (a:=25210062849) (b:=25210183680) (c:=25210306560) (lo:=1100759985) (mid:=1100765105) (hi:=1100770259) (u:=5120) (v:=5154) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210429440=1100775450 :=
  positive_midpoint (a:=25210306560) (b:=25210429440) (c:=25210552320) (lo:=1100770259) (mid:=1100775450) (hi:=1100780682) (u:=5191) (v:=5232) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211043840=1100801241 :=
  positive_midpoint (a:=25210552320) (b:=25211043840) (c:=25211412480) (lo:=1100780682) (mid:=1100801241) (hi:=1100816644) (u:=20559) (v:=15403) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210798080=1100790998 :=
  positive_midpoint (a:=25210552320) (b:=25210798080) (c:=25211043840) (lo:=1100780682) (mid:=1100790998) (hi:=1100801241) (u:=10316) (v:=10243) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210675200=1100785880 :=
  positive_midpoint (a:=25210552320) (b:=25210675200) (c:=25210798080) (lo:=1100780682) (mid:=1100785880) (hi:=1100790998) (u:=5198) (v:=5118) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25210920960=1100796113 :=
  positive_midpoint (a:=25210798080) (b:=25210920960) (c:=25211043840) (lo:=1100790998) (mid:=1100796113) (hi:=1100801241) (u:=5115) (v:=5128) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211289600=1100811435 :=
  positive_midpoint (a:=25211043840) (b:=25211289600) (c:=25211412480) (lo:=1100801241) (mid:=1100811435) (hi:=1100816644) (u:=10194) (v:=5209) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211166720=1100806381 :=
  positive_midpoint (a:=25211043840) (b:=25211166720) (c:=25211289600) (lo:=1100801241) (mid:=1100806381) (hi:=1100811435) (u:=5140) (v:=5054) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211334008=1100813324 :=
  positive_midpoint (a:=25211289600) (b:=25211334008) (c:=25211412480) (lo:=1100811435) (mid:=1100813324) (hi:=1100816644) (u:=1889) (v:=3320) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212887040=1100878004 :=
  positive_midpoint (a:=25211412480) (b:=25212887040) (c:=25214607360) (lo:=1100816644) (mid:=1100878004) (hi:=1100949920) (u:=61360) (v:=71916) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212272640=1100852380 :=
  positive_midpoint (a:=25211412480) (b:=25212272640) (c:=25212887040) (lo:=1100816644) (mid:=1100852380) (hi:=1100878004) (u:=35736) (v:=25624) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211904000=1100836972 :=
  positive_midpoint (a:=25211412480) (b:=25211904000) (c:=25212272640) (lo:=1100816644) (mid:=1100836972) (hi:=1100852380) (u:=20328) (v:=15408) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211658240=1100826738 :=
  positive_midpoint (a:=25211412480) (b:=25211658240) (c:=25211904000) (lo:=1100816644) (mid:=1100826738) (hi:=1100836972) (u:=10094) (v:=10234) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211535360=1100821664 :=
  positive_midpoint (a:=25211412480) (b:=25211535360) (c:=25211658240) (lo:=1100816644) (mid:=1100821664) (hi:=1100826738) (u:=5020) (v:=5074) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211781120=1100831885 :=
  positive_midpoint (a:=25211658240) (b:=25211781120) (c:=25211904000) (lo:=1100826738) (mid:=1100831885) (hi:=1100836972) (u:=5147) (v:=5087) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212026880=1100842131 :=
  positive_midpoint (a:=25211904000) (b:=25212026880) (c:=25212272640) (lo:=1100836972) (mid:=1100842131) (hi:=1100852380) (u:=5159) (v:=10249) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25211969635=1100839742 :=
  positive_midpoint (a:=25211904000) (b:=25211969635) (c:=25212026880) (lo:=1100836972) (mid:=1100839742) (hi:=1100842131) (u:=2770) (v:=2389) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212149760=1100847214 :=
  positive_midpoint (a:=25212026880) (b:=25212149760) (c:=25212272640) (lo:=1100842131) (mid:=1100847214) (hi:=1100852380) (u:=5083) (v:=5166) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212518400=1100862660 :=
  positive_midpoint (a:=25212272640) (b:=25212518400) (c:=25212887040) (lo:=1100852380) (mid:=1100862660) (hi:=1100878004) (u:=10280) (v:=15344) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212395520=1100857550 :=
  positive_midpoint (a:=25212272640) (b:=25212395520) (c:=25212518400) (lo:=1100852380) (mid:=1100857550) (hi:=1100862660) (u:=5170) (v:=5110) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212351027=1100855687 :=
  positive_midpoint (a:=25212272640) (b:=25212351027) (c:=25212395520) (lo:=1100852380) (mid:=1100855687) (hi:=1100857550) (u:=3307) (v:=1863) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212478160=1100860975 :=
  positive_midpoint (a:=25212395520) (b:=25212478160) (c:=25212518400) (lo:=1100857550) (mid:=1100860975) (hi:=1100862660) (u:=3425) (v:=1685) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212764160=1100872936 :=
  positive_midpoint (a:=25212518400) (b:=25212764160) (c:=25212887040) (lo:=1100862660) (mid:=1100872936) (hi:=1100878004) (u:=10276) (v:=5068) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212641280=1100867786 :=
  positive_midpoint (a:=25212518400) (b:=25212641280) (c:=25212764160) (lo:=1100862660) (mid:=1100867786) (hi:=1100872936) (u:=5126) (v:=5150) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25212859567=1100876902 :=
  positive_midpoint (a:=25212764160) (b:=25212859567) (c:=25212887040) (lo:=1100872936) (mid:=1100876902) (hi:=1100878004) (u:=3966) (v:=1102) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213747200=1100914106 :=
  positive_midpoint (a:=25212887040) (b:=25213747200) (c:=25214607360) (lo:=1100878004) (mid:=1100914106) (hi:=1100949920) (u:=36102) (v:=35814) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213255680=1100893318 :=
  positive_midpoint (a:=25212887040) (b:=25213255680) (c:=25213747200) (lo:=1100878004) (mid:=1100893318) (hi:=1100914106) (u:=15314) (v:=20788) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213113845=1100887394 :=
  positive_midpoint (a:=25212887040) (b:=25213113845) (c:=25213255680) (lo:=1100878004) (mid:=1100887394) (hi:=1100893318) (u:=9390) (v:=5924) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213009920=1100883083 :=
  positive_midpoint (a:=25212887040) (b:=25213009920) (c:=25213113845) (lo:=1100878004) (mid:=1100883083) (hi:=1100887394) (u:=5079) (v:=4311) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213132800=1100888165 :=
  positive_midpoint (a:=25213113845) (b:=25213132800) (c:=25213255680) (lo:=1100887394) (mid:=1100888165) (hi:=1100893318) (u:=771) (v:=5153) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213501440=1100903683 :=
  positive_midpoint (a:=25213255680) (b:=25213501440) (c:=25213747200) (lo:=1100893318) (mid:=1100903683) (hi:=1100914106) (u:=10365) (v:=10423) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213378560=1100898557 :=
  positive_midpoint (a:=25213255680) (b:=25213378560) (c:=25213501440) (lo:=1100893318) (mid:=1100898557) (hi:=1100903683) (u:=5239) (v:=5126) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213624320=1100908884 :=
  positive_midpoint (a:=25213501440) (b:=25213624320) (c:=25213747200) (lo:=1100903683) (mid:=1100908884) (hi:=1100914106) (u:=5201) (v:=5222) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214238720=1100934618 :=
  positive_midpoint (a:=25213747200) (b:=25214238720) (c:=25214607360) (lo:=1100914106) (mid:=1100934618) (hi:=1100949920) (u:=20512) (v:=15302) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213992960=1100924334 :=
  positive_midpoint (a:=25213747200) (b:=25213992960) (c:=25214238720) (lo:=1100914106) (mid:=1100924334) (hi:=1100934618) (u:=10228) (v:=10284) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25213870080=1100919215 :=
  positive_midpoint (a:=25213747200) (b:=25213870080) (c:=25213992960) (lo:=1100914106) (mid:=1100919215) (hi:=1100924334) (u:=5109) (v:=5119) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214115840=1100929521 :=
  positive_midpoint (a:=25213992960) (b:=25214115840) (c:=25214238720) (lo:=1100924334) (mid:=1100929521) (hi:=1100934618) (u:=5187) (v:=5097) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214361600=1100939789 :=
  positive_midpoint (a:=25214238720) (b:=25214361600) (c:=25214607360) (lo:=1100934618) (mid:=1100939789) (hi:=1100949920) (u:=5171) (v:=10131) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214258159=1100935436 :=
  positive_midpoint (a:=25214238720) (b:=25214258159) (c:=25214361600) (lo:=1100934618) (mid:=1100935436) (hi:=1100939789) (u:=818) (v:=4353) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214484480=1100944919 :=
  positive_midpoint (a:=25214361600) (b:=25214484480) (c:=25214607360) (lo:=1100939789) (mid:=1100944919) (hi:=1100949920) (u:=5130) (v:=5001) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank396679FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25209300215:ℕ).primeCounting=1100728179 := c140 h0 h1
theorem rank396667FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25210062848:ℕ).primeCounting=1100759985 := c148 h0 h1
theorem rank396647FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25211334007:ℕ).primeCounting=1100813324 := c159 h0 h1
theorem rank396637FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25211969634:ℕ).primeCounting=1100839742 := c165 h0 h1
theorem rank396631FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25212351026:ℕ).primeCounting=1100855687 := c169 h0 h1
theorem rank396629FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25212478159:ℕ).primeCounting=1100860975 := c171 h0 h1
theorem rank396623FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25212859566:ℕ).primeCounting=1100876902 := c175 h0 h1
theorem rank396619FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25213113844:ℕ).primeCounting=1100887394 := c178 h0 h1
theorem rank396601FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25214258158:ℕ).primeCounting=1100935436 := c189 h0 h1
end ConfirmedCensus25193472000To25696788480
