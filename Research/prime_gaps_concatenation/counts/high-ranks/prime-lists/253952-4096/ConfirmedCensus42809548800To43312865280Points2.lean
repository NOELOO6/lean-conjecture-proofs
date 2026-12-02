module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c160 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828570083=1827657301 :=
  positive_midpoint (a:=42824785920) (b:=42828570083) (c:=42832281600) (lo:=1827502725) (mid:=1827657301) (hi:=1827808604) (u:=154576) (v:=151303) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826629120=1827578002 :=
  positive_midpoint (a:=42824785920) (b:=42826629120) (c:=42828570083) (lo:=1827502725) (mid:=1827578002) (hi:=1827657301) (u:=75277) (v:=79299) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825646080=1827537951 :=
  positive_midpoint (a:=42824785920) (b:=42825646080) (c:=42826629120) (lo:=1827502725) (mid:=1827537951) (hi:=1827578002) (u:=35226) (v:=40051) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825154560=1827517770 :=
  positive_midpoint (a:=42824785920) (b:=42825154560) (c:=42825646080) (lo:=1827502725) (mid:=1827517770) (hi:=1827537951) (u:=15045) (v:=20181) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824908800=1827507657 :=
  positive_midpoint (a:=42824785920) (b:=42824908800) (c:=42825154560) (lo:=1827502725) (mid:=1827507657) (hi:=1827517770) (u:=4932) (v:=10113) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824901824=1827507381 :=
  positive_midpoint (a:=42824785920) (b:=42824901824) (c:=42824908800) (lo:=1827502725) (mid:=1827507381) (hi:=1827507657) (u:=4656) (v:=276) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825031680=1827512656 :=
  positive_midpoint (a:=42824908800) (b:=42825031680) (c:=42825154560) (lo:=1827507657) (mid:=1827512656) (hi:=1827517770) (u:=4999) (v:=5114) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825400320=1827527857 :=
  positive_midpoint (a:=42825154560) (b:=42825400320) (c:=42825646080) (lo:=1827517770) (mid:=1827527857) (hi:=1827537951) (u:=10087) (v:=10094) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825277440=1827522860 :=
  positive_midpoint (a:=42825154560) (b:=42825277440) (c:=42825400320) (lo:=1827517770) (mid:=1827522860) (hi:=1827527857) (u:=5090) (v:=4997) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825523200=1827532883 :=
  positive_midpoint (a:=42825400320) (b:=42825523200) (c:=42825646080) (lo:=1827527857) (mid:=1827532883) (hi:=1827537951) (u:=5026) (v:=5068) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826137600=1827557949 :=
  positive_midpoint (a:=42825646080) (b:=42826137600) (c:=42826629120) (lo:=1827537951) (mid:=1827557949) (hi:=1827578002) (u:=19998) (v:=20053) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825891840=1827547957 :=
  positive_midpoint (a:=42825646080) (b:=42825891840) (c:=42826137600) (lo:=1827537951) (mid:=1827547957) (hi:=1827557949) (u:=10006) (v:=9992) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42825768960=1827542971 :=
  positive_midpoint (a:=42825646080) (b:=42825768960) (c:=42825891840) (lo:=1827537951) (mid:=1827542971) (hi:=1827547957) (u:=5020) (v:=4986) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826014720=1827552930 :=
  positive_midpoint (a:=42825891840) (b:=42826014720) (c:=42826137600) (lo:=1827547957) (mid:=1827552930) (hi:=1827557949) (u:=4973) (v:=5019) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826383360=1827568037 :=
  positive_midpoint (a:=42826137600) (b:=42826383360) (c:=42826629120) (lo:=1827557949) (mid:=1827568037) (hi:=1827578002) (u:=10088) (v:=9965) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826260480=1827563008 :=
  positive_midpoint (a:=42826137600) (b:=42826260480) (c:=42826383360) (lo:=1827557949) (mid:=1827563008) (hi:=1827568037) (u:=5059) (v:=5029) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826506240=1827573041 :=
  positive_midpoint (a:=42826383360) (b:=42826506240) (c:=42826629120) (lo:=1827568037) (mid:=1827573041) (hi:=1827578002) (u:=5004) (v:=4961) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827612160=1827618036 :=
  positive_midpoint (a:=42826629120) (b:=42827612160) (c:=42828570083) (lo:=1827578002) (mid:=1827618036) (hi:=1827657301) (u:=40034) (v:=39265) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827120640=1827597990 :=
  positive_midpoint (a:=42826629120) (b:=42827120640) (c:=42827612160) (lo:=1827578002) (mid:=1827597990) (hi:=1827618036) (u:=19988) (v:=20046) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826874880=1827588075 :=
  positive_midpoint (a:=42826629120) (b:=42826874880) (c:=42827120640) (lo:=1827578002) (mid:=1827588075) (hi:=1827597990) (u:=10073) (v:=9915) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826752000=1827583044 :=
  positive_midpoint (a:=42826629120) (b:=42826752000) (c:=42826874880) (lo:=1827578002) (mid:=1827583044) (hi:=1827588075) (u:=5042) (v:=5031) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42826997760=1827593029 :=
  positive_midpoint (a:=42826874880) (b:=42826997760) (c:=42827120640) (lo:=1827588075) (mid:=1827593029) (hi:=1827597990) (u:=4954) (v:=4961) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827366400=1827608037 :=
  positive_midpoint (a:=42827120640) (b:=42827366400) (c:=42827612160) (lo:=1827597990) (mid:=1827608037) (hi:=1827618036) (u:=10047) (v:=9999) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827243520=1827603037 :=
  positive_midpoint (a:=42827120640) (b:=42827243520) (c:=42827366400) (lo:=1827597990) (mid:=1827603037) (hi:=1827608037) (u:=5047) (v:=5000) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827489280=1827613020 :=
  positive_midpoint (a:=42827366400) (b:=42827489280) (c:=42827612160) (lo:=1827608037) (mid:=1827613020) (hi:=1827618036) (u:=4983) (v:=5016) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828103680=1827638095 :=
  positive_midpoint (a:=42827612160) (b:=42828103680) (c:=42828570083) (lo:=1827618036) (mid:=1827638095) (hi:=1827657301) (u:=20059) (v:=19206) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827857920=1827628081 :=
  positive_midpoint (a:=42827612160) (b:=42827857920) (c:=42828103680) (lo:=1827618036) (mid:=1827628081) (hi:=1827638095) (u:=10045) (v:=10014) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827735040=1827623070 :=
  positive_midpoint (a:=42827612160) (b:=42827735040) (c:=42827857920) (lo:=1827618036) (mid:=1827623070) (hi:=1827628081) (u:=5034) (v:=5011) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42827980800=1827633082 :=
  positive_midpoint (a:=42827857920) (b:=42827980800) (c:=42828103680) (lo:=1827628081) (mid:=1827633082) (hi:=1827638095) (u:=5001) (v:=5013) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828349440=1827648199 :=
  positive_midpoint (a:=42828103680) (b:=42828349440) (c:=42828570083) (lo:=1827638095) (mid:=1827648199) (hi:=1827657301) (u:=10104) (v:=9102) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828226560=1827643129 :=
  positive_midpoint (a:=42828103680) (b:=42828226560) (c:=42828349440) (lo:=1827638095) (mid:=1827643129) (hi:=1827648199) (u:=5034) (v:=5070) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828472320=1827653229 :=
  positive_midpoint (a:=42828349440) (b:=42828472320) (c:=42828570083) (lo:=1827648199) (mid:=1827653229) (hi:=1827657301) (u:=5030) (v:=4072) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830438400=1827733640 :=
  positive_midpoint (a:=42828570083) (b:=42830438400) (c:=42832281600) (lo:=1827657301) (mid:=1827733640) (hi:=1827808604) (u:=76339) (v:=74964) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829455360=1827693520 :=
  positive_midpoint (a:=42828570083) (b:=42829455360) (c:=42830438400) (lo:=1827657301) (mid:=1827693520) (hi:=1827733640) (u:=36219) (v:=40120) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828963840=1827673412 :=
  positive_midpoint (a:=42828570083) (b:=42828963840) (c:=42829455360) (lo:=1827657301) (mid:=1827673412) (hi:=1827693520) (u:=16111) (v:=20108) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828718080=1827663340 :=
  positive_midpoint (a:=42828570083) (b:=42828718080) (c:=42828963840) (lo:=1827657301) (mid:=1827663340) (hi:=1827673412) (u:=6039) (v:=10072) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828595200=1827658347 :=
  positive_midpoint (a:=42828570083) (b:=42828595200) (c:=42828718080) (lo:=1827657301) (mid:=1827658347) (hi:=1827663340) (u:=1046) (v:=4993) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42828840960=1827668373 :=
  positive_midpoint (a:=42828718080) (b:=42828840960) (c:=42828963840) (lo:=1827663340) (mid:=1827668373) (hi:=1827673412) (u:=5033) (v:=5039) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829209600=1827683468 :=
  positive_midpoint (a:=42828963840) (b:=42829209600) (c:=42829455360) (lo:=1827673412) (mid:=1827683468) (hi:=1827693520) (u:=10056) (v:=10052) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829086720=1827678465 :=
  positive_midpoint (a:=42828963840) (b:=42829086720) (c:=42829209600) (lo:=1827673412) (mid:=1827678465) (hi:=1827683468) (u:=5053) (v:=5003) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829332480=1827688479 :=
  positive_midpoint (a:=42829209600) (b:=42829332480) (c:=42829455360) (lo:=1827683468) (mid:=1827688479) (hi:=1827693520) (u:=5011) (v:=5041) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829946880=1827713485 :=
  positive_midpoint (a:=42829455360) (b:=42829946880) (c:=42830438400) (lo:=1827693520) (mid:=1827713485) (hi:=1827733640) (u:=19965) (v:=20155) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829701120=1827703457 :=
  positive_midpoint (a:=42829455360) (b:=42829701120) (c:=42829946880) (lo:=1827693520) (mid:=1827703457) (hi:=1827713485) (u:=9937) (v:=10028) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829578240=1827698498 :=
  positive_midpoint (a:=42829455360) (b:=42829578240) (c:=42829701120) (lo:=1827693520) (mid:=1827698498) (hi:=1827703457) (u:=4978) (v:=4959) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42829824000=1827708531 :=
  positive_midpoint (a:=42829701120) (b:=42829824000) (c:=42829946880) (lo:=1827703457) (mid:=1827708531) (hi:=1827713485) (u:=5074) (v:=4954) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830192640=1827723470 :=
  positive_midpoint (a:=42829946880) (b:=42830192640) (c:=42830438400) (lo:=1827713485) (mid:=1827723470) (hi:=1827733640) (u:=9985) (v:=10170) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830069760=1827718450 :=
  positive_midpoint (a:=42829946880) (b:=42830069760) (c:=42830192640) (lo:=1827713485) (mid:=1827718450) (hi:=1827723470) (u:=4965) (v:=5020) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830315520=1827728625 :=
  positive_midpoint (a:=42830192640) (b:=42830315520) (c:=42830438400) (lo:=1827723470) (mid:=1827728625) (hi:=1827733640) (u:=5155) (v:=5015) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831298560=1827768660 :=
  positive_midpoint (a:=42830438400) (b:=42831298560) (c:=42832281600) (lo:=1827733640) (mid:=1827768660) (hi:=1827808604) (u:=35020) (v:=39944) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830807040=1827748746 :=
  positive_midpoint (a:=42830438400) (b:=42830807040) (c:=42831298560) (lo:=1827733640) (mid:=1827748746) (hi:=1827768660) (u:=15106) (v:=19914) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830684160=1827743752 :=
  positive_midpoint (a:=42830438400) (b:=42830684160) (c:=42830807040) (lo:=1827733640) (mid:=1827743752) (hi:=1827748746) (u:=10112) (v:=4994) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830561280=1827738663 :=
  positive_midpoint (a:=42830438400) (b:=42830561280) (c:=42830684160) (lo:=1827733640) (mid:=1827738663) (hi:=1827743752) (u:=5023) (v:=5089) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830771340=1827747255 :=
  positive_midpoint (a:=42830684160) (b:=42830771340) (c:=42830807040) (lo:=1827743752) (mid:=1827747255) (hi:=1827748746) (u:=3503) (v:=1491) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831052800=1827758809 :=
  positive_midpoint (a:=42830807040) (b:=42831052800) (c:=42831298560) (lo:=1827748746) (mid:=1827758809) (hi:=1827768660) (u:=10063) (v:=9851) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42830929920=1827753740 :=
  positive_midpoint (a:=42830807040) (b:=42830929920) (c:=42831052800) (lo:=1827748746) (mid:=1827753740) (hi:=1827758809) (u:=4994) (v:=5069) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831175680=1827763727 :=
  positive_midpoint (a:=42831052800) (b:=42831175680) (c:=42831298560) (lo:=1827758809) (mid:=1827763727) (hi:=1827768660) (u:=4918) (v:=4933) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831790080=1827788665 :=
  positive_midpoint (a:=42831298560) (b:=42831790080) (c:=42832281600) (lo:=1827768660) (mid:=1827788665) (hi:=1827808604) (u:=20005) (v:=19939) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831544320=1827778661 :=
  positive_midpoint (a:=42831298560) (b:=42831544320) (c:=42831790080) (lo:=1827768660) (mid:=1827778661) (hi:=1827788665) (u:=10001) (v:=10004) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831421440=1827773618 :=
  positive_midpoint (a:=42831298560) (b:=42831421440) (c:=42831544320) (lo:=1827768660) (mid:=1827773618) (hi:=1827778661) (u:=4958) (v:=5043) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831667200=1827783631 :=
  positive_midpoint (a:=42831544320) (b:=42831667200) (c:=42831790080) (lo:=1827778661) (mid:=1827783631) (hi:=1827788665) (u:=4970) (v:=5034) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832035840=1827798739 :=
  positive_midpoint (a:=42831790080) (b:=42832035840) (c:=42832281600) (lo:=1827788665) (mid:=1827798739) (hi:=1827808604) (u:=10074) (v:=9865) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42831912960=1827793682 :=
  positive_midpoint (a:=42831790080) (b:=42831912960) (c:=42832035840) (lo:=1827788665) (mid:=1827793682) (hi:=1827798739) (u:=5017) (v:=5057) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832158720=1827803728 :=
  positive_midpoint (a:=42832035840) (b:=42832158720) (c:=42832281600) (lo:=1827798739) (mid:=1827803728) (hi:=1827808604) (u:=4989) (v:=4876) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank233509FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42824901823:ℕ).primeCounting=1827507381 := c129 h0 h1
theorem rank233489FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42828570082:ℕ).primeCounting=1827657301 := c160 h0 h1
theorem rank233477FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42830771339:ℕ).primeCounting=1827747255 := c179 h0 h1
end ConfirmedCensus42809548800To43312865280
