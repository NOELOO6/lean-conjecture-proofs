module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11666841600To11729756160Boundaries
import ConfirmedCensus11666841600To11729756160Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11666841600To11729756160
theorem c160 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678146560=527680836 :=
  positive_midpoint (a:=11675934720) (b:=11678146560) (c:=11680481280) (lo:=527585428) (mid:=527680836) (hi:=527781313) (u:=95408) (v:=100477) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677040640=527633007 :=
  positive_midpoint (a:=11675934720) (b:=11677040640) (c:=11678146560) (lo:=527585428) (mid:=527633007) (hi:=527680836) (u:=47579) (v:=47829) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676549120=527611864 :=
  positive_midpoint (a:=11675934720) (b:=11676549120) (c:=11677040640) (lo:=527585428) (mid:=527611864) (hi:=527633007) (u:=26436) (v:=21143) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676227551=527598101 :=
  positive_midpoint (a:=11675934720) (b:=11676227551) (c:=11676549120) (lo:=527585428) (mid:=527598101) (hi:=527611864) (u:=12673) (v:=13763) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676057600=527590814 :=
  positive_midpoint (a:=11675934720) (b:=11676057600) (c:=11676227551) (lo:=527585428) (mid:=527590814) (hi:=527598101) (u:=5386) (v:=7287) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11675982155=527587490 :=
  positive_midpoint (a:=11675934720) (b:=11675982155) (c:=11676057600) (lo:=527585428) (mid:=527587490) (hi:=527590814) (u:=2062) (v:=3324) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676180480=527596104 :=
  positive_midpoint (a:=11676057600) (b:=11676180480) (c:=11676227551) (lo:=527590814) (mid:=527596104) (hi:=527598101) (u:=5290) (v:=1997) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676426240=527606567 :=
  positive_midpoint (a:=11676227551) (b:=11676426240) (c:=11676549120) (lo:=527598101) (mid:=527606567) (hi:=527611864) (u:=8466) (v:=5297) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676303360=527601317 :=
  positive_midpoint (a:=11676227551) (b:=11676303360) (c:=11676426240) (lo:=527598101) (mid:=527601317) (hi:=527606567) (u:=3216) (v:=5250) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676500226=527609734 :=
  positive_midpoint (a:=11676426240) (b:=11676500226) (c:=11676549120) (lo:=527606567) (mid:=527609734) (hi:=527611864) (u:=3167) (v:=2130) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676794880=527622350 :=
  positive_midpoint (a:=11676549120) (b:=11676794880) (c:=11677040640) (lo:=527611864) (mid:=527622350) (hi:=527633007) (u:=10486) (v:=10657) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676636569=527615596 :=
  positive_midpoint (a:=11676549120) (b:=11676636569) (c:=11676794880) (lo:=527611864) (mid:=527615596) (hi:=527622350) (u:=3732) (v:=6754) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676554763=527612107 :=
  positive_midpoint (a:=11676549120) (b:=11676554763) (c:=11676636569) (lo:=527611864) (mid:=527612107) (hi:=527615596) (u:=243) (v:=3489) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676672000=527617107 :=
  positive_midpoint (a:=11676636569) (b:=11676672000) (c:=11676794880) (lo:=527615596) (mid:=527617107) (hi:=527622350) (u:=1511) (v:=5243) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676909263=527627376 :=
  positive_midpoint (a:=11676794880) (b:=11676909263) (c:=11677040640) (lo:=527622350) (mid:=527627376) (hi:=527633007) (u:=5026) (v:=5631) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676881993=527626175 :=
  positive_midpoint (a:=11676794880) (b:=11676881993) (c:=11676909263) (lo:=527622350) (mid:=527626175) (hi:=527627376) (u:=3825) (v:=1201) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11676917760=527627716 :=
  positive_midpoint (a:=11676909263) (b:=11676917760) (c:=11677040640) (lo:=527627376) (mid:=527627716) (hi:=527633007) (u:=340) (v:=5291) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677563780=527655540 :=
  positive_midpoint (a:=11677040640) (b:=11677563780) (c:=11678146560) (lo:=527633007) (mid:=527655540) (hi:=527680836) (u:=22533) (v:=25296) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677286400=527643508 :=
  positive_midpoint (a:=11677040640) (b:=11677286400) (c:=11677563780) (lo:=527633007) (mid:=527643508) (hi:=527655540) (u:=10501) (v:=12032) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677163520=527638256 :=
  positive_midpoint (a:=11677040640) (b:=11677163520) (c:=11677286400) (lo:=527633007) (mid:=527638256) (hi:=527643508) (u:=5249) (v:=5252) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677045615=527633225 :=
  positive_midpoint (a:=11677040640) (b:=11677045615) (c:=11677163520) (lo:=527633007) (mid:=527633225) (hi:=527638256) (u:=218) (v:=5031) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677209241=527640192 :=
  positive_midpoint (a:=11677163520) (b:=11677209241) (c:=11677286400) (lo:=527638256) (mid:=527640192) (hi:=527643508) (u:=1936) (v:=3316) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677454689=527650825 :=
  positive_midpoint (a:=11677286400) (b:=11677454689) (c:=11677563780) (lo:=527643508) (mid:=527650825) (hi:=527655540) (u:=7317) (v:=4715) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677409280=527648842 :=
  positive_midpoint (a:=11677286400) (b:=11677409280) (c:=11677454689) (lo:=527643508) (mid:=527648842) (hi:=527650825) (u:=5334) (v:=1983) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677532160=527654190 :=
  positive_midpoint (a:=11677454689) (b:=11677532160) (c:=11677563780) (lo:=527650825) (mid:=527654190) (hi:=527655540) (u:=3365) (v:=1350) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677900800=527670161 :=
  positive_midpoint (a:=11677563780) (b:=11677900800) (c:=11678146560) (lo:=527655540) (mid:=527670161) (hi:=527680836) (u:=14621) (v:=10675) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677700148=527661443 :=
  positive_midpoint (a:=11677563780) (b:=11677700148) (c:=11677900800) (lo:=527655540) (mid:=527661443) (hi:=527670161) (u:=5903) (v:=8718) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677655040=527659535 :=
  positive_midpoint (a:=11677563780) (b:=11677655040) (c:=11677700148) (lo:=527655540) (mid:=527659535) (hi:=527661443) (u:=3995) (v:=1908) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11677777920=527664851 :=
  positive_midpoint (a:=11677700148) (b:=11677777920) (c:=11677900800) (lo:=527661443) (mid:=527664851) (hi:=527670161) (u:=3408) (v:=5310) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678027442=527675654 :=
  positive_midpoint (a:=11677900800) (b:=11678027442) (c:=11678146560) (lo:=527670161) (mid:=527675654) (hi:=527680836) (u:=5493) (v:=5182) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678023680=527675495 :=
  positive_midpoint (a:=11677900800) (b:=11678023680) (c:=11678027442) (lo:=527670161) (mid:=527675495) (hi:=527675654) (u:=5334) (v:=159) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678136544=527680411 :=
  positive_midpoint (a:=11678027442) (b:=11678136544) (c:=11678146560) (lo:=527675654) (mid:=527680411) (hi:=527680836) (u:=4757) (v:=425) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679375360=527733863 :=
  positive_midpoint (a:=11678146560) (b:=11679375360) (c:=11680481280) (lo:=527680836) (mid:=527733863) (hi:=527781313) (u:=53027) (v:=47450) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678845757=527710981 :=
  positive_midpoint (a:=11678146560) (b:=11678845757) (c:=11679375360) (lo:=527680836) (mid:=527710981) (hi:=527733863) (u:=30145) (v:=22882) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678463862=527694568 :=
  positive_midpoint (a:=11678146560) (b:=11678463862) (c:=11678845757) (lo:=527680836) (mid:=527694568) (hi:=527710981) (u:=13732) (v:=16413) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678392320=527691466 :=
  positive_midpoint (a:=11678146560) (b:=11678392320) (c:=11678463862) (lo:=527680836) (mid:=527691466) (hi:=527694568) (u:=10630) (v:=3102) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678269440=527686161 :=
  positive_midpoint (a:=11678146560) (b:=11678269440) (c:=11678392320) (lo:=527680836) (mid:=527686161) (hi:=527691466) (u:=5325) (v:=5305) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678436585=527693382 :=
  positive_midpoint (a:=11678392320) (b:=11678436585) (c:=11678463862) (lo:=527691466) (mid:=527693382) (hi:=527694568) (u:=1916) (v:=1186) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678638080=527702088 :=
  positive_midpoint (a:=11678463862) (b:=11678638080) (c:=11678845757) (lo:=527694568) (mid:=527702088) (hi:=527710981) (u:=7520) (v:=8893) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678515200=527696867 :=
  positive_midpoint (a:=11678463862) (b:=11678515200) (c:=11678638080) (lo:=527694568) (mid:=527696867) (hi:=527702088) (u:=2299) (v:=5221) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678760960=527707378 :=
  positive_midpoint (a:=11678638080) (b:=11678760960) (c:=11678845757) (lo:=527702088) (mid:=527707378) (hi:=527710981) (u:=5290) (v:=3603) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679009434=527717976 :=
  positive_midpoint (a:=11678845757) (b:=11679009434) (c:=11679375360) (lo:=527710981) (mid:=527717976) (hi:=527733863) (u:=6995) (v:=15887) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678954874=527715648 :=
  positive_midpoint (a:=11678845757) (b:=11678954874) (c:=11679009434) (lo:=527710981) (mid:=527715648) (hi:=527717976) (u:=4667) (v:=2328) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11678883840=527712605 :=
  positive_midpoint (a:=11678845757) (b:=11678883840) (c:=11678954874) (lo:=527710981) (mid:=527712605) (hi:=527715648) (u:=1624) (v:=3043) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679006720=527717855 :=
  positive_midpoint (a:=11678954874) (b:=11679006720) (c:=11679009434) (lo:=527715648) (mid:=527717855) (hi:=527717976) (u:=2207) (v:=121) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679252480=527728574 :=
  positive_midpoint (a:=11679009434) (b:=11679252480) (c:=11679375360) (lo:=527717976) (mid:=527728574) (hi:=527733863) (u:=10598) (v:=5289) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679129600=527723232 :=
  positive_midpoint (a:=11679009434) (b:=11679129600) (c:=11679252480) (lo:=527717976) (mid:=527723232) (hi:=527728574) (u:=5256) (v:=5342) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679336801=527732221 :=
  positive_midpoint (a:=11679252480) (b:=11679336801) (c:=11679375360) (lo:=527728574) (mid:=527732221) (hi:=527733863) (u:=3647) (v:=1642) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679989760=527760274 :=
  positive_midpoint (a:=11679375360) (b:=11679989760) (c:=11680481280) (lo:=527733863) (mid:=527760274) (hi:=527781313) (u:=26411) (v:=21039) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679744000=527749675 :=
  positive_midpoint (a:=11679375360) (b:=11679744000) (c:=11679989760) (lo:=527733863) (mid:=527749675) (hi:=527760274) (u:=15812) (v:=10599) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679621120=527744406 :=
  positive_midpoint (a:=11679375360) (b:=11679621120) (c:=11679744000) (lo:=527733863) (mid:=527744406) (hi:=527749675) (u:=10543) (v:=5269) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679498240=527739158 :=
  positive_midpoint (a:=11679375360) (b:=11679498240) (c:=11679621120) (lo:=527733863) (mid:=527739158) (hi:=527744406) (u:=5295) (v:=5248) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679691470=527747409 :=
  positive_midpoint (a:=11679621120) (b:=11679691470) (c:=11679744000) (lo:=527744406) (mid:=527747409) (hi:=527749675) (u:=3003) (v:=2266) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679866880=527754952 :=
  positive_midpoint (a:=11679744000) (b:=11679866880) (c:=11679989760) (lo:=527749675) (mid:=527754952) (hi:=527760274) (u:=5277) (v:=5322) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679773319=527750956 :=
  positive_midpoint (a:=11679744000) (b:=11679773319) (c:=11679866880) (lo:=527749675) (mid:=527750956) (hi:=527754952) (u:=1281) (v:=3996) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11679937022=527758024 :=
  positive_midpoint (a:=11679866880) (b:=11679937022) (c:=11679989760) (lo:=527754952) (mid:=527758024) (hi:=527760274) (u:=3072) (v:=2250) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680237156=527770875 :=
  positive_midpoint (a:=11679989760) (b:=11680237156) (c:=11680481280) (lo:=527760274) (mid:=527770875) (hi:=527781313) (u:=10601) (v:=10438) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680155300=527767376 :=
  positive_midpoint (a:=11679989760) (b:=11680155300) (c:=11680237156) (lo:=527760274) (mid:=527767376) (hi:=527770875) (u:=7102) (v:=3499) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680112640=527765505 :=
  positive_midpoint (a:=11679989760) (b:=11680112640) (c:=11680155300) (lo:=527760274) (mid:=527765505) (hi:=527767376) (u:=5231) (v:=1871) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680235520=527770812 :=
  positive_midpoint (a:=11680155300) (b:=11680235520) (c:=11680237156) (lo:=527767376) (mid:=527770812) (hi:=527770875) (u:=3436) (v:=63) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680358400=527776138 :=
  positive_midpoint (a:=11680237156) (b:=11680358400) (c:=11680481280) (lo:=527770875) (mid:=527776138) (hi:=527781313) (u:=5263) (v:=5175) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680346299=527775636 :=
  positive_midpoint (a:=11680237156) (b:=11680346299) (c:=11680358400) (lo:=527770875) (mid:=527775636) (hi:=527776138) (u:=4761) (v:=502) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680428158=527779066 :=
  positive_midpoint (a:=11680358400) (b:=11680428158) (c:=11680481280) (lo:=527776138) (mid:=527779066) (hi:=527781313) (u:=2928) (v:=2247) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank856459FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11675982154:ℕ).primeCounting=527587490 := c129 h0 h1
