module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41299599360To41802915840Boundaries
import ConfirmedCensus41299599360To41802915840Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41299599360To41802915840
theorem c96 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310658560=1765606346 :=
  positive_midpoint (a:=41306972160) (b:=41310658560) (c:=41314344960) (lo:=1765455386) (mid:=1765606346) (hi:=1765756387) (u:=150960) (v:=150041) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308815360=1765530704 :=
  positive_midpoint (a:=41306972160) (b:=41308815360) (c:=41310658560) (lo:=1765455386) (mid:=1765530704) (hi:=1765606346) (u:=75318) (v:=75642) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307955200=1765495640 :=
  positive_midpoint (a:=41306972160) (b:=41307955200) (c:=41308815360) (lo:=1765455386) (mid:=1765495640) (hi:=1765530704) (u:=40254) (v:=35064) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307463680=1765475463 :=
  positive_midpoint (a:=41306972160) (b:=41307463680) (c:=41307955200) (lo:=1765455386) (mid:=1765475463) (hi:=1765495640) (u:=20077) (v:=20177) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307217920=1765465399 :=
  positive_midpoint (a:=41306972160) (b:=41307217920) (c:=41307463680) (lo:=1765455386) (mid:=1765465399) (hi:=1765475463) (u:=10013) (v:=10064) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307095040=1765460413 :=
  positive_midpoint (a:=41306972160) (b:=41307095040) (c:=41307217920) (lo:=1765455386) (mid:=1765460413) (hi:=1765465399) (u:=5027) (v:=4986) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307340800=1765470413 :=
  positive_midpoint (a:=41307217920) (b:=41307340800) (c:=41307463680) (lo:=1765465399) (mid:=1765470413) (hi:=1765475463) (u:=5014) (v:=5050) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307709440=1765485534 :=
  positive_midpoint (a:=41307463680) (b:=41307709440) (c:=41307955200) (lo:=1765475463) (mid:=1765485534) (hi:=1765495640) (u:=10071) (v:=10106) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307586560=1765480472 :=
  positive_midpoint (a:=41307463680) (b:=41307586560) (c:=41307709440) (lo:=1765475463) (mid:=1765480472) (hi:=1765485534) (u:=5009) (v:=5062) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41307832320=1765490618 :=
  positive_midpoint (a:=41307709440) (b:=41307832320) (c:=41307955200) (lo:=1765485534) (mid:=1765490618) (hi:=1765495640) (u:=5084) (v:=5022) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308323840=1765510707 :=
  positive_midpoint (a:=41307955200) (b:=41308323840) (c:=41308815360) (lo:=1765495640) (mid:=1765510707) (hi:=1765530704) (u:=15067) (v:=19997) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308146380=1765503533 :=
  positive_midpoint (a:=41307955200) (b:=41308146380) (c:=41308323840) (lo:=1765495640) (mid:=1765503533) (hi:=1765510707) (u:=7893) (v:=7174) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308078080=1765500709 :=
  positive_midpoint (a:=41307955200) (b:=41308078080) (c:=41308146380) (lo:=1765495640) (mid:=1765500709) (hi:=1765503533) (u:=5069) (v:=2824) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308200960=1765505765 :=
  positive_midpoint (a:=41308146380) (b:=41308200960) (c:=41308323840) (lo:=1765503533) (mid:=1765505765) (hi:=1765510707) (u:=2232) (v:=4942) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308569600=1765520686 :=
  positive_midpoint (a:=41308323840) (b:=41308569600) (c:=41308815360) (lo:=1765510707) (mid:=1765520686) (hi:=1765530704) (u:=9979) (v:=10018) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308446720=1765515654 :=
  positive_midpoint (a:=41308323840) (b:=41308446720) (c:=41308569600) (lo:=1765510707) (mid:=1765515654) (hi:=1765520686) (u:=4947) (v:=5032) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308692480=1765525689 :=
  positive_midpoint (a:=41308569600) (b:=41308692480) (c:=41308815360) (lo:=1765520686) (mid:=1765525689) (hi:=1765530704) (u:=5003) (v:=5015) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309798400=1765571062 :=
  positive_midpoint (a:=41308815360) (b:=41309798400) (c:=41310658560) (lo:=1765530704) (mid:=1765571062) (hi:=1765606346) (u:=40358) (v:=35284) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309306880=1765550922 :=
  positive_midpoint (a:=41308815360) (b:=41309306880) (c:=41309798400) (lo:=1765530704) (mid:=1765550922) (hi:=1765571062) (u:=20218) (v:=20140) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309061120=1765540811 :=
  positive_midpoint (a:=41308815360) (b:=41309061120) (c:=41309306880) (lo:=1765530704) (mid:=1765540811) (hi:=1765550922) (u:=10107) (v:=10111) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41308938240=1765535765 :=
  positive_midpoint (a:=41308815360) (b:=41308938240) (c:=41309061120) (lo:=1765530704) (mid:=1765535765) (hi:=1765540811) (u:=5061) (v:=5046) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309184000=1765545913 :=
  positive_midpoint (a:=41309061120) (b:=41309184000) (c:=41309306880) (lo:=1765540811) (mid:=1765545913) (hi:=1765550922) (u:=5102) (v:=5009) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309552640=1765561019 :=
  positive_midpoint (a:=41309306880) (b:=41309552640) (c:=41309798400) (lo:=1765550922) (mid:=1765561019) (hi:=1765571062) (u:=10097) (v:=10043) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309429760=1765555950 :=
  positive_midpoint (a:=41309306880) (b:=41309429760) (c:=41309552640) (lo:=1765550922) (mid:=1765555950) (hi:=1765561019) (u:=5028) (v:=5069) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309675520=1765566032 :=
  positive_midpoint (a:=41309552640) (b:=41309675520) (c:=41309798400) (lo:=1765561019) (mid:=1765566032) (hi:=1765571062) (u:=5013) (v:=5030) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310289920=1765591308 :=
  positive_midpoint (a:=41309798400) (b:=41310289920) (c:=41310658560) (lo:=1765571062) (mid:=1765591308) (hi:=1765606346) (u:=20246) (v:=15038) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310044160=1765581193 :=
  positive_midpoint (a:=41309798400) (b:=41310044160) (c:=41310289920) (lo:=1765571062) (mid:=1765581193) (hi:=1765591308) (u:=10131) (v:=10115) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41309921280=1765576110 :=
  positive_midpoint (a:=41309798400) (b:=41309921280) (c:=41310044160) (lo:=1765571062) (mid:=1765576110) (hi:=1765581193) (u:=5048) (v:=5083) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310167040=1765586236 :=
  positive_midpoint (a:=41310044160) (b:=41310167040) (c:=41310289920) (lo:=1765581193) (mid:=1765586236) (hi:=1765591308) (u:=5043) (v:=5072) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310535426=1765601291 :=
  positive_midpoint (a:=41310289920) (b:=41310535426) (c:=41310658560) (lo:=1765591308) (mid:=1765601291) (hi:=1765606346) (u:=9983) (v:=5055) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310412800=1765596315 :=
  positive_midpoint (a:=41310289920) (b:=41310412800) (c:=41310535426) (lo:=1765591308) (mid:=1765596315) (hi:=1765601291) (u:=5007) (v:=4976) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310535680=1765601301 :=
  positive_midpoint (a:=41310535426) (b:=41310535680) (c:=41310658560) (lo:=1765601291) (mid:=1765601301) (hi:=1765606346) (u:=10) (v:=5045) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312501760=1765681228 :=
  positive_midpoint (a:=41310658560) (b:=41312501760) (c:=41314344960) (lo:=1765606346) (mid:=1765681228) (hi:=1765756387) (u:=74882) (v:=75159) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311641600=1765646417 :=
  positive_midpoint (a:=41310658560) (b:=41311641600) (c:=41312501760) (lo:=1765606346) (mid:=1765646417) (hi:=1765681228) (u:=40071) (v:=34811) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311150080=1765626310 :=
  positive_midpoint (a:=41310658560) (b:=41311150080) (c:=41311641600) (lo:=1765606346) (mid:=1765626310) (hi:=1765646417) (u:=19964) (v:=20107) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310904320=1765616368 :=
  positive_midpoint (a:=41310658560) (b:=41310904320) (c:=41311150080) (lo:=1765606346) (mid:=1765616368) (hi:=1765626310) (u:=10022) (v:=9942) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41310781440=1765611323 :=
  positive_midpoint (a:=41310658560) (b:=41310781440) (c:=41310904320) (lo:=1765606346) (mid:=1765611323) (hi:=1765616368) (u:=4977) (v:=5045) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311027200=1765621351 :=
  positive_midpoint (a:=41310904320) (b:=41311027200) (c:=41311150080) (lo:=1765616368) (mid:=1765621351) (hi:=1765626310) (u:=4983) (v:=4959) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311395840=1765636365 :=
  positive_midpoint (a:=41311150080) (b:=41311395840) (c:=41311641600) (lo:=1765626310) (mid:=1765636365) (hi:=1765646417) (u:=10055) (v:=10052) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311272960=1765631339 :=
  positive_midpoint (a:=41311150080) (b:=41311272960) (c:=41311395840) (lo:=1765626310) (mid:=1765631339) (hi:=1765636365) (u:=5029) (v:=5026) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311518720=1765641361 :=
  positive_midpoint (a:=41311395840) (b:=41311518720) (c:=41311641600) (lo:=1765636365) (mid:=1765641361) (hi:=1765646417) (u:=4996) (v:=5056) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312133120=1765666248 :=
  positive_midpoint (a:=41311641600) (b:=41312133120) (c:=41312501760) (lo:=1765646417) (mid:=1765666248) (hi:=1765681228) (u:=19831) (v:=14980) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311887360=1765656328 :=
  positive_midpoint (a:=41311641600) (b:=41311887360) (c:=41312133120) (lo:=1765646417) (mid:=1765656328) (hi:=1765666248) (u:=9911) (v:=9920) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41311764480=1765651334 :=
  positive_midpoint (a:=41311641600) (b:=41311764480) (c:=41311887360) (lo:=1765646417) (mid:=1765651334) (hi:=1765656328) (u:=4917) (v:=4994) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312010240=1765661269 :=
  positive_midpoint (a:=41311887360) (b:=41312010240) (c:=41312133120) (lo:=1765656328) (mid:=1765661269) (hi:=1765666248) (u:=4941) (v:=4979) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312256000=1765671321 :=
  positive_midpoint (a:=41312133120) (b:=41312256000) (c:=41312501760) (lo:=1765666248) (mid:=1765671321) (hi:=1765681228) (u:=5073) (v:=9907) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312242057=1765670737 :=
  positive_midpoint (a:=41312133120) (b:=41312242057) (c:=41312256000) (lo:=1765666248) (mid:=1765670737) (hi:=1765671321) (u:=4489) (v:=584) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312378880=1765676279 :=
  positive_midpoint (a:=41312256000) (b:=41312378880) (c:=41312501760) (lo:=1765671321) (mid:=1765676279) (hi:=1765681228) (u:=4958) (v:=4949) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313361920=1765716184 :=
  positive_midpoint (a:=41312501760) (b:=41313361920) (c:=41314344960) (lo:=1765681228) (mid:=1765716184) (hi:=1765756387) (u:=34956) (v:=40203) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312870400=1765696354 :=
  positive_midpoint (a:=41312501760) (b:=41312870400) (c:=41313361920) (lo:=1765681228) (mid:=1765696354) (hi:=1765716184) (u:=15126) (v:=19830) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312624640=1765686268 :=
  positive_midpoint (a:=41312501760) (b:=41312624640) (c:=41312870400) (lo:=1765681228) (mid:=1765686268) (hi:=1765696354) (u:=5040) (v:=10086) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312583400=1765684546 :=
  positive_midpoint (a:=41312501760) (b:=41312583400) (c:=41312624640) (lo:=1765681228) (mid:=1765684546) (hi:=1765686268) (u:=3318) (v:=1722) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312747520=1765691358 :=
  positive_midpoint (a:=41312624640) (b:=41312747520) (c:=41312870400) (lo:=1765686268) (mid:=1765691358) (hi:=1765696354) (u:=5090) (v:=4996) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313116160=1765706282 :=
  positive_midpoint (a:=41312870400) (b:=41313116160) (c:=41313361920) (lo:=1765696354) (mid:=1765706282) (hi:=1765716184) (u:=9928) (v:=9902) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41312993280=1765701319 :=
  positive_midpoint (a:=41312870400) (b:=41312993280) (c:=41313116160) (lo:=1765696354) (mid:=1765701319) (hi:=1765706282) (u:=4965) (v:=4963) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313239040=1765711274 :=
  positive_midpoint (a:=41313116160) (b:=41313239040) (c:=41313361920) (lo:=1765706282) (mid:=1765711274) (hi:=1765716184) (u:=4992) (v:=4910) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313853440=1765736355 :=
  positive_midpoint (a:=41313361920) (b:=41313853440) (c:=41314344960) (lo:=1765716184) (mid:=1765736355) (hi:=1765756387) (u:=20171) (v:=20032) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313607680=1765726126 :=
  positive_midpoint (a:=41313361920) (b:=41313607680) (c:=41313853440) (lo:=1765716184) (mid:=1765726126) (hi:=1765736355) (u:=9942) (v:=10229) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313484800=1765721158 :=
  positive_midpoint (a:=41313361920) (b:=41313484800) (c:=41313607680) (lo:=1765716184) (mid:=1765721158) (hi:=1765726126) (u:=4974) (v:=4968) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313730560=1765731211 :=
  positive_midpoint (a:=41313607680) (b:=41313730560) (c:=41313853440) (lo:=1765726126) (mid:=1765731211) (hi:=1765736355) (u:=5085) (v:=5144) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314099200=1765746351 :=
  positive_midpoint (a:=41313853440) (b:=41314099200) (c:=41314344960) (lo:=1765736355) (mid:=1765746351) (hi:=1765756387) (u:=9996) (v:=10036) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41313976320=1765741393 :=
  positive_midpoint (a:=41313853440) (b:=41313976320) (c:=41314099200) (lo:=1765736355) (mid:=1765741393) (hi:=1765746351) (u:=5038) (v:=4958) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314222080=1765751349 :=
  positive_midpoint (a:=41314099200) (b:=41314222080) (c:=41314344960) (lo:=1765746351) (mid:=1765751349) (hi:=1765756387) (u:=4998) (v:=5038) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank242083FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41308146379:ℕ).primeCounting=1765503533 := c74 h0 h1
theorem rank242069FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41310535425:ℕ).primeCounting=1765601291 := c94 h0 h1
theorem rank242059FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41312242056:ℕ).primeCounting=1765670737 := c109 h0 h1
theorem rank242057FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41312583399:ℕ).primeCounting=1765684546 := c113 h0 h1
end ConfirmedCensus41299599360To41802915840
