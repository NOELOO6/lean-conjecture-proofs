module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18147041280To18650357760Boundaries
import ConfirmedCensus18147041280To18650357760Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18147041280To18650357760
theorem c160 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161786880=804552188 :=
  positive_midpoint (a:=18159083520) (b:=18161786880) (c:=18164981760) (lo:=804437535) (mid:=804552188) (hi:=804687665) (u:=114653) (v:=135477) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160435200=804494693 :=
  positive_midpoint (a:=18159083520) (b:=18160435200) (c:=18161786880) (lo:=804437535) (mid:=804494693) (hi:=804552188) (u:=57158) (v:=57495) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159927216=804473202 :=
  positive_midpoint (a:=18159083520) (b:=18159927216) (c:=18160435200) (lo:=804437535) (mid:=804473202) (hi:=804494693) (u:=35667) (v:=21491) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159452160=804453165 :=
  positive_midpoint (a:=18159083520) (b:=18159452160) (c:=18159927216) (lo:=804437535) (mid:=804453165) (hi:=804473202) (u:=15630) (v:=20037) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159329280=804447987 :=
  positive_midpoint (a:=18159083520) (b:=18159329280) (c:=18159452160) (lo:=804437535) (mid:=804447987) (hi:=804453165) (u:=10452) (v:=5178) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159206400=804442811 :=
  positive_midpoint (a:=18159083520) (b:=18159206400) (c:=18159329280) (lo:=804437535) (mid:=804442811) (hi:=804447987) (u:=5276) (v:=5176) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159399578=804450956 :=
  positive_midpoint (a:=18159329280) (b:=18159399578) (c:=18159452160) (lo:=804447987) (mid:=804450956) (hi:=804453165) (u:=2969) (v:=2209) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159697920=804463500 :=
  positive_midpoint (a:=18159452160) (b:=18159697920) (c:=18159927216) (lo:=804453165) (mid:=804463500) (hi:=804473202) (u:=10335) (v:=9702) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159575040=804458328 :=
  positive_midpoint (a:=18159452160) (b:=18159575040) (c:=18159697920) (lo:=804453165) (mid:=804458328) (hi:=804463500) (u:=5163) (v:=5172) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159820800=804468716 :=
  positive_midpoint (a:=18159697920) (b:=18159820800) (c:=18159927216) (lo:=804463500) (mid:=804468716) (hi:=804473202) (u:=5216) (v:=4486) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160125087=804481492 :=
  positive_midpoint (a:=18159927216) (b:=18160125087) (c:=18160435200) (lo:=804473202) (mid:=804481492) (hi:=804494693) (u:=8290) (v:=13201) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159993172=804475988 :=
  positive_midpoint (a:=18159927216) (b:=18159993172) (c:=18160125087) (lo:=804473202) (mid:=804475988) (hi:=804481492) (u:=2786) (v:=5504) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159943680=804473887 :=
  positive_midpoint (a:=18159927216) (b:=18159943680) (c:=18159993172) (lo:=804473202) (mid:=804473887) (hi:=804475988) (u:=685) (v:=2101) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160066560=804479029 :=
  positive_midpoint (a:=18159993172) (b:=18160066560) (c:=18160125087) (lo:=804475988) (mid:=804479029) (hi:=804481492) (u:=3041) (v:=2463) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160312320=804489483 :=
  positive_midpoint (a:=18160125087) (b:=18160312320) (c:=18160435200) (lo:=804481492) (mid:=804489483) (hi:=804494693) (u:=7991) (v:=5210) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160189440=804484271 :=
  positive_midpoint (a:=18160125087) (b:=18160189440) (c:=18160312320) (lo:=804481492) (mid:=804484271) (hi:=804489483) (u:=2779) (v:=5212) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160322964=804489921 :=
  positive_midpoint (a:=18160312320) (b:=18160322964) (c:=18160435200) (lo:=804489483) (mid:=804489921) (hi:=804494693) (u:=438) (v:=4772) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161172480=804526108 :=
  positive_midpoint (a:=18160435200) (b:=18161172480) (c:=18161786880) (lo:=804494693) (mid:=804526108) (hi:=804552188) (u:=31415) (v:=26080) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160803840=804510383 :=
  positive_midpoint (a:=18160435200) (b:=18160803840) (c:=18161172480) (lo:=804494693) (mid:=804510383) (hi:=804526108) (u:=15690) (v:=15725) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160680960=804505205 :=
  positive_midpoint (a:=18160435200) (b:=18160680960) (c:=18160803840) (lo:=804494693) (mid:=804505205) (hi:=804510383) (u:=10512) (v:=5178) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160558080=804499986 :=
  positive_midpoint (a:=18160435200) (b:=18160558080) (c:=18160680960) (lo:=804494693) (mid:=804499986) (hi:=804505205) (u:=5293) (v:=5219) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160784692=804509578 :=
  positive_midpoint (a:=18160680960) (b:=18160784692) (c:=18160803840) (lo:=804505205) (mid:=804509578) (hi:=804510383) (u:=4373) (v:=805) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160982582=804518064 :=
  positive_midpoint (a:=18160803840) (b:=18160982582) (c:=18161172480) (lo:=804510383) (mid:=804518064) (hi:=804526108) (u:=7681) (v:=8044) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18160926720=804515632 :=
  positive_midpoint (a:=18160803840) (b:=18160926720) (c:=18160982582) (lo:=804510383) (mid:=804515632) (hi:=804518064) (u:=5249) (v:=2432) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161049600=804520898 :=
  positive_midpoint (a:=18160982582) (b:=18161049600) (c:=18161172480) (lo:=804518064) (mid:=804520898) (hi:=804526108) (u:=2834) (v:=5210) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161541120=804541770 :=
  positive_midpoint (a:=18161172480) (b:=18161541120) (c:=18161786880) (lo:=804526108) (mid:=804541770) (hi:=804552188) (u:=15662) (v:=10418) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161312410=804532024 :=
  positive_midpoint (a:=18161172480) (b:=18161312410) (c:=18161541120) (lo:=804526108) (mid:=804532024) (hi:=804541770) (u:=5916) (v:=9746) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161295360=804531315 :=
  positive_midpoint (a:=18161172480) (b:=18161295360) (c:=18161312410) (lo:=804526108) (mid:=804531315) (hi:=804532024) (u:=5207) (v:=709) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161418240=804536514 :=
  positive_midpoint (a:=18161312410) (b:=18161418240) (c:=18161541120) (lo:=804532024) (mid:=804536514) (hi:=804541770) (u:=4490) (v:=5256) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161708218=804548890 :=
  positive_midpoint (a:=18161541120) (b:=18161708218) (c:=18161786880) (lo:=804541770) (mid:=804548890) (hi:=804552188) (u:=7120) (v:=3298) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161664000=804547019 :=
  positive_midpoint (a:=18161541120) (b:=18161664000) (c:=18161708218) (lo:=804541770) (mid:=804547019) (hi:=804548890) (u:=5249) (v:=1871) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161774188=804551645 :=
  positive_midpoint (a:=18161708218) (b:=18161774188) (c:=18161786880) (lo:=804548890) (mid:=804551645) (hi:=804552188) (u:=2755) (v:=543) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163555553=804627181 :=
  positive_midpoint (a:=18161786880) (b:=18163555553) (c:=18164981760) (lo:=804552188) (mid:=804627181) (hi:=804687665) (u:=74993) (v:=60484) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162763792=804593640 :=
  positive_midpoint (a:=18161786880) (b:=18162763792) (c:=18163555553) (lo:=804552188) (mid:=804593640) (hi:=804627181) (u:=41452) (v:=33541) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162278400=804573031 :=
  positive_midpoint (a:=18161786880) (b:=18162278400) (c:=18162763792) (lo:=804552188) (mid:=804573031) (hi:=804593640) (u:=20843) (v:=20609) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162032640=804562639 :=
  positive_midpoint (a:=18161786880) (b:=18162032640) (c:=18162278400) (lo:=804552188) (mid:=804562639) (hi:=804573031) (u:=10451) (v:=10392) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18161909760=804557404 :=
  positive_midpoint (a:=18161786880) (b:=18161909760) (c:=18162032640) (lo:=804552188) (mid:=804557404) (hi:=804562639) (u:=5216) (v:=5235) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162155520=804567853 :=
  positive_midpoint (a:=18162032640) (b:=18162155520) (c:=18162278400) (lo:=804562639) (mid:=804567853) (hi:=804573031) (u:=5214) (v:=5178) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162524160=804583489 :=
  positive_midpoint (a:=18162278400) (b:=18162524160) (c:=18162763792) (lo:=804573031) (mid:=804583489) (hi:=804593640) (u:=10458) (v:=10151) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162401280=804578232 :=
  positive_midpoint (a:=18162278400) (b:=18162401280) (c:=18162524160) (lo:=804573031) (mid:=804578232) (hi:=804583489) (u:=5201) (v:=5257) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162647040=804588708 :=
  positive_midpoint (a:=18162524160) (b:=18162647040) (c:=18162763792) (lo:=804583489) (mid:=804588708) (hi:=804593640) (u:=5219) (v:=4932) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163138560=804609518 :=
  positive_midpoint (a:=18162763792) (b:=18163138560) (c:=18163555553) (lo:=804593640) (mid:=804609518) (hi:=804627181) (u:=15878) (v:=17663) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162892800=804599078 :=
  positive_midpoint (a:=18162763792) (b:=18162892800) (c:=18163138560) (lo:=804593640) (mid:=804599078) (hi:=804609518) (u:=5438) (v:=10440) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18162769920=804593893 :=
  positive_midpoint (a:=18162763792) (b:=18162769920) (c:=18162892800) (lo:=804593640) (mid:=804593893) (hi:=804599078) (u:=253) (v:=5185) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163015680=804604227 :=
  positive_midpoint (a:=18162892800) (b:=18163015680) (c:=18163138560) (lo:=804599078) (mid:=804604227) (hi:=804609518) (u:=5149) (v:=5291) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163384320=804619930 :=
  positive_midpoint (a:=18163138560) (b:=18163384320) (c:=18163555553) (lo:=804609518) (mid:=804619930) (hi:=804627181) (u:=10412) (v:=7251) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163261440=804614714 :=
  positive_midpoint (a:=18163138560) (b:=18163261440) (c:=18163384320) (lo:=804609518) (mid:=804614714) (hi:=804619930) (u:=5196) (v:=5216) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163507200=804625157 :=
  positive_midpoint (a:=18163384320) (b:=18163507200) (c:=18163555553) (lo:=804619930) (mid:=804625157) (hi:=804627181) (u:=5227) (v:=2024) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164281394=804658037 :=
  positive_midpoint (a:=18163555553) (b:=18164281394) (c:=18164981760) (lo:=804627181) (mid:=804658037) (hi:=804687665) (u:=30856) (v:=29628) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163951459=804644025 :=
  positive_midpoint (a:=18163555553) (b:=18163951459) (c:=18164281394) (lo:=804627181) (mid:=804644025) (hi:=804658037) (u:=16844) (v:=14012) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163752960=804635542 :=
  positive_midpoint (a:=18163555553) (b:=18163752960) (c:=18163951459) (lo:=804627181) (mid:=804635542) (hi:=804644025) (u:=8361) (v:=8483) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163630080=804630339 :=
  positive_midpoint (a:=18163555553) (b:=18163630080) (c:=18163752960) (lo:=804627181) (mid:=804630339) (hi:=804635542) (u:=3158) (v:=5203) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163875840=804640860 :=
  positive_midpoint (a:=18163752960) (b:=18163875840) (c:=18163951459) (lo:=804635542) (mid:=804640860) (hi:=804644025) (u:=5318) (v:=3165) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164121600=804651234 :=
  positive_midpoint (a:=18163951459) (b:=18164121600) (c:=18164281394) (lo:=804644025) (mid:=804651234) (hi:=804658037) (u:=7209) (v:=6803) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18163998720=804646058 :=
  positive_midpoint (a:=18163951459) (b:=18163998720) (c:=18164121600) (lo:=804644025) (mid:=804646058) (hi:=804651234) (u:=2033) (v:=5176) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164244480=804656486 :=
  positive_midpoint (a:=18164121600) (b:=18164244480) (c:=18164281394) (lo:=804651234) (mid:=804656486) (hi:=804658037) (u:=5252) (v:=1551) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164677332=804674690 :=
  positive_midpoint (a:=18164281394) (b:=18164677332) (c:=18164981760) (lo:=804658037) (mid:=804674690) (hi:=804687665) (u:=16653) (v:=12975) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164490240=804666823 :=
  positive_midpoint (a:=18164281394) (b:=18164490240) (c:=18164677332) (lo:=804658037) (mid:=804666823) (hi:=804674690) (u:=8786) (v:=7867) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164367360=804661692 :=
  positive_midpoint (a:=18164281394) (b:=18164367360) (c:=18164490240) (lo:=804658037) (mid:=804661692) (hi:=804666823) (u:=3655) (v:=5131) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164613120=804672000 :=
  positive_midpoint (a:=18164490240) (b:=18164613120) (c:=18164677332) (lo:=804666823) (mid:=804672000) (hi:=804674690) (u:=5177) (v:=2690) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164858880=804682482 :=
  positive_midpoint (a:=18164677332) (b:=18164858880) (c:=18164981760) (lo:=804674690) (mid:=804682482) (hi:=804687665) (u:=7792) (v:=5183) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164736000=804677243 :=
  positive_midpoint (a:=18164677332) (b:=18164736000) (c:=18164858880) (lo:=804674690) (mid:=804677243) (hi:=804682482) (u:=2553) (v:=5239) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18164875308=804683138 :=
  positive_midpoint (a:=18164858880) (b:=18164875308) (c:=18164981760) (lo:=804682482) (mid:=804683138) (hi:=804687665) (u:=656) (v:=4527) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank550679FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18159399577:ℕ).primeCounting=804450956 := c131 h0 h1