theorem rank856441FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11676227550:ℕ).primeCounting=527598101 := c132 h0 h1
theorem rank856421FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11676500225:ℕ).primeCounting=527609734 := c135 h0 h1
theorem rank856417FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11676554762:ℕ).primeCounting=527612107 := c137 h0 h1
theorem rank856411FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11676636568:ℕ).primeCounting=527615596 := c138 h0 h1
theorem rank856393FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11676881992:ℕ).primeCounting=527626175 := c141 h0 h1
theorem rank856391FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11676909262:ℕ).primeCounting=527627376 := c142 h0 h1
theorem rank856381FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11677045614:ℕ).primeCounting=527633225 := c145 h0 h1
theorem rank856369FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11677209240:ℕ).primeCounting=527640192 := c147 h0 h1
theorem rank856351FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11677454688:ℕ).primeCounting=527650825 := c150 h0 h1
theorem rank856343FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11677563779:ℕ).primeCounting=527655540 := c152 h0 h1
theorem rank856333FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11677700147:ℕ).primeCounting=527661443 := c154 h0 h1
theorem rank856309FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11678027441:ℕ).primeCounting=527675654 := c158 h0 h1
theorem rank856301FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11678136543:ℕ).primeCounting=527680411 := c159 h0 h1
theorem rank856279FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11678436584:ℕ).primeCounting=527693382 := c163 h0 h1
theorem rank856277FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11678463861:ℕ).primeCounting=527694568 := c164 h0 h1
theorem rank856249FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11678845756:ℕ).primeCounting=527710981 := c168 h0 h1
theorem rank856241FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11678954873:ℕ).primeCounting=527715648 := c170 h0 h1
theorem rank856237FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11679009433:ℕ).primeCounting=527717976 := c172 h0 h1
theorem rank856213FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11679336800:ℕ).primeCounting=527732221 := c175 h0 h1
theorem rank856187FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11679691469:ℕ).primeCounting=527747409 := c179 h0 h1
theorem rank856181FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11679773318:ℕ).primeCounting=527750956 := c181 h0 h1
theorem rank856169FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11679937021:ℕ).primeCounting=527758024 := c183 h0 h1
theorem rank856153FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11680155299:ℕ).primeCounting=527767376 := c186 h0 h1
theorem rank856147FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11680237155:ℕ).primeCounting=527770875 := c188 h0 h1
theorem rank856139FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11680346298:ℕ).primeCounting=527775636 := c189 h0 h1
theorem rank856133FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11680428157:ℕ).primeCounting=527779066 := c191 h0 h1
end ConfirmedCensus11666841600To11729756160
