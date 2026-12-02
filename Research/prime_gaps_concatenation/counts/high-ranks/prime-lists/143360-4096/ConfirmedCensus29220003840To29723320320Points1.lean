module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c96 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230694400=1268101043 :=
  positive_midpoint (a:=29227130880) (b:=29230694400) (c:=29234135040) (lo:=1267952947) (mid:=1268101043) (hi:=1268243737) (u:=148096) (v:=142694) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228851200=1268024304 :=
  positive_midpoint (a:=29227130880) (b:=29228851200) (c:=29230694400) (lo:=1267952947) (mid:=1268024304) (hi:=1268101043) (u:=71357) (v:=76739) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227991040=1267988675 :=
  positive_midpoint (a:=29227130880) (b:=29227991040) (c:=29228851200) (lo:=1267952947) (mid:=1267988675) (hi:=1268024304) (u:=35728) (v:=35629) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227545208=1267970118 :=
  positive_midpoint (a:=29227130880) (b:=29227545208) (c:=29227991040) (lo:=1267952947) (mid:=1267970118) (hi:=1267988675) (u:=17171) (v:=18557) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227376640=1267963144 :=
  positive_midpoint (a:=29227130880) (b:=29227376640) (c:=29227545208) (lo:=1267952947) (mid:=1267963144) (hi:=1267970118) (u:=10197) (v:=6974) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227253760=1267958072 :=
  positive_midpoint (a:=29227130880) (b:=29227253760) (c:=29227376640) (lo:=1267952947) (mid:=1267958072) (hi:=1267963144) (u:=5125) (v:=5072) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227499520=1267968247 :=
  positive_midpoint (a:=29227376640) (b:=29227499520) (c:=29227545208) (lo:=1267963144) (mid:=1267968247) (hi:=1267970118) (u:=5103) (v:=1871) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227745280=1267978494 :=
  positive_midpoint (a:=29227545208) (b:=29227745280) (c:=29227991040) (lo:=1267970118) (mid:=1267978494) (hi:=1267988675) (u:=8376) (v:=10181) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227622400=1267973330 :=
  positive_midpoint (a:=29227545208) (b:=29227622400) (c:=29227745280) (lo:=1267970118) (mid:=1267973330) (hi:=1267978494) (u:=3212) (v:=5164) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227868160=1267983544 :=
  positive_midpoint (a:=29227745280) (b:=29227868160) (c:=29227991040) (lo:=1267978494) (mid:=1267983544) (hi:=1267988675) (u:=5050) (v:=5131) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228482560=1268009040 :=
  positive_midpoint (a:=29227991040) (b:=29228482560) (c:=29228851200) (lo:=1267988675) (mid:=1268009040) (hi:=1268024304) (u:=20365) (v:=15264) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228236800=1267998849 :=
  positive_midpoint (a:=29227991040) (b:=29228236800) (c:=29228482560) (lo:=1267988675) (mid:=1267998849) (hi:=1268009040) (u:=10174) (v:=10191) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228113920=1267993719 :=
  positive_midpoint (a:=29227991040) (b:=29228113920) (c:=29228236800) (lo:=1267988675) (mid:=1267993719) (hi:=1267998849) (u:=5044) (v:=5130) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228359680=1268003990 :=
  positive_midpoint (a:=29228236800) (b:=29228359680) (c:=29228482560) (lo:=1267998849) (mid:=1268003990) (hi:=1268009040) (u:=5141) (v:=5050) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228605440=1268014098 :=
  positive_midpoint (a:=29228482560) (b:=29228605440) (c:=29228851200) (lo:=1268009040) (mid:=1268014098) (hi:=1268024304) (u:=5058) (v:=10206) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228570343=1268012682 :=
  positive_midpoint (a:=29228482560) (b:=29228570343) (c:=29228605440) (lo:=1268009040) (mid:=1268012682) (hi:=1268014098) (u:=3642) (v:=1416) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228728320=1268019204 :=
  positive_midpoint (a:=29228605440) (b:=29228728320) (c:=29228851200) (lo:=1268014098) (mid:=1268019204) (hi:=1268024304) (u:=5106) (v:=5100) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229834240=1268065322 :=
  positive_midpoint (a:=29228851200) (b:=29229834240) (c:=29230694400) (lo:=1268024304) (mid:=1268065322) (hi:=1268101043) (u:=41018) (v:=35721) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229342720=1268044775 :=
  positive_midpoint (a:=29228851200) (b:=29229342720) (c:=29229834240) (lo:=1268024304) (mid:=1268044775) (hi:=1268065322) (u:=20471) (v:=20547) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229096960=1268034574 :=
  positive_midpoint (a:=29228851200) (b:=29229096960) (c:=29229342720) (lo:=1268024304) (mid:=1268034574) (hi:=1268044775) (u:=10270) (v:=10201) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29228974080=1268029483 :=
  positive_midpoint (a:=29228851200) (b:=29228974080) (c:=29229096960) (lo:=1268024304) (mid:=1268029483) (hi:=1268034574) (u:=5179) (v:=5091) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229219840=1268039678 :=
  positive_midpoint (a:=29229096960) (b:=29229219840) (c:=29229342720) (lo:=1268034574) (mid:=1268039678) (hi:=1268044775) (u:=5104) (v:=5097) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229588480=1268055049 :=
  positive_midpoint (a:=29229342720) (b:=29229588480) (c:=29229834240) (lo:=1268044775) (mid:=1268055049) (hi:=1268065322) (u:=10274) (v:=10273) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229465600=1268049902 :=
  positive_midpoint (a:=29229342720) (b:=29229465600) (c:=29229588480) (lo:=1268044775) (mid:=1268049902) (hi:=1268055049) (u:=5127) (v:=5147) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229711360=1268060200 :=
  positive_midpoint (a:=29229588480) (b:=29229711360) (c:=29229834240) (lo:=1268055049) (mid:=1268060200) (hi:=1268065322) (u:=5151) (v:=5122) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230325760=1268085761 :=
  positive_midpoint (a:=29229834240) (b:=29230325760) (c:=29230694400) (lo:=1268065322) (mid:=1268085761) (hi:=1268101043) (u:=20439) (v:=15282) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230080000=1268075557 :=
  positive_midpoint (a:=29229834240) (b:=29230080000) (c:=29230325760) (lo:=1268065322) (mid:=1268075557) (hi:=1268085761) (u:=10235) (v:=10204) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29229957120=1268070408 :=
  positive_midpoint (a:=29229834240) (b:=29229957120) (c:=29230080000) (lo:=1268065322) (mid:=1268070408) (hi:=1268075557) (u:=5086) (v:=5149) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230202880=1268080599 :=
  positive_midpoint (a:=29230080000) (b:=29230202880) (c:=29230325760) (lo:=1268075557) (mid:=1268080599) (hi:=1268085761) (u:=5042) (v:=5162) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230571520=1268095915 :=
  positive_midpoint (a:=29230325760) (b:=29230571520) (c:=29230694400) (lo:=1268085761) (mid:=1268095915) (hi:=1268101043) (u:=10154) (v:=5128) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230448640=1268090854 :=
  positive_midpoint (a:=29230325760) (b:=29230448640) (c:=29230571520) (lo:=1268085761) (mid:=1268090854) (hi:=1268095915) (u:=5093) (v:=5061) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230620830=1268097965 :=
  positive_midpoint (a:=29230571520) (b:=29230620830) (c:=29230694400) (lo:=1268095915) (mid:=1268097965) (hi:=1268101043) (u:=2050) (v:=3078) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232537600=1268177375 :=
  positive_midpoint (a:=29230694400) (b:=29232537600) (c:=29234135040) (lo:=1268101043) (mid:=1268177375) (hi:=1268243737) (u:=76332) (v:=66362) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231554560=1268136779 :=
  positive_midpoint (a:=29230694400) (b:=29231554560) (c:=29232537600) (lo:=1268101043) (mid:=1268136779) (hi:=1268177375) (u:=35736) (v:=40596) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231133496=1268119443 :=
  positive_midpoint (a:=29230694400) (b:=29231133496) (c:=29231554560) (lo:=1268101043) (mid:=1268119443) (hi:=1268136779) (u:=18400) (v:=17336) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230940160=1268111341 :=
  positive_midpoint (a:=29230694400) (b:=29230940160) (c:=29231133496) (lo:=1268101043) (mid:=1268111341) (hi:=1268119443) (u:=10298) (v:=8102) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29230817280=1268106260 :=
  positive_midpoint (a:=29230694400) (b:=29230817280) (c:=29230940160) (lo:=1268101043) (mid:=1268106260) (hi:=1268111341) (u:=5217) (v:=5081) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231063040=1268116440 :=
  positive_midpoint (a:=29230940160) (b:=29231063040) (c:=29231133496) (lo:=1268111341) (mid:=1268116440) (hi:=1268119443) (u:=5099) (v:=3003) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231308800=1268126598 :=
  positive_midpoint (a:=29231133496) (b:=29231308800) (c:=29231554560) (lo:=1268119443) (mid:=1268126598) (hi:=1268136779) (u:=7155) (v:=10181) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231185920=1268121613 :=
  positive_midpoint (a:=29231133496) (b:=29231185920) (c:=29231308800) (lo:=1268119443) (mid:=1268121613) (hi:=1268126598) (u:=2170) (v:=4985) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231431680=1268131694 :=
  positive_midpoint (a:=29231308800) (b:=29231431680) (c:=29231554560) (lo:=1268126598) (mid:=1268131694) (hi:=1268136779) (u:=5096) (v:=5085) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232046080=1268157032 :=
  positive_midpoint (a:=29231554560) (b:=29232046080) (c:=29232537600) (lo:=1268136779) (mid:=1268157032) (hi:=1268177375) (u:=20253) (v:=20343) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231800320=1268146962 :=
  positive_midpoint (a:=29231554560) (b:=29231800320) (c:=29232046080) (lo:=1268136779) (mid:=1268146962) (hi:=1268157032) (u:=10183) (v:=10070) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231677440=1268141845 :=
  positive_midpoint (a:=29231554560) (b:=29231677440) (c:=29231800320) (lo:=1268136779) (mid:=1268141845) (hi:=1268146962) (u:=5066) (v:=5117) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29231923200=1268151945 :=
  positive_midpoint (a:=29231800320) (b:=29231923200) (c:=29232046080) (lo:=1268146962) (mid:=1268151945) (hi:=1268157032) (u:=4983) (v:=5087) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232291840=1268167110 :=
  positive_midpoint (a:=29232046080) (b:=29232291840) (c:=29232537600) (lo:=1268157032) (mid:=1268167110) (hi:=1268177375) (u:=10078) (v:=10265) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232168960=1268162120 :=
  positive_midpoint (a:=29232046080) (b:=29232168960) (c:=29232291840) (lo:=1268157032) (mid:=1268162120) (hi:=1268167110) (u:=5088) (v:=4990) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232414720=1268172261 :=
  positive_midpoint (a:=29232291840) (b:=29232414720) (c:=29232537600) (lo:=1268167110) (mid:=1268172261) (hi:=1268177375) (u:=5151) (v:=5114) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233397760=1268213143 :=
  positive_midpoint (a:=29232537600) (b:=29233397760) (c:=29234135040) (lo:=1268177375) (mid:=1268213143) (hi:=1268243737) (u:=35768) (v:=30594) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233029120=1268197702 :=
  positive_midpoint (a:=29232537600) (b:=29233029120) (c:=29233397760) (lo:=1268177375) (mid:=1268197702) (hi:=1268213143) (u:=20327) (v:=15441) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232783360=1268187563 :=
  positive_midpoint (a:=29232537600) (b:=29232783360) (c:=29233029120) (lo:=1268177375) (mid:=1268187563) (hi:=1268197702) (u:=10188) (v:=10139) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232660480=1268182424 :=
  positive_midpoint (a:=29232537600) (b:=29232660480) (c:=29232783360) (lo:=1268177375) (mid:=1268182424) (hi:=1268187563) (u:=5049) (v:=5139) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29232906240=1268192699 :=
  positive_midpoint (a:=29232783360) (b:=29232906240) (c:=29233029120) (lo:=1268187563) (mid:=1268192699) (hi:=1268197702) (u:=5136) (v:=5003) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233184342=1268204229 :=
  positive_midpoint (a:=29233029120) (b:=29233184342) (c:=29233397760) (lo:=1268197702) (mid:=1268204229) (hi:=1268213143) (u:=6527) (v:=8914) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233152000=1268202870 :=
  positive_midpoint (a:=29233029120) (b:=29233152000) (c:=29233184342) (lo:=1268197702) (mid:=1268202870) (hi:=1268204229) (u:=5168) (v:=1359) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233274880=1268208017 :=
  positive_midpoint (a:=29233184342) (b:=29233274880) (c:=29233397760) (lo:=1268204229) (mid:=1268208017) (hi:=1268213143) (u:=3788) (v:=5126) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233697098=1268225614 :=
  positive_midpoint (a:=29233397760) (b:=29233697098) (c:=29234135040) (lo:=1268213143) (mid:=1268225614) (hi:=1268243737) (u:=12471) (v:=18123) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233526178=1268218464 :=
  positive_midpoint (a:=29233397760) (b:=29233526178) (c:=29233697098) (lo:=1268213143) (mid:=1268218464) (hi:=1268225614) (u:=5321) (v:=7150) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233520640=1268218241 :=
  positive_midpoint (a:=29233397760) (b:=29233520640) (c:=29233526178) (lo:=1268213143) (mid:=1268218241) (hi:=1268218464) (u:=5098) (v:=223) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233643520=1268223382 :=
  positive_midpoint (a:=29233526178) (b:=29233643520) (c:=29233697098) (lo:=1268218464) (mid:=1268223382) (hi:=1268225614) (u:=4918) (v:=2232) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233889280=1268233535 :=
  positive_midpoint (a:=29233697098) (b:=29233889280) (c:=29234135040) (lo:=1268225614) (mid:=1268233535) (hi:=1268243737) (u:=7921) (v:=10202) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29233766400=1268228425 :=
  positive_midpoint (a:=29233697098) (b:=29233766400) (c:=29233889280) (lo:=1268225614) (mid:=1268228425) (hi:=1268233535) (u:=2811) (v:=5110) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234012160=1268238644 :=
  positive_midpoint (a:=29233889280) (b:=29234012160) (c:=29234135040) (lo:=1268233535) (mid:=1268238644) (hi:=1268243737) (u:=5109) (v:=5093) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank342143FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29227545207:ℕ).primeCounting=1267970118 := c68 h0 h1
theorem rank342131FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29228570342:ℕ).primeCounting=1268012682 := c77 h0 h1
theorem rank342107FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29230620829:ℕ).primeCounting=1268097965 := c95 h0 h1
theorem rank342101FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29231133495:ℕ).primeCounting=1268119443 := c100 h0 h1
theorem rank342077FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29233184341:ℕ).primeCounting=1268204229 := c118 h0 h1
theorem rank342073FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29233526177:ℕ).primeCounting=1268218464 := c122 h0 h1
theorem rank342071FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29233697097:ℕ).primeCounting=1268225614 := c124 h0 h1
end ConfirmedCensus29220003840To29723320320
