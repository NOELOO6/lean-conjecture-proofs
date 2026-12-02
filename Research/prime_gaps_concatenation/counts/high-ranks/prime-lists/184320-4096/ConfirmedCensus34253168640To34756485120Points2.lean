module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34253168640To34756485120Boundaries
import ConfirmedCensus34253168640To34756485120Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34253168640To34756485120
theorem c160 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271354880=1476563169 :=
  positive_midpoint (a:=34267668480) (b:=34271354880) (c:=34275164160) (lo:=1476411072) (mid:=1476563169) (hi:=1476720142) (u:=152097) (v:=156973) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269511680=1476487099 :=
  positive_midpoint (a:=34267668480) (b:=34269511680) (c:=34271354880) (lo:=1476411072) (mid:=1476487099) (hi:=1476563169) (u:=76027) (v:=76070) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268528640=1476446627 :=
  positive_midpoint (a:=34267668480) (b:=34268528640) (c:=34269511680) (lo:=1476411072) (mid:=1476446627) (hi:=1476487099) (u:=35555) (v:=40472) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268051553=1476426900 :=
  positive_midpoint (a:=34267668480) (b:=34268051553) (c:=34268528640) (lo:=1476411072) (mid:=1476426900) (hi:=1476446627) (u:=15828) (v:=19727) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34267914240=1476421222 :=
  positive_midpoint (a:=34267668480) (b:=34267914240) (c:=34268051553) (lo:=1476411072) (mid:=1476421222) (hi:=1476426900) (u:=10150) (v:=5678) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34267791360=1476416181 :=
  positive_midpoint (a:=34267668480) (b:=34267791360) (c:=34267914240) (lo:=1476411072) (mid:=1476416181) (hi:=1476421222) (u:=5109) (v:=5041) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268037120=1476426277 :=
  positive_midpoint (a:=34267914240) (b:=34268037120) (c:=34268051553) (lo:=1476421222) (mid:=1476426277) (hi:=1476426900) (u:=5055) (v:=623) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268282880=1476436521 :=
  positive_midpoint (a:=34268051553) (b:=34268282880) (c:=34268528640) (lo:=1476426900) (mid:=1476436521) (hi:=1476446627) (u:=9621) (v:=10106) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268160000=1476431427 :=
  positive_midpoint (a:=34268051553) (b:=34268160000) (c:=34268282880) (lo:=1476426900) (mid:=1476431427) (hi:=1476436521) (u:=4527) (v:=5094) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268405760=1476441557 :=
  positive_midpoint (a:=34268282880) (b:=34268405760) (c:=34268528640) (lo:=1476436521) (mid:=1476441557) (hi:=1476446627) (u:=5036) (v:=5070) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269020160=1476466902 :=
  positive_midpoint (a:=34268528640) (b:=34269020160) (c:=34269511680) (lo:=1476446627) (mid:=1476466902) (hi:=1476487099) (u:=20275) (v:=20197) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268774400=1476456690 :=
  positive_midpoint (a:=34268528640) (b:=34268774400) (c:=34269020160) (lo:=1476446627) (mid:=1476456690) (hi:=1476466902) (u:=10063) (v:=10212) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268651520=1476451636 :=
  positive_midpoint (a:=34268528640) (b:=34268651520) (c:=34268774400) (lo:=1476446627) (mid:=1476451636) (hi:=1476456690) (u:=5009) (v:=5054) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34268897280=1476461783 :=
  positive_midpoint (a:=34268774400) (b:=34268897280) (c:=34269020160) (lo:=1476456690) (mid:=1476461783) (hi:=1476466902) (u:=5093) (v:=5119) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269265920=1476477046 :=
  positive_midpoint (a:=34269020160) (b:=34269265920) (c:=34269511680) (lo:=1476466902) (mid:=1476477046) (hi:=1476487099) (u:=10144) (v:=10053) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269143040=1476471983 :=
  positive_midpoint (a:=34269020160) (b:=34269143040) (c:=34269265920) (lo:=1476466902) (mid:=1476471983) (hi:=1476477046) (u:=5081) (v:=5063) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269388800=1476482100 :=
  positive_midpoint (a:=34269265920) (b:=34269388800) (c:=34269511680) (lo:=1476477046) (mid:=1476482100) (hi:=1476487099) (u:=5054) (v:=4999) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270494720=1476527531 :=
  positive_midpoint (a:=34269511680) (b:=34270494720) (c:=34271354880) (lo:=1476487099) (mid:=1476527531) (hi:=1476563169) (u:=40432) (v:=35638) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270003200=1476507375 :=
  positive_midpoint (a:=34269511680) (b:=34270003200) (c:=34270494720) (lo:=1476487099) (mid:=1476507375) (hi:=1476527531) (u:=20276) (v:=20156) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269757440=1476497214 :=
  positive_midpoint (a:=34269511680) (b:=34269757440) (c:=34270003200) (lo:=1476487099) (mid:=1476497214) (hi:=1476507375) (u:=10115) (v:=10161) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269634560=1476492130 :=
  positive_midpoint (a:=34269511680) (b:=34269634560) (c:=34269757440) (lo:=1476487099) (mid:=1476492130) (hi:=1476497214) (u:=5031) (v:=5084) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34269880320=1476502319 :=
  positive_midpoint (a:=34269757440) (b:=34269880320) (c:=34270003200) (lo:=1476497214) (mid:=1476502319) (hi:=1476507375) (u:=5105) (v:=5056) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270248960=1476517486 :=
  positive_midpoint (a:=34270003200) (b:=34270248960) (c:=34270494720) (lo:=1476507375) (mid:=1476517486) (hi:=1476527531) (u:=10111) (v:=10045) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270126080=1476512401 :=
  positive_midpoint (a:=34270003200) (b:=34270126080) (c:=34270248960) (lo:=1476507375) (mid:=1476512401) (hi:=1476517486) (u:=5026) (v:=5085) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270371840=1476522529 :=
  positive_midpoint (a:=34270248960) (b:=34270371840) (c:=34270494720) (lo:=1476517486) (mid:=1476522529) (hi:=1476527531) (u:=5043) (v:=5002) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270986240=1476547986 :=
  positive_midpoint (a:=34270494720) (b:=34270986240) (c:=34271354880) (lo:=1476527531) (mid:=1476547986) (hi:=1476563169) (u:=20455) (v:=15183) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270740480=1476537738 :=
  positive_midpoint (a:=34270494720) (b:=34270740480) (c:=34270986240) (lo:=1476527531) (mid:=1476537738) (hi:=1476547986) (u:=10207) (v:=10248) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270617600=1476532658 :=
  positive_midpoint (a:=34270494720) (b:=34270617600) (c:=34270740480) (lo:=1476527531) (mid:=1476532658) (hi:=1476537738) (u:=5127) (v:=5080) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34270863360=1476542852 :=
  positive_midpoint (a:=34270740480) (b:=34270863360) (c:=34270986240) (lo:=1476537738) (mid:=1476542852) (hi:=1476547986) (u:=5114) (v:=5134) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271109120=1476553080 :=
  positive_midpoint (a:=34270986240) (b:=34271109120) (c:=34271354880) (lo:=1476547986) (mid:=1476553080) (hi:=1476563169) (u:=5094) (v:=10089) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271105004=1476552928 :=
  positive_midpoint (a:=34270986240) (b:=34271105004) (c:=34271109120) (lo:=1476547986) (mid:=1476552928) (hi:=1476553080) (u:=4942) (v:=152) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271232000=1476558109 :=
  positive_midpoint (a:=34271109120) (b:=34271232000) (c:=34271354880) (lo:=1476553080) (mid:=1476558109) (hi:=1476563169) (u:=5029) (v:=5060) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273198080=1476639140 :=
  positive_midpoint (a:=34271354880) (b:=34273198080) (c:=34275164160) (lo:=1476563169) (mid:=1476639140) (hi:=1476720142) (u:=75971) (v:=81002) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272337920=1476603655 :=
  positive_midpoint (a:=34271354880) (b:=34272337920) (c:=34273198080) (lo:=1476563169) (mid:=1476603655) (hi:=1476639140) (u:=40486) (v:=35485) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271846400=1476583418 :=
  positive_midpoint (a:=34271354880) (b:=34271846400) (c:=34272337920) (lo:=1476563169) (mid:=1476583418) (hi:=1476603655) (u:=20249) (v:=20237) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271600640=1476573241 :=
  positive_midpoint (a:=34271354880) (b:=34271600640) (c:=34271846400) (lo:=1476563169) (mid:=1476573241) (hi:=1476583418) (u:=10072) (v:=10177) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271477760=1476568214 :=
  positive_midpoint (a:=34271354880) (b:=34271477760) (c:=34271600640) (lo:=1476563169) (mid:=1476568214) (hi:=1476573241) (u:=5045) (v:=5027) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271723520=1476578311 :=
  positive_midpoint (a:=34271600640) (b:=34271723520) (c:=34271846400) (lo:=1476573241) (mid:=1476578311) (hi:=1476583418) (u:=5070) (v:=5107) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272092160=1476593607 :=
  positive_midpoint (a:=34271846400) (b:=34272092160) (c:=34272337920) (lo:=1476583418) (mid:=1476593607) (hi:=1476603655) (u:=10189) (v:=10048) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34271969280=1476588464 :=
  positive_midpoint (a:=34271846400) (b:=34271969280) (c:=34272092160) (lo:=1476583418) (mid:=1476588464) (hi:=1476593607) (u:=5046) (v:=5143) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272215040=1476598594 :=
  positive_midpoint (a:=34272092160) (b:=34272215040) (c:=34272337920) (lo:=1476593607) (mid:=1476598594) (hi:=1476603655) (u:=4987) (v:=5061) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272706560=1476618741 :=
  positive_midpoint (a:=34272337920) (b:=34272706560) (c:=34273198080) (lo:=1476603655) (mid:=1476618741) (hi:=1476639140) (u:=15086) (v:=20399) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272514472=1476610856 :=
  positive_midpoint (a:=34272337920) (b:=34272514472) (c:=34272706560) (lo:=1476603655) (mid:=1476610856) (hi:=1476618741) (u:=7201) (v:=7885) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272460800=1476608636 :=
  positive_midpoint (a:=34272337920) (b:=34272460800) (c:=34272514472) (lo:=1476603655) (mid:=1476608636) (hi:=1476610856) (u:=4981) (v:=2220) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272583680=1476613691 :=
  positive_midpoint (a:=34272514472) (b:=34272583680) (c:=34272706560) (lo:=1476610856) (mid:=1476613691) (hi:=1476618741) (u:=2835) (v:=5050) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272952320=1476628946 :=
  positive_midpoint (a:=34272706560) (b:=34272952320) (c:=34273198080) (lo:=1476618741) (mid:=1476628946) (hi:=1476639140) (u:=10205) (v:=10194) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34272829440=1476623818 :=
  positive_midpoint (a:=34272706560) (b:=34272829440) (c:=34272952320) (lo:=1476618741) (mid:=1476623818) (hi:=1476628946) (u:=5077) (v:=5128) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273075200=1476634026 :=
  positive_midpoint (a:=34272952320) (b:=34273075200) (c:=34273198080) (lo:=1476628946) (mid:=1476634026) (hi:=1476639140) (u:=5080) (v:=5114) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274181120=1476679453 :=
  positive_midpoint (a:=34273198080) (b:=34274181120) (c:=34275164160) (lo:=1476639140) (mid:=1476679453) (hi:=1476720142) (u:=40313) (v:=40689) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273689600=1476659332 :=
  positive_midpoint (a:=34273198080) (b:=34273689600) (c:=34274181120) (lo:=1476639140) (mid:=1476659332) (hi:=1476679453) (u:=20192) (v:=20121) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273443840=1476649237 :=
  positive_midpoint (a:=34273198080) (b:=34273443840) (c:=34273689600) (lo:=1476639140) (mid:=1476649237) (hi:=1476659332) (u:=10097) (v:=10095) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273320960=1476644265 :=
  positive_midpoint (a:=34273198080) (b:=34273320960) (c:=34273443840) (lo:=1476639140) (mid:=1476644265) (hi:=1476649237) (u:=5125) (v:=4972) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273566720=1476654225 :=
  positive_midpoint (a:=34273443840) (b:=34273566720) (c:=34273689600) (lo:=1476649237) (mid:=1476654225) (hi:=1476659332) (u:=4988) (v:=5107) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273935360=1476669340 :=
  positive_midpoint (a:=34273689600) (b:=34273935360) (c:=34274181120) (lo:=1476659332) (mid:=1476669340) (hi:=1476679453) (u:=10008) (v:=10113) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34273812480=1476664331 :=
  positive_midpoint (a:=34273689600) (b:=34273812480) (c:=34273935360) (lo:=1476659332) (mid:=1476664331) (hi:=1476669340) (u:=4999) (v:=5009) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274058240=1476674384 :=
  positive_midpoint (a:=34273935360) (b:=34274058240) (c:=34274181120) (lo:=1476669340) (mid:=1476674384) (hi:=1476679453) (u:=5044) (v:=5069) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274672640=1476699761 :=
  positive_midpoint (a:=34274181120) (b:=34274672640) (c:=34275164160) (lo:=1476679453) (mid:=1476699761) (hi:=1476720142) (u:=20308) (v:=20381) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274426880=1476689639 :=
  positive_midpoint (a:=34274181120) (b:=34274426880) (c:=34274672640) (lo:=1476679453) (mid:=1476689639) (hi:=1476699761) (u:=10186) (v:=10122) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274304000=1476684570 :=
  positive_midpoint (a:=34274181120) (b:=34274304000) (c:=34274426880) (lo:=1476679453) (mid:=1476684570) (hi:=1476689639) (u:=5117) (v:=5069) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274549760=1476694707 :=
  positive_midpoint (a:=34274426880) (b:=34274549760) (c:=34274672640) (lo:=1476689639) (mid:=1476694707) (hi:=1476699761) (u:=5068) (v:=5054) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274918400=1476709913 :=
  positive_midpoint (a:=34274672640) (b:=34274918400) (c:=34275164160) (lo:=1476699761) (mid:=1476709913) (hi:=1476720142) (u:=10152) (v:=10229) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34274795520=1476704798 :=
  positive_midpoint (a:=34274672640) (b:=34274795520) (c:=34274918400) (lo:=1476699761) (mid:=1476704798) (hi:=1476709913) (u:=5037) (v:=5115) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275041280=1476715031 :=
  positive_midpoint (a:=34274918400) (b:=34275041280) (c:=34275164160) (lo:=1476709913) (mid:=1476715031) (hi:=1476720142) (u:=5118) (v:=5111) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank291817FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34268051552:ℕ).primeCounting=1476426900 := c132 h0 h1
theorem rank291791FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34271105003:ℕ).primeCounting=1476552928 := c157 h0 h1
theorem rank291779FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34272514471:ℕ).primeCounting=1476610856 := c170 h0 h1
end ConfirmedCensus34253168640To34756485120
