module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c160 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230328320=1226561193 :=
  positive_midpoint (a:=28227010560) (b:=28230328320) (c:=28234137600) (lo:=1226423211) (mid:=1226561193) (hi:=1226718946) (u:=137982) (v:=157753) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228572397=1226487864 :=
  positive_midpoint (a:=28227010560) (b:=28228572397) (c:=28230328320) (lo:=1226423211) (mid:=1226487864) (hi:=1226561193) (u:=64653) (v:=73329) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227934929=1226461495 :=
  positive_midpoint (a:=28227010560) (b:=28227934929) (c:=28228572397) (lo:=1226423211) (mid:=1226461495) (hi:=1226487864) (u:=38284) (v:=26369) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227502080=1226443673 :=
  positive_midpoint (a:=28227010560) (b:=28227502080) (c:=28227934929) (lo:=1226423211) (mid:=1226443673) (hi:=1226461495) (u:=20462) (v:=17822) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227256320=1226433412 :=
  positive_midpoint (a:=28227010560) (b:=28227256320) (c:=28227502080) (lo:=1226423211) (mid:=1226433412) (hi:=1226443673) (u:=10201) (v:=10261) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227133440=1226428328 :=
  positive_midpoint (a:=28227010560) (b:=28227133440) (c:=28227256320) (lo:=1226423211) (mid:=1226428328) (hi:=1226433412) (u:=5117) (v:=5084) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227379200=1226438526 :=
  positive_midpoint (a:=28227256320) (b:=28227379200) (c:=28227502080) (lo:=1226433412) (mid:=1226438526) (hi:=1226443673) (u:=5114) (v:=5147) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227747840=1226453743 :=
  positive_midpoint (a:=28227502080) (b:=28227747840) (c:=28227934929) (lo:=1226443673) (mid:=1226453743) (hi:=1226461495) (u:=10070) (v:=7752) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227624960=1226448676 :=
  positive_midpoint (a:=28227502080) (b:=28227624960) (c:=28227747840) (lo:=1226443673) (mid:=1226448676) (hi:=1226453743) (u:=5003) (v:=5067) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227870720=1226458821 :=
  positive_midpoint (a:=28227747840) (b:=28227870720) (c:=28227934929) (lo:=1226453743) (mid:=1226458821) (hi:=1226461495) (u:=5078) (v:=2674) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228239360=1226474079 :=
  positive_midpoint (a:=28227934929) (b:=28228239360) (c:=28228572397) (lo:=1226461495) (mid:=1226474079) (hi:=1226487864) (u:=12584) (v:=13785) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228094294=1226468079 :=
  positive_midpoint (a:=28227934929) (b:=28228094294) (c:=28228239360) (lo:=1226461495) (mid:=1226468079) (hi:=1226474079) (u:=6584) (v:=6000) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227993600=1226463931 :=
  positive_midpoint (a:=28227934929) (b:=28227993600) (c:=28228094294) (lo:=1226461495) (mid:=1226463931) (hi:=1226468079) (u:=2436) (v:=4148) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228116480=1226468999 :=
  positive_midpoint (a:=28228094294) (b:=28228116480) (c:=28228239360) (lo:=1226468079) (mid:=1226468999) (hi:=1226474079) (u:=920) (v:=5080) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228413027=1226481281 :=
  positive_midpoint (a:=28228239360) (b:=28228413027) (c:=28228572397) (lo:=1226474079) (mid:=1226481281) (hi:=1226487864) (u:=7202) (v:=6583) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228362240=1226479163 :=
  positive_midpoint (a:=28228239360) (b:=28228362240) (c:=28228413027) (lo:=1226474079) (mid:=1226479163) (hi:=1226481281) (u:=5084) (v:=2118) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228485120=1226484285 :=
  positive_midpoint (a:=28228413027) (b:=28228485120) (c:=28228572397) (lo:=1226481281) (mid:=1226484285) (hi:=1226487864) (u:=3004) (v:=3579) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229345280=1226520187 :=
  positive_midpoint (a:=28228572397) (b:=28229345280) (c:=28230328320) (lo:=1226487864) (mid:=1226520187) (hi:=1226561193) (u:=32323) (v:=41006) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228891141=1226501213 :=
  positive_midpoint (a:=28228572397) (b:=28228891141) (c:=28229345280) (lo:=1226487864) (mid:=1226501213) (hi:=1226520187) (u:=13349) (v:=18974) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228730880=1226494428 :=
  positive_midpoint (a:=28228572397) (b:=28228730880) (c:=28228891141) (lo:=1226487864) (mid:=1226494428) (hi:=1226501213) (u:=6564) (v:=6785) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228608000=1226489370 :=
  positive_midpoint (a:=28228572397) (b:=28228608000) (c:=28228730880) (lo:=1226487864) (mid:=1226489370) (hi:=1226494428) (u:=1506) (v:=5058) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228853760=1226499613 :=
  positive_midpoint (a:=28228730880) (b:=28228853760) (c:=28228891141) (lo:=1226494428) (mid:=1226499613) (hi:=1226501213) (u:=5185) (v:=1600) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229099520=1226509943 :=
  positive_midpoint (a:=28228891141) (b:=28229099520) (c:=28229345280) (lo:=1226501213) (mid:=1226509943) (hi:=1226520187) (u:=8730) (v:=10244) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28228976640=1226504807 :=
  positive_midpoint (a:=28228891141) (b:=28228976640) (c:=28229099520) (lo:=1226501213) (mid:=1226504807) (hi:=1226509943) (u:=3594) (v:=5136) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229222400=1226515062 :=
  positive_midpoint (a:=28229099520) (b:=28229222400) (c:=28229345280) (lo:=1226509943) (mid:=1226515062) (hi:=1226520187) (u:=5119) (v:=5125) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229836800=1226540595 :=
  positive_midpoint (a:=28229345280) (b:=28229836800) (c:=28230328320) (lo:=1226520187) (mid:=1226540595) (hi:=1226561193) (u:=20408) (v:=20598) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229591040=1226530345 :=
  positive_midpoint (a:=28229345280) (b:=28229591040) (c:=28229836800) (lo:=1226520187) (mid:=1226530345) (hi:=1226540595) (u:=10158) (v:=10250) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229468160=1226525277 :=
  positive_midpoint (a:=28229345280) (b:=28229468160) (c:=28229591040) (lo:=1226520187) (mid:=1226525277) (hi:=1226530345) (u:=5090) (v:=5068) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229713920=1226535466 :=
  positive_midpoint (a:=28229591040) (b:=28229713920) (c:=28229836800) (lo:=1226530345) (mid:=1226535466) (hi:=1226540595) (u:=5121) (v:=5129) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230082560=1226550952 :=
  positive_midpoint (a:=28229836800) (b:=28230082560) (c:=28230328320) (lo:=1226540595) (mid:=1226550952) (hi:=1226561193) (u:=10357) (v:=10241) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28229959680=1226545784 :=
  positive_midpoint (a:=28229836800) (b:=28229959680) (c:=28230082560) (lo:=1226540595) (mid:=1226545784) (hi:=1226550952) (u:=5189) (v:=5168) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230205440=1226556120 :=
  positive_midpoint (a:=28230082560) (b:=28230205440) (c:=28230328320) (lo:=1226550952) (mid:=1226556120) (hi:=1226561193) (u:=5168) (v:=5073) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232171520=1226637426 :=
  positive_midpoint (a:=28230328320) (b:=28232171520) (c:=28234137600) (lo:=1226561193) (mid:=1226637426) (hi:=1226718946) (u:=76233) (v:=81520) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231311360=1226601797 :=
  positive_midpoint (a:=28230328320) (b:=28231311360) (c:=28232171520) (lo:=1226561193) (mid:=1226601797) (hi:=1226637426) (u:=40604) (v:=35629) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230819840=1226581474 :=
  positive_midpoint (a:=28230328320) (b:=28230819840) (c:=28231311360) (lo:=1226561193) (mid:=1226581474) (hi:=1226601797) (u:=20281) (v:=20323) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230574080=1226571326 :=
  positive_midpoint (a:=28230328320) (b:=28230574080) (c:=28230819840) (lo:=1226561193) (mid:=1226571326) (hi:=1226581474) (u:=10133) (v:=10148) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230451200=1226566275 :=
  positive_midpoint (a:=28230328320) (b:=28230451200) (c:=28230574080) (lo:=1226561193) (mid:=1226566275) (hi:=1226571326) (u:=5082) (v:=5051) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230696960=1226576421 :=
  positive_midpoint (a:=28230574080) (b:=28230696960) (c:=28230819840) (lo:=1226571326) (mid:=1226576421) (hi:=1226581474) (u:=5095) (v:=5053) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231065600=1226591632 :=
  positive_midpoint (a:=28230819840) (b:=28231065600) (c:=28231311360) (lo:=1226581474) (mid:=1226591632) (hi:=1226601797) (u:=10158) (v:=10165) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28230942720=1226586590 :=
  positive_midpoint (a:=28230819840) (b:=28230942720) (c:=28231065600) (lo:=1226581474) (mid:=1226586590) (hi:=1226591632) (u:=5116) (v:=5042) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231188480=1226596729 :=
  positive_midpoint (a:=28231065600) (b:=28231188480) (c:=28231311360) (lo:=1226591632) (mid:=1226596729) (hi:=1226601797) (u:=5097) (v:=5068) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231802880=1226622138 :=
  positive_midpoint (a:=28231311360) (b:=28231802880) (c:=28232171520) (lo:=1226601797) (mid:=1226622138) (hi:=1226637426) (u:=20341) (v:=15288) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231557120=1226611967 :=
  positive_midpoint (a:=28231311360) (b:=28231557120) (c:=28231802880) (lo:=1226601797) (mid:=1226611967) (hi:=1226622138) (u:=10170) (v:=10171) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231434240=1226606920 :=
  positive_midpoint (a:=28231311360) (b:=28231434240) (c:=28231557120) (lo:=1226601797) (mid:=1226606920) (hi:=1226611967) (u:=5123) (v:=5047) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231680000=1226616992 :=
  positive_midpoint (a:=28231557120) (b:=28231680000) (c:=28231802880) (lo:=1226611967) (mid:=1226616992) (hi:=1226622138) (u:=5025) (v:=5146) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231925760=1226627226 :=
  positive_midpoint (a:=28231802880) (b:=28231925760) (c:=28232171520) (lo:=1226622138) (mid:=1226627226) (hi:=1226637426) (u:=5088) (v:=10200) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28231919573=1226626967 :=
  positive_midpoint (a:=28231802880) (b:=28231919573) (c:=28231925760) (lo:=1226622138) (mid:=1226626967) (hi:=1226627226) (u:=4829) (v:=259) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232048640=1226632315 :=
  positive_midpoint (a:=28231925760) (b:=28232048640) (c:=28232171520) (lo:=1226627226) (mid:=1226632315) (hi:=1226637426) (u:=5089) (v:=5111) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233154560=1226678186 :=
  positive_midpoint (a:=28232171520) (b:=28233154560) (c:=28234137600) (lo:=1226637426) (mid:=1226678186) (hi:=1226718946) (u:=40760) (v:=40760) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232663040=1226657786 :=
  positive_midpoint (a:=28232171520) (b:=28232663040) (c:=28233154560) (lo:=1226637426) (mid:=1226657786) (hi:=1226678186) (u:=20360) (v:=20400) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232417280=1226647551 :=
  positive_midpoint (a:=28232171520) (b:=28232417280) (c:=28232663040) (lo:=1226637426) (mid:=1226647551) (hi:=1226657786) (u:=10125) (v:=10235) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232294400=1226642464 :=
  positive_midpoint (a:=28232171520) (b:=28232294400) (c:=28232417280) (lo:=1226637426) (mid:=1226642464) (hi:=1226647551) (u:=5038) (v:=5087) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232540160=1226652593 :=
  positive_midpoint (a:=28232417280) (b:=28232540160) (c:=28232663040) (lo:=1226647551) (mid:=1226652593) (hi:=1226657786) (u:=5042) (v:=5193) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232908800=1226668020 :=
  positive_midpoint (a:=28232663040) (b:=28232908800) (c:=28233154560) (lo:=1226657786) (mid:=1226668020) (hi:=1226678186) (u:=10234) (v:=10166) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28232785920=1226662870 :=
  positive_midpoint (a:=28232663040) (b:=28232785920) (c:=28232908800) (lo:=1226657786) (mid:=1226662870) (hi:=1226668020) (u:=5084) (v:=5150) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233031680=1226673133 :=
  positive_midpoint (a:=28232908800) (b:=28233031680) (c:=28233154560) (lo:=1226668020) (mid:=1226673133) (hi:=1226678186) (u:=5113) (v:=5053) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233646080=1226698686 :=
  positive_midpoint (a:=28233154560) (b:=28233646080) (c:=28234137600) (lo:=1226678186) (mid:=1226698686) (hi:=1226718946) (u:=20500) (v:=20260) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233400320=1226688378 :=
  positive_midpoint (a:=28233154560) (b:=28233400320) (c:=28233646080) (lo:=1226678186) (mid:=1226688378) (hi:=1226698686) (u:=10192) (v:=10308) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233277440=1226683253 :=
  positive_midpoint (a:=28233154560) (b:=28233277440) (c:=28233400320) (lo:=1226678186) (mid:=1226683253) (hi:=1226688378) (u:=5067) (v:=5125) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233523200=1226693506 :=
  positive_midpoint (a:=28233400320) (b:=28233523200) (c:=28233646080) (lo:=1226688378) (mid:=1226693506) (hi:=1226698686) (u:=5128) (v:=5180) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233891840=1226708830 :=
  positive_midpoint (a:=28233646080) (b:=28233891840) (c:=28234137600) (lo:=1226698686) (mid:=1226708830) (hi:=1226718946) (u:=10144) (v:=10116) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28233768960=1226703735 :=
  positive_midpoint (a:=28233646080) (b:=28233768960) (c:=28233891840) (lo:=1226698686) (mid:=1226703735) (hi:=1226708830) (u:=5049) (v:=5095) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234014720=1226713896 :=
  positive_midpoint (a:=28233891840) (b:=28234014720) (c:=28234137600) (lo:=1226708830) (mid:=1226713896) (hi:=1226718946) (u:=5066) (v:=5050) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank354259FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28227934928:ℕ).primeCounting=1226461495 := c136 h0 h1
theorem rank354257FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28228094293:ℕ).primeCounting=1226468079 := c138 h0 h1
theorem rank354253FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28228413026:ℕ).primeCounting=1226481281 := c142 h0 h1
theorem rank354251FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28228572396:ℕ).primeCounting=1226487864 := c144 h0 h1
theorem rank354247FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28228891140:ℕ).primeCounting=1226501213 := c148 h0 h1
theorem rank354209FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28231919572:ℕ).primeCounting=1226626967 := c173 h0 h1
end ConfirmedCensus28213370880To28716687360
