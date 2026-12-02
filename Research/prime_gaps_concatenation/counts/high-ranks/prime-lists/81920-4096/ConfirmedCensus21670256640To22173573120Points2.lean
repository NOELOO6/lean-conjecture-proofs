module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21670256640To22173573120Boundaries
import ConfirmedCensus21670256640To22173573120Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21670256640To22173573120
theorem c160 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686476800=953190059 :=
  positive_midpoint (a:=21683159040) (b:=21686476800) (c:=21689794560) (lo:=953050641) (mid:=953190059) (hi:=953329837) (u:=139418) (v:=139778) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684879360=953123068 :=
  positive_midpoint (a:=21683159040) (b:=21684879360) (c:=21686476800) (lo:=953050641) (mid:=953123068) (hi:=953190059) (u:=72427) (v:=66991) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683930690=953083068 :=
  positive_midpoint (a:=21683159040) (b:=21683930690) (c:=21684879360) (lo:=953050641) (mid:=953083068) (hi:=953123068) (u:=32427) (v:=40000) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683527680=953066113 :=
  positive_midpoint (a:=21683159040) (b:=21683527680) (c:=21683930690) (lo:=953050641) (mid:=953066113) (hi:=953083068) (u:=15472) (v:=16955) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683366473=953059335 :=
  positive_midpoint (a:=21683159040) (b:=21683366473) (c:=21683527680) (lo:=953050641) (mid:=953059335) (hi:=953066113) (u:=8694) (v:=6778) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683281920=953055731 :=
  positive_midpoint (a:=21683159040) (b:=21683281920) (c:=21683366473) (lo:=953050641) (mid:=953055731) (hi:=953059335) (u:=5090) (v:=3604) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683404800=953060945 :=
  positive_midpoint (a:=21683366473) (b:=21683404800) (c:=21683527680) (lo:=953059335) (mid:=953060945) (hi:=953066113) (u:=1610) (v:=5168) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683773440=953076436 :=
  positive_midpoint (a:=21683527680) (b:=21683773440) (c:=21683930690) (lo:=953066113) (mid:=953076436) (hi:=953083068) (u:=10323) (v:=6632) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683650560=953071224 :=
  positive_midpoint (a:=21683527680) (b:=21683650560) (c:=21683773440) (lo:=953066113) (mid:=953071224) (hi:=953076436) (u:=5111) (v:=5212) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21683896320=953081635 :=
  positive_midpoint (a:=21683773440) (b:=21683896320) (c:=21683930690) (lo:=953076436) (mid:=953081635) (hi:=953083068) (u:=5199) (v:=1433) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684387840=953102356 :=
  positive_midpoint (a:=21683930690) (b:=21684387840) (c:=21684879360) (lo:=953083068) (mid:=953102356) (hi:=953123068) (u:=19288) (v:=20712) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684142080=953092045 :=
  positive_midpoint (a:=21683930690) (b:=21684142080) (c:=21684387840) (lo:=953083068) (mid:=953092045) (hi:=953102356) (u:=8977) (v:=10311) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684019200=953086830 :=
  positive_midpoint (a:=21683930690) (b:=21684019200) (c:=21684142080) (lo:=953083068) (mid:=953086830) (hi:=953092045) (u:=3762) (v:=5215) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684264960=953097195 :=
  positive_midpoint (a:=21684142080) (b:=21684264960) (c:=21684387840) (lo:=953092045) (mid:=953097195) (hi:=953102356) (u:=5150) (v:=5161) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684633600=953112709 :=
  positive_midpoint (a:=21684387840) (b:=21684633600) (c:=21684879360) (lo:=953102356) (mid:=953112709) (hi:=953123068) (u:=10353) (v:=10359) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684510720=953107558 :=
  positive_midpoint (a:=21684387840) (b:=21684510720) (c:=21684633600) (lo:=953102356) (mid:=953107558) (hi:=953112709) (u:=5202) (v:=5151) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21684756480=953117825 :=
  positive_midpoint (a:=21684633600) (b:=21684756480) (c:=21684879360) (lo:=953112709) (mid:=953117825) (hi:=953123068) (u:=5116) (v:=5243) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685616640=953153976 :=
  positive_midpoint (a:=21684879360) (b:=21685616640) (c:=21686476800) (lo:=953123068) (mid:=953153976) (hi:=953190059) (u:=30908) (v:=36083) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685247310=953138389 :=
  positive_midpoint (a:=21684879360) (b:=21685247310) (c:=21685616640) (lo:=953123068) (mid:=953138389) (hi:=953153976) (u:=15321) (v:=15587) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685059212=953130604 :=
  positive_midpoint (a:=21684879360) (b:=21685059212) (c:=21685247310) (lo:=953123068) (mid:=953130604) (hi:=953138389) (u:=7536) (v:=7785) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685002240=953128206 :=
  positive_midpoint (a:=21684879360) (b:=21685002240) (c:=21685059212) (lo:=953123068) (mid:=953128206) (hi:=953130604) (u:=5138) (v:=2398) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685125120=953133342 :=
  positive_midpoint (a:=21685059212) (b:=21685125120) (c:=21685247310) (lo:=953130604) (mid:=953133342) (hi:=953138389) (u:=2738) (v:=5047) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685370880=953143644 :=
  positive_midpoint (a:=21685247310) (b:=21685370880) (c:=21685616640) (lo:=953138389) (mid:=953143644) (hi:=953153976) (u:=5255) (v:=10332) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685248000=953138411 :=
  positive_midpoint (a:=21685247310) (b:=21685248000) (c:=21685370880) (lo:=953138389) (mid:=953138411) (hi:=953143644) (u:=22) (v:=5233) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685493760=953148809 :=
  positive_midpoint (a:=21685370880) (b:=21685493760) (c:=21685616640) (lo:=953143644) (mid:=953148809) (hi:=953153976) (u:=5165) (v:=5167) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686108160=953174542 :=
  positive_midpoint (a:=21685616640) (b:=21686108160) (c:=21686476800) (lo:=953153976) (mid:=953174542) (hi:=953190059) (u:=20566) (v:=15517) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685862400=953164258 :=
  positive_midpoint (a:=21685616640) (b:=21685862400) (c:=21686108160) (lo:=953153976) (mid:=953164258) (hi:=953174542) (u:=10282) (v:=10284) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685739520=953159110 :=
  positive_midpoint (a:=21685616640) (b:=21685739520) (c:=21685862400) (lo:=953153976) (mid:=953159110) (hi:=953164258) (u:=5134) (v:=5148) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21685985280=953169405 :=
  positive_midpoint (a:=21685862400) (b:=21685985280) (c:=21686108160) (lo:=953164258) (mid:=953169405) (hi:=953174542) (u:=5147) (v:=5137) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686353920=953184867 :=
  positive_midpoint (a:=21686108160) (b:=21686353920) (c:=21686476800) (lo:=953174542) (mid:=953184867) (hi:=953190059) (u:=10325) (v:=5192) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686231040=953179733 :=
  positive_midpoint (a:=21686108160) (b:=21686231040) (c:=21686353920) (lo:=953174542) (mid:=953179733) (hi:=953184867) (u:=5191) (v:=5134) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686375969=953185782 :=
  positive_midpoint (a:=21686353920) (b:=21686375969) (c:=21686476800) (lo:=953184867) (mid:=953185782) (hi:=953190059) (u:=915) (v:=4277) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688197120=953262360 :=
  positive_midpoint (a:=21686476800) (b:=21688197120) (c:=21689794560) (lo:=953190059) (mid:=953262360) (hi:=953329837) (u:=72301) (v:=67477) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687336960=953226232 :=
  positive_midpoint (a:=21686476800) (b:=21687336960) (c:=21688197120) (lo:=953190059) (mid:=953226232) (hi:=953262360) (u:=36173) (v:=36128) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686968320=953210677 :=
  positive_midpoint (a:=21686476800) (b:=21686968320) (c:=21687336960) (lo:=953190059) (mid:=953210677) (hi:=953226232) (u:=20618) (v:=15555) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686722560=953200352 :=
  positive_midpoint (a:=21686476800) (b:=21686722560) (c:=21686968320) (lo:=953190059) (mid:=953200352) (hi:=953210677) (u:=10293) (v:=10325) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686599680=953195239 :=
  positive_midpoint (a:=21686476800) (b:=21686599680) (c:=21686722560) (lo:=953190059) (mid:=953195239) (hi:=953200352) (u:=5180) (v:=5113) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21686845440=953205486 :=
  positive_midpoint (a:=21686722560) (b:=21686845440) (c:=21686968320) (lo:=953200352) (mid:=953205486) (hi:=953210677) (u:=5134) (v:=5191) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687214080=953221058 :=
  positive_midpoint (a:=21686968320) (b:=21687214080) (c:=21687336960) (lo:=953210677) (mid:=953221058) (hi:=953226232) (u:=10381) (v:=5174) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687091200=953215892 :=
  positive_midpoint (a:=21686968320) (b:=21687091200) (c:=21687214080) (lo:=953210677) (mid:=953215892) (hi:=953221058) (u:=5215) (v:=5166) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687222540=953221412 :=
  positive_midpoint (a:=21687214080) (b:=21687222540) (c:=21687336960) (lo:=953221058) (mid:=953221412) (hi:=953226232) (u:=354) (v:=4820) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687705600=953241796 :=
  positive_midpoint (a:=21687336960) (b:=21687705600) (c:=21688197120) (lo:=953226232) (mid:=953241796) (hi:=953262360) (u:=15564) (v:=20564) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687582720=953236633 :=
  positive_midpoint (a:=21687336960) (b:=21687582720) (c:=21687705600) (lo:=953226232) (mid:=953236633) (hi:=953241796) (u:=10401) (v:=5163) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687459840=953231407 :=
  positive_midpoint (a:=21687336960) (b:=21687459840) (c:=21687582720) (lo:=953226232) (mid:=953231407) (hi:=953236633) (u:=5175) (v:=5226) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687598815=953237326 :=
  positive_midpoint (a:=21687582720) (b:=21687598815) (c:=21687705600) (lo:=953236633) (mid:=953237326) (hi:=953241796) (u:=693) (v:=4470) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687951360=953252075 :=
  positive_midpoint (a:=21687705600) (b:=21687951360) (c:=21688197120) (lo:=953241796) (mid:=953252075) (hi:=953262360) (u:=10279) (v:=10285) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21687828480=953247001 :=
  positive_midpoint (a:=21687705600) (b:=21687828480) (c:=21687951360) (lo:=953241796) (mid:=953247001) (hi:=953252075) (u:=5205) (v:=5074) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688074240=953257166 :=
  positive_midpoint (a:=21687951360) (b:=21688074240) (c:=21688197120) (lo:=953252075) (mid:=953257166) (hi:=953262360) (u:=5091) (v:=5194) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689180160=953303896 :=
  positive_midpoint (a:=21688197120) (b:=21689180160) (c:=21689794560) (lo:=953262360) (mid:=953303896) (hi:=953329837) (u:=41536) (v:=25941) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688688640=953283109 :=
  positive_midpoint (a:=21688197120) (b:=21688688640) (c:=21689180160) (lo:=953262360) (mid:=953283109) (hi:=953303896) (u:=20749) (v:=20787) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688442880=953272797 :=
  positive_midpoint (a:=21688197120) (b:=21688442880) (c:=21688688640) (lo:=953262360) (mid:=953272797) (hi:=953283109) (u:=10437) (v:=10312) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688320000=953267638 :=
  positive_midpoint (a:=21688197120) (b:=21688320000) (c:=21688442880) (lo:=953262360) (mid:=953267638) (hi:=953272797) (u:=5278) (v:=5159) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688565760=953277999 :=
  positive_midpoint (a:=21688442880) (b:=21688565760) (c:=21688688640) (lo:=953272797) (mid:=953277999) (hi:=953283109) (u:=5202) (v:=5110) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688934400=953293487 :=
  positive_midpoint (a:=21688688640) (b:=21688934400) (c:=21689180160) (lo:=953283109) (mid:=953293487) (hi:=953303896) (u:=10378) (v:=10409) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21688811520=953288375 :=
  positive_midpoint (a:=21688688640) (b:=21688811520) (c:=21688934400) (lo:=953283109) (mid:=953288375) (hi:=953293487) (u:=5266) (v:=5112) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689057280=953298615 :=
  positive_midpoint (a:=21688934400) (b:=21689057280) (c:=21689180160) (lo:=953293487) (mid:=953298615) (hi:=953303896) (u:=5128) (v:=5281) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689480386=953316542 :=
  positive_midpoint (a:=21689180160) (b:=21689480386) (c:=21689794560) (lo:=953303896) (mid:=953316542) (hi:=953329837) (u:=12646) (v:=13295) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689303040=953308992 :=
  positive_midpoint (a:=21689180160) (b:=21689303040) (c:=21689480386) (lo:=953303896) (mid:=953308992) (hi:=953316542) (u:=5096) (v:=7550) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689198129=953304651 :=
  positive_midpoint (a:=21689180160) (b:=21689198129) (c:=21689303040) (lo:=953303896) (mid:=953304651) (hi:=953308992) (u:=755) (v:=4341) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689425920=953314241 :=
  positive_midpoint (a:=21689303040) (b:=21689425920) (c:=21689480386) (lo:=953308992) (mid:=953314241) (hi:=953316542) (u:=5249) (v:=2301) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689574473=953320496 :=
  positive_midpoint (a:=21689480386) (b:=21689574473) (c:=21689794560) (lo:=953316542) (mid:=953320496) (hi:=953329837) (u:=3954) (v:=9341) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689548800=953319431 :=
  positive_midpoint (a:=21689480386) (b:=21689548800) (c:=21689574473) (lo:=953316542) (mid:=953319431) (hi:=953320496) (u:=2889) (v:=1065) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21689671680=953324633 :=
  positive_midpoint (a:=21689574473) (b:=21689671680) (c:=21689794560) (lo:=953320496) (mid:=953324633) (hi:=953329837) (u:=4137) (v:=5204) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank461183FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21683366472:ℕ).primeCounting=953059335 := c130 h0 h1
theorem rank461171FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21683930689:ℕ).primeCounting=953083068 := c136 h0 h1
theorem rank461147FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21685059211:ℕ).primeCounting=953130604 := c146 h0 h1
theorem rank461143FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21685247309:ℕ).primeCounting=953138389 := c148 h0 h1
theorem rank461119FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21686375968:ℕ).primeCounting=953185782 := c159 h0 h1
theorem rank461101FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21687222539:ℕ).primeCounting=953221412 := c167 h0 h1
theorem rank461093FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21687598814:ℕ).primeCounting=953237326 := c171 h0 h1
theorem rank461059FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21689198128:ℕ).primeCounting=953304651 := c185 h0 h1
theorem rank461053FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21689480385:ℕ).primeCounting=953316542 := c188 h0 h1
theorem rank461051FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21689574472:ℕ).primeCounting=953320496 := c190 h0 h1
end ConfirmedCensus21670256640To22173573120