theorem rank550663FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18159927215:ℕ).primeCounting=804473202 := c136 h0 h1
theorem rank550661FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18159993171:ℕ).primeCounting=804475988 := c138 h0 h1
theorem rank550657FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18160125086:ℕ).primeCounting=804481492 := c140 h0 h1
theorem rank550651FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18160322963:ℕ).primeCounting=804489921 := c143 h0 h1
theorem rank550637FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18160784691:ℕ).primeCounting=804509578 := c147 h0 h1
theorem rank550631FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18160982581:ℕ).primeCounting=804518064 := c150 h0 h1
theorem rank550621FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18161312409:ℕ).primeCounting=804532024 := c154 h0 h1
theorem rank550609FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18161708217:ℕ).primeCounting=804548890 := c158 h0 h1
theorem rank550607FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18161774187:ℕ).primeCounting=804551645 := c159 h0 h1
theorem rank550577FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18162763791:ℕ).primeCounting=804593640 := c168 h0 h1
theorem rank550553FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18163555552:ℕ).primeCounting=804627181 := c176 h0 h1
theorem rank550541FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18163951458:ℕ).primeCounting=804644025 := c180 h0 h1
theorem rank550531FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18164281393:ℕ).primeCounting=804658037 := c184 h0 h1
theorem rank550519FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18164677331:ℕ).primeCounting=804674690 := c188 h0 h1
theorem rank550513FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18164875307:ℕ).primeCounting=804683138 := c191 h0 h1
end ConfirmedCensus18147041280To18650357760
