module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Boundaries
import ConfirmedCensus40796282880To41299599360Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem c160 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814960640=1745325825 :=
  positive_midpoint (a:=40811274240) (b:=40814960640) (c:=40818769920) (lo:=1745175104) (mid:=1745325825) (hi:=1745481750) (u:=150721) (v:=155925) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812994560=1745245434 :=
  positive_midpoint (a:=40811274240) (b:=40812994560) (c:=40814960640) (lo:=1745175104) (mid:=1745245434) (hi:=1745325825) (u:=70330) (v:=80391) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812134400=1745210239 :=
  positive_midpoint (a:=40811274240) (b:=40812134400) (c:=40812994560) (lo:=1745175104) (mid:=1745210239) (hi:=1745245434) (u:=35135) (v:=35195) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811642880=1745190229 :=
  positive_midpoint (a:=40811274240) (b:=40811642880) (c:=40812134400) (lo:=1745175104) (mid:=1745190229) (hi:=1745210239) (u:=15125) (v:=20010) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811495783=1745184212 :=
  positive_midpoint (a:=40811274240) (b:=40811495783) (c:=40811642880) (lo:=1745175104) (mid:=1745184212) (hi:=1745190229) (u:=9108) (v:=6017) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811397120=1745180164 :=
  positive_midpoint (a:=40811274240) (b:=40811397120) (c:=40811495783) (lo:=1745175104) (mid:=1745180164) (hi:=1745184212) (u:=5060) (v:=4048) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811520000=1745185189 :=
  positive_midpoint (a:=40811495783) (b:=40811520000) (c:=40811642880) (lo:=1745184212) (mid:=1745185189) (hi:=1745190229) (u:=977) (v:=5040) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811888640=1745200214 :=
  positive_midpoint (a:=40811642880) (b:=40811888640) (c:=40812134400) (lo:=1745190229) (mid:=1745200214) (hi:=1745210239) (u:=9985) (v:=10025) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811765760=1745195164 :=
  positive_midpoint (a:=40811642880) (b:=40811765760) (c:=40811888640) (lo:=1745190229) (mid:=1745195164) (hi:=1745200214) (u:=4935) (v:=5050) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812011520=1745205211 :=
  positive_midpoint (a:=40811888640) (b:=40812011520) (c:=40812134400) (lo:=1745200214) (mid:=1745205211) (hi:=1745210239) (u:=4997) (v:=5028) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812503040=1745225376 :=
  positive_midpoint (a:=40812134400) (b:=40812503040) (c:=40812994560) (lo:=1745210239) (mid:=1745225376) (hi:=1745245434) (u:=15137) (v:=20058) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812380160=1745220329 :=
  positive_midpoint (a:=40812134400) (b:=40812380160) (c:=40812503040) (lo:=1745210239) (mid:=1745220329) (hi:=1745225376) (u:=10090) (v:=5047) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812257280=1745215299 :=
  positive_midpoint (a:=40812134400) (b:=40812257280) (c:=40812380160) (lo:=1745210239) (mid:=1745215299) (hi:=1745220329) (u:=5060) (v:=5030) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812495154=1745225065 :=
  positive_midpoint (a:=40812380160) (b:=40812495154) (c:=40812503040) (lo:=1745220329) (mid:=1745225065) (hi:=1745225376) (u:=4736) (v:=311) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812748800=1745235419 :=
  positive_midpoint (a:=40812503040) (b:=40812748800) (c:=40812994560) (lo:=1745225376) (mid:=1745235419) (hi:=1745245434) (u:=10043) (v:=10015) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812625920=1745230440 :=
  positive_midpoint (a:=40812503040) (b:=40812625920) (c:=40812748800) (lo:=1745225376) (mid:=1745230440) (hi:=1745235419) (u:=5064) (v:=4979) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40812871680=1745240376 :=
  positive_midpoint (a:=40812748800) (b:=40812871680) (c:=40812994560) (lo:=1745235419) (mid:=1745240376) (hi:=1745245434) (u:=4957) (v:=5058) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813977600=1745285598 :=
  positive_midpoint (a:=40812994560) (b:=40813977600) (c:=40814960640) (lo:=1745245434) (mid:=1745285598) (hi:=1745325825) (u:=40164) (v:=40227) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813486080=1745265488 :=
  positive_midpoint (a:=40812994560) (b:=40813486080) (c:=40813977600) (lo:=1745245434) (mid:=1745265488) (hi:=1745285598) (u:=20054) (v:=20110) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813240320=1745255512 :=
  positive_midpoint (a:=40812994560) (b:=40813240320) (c:=40813486080) (lo:=1745245434) (mid:=1745255512) (hi:=1745265488) (u:=10078) (v:=9976) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813117440=1745250448 :=
  positive_midpoint (a:=40812994560) (b:=40813117440) (c:=40813240320) (lo:=1745245434) (mid:=1745250448) (hi:=1745255512) (u:=5014) (v:=5064) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813363200=1745260545 :=
  positive_midpoint (a:=40813240320) (b:=40813363200) (c:=40813486080) (lo:=1745255512) (mid:=1745260545) (hi:=1745265488) (u:=5033) (v:=4943) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813731840=1745275589 :=
  positive_midpoint (a:=40813486080) (b:=40813731840) (c:=40813977600) (lo:=1745265488) (mid:=1745275589) (hi:=1745285598) (u:=10101) (v:=10009) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813608960=1745270546 :=
  positive_midpoint (a:=40813486080) (b:=40813608960) (c:=40813731840) (lo:=1745265488) (mid:=1745270546) (hi:=1745275589) (u:=5058) (v:=5043) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40813854720=1745280633 :=
  positive_midpoint (a:=40813731840) (b:=40813854720) (c:=40813977600) (lo:=1745275589) (mid:=1745280633) (hi:=1745285598) (u:=5044) (v:=4965) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814469120=1745305678 :=
  positive_midpoint (a:=40813977600) (b:=40814469120) (c:=40814960640) (lo:=1745285598) (mid:=1745305678) (hi:=1745325825) (u:=20080) (v:=20147) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814223360=1745295657 :=
  positive_midpoint (a:=40813977600) (b:=40814223360) (c:=40814469120) (lo:=1745285598) (mid:=1745295657) (hi:=1745305678) (u:=10059) (v:=10021) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814100480=1745290719 :=
  positive_midpoint (a:=40813977600) (b:=40814100480) (c:=40814223360) (lo:=1745285598) (mid:=1745290719) (hi:=1745295657) (u:=5121) (v:=4938) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814346240=1745300677 :=
  positive_midpoint (a:=40814223360) (b:=40814346240) (c:=40814469120) (lo:=1745295657) (mid:=1745300677) (hi:=1745305678) (u:=5020) (v:=5001) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814714880=1745315712 :=
  positive_midpoint (a:=40814469120) (b:=40814714880) (c:=40814960640) (lo:=1745305678) (mid:=1745315712) (hi:=1745325825) (u:=10034) (v:=10113) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814592000=1745310754 :=
  positive_midpoint (a:=40814469120) (b:=40814592000) (c:=40814714880) (lo:=1745305678) (mid:=1745310754) (hi:=1745315712) (u:=5076) (v:=4958) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40814837760=1745320721 :=
  positive_midpoint (a:=40814714880) (b:=40814837760) (c:=40814960640) (lo:=1745315712) (mid:=1745320721) (hi:=1745325825) (u:=5009) (v:=5104) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816826329=1745402237 :=
  positive_midpoint (a:=40814960640) (b:=40816826329) (c:=40818769920) (lo:=1745325825) (mid:=1745402237) (hi:=1745481750) (u:=76412) (v:=79513) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815943680=1745366034 :=
  positive_midpoint (a:=40814960640) (b:=40815943680) (c:=40816826329) (lo:=1745325825) (mid:=1745366034) (hi:=1745402237) (u:=40209) (v:=36203) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815452160=1745345784 :=
  positive_midpoint (a:=40814960640) (b:=40815452160) (c:=40815943680) (lo:=1745325825) (mid:=1745345784) (hi:=1745366034) (u:=19959) (v:=20250) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815206400=1745335800 :=
  positive_midpoint (a:=40814960640) (b:=40815206400) (c:=40815452160) (lo:=1745325825) (mid:=1745335800) (hi:=1745345784) (u:=9975) (v:=9984) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815083520=1745330817 :=
  positive_midpoint (a:=40814960640) (b:=40815083520) (c:=40815206400) (lo:=1745325825) (mid:=1745330817) (hi:=1745335800) (u:=4992) (v:=4983) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815329280=1745340744 :=
  positive_midpoint (a:=40815206400) (b:=40815329280) (c:=40815452160) (lo:=1745335800) (mid:=1745340744) (hi:=1745345784) (u:=4944) (v:=5040) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815697920=1745355896 :=
  positive_midpoint (a:=40815452160) (b:=40815697920) (c:=40815943680) (lo:=1745345784) (mid:=1745355896) (hi:=1745366034) (u:=10112) (v:=10138) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815575040=1745350827 :=
  positive_midpoint (a:=40815452160) (b:=40815575040) (c:=40815697920) (lo:=1745345784) (mid:=1745350827) (hi:=1745355896) (u:=5043) (v:=5069) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40815820800=1745360973 :=
  positive_midpoint (a:=40815697920) (b:=40815820800) (c:=40815943680) (lo:=1745355896) (mid:=1745360973) (hi:=1745366034) (u:=5077) (v:=5061) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816435200=1745386202 :=
  positive_midpoint (a:=40815943680) (b:=40816435200) (c:=40816826329) (lo:=1745366034) (mid:=1745386202) (hi:=1745402237) (u:=20168) (v:=16035) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816189440=1745376082 :=
  positive_midpoint (a:=40815943680) (b:=40816189440) (c:=40816435200) (lo:=1745366034) (mid:=1745376082) (hi:=1745386202) (u:=10048) (v:=10120) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816066560=1745371096 :=
  positive_midpoint (a:=40815943680) (b:=40816066560) (c:=40816189440) (lo:=1745366034) (mid:=1745371096) (hi:=1745376082) (u:=5062) (v:=4986) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816312320=1745381167 :=
  positive_midpoint (a:=40816189440) (b:=40816312320) (c:=40816435200) (lo:=1745376082) (mid:=1745381167) (hi:=1745386202) (u:=5085) (v:=5035) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816680960=1745396224 :=
  positive_midpoint (a:=40816435200) (b:=40816680960) (c:=40816826329) (lo:=1745386202) (mid:=1745396224) (hi:=1745402237) (u:=10022) (v:=6013) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816558080=1745391164 :=
  positive_midpoint (a:=40816435200) (b:=40816558080) (c:=40816680960) (lo:=1745386202) (mid:=1745391164) (hi:=1745396224) (u:=4962) (v:=5060) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816803840=1745401286 :=
  positive_midpoint (a:=40816680960) (b:=40816803840) (c:=40816826329) (lo:=1745396224) (mid:=1745401286) (hi:=1745402237) (u:=5062) (v:=951) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817786880=1745441632 :=
  positive_midpoint (a:=40816826329) (b:=40817786880) (c:=40818769920) (lo:=1745402237) (mid:=1745441632) (hi:=1745481750) (u:=39395) (v:=40118) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817295360=1745421513 :=
  positive_midpoint (a:=40816826329) (b:=40817295360) (c:=40817786880) (lo:=1745402237) (mid:=1745421513) (hi:=1745441632) (u:=19276) (v:=20119) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817049600=1745411438 :=
  positive_midpoint (a:=40816826329) (b:=40817049600) (c:=40817295360) (lo:=1745402237) (mid:=1745411438) (hi:=1745421513) (u:=9201) (v:=10075) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40816926720=1745406292 :=
  positive_midpoint (a:=40816826329) (b:=40816926720) (c:=40817049600) (lo:=1745402237) (mid:=1745406292) (hi:=1745411438) (u:=4055) (v:=5146) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817172480=1745416578 :=
  positive_midpoint (a:=40817049600) (b:=40817172480) (c:=40817295360) (lo:=1745411438) (mid:=1745416578) (hi:=1745421513) (u:=5140) (v:=4935) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817541120=1745431599 :=
  positive_midpoint (a:=40817295360) (b:=40817541120) (c:=40817786880) (lo:=1745421513) (mid:=1745431599) (hi:=1745441632) (u:=10086) (v:=10033) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817418240=1745426555 :=
  positive_midpoint (a:=40817295360) (b:=40817418240) (c:=40817541120) (lo:=1745421513) (mid:=1745426555) (hi:=1745431599) (u:=5042) (v:=5044) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817664000=1745436621 :=
  positive_midpoint (a:=40817541120) (b:=40817664000) (c:=40817786880) (lo:=1745431599) (mid:=1745436621) (hi:=1745441632) (u:=5022) (v:=5011) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818278400=1745461645 :=
  positive_midpoint (a:=40817786880) (b:=40818278400) (c:=40818769920) (lo:=1745441632) (mid:=1745461645) (hi:=1745481750) (u:=20013) (v:=20105) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818032640=1745451749 :=
  positive_midpoint (a:=40817786880) (b:=40818032640) (c:=40818278400) (lo:=1745441632) (mid:=1745451749) (hi:=1745461645) (u:=10117) (v:=9896) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40817909760=1745446673 :=
  positive_midpoint (a:=40817786880) (b:=40817909760) (c:=40818032640) (lo:=1745441632) (mid:=1745446673) (hi:=1745451749) (u:=5041) (v:=5076) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818155520=1745456654 :=
  positive_midpoint (a:=40818032640) (b:=40818155520) (c:=40818278400) (lo:=1745451749) (mid:=1745456654) (hi:=1745461645) (u:=4905) (v:=4991) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818524160=1745471722 :=
  positive_midpoint (a:=40818278400) (b:=40818524160) (c:=40818769920) (lo:=1745461645) (mid:=1745471722) (hi:=1745481750) (u:=10077) (v:=10028) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818401280=1745466678 :=
  positive_midpoint (a:=40818278400) (b:=40818401280) (c:=40818524160) (lo:=1745461645) (mid:=1745466678) (hi:=1745471722) (u:=5033) (v:=5044) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818647040=1745476754 :=
  positive_midpoint (a:=40818524160) (b:=40818647040) (c:=40818769920) (lo:=1745471722) (mid:=1745476754) (hi:=1745481750) (u:=5032) (v:=4996) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank245029FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40811495782:ℕ).primeCounting=1745184212 := c130 h0 h1
theorem rank245023FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40812495153:ℕ).primeCounting=1745225065 := c139 h0 h1
theorem rank244997FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40816826328:ℕ).primeCounting=1745402237 := c176 h0 h1
end ConfirmedCensus40796282880To41299599360
