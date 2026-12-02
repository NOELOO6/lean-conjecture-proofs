module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33246535680To33749852160Boundaries
import ConfirmedCensus33246535680To33749852160Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33246535680To33749852160
theorem c160 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264107520=1435017361 :=
  positive_midpoint (a:=33260544000) (b:=33264107520) (c:=33267793920) (lo:=1434870243) (mid:=1435017361) (hi:=1435169233) (u:=147118) (v:=151872) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262264320=1434941193 :=
  positive_midpoint (a:=33260544000) (b:=33262264320) (c:=33264107520) (lo:=1434870243) (mid:=1434941193) (hi:=1435017361) (u:=70950) (v:=76168) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261404160=1434905555 :=
  positive_midpoint (a:=33260544000) (b:=33261404160) (c:=33262264320) (lo:=1434870243) (mid:=1434905555) (hi:=1434941193) (u:=35312) (v:=35638) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261035520=1434890356 :=
  positive_midpoint (a:=33260544000) (b:=33261035520) (c:=33261404160) (lo:=1434870243) (mid:=1434890356) (hi:=1434905555) (u:=20113) (v:=15199) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33260789760=1434880351 :=
  positive_midpoint (a:=33260544000) (b:=33260789760) (c:=33261035520) (lo:=1434870243) (mid:=1434880351) (hi:=1434890356) (u:=10108) (v:=10005) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33260666880=1434875289 :=
  positive_midpoint (a:=33260544000) (b:=33260666880) (c:=33260789760) (lo:=1434870243) (mid:=1434875289) (hi:=1434880351) (u:=5046) (v:=5062) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33260912640=1434885315 :=
  positive_midpoint (a:=33260789760) (b:=33260912640) (c:=33261035520) (lo:=1434880351) (mid:=1434885315) (hi:=1434890356) (u:=4964) (v:=5041) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261281280=1434900519 :=
  positive_midpoint (a:=33261035520) (b:=33261281280) (c:=33261404160) (lo:=1434890356) (mid:=1434900519) (hi:=1434905555) (u:=10163) (v:=5036) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261158400=1434895426 :=
  positive_midpoint (a:=33261035520) (b:=33261158400) (c:=33261281280) (lo:=1434890356) (mid:=1434895426) (hi:=1434900519) (u:=5070) (v:=5093) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261377886=1434904492 :=
  positive_midpoint (a:=33261281280) (b:=33261377886) (c:=33261404160) (lo:=1434900519) (mid:=1434904492) (hi:=1434905555) (u:=3973) (v:=1063) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261772800=1434920835 :=
  positive_midpoint (a:=33261404160) (b:=33261772800) (c:=33262264320) (lo:=1434905555) (mid:=1434920835) (hi:=1434941193) (u:=15280) (v:=20358) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261599152=1434913564 :=
  positive_midpoint (a:=33261404160) (b:=33261599152) (c:=33261772800) (lo:=1434905555) (mid:=1434913564) (hi:=1434920835) (u:=8009) (v:=7271) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261527040=1434910638 :=
  positive_midpoint (a:=33261404160) (b:=33261527040) (c:=33261599152) (lo:=1434905555) (mid:=1434910638) (hi:=1434913564) (u:=5083) (v:=2926) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261649920=1434915644 :=
  positive_midpoint (a:=33261599152) (b:=33261649920) (c:=33261772800) (lo:=1434913564) (mid:=1434915644) (hi:=1434920835) (u:=2080) (v:=5191) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262018560=1434931091 :=
  positive_midpoint (a:=33261772800) (b:=33262018560) (c:=33262264320) (lo:=1434920835) (mid:=1434931091) (hi:=1434941193) (u:=10256) (v:=10102) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33261895680=1434925937 :=
  positive_midpoint (a:=33261772800) (b:=33261895680) (c:=33262018560) (lo:=1434920835) (mid:=1434925937) (hi:=1434931091) (u:=5102) (v:=5154) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262141440=1434936180 :=
  positive_midpoint (a:=33262018560) (b:=33262141440) (c:=33262264320) (lo:=1434931091) (mid:=1434936180) (hi:=1434941193) (u:=5089) (v:=5013) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263247360=1434981901 :=
  positive_midpoint (a:=33262264320) (b:=33263247360) (c:=33264107520) (lo:=1434941193) (mid:=1434981901) (hi:=1435017361) (u:=40708) (v:=35460) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262755840=1434961662 :=
  positive_midpoint (a:=33262264320) (b:=33262755840) (c:=33263247360) (lo:=1434941193) (mid:=1434961662) (hi:=1434981901) (u:=20469) (v:=20239) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262510080=1434951373 :=
  positive_midpoint (a:=33262264320) (b:=33262510080) (c:=33262755840) (lo:=1434941193) (mid:=1434951373) (hi:=1434961662) (u:=10180) (v:=10289) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262387200=1434946305 :=
  positive_midpoint (a:=33262264320) (b:=33262387200) (c:=33262510080) (lo:=1434941193) (mid:=1434946305) (hi:=1434951373) (u:=5112) (v:=5068) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262632960=1434956554 :=
  positive_midpoint (a:=33262510080) (b:=33262632960) (c:=33262755840) (lo:=1434951373) (mid:=1434956554) (hi:=1434961662) (u:=5181) (v:=5108) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263001600=1434971782 :=
  positive_midpoint (a:=33262755840) (b:=33263001600) (c:=33263247360) (lo:=1434961662) (mid:=1434971782) (hi:=1434981901) (u:=10120) (v:=10119) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33262878720=1434966719 :=
  positive_midpoint (a:=33262755840) (b:=33262878720) (c:=33263001600) (lo:=1434961662) (mid:=1434966719) (hi:=1434971782) (u:=5057) (v:=5063) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263124480=1434976916 :=
  positive_midpoint (a:=33263001600) (b:=33263124480) (c:=33263247360) (lo:=1434971782) (mid:=1434976916) (hi:=1434981901) (u:=5134) (v:=4985) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263616000=1434997055 :=
  positive_midpoint (a:=33263247360) (b:=33263616000) (c:=33264107520) (lo:=1434981901) (mid:=1434997055) (hi:=1435017361) (u:=15154) (v:=20306) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263370240=1434986975 :=
  positive_midpoint (a:=33263247360) (b:=33263370240) (c:=33263616000) (lo:=1434981901) (mid:=1434986975) (hi:=1434997055) (u:=5074) (v:=10080) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263369380=1434986936 :=
  positive_midpoint (a:=33263247360) (b:=33263369380) (c:=33263370240) (lo:=1434981901) (mid:=1434986936) (hi:=1434986975) (u:=5035) (v:=39) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263493120=1434991991 :=
  positive_midpoint (a:=33263370240) (b:=33263493120) (c:=33263616000) (lo:=1434986975) (mid:=1434991991) (hi:=1434997055) (u:=5016) (v:=5064) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263861760=1435007114 :=
  positive_midpoint (a:=33263616000) (b:=33263861760) (c:=33264107520) (lo:=1434997055) (mid:=1435007114) (hi:=1435017361) (u:=10059) (v:=10247) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263738880=1435002079 :=
  positive_midpoint (a:=33263616000) (b:=33263738880) (c:=33263861760) (lo:=1434997055) (mid:=1435002079) (hi:=1435007114) (u:=5024) (v:=5035) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33263984640=1435012245 :=
  positive_midpoint (a:=33263861760) (b:=33263984640) (c:=33264107520) (lo:=1435007114) (mid:=1435012245) (hi:=1435017361) (u:=5131) (v:=5116) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265950720=1435093167 :=
  positive_midpoint (a:=33264107520) (b:=33265950720) (c:=33267793920) (lo:=1435017361) (mid:=1435093167) (hi:=1435169233) (u:=75806) (v:=76066) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264967680=1435052815 :=
  positive_midpoint (a:=33264107520) (b:=33264967680) (c:=33265950720) (lo:=1435017361) (mid:=1435052815) (hi:=1435093167) (u:=35454) (v:=40352) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264476160=1435032483 :=
  positive_midpoint (a:=33264107520) (b:=33264476160) (c:=33264967680) (lo:=1435017361) (mid:=1435032483) (hi:=1435052815) (u:=15122) (v:=20332) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264254565=1435023482 :=
  positive_midpoint (a:=33264107520) (b:=33264254565) (c:=33264476160) (lo:=1435017361) (mid:=1435023482) (hi:=1435032483) (u:=6121) (v:=9001) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264230400=1435022480 :=
  positive_midpoint (a:=33264107520) (b:=33264230400) (c:=33264254565) (lo:=1435017361) (mid:=1435022480) (hi:=1435023482) (u:=5119) (v:=1002) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264353280=1435027558 :=
  positive_midpoint (a:=33264254565) (b:=33264353280) (c:=33264476160) (lo:=1435023482) (mid:=1435027558) (hi:=1435032483) (u:=4076) (v:=4925) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264721920=1435042676 :=
  positive_midpoint (a:=33264476160) (b:=33264721920) (c:=33264967680) (lo:=1435032483) (mid:=1435042676) (hi:=1435052815) (u:=10193) (v:=10139) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264599040=1435037589 :=
  positive_midpoint (a:=33264476160) (b:=33264599040) (c:=33264721920) (lo:=1435032483) (mid:=1435037589) (hi:=1435042676) (u:=5106) (v:=5087) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33264844800=1435047790 :=
  positive_midpoint (a:=33264721920) (b:=33264844800) (c:=33264967680) (lo:=1435042676) (mid:=1435047790) (hi:=1435052815) (u:=5114) (v:=5025) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265459200=1435072948 :=
  positive_midpoint (a:=33264967680) (b:=33265459200) (c:=33265950720) (lo:=1435052815) (mid:=1435072948) (hi:=1435093167) (u:=20133) (v:=20219) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265213440=1435062878 :=
  positive_midpoint (a:=33264967680) (b:=33265213440) (c:=33265459200) (lo:=1435052815) (mid:=1435062878) (hi:=1435072948) (u:=10063) (v:=10070) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265090560=1435057846 :=
  positive_midpoint (a:=33264967680) (b:=33265090560) (c:=33265213440) (lo:=1435052815) (mid:=1435057846) (hi:=1435062878) (u:=5031) (v:=5032) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265336320=1435067863 :=
  positive_midpoint (a:=33265213440) (b:=33265336320) (c:=33265459200) (lo:=1435062878) (mid:=1435067863) (hi:=1435072948) (u:=4985) (v:=5085) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265704960=1435083033 :=
  positive_midpoint (a:=33265459200) (b:=33265704960) (c:=33265950720) (lo:=1435072948) (mid:=1435083033) (hi:=1435093167) (u:=10085) (v:=10134) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265582080=1435078022 :=
  positive_midpoint (a:=33265459200) (b:=33265582080) (c:=33265704960) (lo:=1435072948) (mid:=1435078022) (hi:=1435083033) (u:=5074) (v:=5011) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33265827840=1435088101 :=
  positive_midpoint (a:=33265704960) (b:=33265827840) (c:=33265950720) (lo:=1435083033) (mid:=1435088101) (hi:=1435093167) (u:=5068) (v:=5066) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266933760=1435133735 :=
  positive_midpoint (a:=33265950720) (b:=33266933760) (c:=33267793920) (lo:=1435093167) (mid:=1435133735) (hi:=1435169233) (u:=40568) (v:=35498) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266442240=1435113432 :=
  positive_midpoint (a:=33265950720) (b:=33266442240) (c:=33266933760) (lo:=1435093167) (mid:=1435113432) (hi:=1435133735) (u:=20265) (v:=20303) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266196480=1435103173 :=
  positive_midpoint (a:=33265950720) (b:=33266196480) (c:=33266442240) (lo:=1435093167) (mid:=1435103173) (hi:=1435113432) (u:=10006) (v:=10259) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266073600=1435098188 :=
  positive_midpoint (a:=33265950720) (b:=33266073600) (c:=33266196480) (lo:=1435093167) (mid:=1435098188) (hi:=1435103173) (u:=5021) (v:=4985) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266319360=1435108322 :=
  positive_midpoint (a:=33266196480) (b:=33266319360) (c:=33266442240) (lo:=1435103173) (mid:=1435108322) (hi:=1435113432) (u:=5149) (v:=5110) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266688000=1435123591 :=
  positive_midpoint (a:=33266442240) (b:=33266688000) (c:=33266933760) (lo:=1435113432) (mid:=1435123591) (hi:=1435133735) (u:=10159) (v:=10144) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266565120=1435118559 :=
  positive_midpoint (a:=33266442240) (b:=33266565120) (c:=33266688000) (lo:=1435113432) (mid:=1435118559) (hi:=1435123591) (u:=5127) (v:=5032) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33266810880=1435128710 :=
  positive_midpoint (a:=33266688000) (b:=33266810880) (c:=33266933760) (lo:=1435123591) (mid:=1435128710) (hi:=1435133735) (u:=5119) (v:=5025) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267425280=1435153969 :=
  positive_midpoint (a:=33266933760) (b:=33267425280) (c:=33267793920) (lo:=1435133735) (mid:=1435153969) (hi:=1435169233) (u:=20234) (v:=15264) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267179520=1435143864 :=
  positive_midpoint (a:=33266933760) (b:=33267179520) (c:=33267425280) (lo:=1435133735) (mid:=1435143864) (hi:=1435153969) (u:=10129) (v:=10105) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267056640=1435138805 :=
  positive_midpoint (a:=33266933760) (b:=33267056640) (c:=33267179520) (lo:=1435133735) (mid:=1435138805) (hi:=1435143864) (u:=5070) (v:=5059) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267302400=1435148907 :=
  positive_midpoint (a:=33267179520) (b:=33267302400) (c:=33267425280) (lo:=1435143864) (mid:=1435148907) (hi:=1435153969) (u:=5043) (v:=5062) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267574428=1435160132 :=
  positive_midpoint (a:=33267425280) (b:=33267574428) (c:=33267793920) (lo:=1435153969) (mid:=1435160132) (hi:=1435169233) (u:=6163) (v:=9101) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267548160=1435159032 :=
  positive_midpoint (a:=33267425280) (b:=33267548160) (c:=33267574428) (lo:=1435153969) (mid:=1435159032) (hi:=1435160132) (u:=5063) (v:=1100) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267671040=1435164127 :=
  positive_midpoint (a:=33267574428) (b:=33267671040) (c:=33267793920) (lo:=1435160132) (mid:=1435164127) (hi:=1435169233) (u:=3995) (v:=5106) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank300649FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33261377885:ℕ).primeCounting=1434904492 := c135 h0 h1
theorem rank300647FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33261599151:ℕ).primeCounting=1434913564 := c138 h0 h1
theorem rank300631FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33263369379:ℕ).primeCounting=1434986936 := c153 h0 h1
theorem rank300623FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33264254564:ℕ).primeCounting=1435023482 := c162 h0 h1
theorem rank300593FromCounts (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : (33267574427:ℕ).primeCounting=1435160132 := c190 h0 h1
end ConfirmedCensus33246535680To33749852160
