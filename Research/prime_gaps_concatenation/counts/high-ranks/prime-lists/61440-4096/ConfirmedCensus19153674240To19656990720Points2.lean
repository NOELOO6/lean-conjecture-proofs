module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Boundaries
import ConfirmedCensus19153674240To19656990720Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem c160 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169157120=847147192 :=
  positive_midpoint (a:=19165962240) (b:=19169157120) (c:=19172352000) (lo:=847012446) (mid:=847147192) (hi:=847282246) (u:=134746) (v:=135054) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167436800=847074625 :=
  positive_midpoint (a:=19165962240) (b:=19167436800) (c:=19169157120) (lo:=847012446) (mid:=847074625) (hi:=847147192) (u:=62179) (v:=72567) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166576640=847038423 :=
  positive_midpoint (a:=19165962240) (b:=19166576640) (c:=19167436800) (lo:=847012446) (mid:=847038423) (hi:=847074625) (u:=25977) (v:=36202) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166304105=847026920 :=
  positive_midpoint (a:=19165962240) (b:=19166304105) (c:=19166576640) (lo:=847012446) (mid:=847026920) (hi:=847038423) (u:=14474) (v:=11503) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166157167=847020723 :=
  positive_midpoint (a:=19165962240) (b:=19166157167) (c:=19166304105) (lo:=847012446) (mid:=847020723) (hi:=847026920) (u:=8277) (v:=6197) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166085120=847017645 :=
  positive_midpoint (a:=19165962240) (b:=19166085120) (c:=19166157167) (lo:=847012446) (mid:=847017645) (hi:=847020723) (u:=5199) (v:=3078) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166208000=847022868 :=
  positive_midpoint (a:=19166157167) (b:=19166208000) (c:=19166304105) (lo:=847020723) (mid:=847022868) (hi:=847026920) (u:=2145) (v:=4052) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166453760=847033227 :=
  positive_midpoint (a:=19166304105) (b:=19166453760) (c:=19166576640) (lo:=847026920) (mid:=847033227) (hi:=847038423) (u:=6307) (v:=5196) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166330880=847028056 :=
  positive_midpoint (a:=19166304105) (b:=19166330880) (c:=19166453760) (lo:=847026920) (mid:=847028056) (hi:=847033227) (u:=1136) (v:=5171) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166524515=847036251 :=
  positive_midpoint (a:=19166453760) (b:=19166524515) (c:=19166576640) (lo:=847033227) (mid:=847036251) (hi:=847038423) (u:=3024) (v:=2172) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167068160=847059179 :=
  positive_midpoint (a:=19166576640) (b:=19167068160) (c:=19167436800) (lo:=847038423) (mid:=847059179) (hi:=847074625) (u:=20756) (v:=15446) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166822400=847048811 :=
  positive_midpoint (a:=19166576640) (b:=19166822400) (c:=19167068160) (lo:=847038423) (mid:=847048811) (hi:=847059179) (u:=10388) (v:=10368) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166699520=847043586 :=
  positive_midpoint (a:=19166576640) (b:=19166699520) (c:=19166822400) (lo:=847038423) (mid:=847043586) (hi:=847048811) (u:=5163) (v:=5225) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19166945280=847053935 :=
  positive_midpoint (a:=19166822400) (b:=19166945280) (c:=19167068160) (lo:=847048811) (mid:=847053935) (hi:=847059179) (u:=5124) (v:=5244) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167259255=847067252 :=
  positive_midpoint (a:=19167068160) (b:=19167259255) (c:=19167436800) (lo:=847059179) (mid:=847067252) (hi:=847074625) (u:=8073) (v:=7373) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167191040=847064427 :=
  positive_midpoint (a:=19167068160) (b:=19167191040) (c:=19167259255) (lo:=847059179) (mid:=847064427) (hi:=847067252) (u:=5248) (v:=2825) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167313920=847069548 :=
  positive_midpoint (a:=19167259255) (b:=19167313920) (c:=19167436800) (lo:=847067252) (mid:=847069548) (hi:=847074625) (u:=2296) (v:=5077) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168296960=847111059 :=
  positive_midpoint (a:=19167436800) (b:=19168296960) (c:=19169157120) (lo:=847074625) (mid:=847111059) (hi:=847147192) (u:=36434) (v:=36133) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167847087=847092005 :=
  positive_midpoint (a:=19167436800) (b:=19167847087) (c:=19168296960) (lo:=847074625) (mid:=847092005) (hi:=847111059) (u:=17380) (v:=19054) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167682560=847085075 :=
  positive_midpoint (a:=19167436800) (b:=19167682560) (c:=19167847087) (lo:=847074625) (mid:=847085075) (hi:=847092005) (u:=10450) (v:=6930) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167559680=847079843 :=
  positive_midpoint (a:=19167436800) (b:=19167559680) (c:=19167682560) (lo:=847074625) (mid:=847079843) (hi:=847085075) (u:=5218) (v:=5232) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167805440=847090275 :=
  positive_midpoint (a:=19167682560) (b:=19167805440) (c:=19167847087) (lo:=847085075) (mid:=847090275) (hi:=847092005) (u:=5200) (v:=1730) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168051200=847100714 :=
  positive_midpoint (a:=19167847087) (b:=19168051200) (c:=19168296960) (lo:=847092005) (mid:=847100714) (hi:=847111059) (u:=8709) (v:=10345) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19167928320=847095513 :=
  positive_midpoint (a:=19167847087) (b:=19167928320) (c:=19168051200) (lo:=847092005) (mid:=847095513) (hi:=847100714) (u:=3508) (v:=5201) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168174080=847105898 :=
  positive_midpoint (a:=19168051200) (b:=19168174080) (c:=19168296960) (lo:=847100714) (mid:=847105898) (hi:=847111059) (u:=5184) (v:=5161) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168665600=847126528 :=
  positive_midpoint (a:=19168296960) (b:=19168665600) (c:=19169157120) (lo:=847111059) (mid:=847126528) (hi:=847147192) (u:=15469) (v:=20664) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168419840=847116208 :=
  positive_midpoint (a:=19168296960) (b:=19168419840) (c:=19168665600) (lo:=847111059) (mid:=847116208) (hi:=847126528) (u:=5149) (v:=10320) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168361470=847113759 :=
  positive_midpoint (a:=19168296960) (b:=19168361470) (c:=19168419840) (lo:=847111059) (mid:=847113759) (hi:=847116208) (u:=2700) (v:=2449) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168542720=847121372 :=
  positive_midpoint (a:=19168419840) (b:=19168542720) (c:=19168665600) (lo:=847116208) (mid:=847121372) (hi:=847126528) (u:=5164) (v:=5156) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168911360=847136799 :=
  positive_midpoint (a:=19168665600) (b:=19168911360) (c:=19169157120) (lo:=847126528) (mid:=847136799) (hi:=847147192) (u:=10271) (v:=10393) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19168788480=847131662 :=
  positive_midpoint (a:=19168665600) (b:=19168788480) (c:=19168911360) (lo:=847126528) (mid:=847131662) (hi:=847136799) (u:=5134) (v:=5137) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169034240=847142014 :=
  positive_midpoint (a:=19168911360) (b:=19169034240) (c:=19169157120) (lo:=847136799) (mid:=847142014) (hi:=847147192) (u:=5215) (v:=5178) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170508800=847204347 :=
  positive_midpoint (a:=19169157120) (b:=19170508800) (c:=19172352000) (lo:=847147192) (mid:=847204347) (hi:=847282246) (u:=57155) (v:=77899) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169684295=847169420 :=
  positive_midpoint (a:=19169157120) (b:=19169684295) (c:=19170508800) (lo:=847147192) (mid:=847169420) (hi:=847204347) (u:=22228) (v:=34927) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169402880=847157572 :=
  positive_midpoint (a:=19169157120) (b:=19169402880) (c:=19169684295) (lo:=847147192) (mid:=847157572) (hi:=847169420) (u:=10380) (v:=11848) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169243333=847150861 :=
  positive_midpoint (a:=19169157120) (b:=19169243333) (c:=19169402880) (lo:=847147192) (mid:=847150861) (hi:=847157572) (u:=3669) (v:=6711) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169169841=847147722 :=
  positive_midpoint (a:=19169157120) (b:=19169169841) (c:=19169243333) (lo:=847147192) (mid:=847147722) (hi:=847150861) (u:=530) (v:=3139) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169280000=847152408 :=
  positive_midpoint (a:=19169243333) (b:=19169280000) (c:=19169402880) (lo:=847150861) (mid:=847152408) (hi:=847157572) (u:=1547) (v:=5164) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169610800=847166297 :=
  positive_midpoint (a:=19169402880) (b:=19169610800) (c:=19169684295) (lo:=847157572) (mid:=847166297) (hi:=847169420) (u:=8725) (v:=3123) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169525760=847162691 :=
  positive_midpoint (a:=19169402880) (b:=19169525760) (c:=19169610800) (lo:=847157572) (mid:=847162691) (hi:=847166297) (u:=5119) (v:=3606) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169648640=847167917 :=
  positive_midpoint (a:=19169610800) (b:=19169648640) (c:=19169684295) (lo:=847166297) (mid:=847167917) (hi:=847169420) (u:=1620) (v:=1503) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170140160=847188807 :=
  positive_midpoint (a:=19169684295) (b:=19170140160) (c:=19170508800) (lo:=847169420) (mid:=847188807) (hi:=847204347) (u:=19387) (v:=15540) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169894400=847178407 :=
  positive_midpoint (a:=19169684295) (b:=19169894400) (c:=19170140160) (lo:=847169420) (mid:=847178407) (hi:=847188807) (u:=8987) (v:=10400) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19169771520=847173154 :=
  positive_midpoint (a:=19169684295) (b:=19169771520) (c:=19169894400) (lo:=847169420) (mid:=847173154) (hi:=847178407) (u:=3734) (v:=5253) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170017280=847183663 :=
  positive_midpoint (a:=19169894400) (b:=19170017280) (c:=19170140160) (lo:=847178407) (mid:=847183663) (hi:=847188807) (u:=5256) (v:=5144) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170272276=847194391 :=
  positive_midpoint (a:=19170140160) (b:=19170272276) (c:=19170508800) (lo:=847188807) (mid:=847194391) (hi:=847204347) (u:=5584) (v:=9956) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170263040=847193980 :=
  positive_midpoint (a:=19170140160) (b:=19170263040) (c:=19170272276) (lo:=847188807) (mid:=847193980) (hi:=847194391) (u:=5173) (v:=411) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170385920=847199156 :=
  positive_midpoint (a:=19170272276) (b:=19170385920) (c:=19170508800) (lo:=847194391) (mid:=847199156) (hi:=847204347) (u:=4765) (v:=5191) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171491840=847246028 :=
  positive_midpoint (a:=19170508800) (b:=19171491840) (c:=19172352000) (lo:=847204347) (mid:=847246028) (hi:=847282246) (u:=41681) (v:=36218) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171000320=847225222 :=
  positive_midpoint (a:=19170508800) (b:=19171000320) (c:=19171491840) (lo:=847204347) (mid:=847225222) (hi:=847246028) (u:=20875) (v:=20806) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170754560=847214844 :=
  positive_midpoint (a:=19170508800) (b:=19170754560) (c:=19171000320) (lo:=847204347) (mid:=847214844) (hi:=847225222) (u:=10497) (v:=10378) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170631680=847209603 :=
  positive_midpoint (a:=19170508800) (b:=19170631680) (c:=19170754560) (lo:=847204347) (mid:=847209603) (hi:=847214844) (u:=5256) (v:=5241) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19170877440=847220008 :=
  positive_midpoint (a:=19170754560) (b:=19170877440) (c:=19171000320) (lo:=847214844) (mid:=847220008) (hi:=847225222) (u:=5164) (v:=5214) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171246080=847235551 :=
  positive_midpoint (a:=19171000320) (b:=19171246080) (c:=19171491840) (lo:=847225222) (mid:=847235551) (hi:=847246028) (u:=10329) (v:=10477) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171123200=847230385 :=
  positive_midpoint (a:=19171000320) (b:=19171123200) (c:=19171246080) (lo:=847225222) (mid:=847230385) (hi:=847235551) (u:=5163) (v:=5166) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171368960=847240766 :=
  positive_midpoint (a:=19171246080) (b:=19171368960) (c:=19171491840) (lo:=847235551) (mid:=847240766) (hi:=847246028) (u:=5215) (v:=5262) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171860480=847261554 :=
  positive_midpoint (a:=19171491840) (b:=19171860480) (c:=19172352000) (lo:=847246028) (mid:=847261554) (hi:=847282246) (u:=15526) (v:=20692) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171668875=847253554 :=
  positive_midpoint (a:=19171491840) (b:=19171668875) (c:=19171860480) (lo:=847246028) (mid:=847253554) (hi:=847261554) (u:=7526) (v:=8000) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171614720=847251243 :=
  positive_midpoint (a:=19171491840) (b:=19171614720) (c:=19171668875) (lo:=847246028) (mid:=847251243) (hi:=847253554) (u:=5215) (v:=2311) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171737600=847256414 :=
  positive_midpoint (a:=19171668875) (b:=19171737600) (c:=19171860480) (lo:=847253554) (mid:=847256414) (hi:=847261554) (u:=2860) (v:=5140) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172106240=847271901 :=
  positive_midpoint (a:=19171860480) (b:=19172106240) (c:=19172352000) (lo:=847261554) (mid:=847271901) (hi:=847282246) (u:=10347) (v:=10345) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19171983360=847266755 :=
  positive_midpoint (a:=19171860480) (b:=19171983360) (c:=19172106240) (lo:=847261554) (mid:=847266755) (hi:=847271901) (u:=5201) (v:=5146) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172229120=847277136 :=
  positive_midpoint (a:=19172106240) (b:=19172229120) (c:=19172352000) (lo:=847271901) (mid:=847277136) (hi:=847282246) (u:=5235) (v:=5110) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank521753FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19166157166:ℕ).primeCounting=847020723 := c130 h0 h1
theorem rank521749FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19166304104:ℕ).primeCounting=847026920 := c132 h0 h1
theorem rank521743FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19166524514:ℕ).primeCounting=847036251 := c135 h0 h1
theorem rank521723FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19167259254:ℕ).primeCounting=847067252 := c142 h0 h1
theorem rank521707FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19167847086:ℕ).primeCounting=847092005 := c148 h0 h1
theorem rank521693FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19168361469:ℕ).primeCounting=847113759 := c153 h0 h1
theorem rank521671FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19169169840:ℕ).primeCounting=847147722 := c161 h0 h1
theorem rank521669FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19169243332:ℕ).primeCounting=847150861 := c162 h0 h1
theorem rank521659FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19169610799:ℕ).primeCounting=847166297 := c166 h0 h1
theorem rank521657FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19169684294:ℕ).primeCounting=847169420 := c168 h0 h1
theorem rank521641FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19170272275:ℕ).primeCounting=847194391 := c174 h0 h1
theorem rank521603FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19171668874:ℕ).primeCounting=847253554 := c186 h0 h1
end ConfirmedCensus19153674240To19656990720
