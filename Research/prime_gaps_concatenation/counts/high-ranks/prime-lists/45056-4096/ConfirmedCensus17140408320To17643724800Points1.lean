module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c96 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149009920=761629184 :=
  positive_midpoint (a:=17146306560) (b:=17149009920) (c:=17152276193) (lo:=761514400) (mid:=761629184) (hi:=761767587) (u:=114784) (v:=138403) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147658240=761571851 :=
  positive_midpoint (a:=17146306560) (b:=17147658240) (c:=17149009920) (lo:=761514400) (mid:=761571851) (hi:=761629184) (u:=57451) (v:=57333) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147043840=761545746 :=
  positive_midpoint (a:=17146306560) (b:=17147043840) (c:=17147658240) (lo:=761514400) (mid:=761545746) (hi:=761571851) (u:=31346) (v:=26105) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146570601=761525669 :=
  positive_midpoint (a:=17146306560) (b:=17146570601) (c:=17147043840) (lo:=761514400) (mid:=761525669) (hi:=761545746) (u:=11269) (v:=20077) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146429440=761519642 :=
  positive_midpoint (a:=17146306560) (b:=17146429440) (c:=17146570601) (lo:=761514400) (mid:=761519642) (hi:=761525669) (u:=5242) (v:=6027) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146394200=761518112 :=
  positive_midpoint (a:=17146306560) (b:=17146394200) (c:=17146429440) (lo:=761514400) (mid:=761518112) (hi:=761519642) (u:=3712) (v:=1530) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146552320=761524888 :=
  positive_midpoint (a:=17146429440) (b:=17146552320) (c:=17146570601) (lo:=761519642) (mid:=761524888) (hi:=761525669) (u:=5246) (v:=781) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146798080=761535262 :=
  positive_midpoint (a:=17146570601) (b:=17146798080) (c:=17147043840) (lo:=761525669) (mid:=761535262) (hi:=761545746) (u:=9593) (v:=10484) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146675200=761530089 :=
  positive_midpoint (a:=17146570601) (b:=17146675200) (c:=17146798080) (lo:=761525669) (mid:=761530089) (hi:=761535262) (u:=4420) (v:=5173) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146920960=761540533 :=
  positive_midpoint (a:=17146798080) (b:=17146920960) (c:=17147043840) (lo:=761535262) (mid:=761540533) (hi:=761545746) (u:=5271) (v:=5213) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147335047=761558107 :=
  positive_midpoint (a:=17147043840) (b:=17147335047) (c:=17147658240) (lo:=761545746) (mid:=761558107) (hi:=761571851) (u:=12361) (v:=13744) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147166720=761551020 :=
  positive_midpoint (a:=17147043840) (b:=17147166720) (c:=17147335047) (lo:=761545746) (mid:=761551020) (hi:=761558107) (u:=5274) (v:=7087) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147099826=761548133 :=
  positive_midpoint (a:=17147043840) (b:=17147099826) (c:=17147166720) (lo:=761545746) (mid:=761548133) (hi:=761551020) (u:=2387) (v:=2887) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147289600=761556238 :=
  positive_midpoint (a:=17147166720) (b:=17147289600) (c:=17147335047) (lo:=761551020) (mid:=761556238) (hi:=761558107) (u:=5218) (v:=1869) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147535360=761566615 :=
  positive_midpoint (a:=17147335047) (b:=17147535360) (c:=17147658240) (lo:=761558107) (mid:=761566615) (hi:=761571851) (u:=8508) (v:=5236) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147412480=761561411 :=
  positive_midpoint (a:=17147335047) (b:=17147412480) (c:=17147535360) (lo:=761558107) (mid:=761561411) (hi:=761566615) (u:=3304) (v:=5204) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147629084=761570607 :=
  positive_midpoint (a:=17147535360) (b:=17147629084) (c:=17147658240) (lo:=761566615) (mid:=761570607) (hi:=761571851) (u:=3992) (v:=1244) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148334811=761600548 :=
  positive_midpoint (a:=17147658240) (b:=17148334811) (c:=17149009920) (lo:=761571851) (mid:=761600548) (hi:=761629184) (u:=28697) (v:=28636) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148026880=761587460 :=
  positive_midpoint (a:=17147658240) (b:=17148026880) (c:=17148334811) (lo:=761571851) (mid:=761587460) (hi:=761600548) (u:=15609) (v:=13088) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147781120=761577035 :=
  positive_midpoint (a:=17147658240) (b:=17147781120) (c:=17148026880) (lo:=761571851) (mid:=761577035) (hi:=761587460) (u:=5184) (v:=10425) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147687892=761573118 :=
  positive_midpoint (a:=17147658240) (b:=17147687892) (c:=17147781120) (lo:=761571851) (mid:=761573118) (hi:=761577035) (u:=1267) (v:=3917) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17147904000=761582239 :=
  positive_midpoint (a:=17147781120) (b:=17147904000) (c:=17148026880) (lo:=761577035) (mid:=761582239) (hi:=761587460) (u:=5204) (v:=5221) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148158374=761593090 :=
  positive_midpoint (a:=17148026880) (b:=17148158374) (c:=17148334811) (lo:=761587460) (mid:=761593090) (hi:=761600548) (u:=5630) (v:=7458) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148149760=761592711 :=
  positive_midpoint (a:=17148026880) (b:=17148149760) (c:=17148158374) (lo:=761587460) (mid:=761592711) (hi:=761593090) (u:=5251) (v:=379) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148272640=761597881 :=
  positive_midpoint (a:=17148158374) (b:=17148272640) (c:=17148334811) (lo:=761593090) (mid:=761597881) (hi:=761600548) (u:=4791) (v:=2667) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148641280=761613513 :=
  positive_midpoint (a:=17148334811) (b:=17148641280) (c:=17149009920) (lo:=761600548) (mid:=761613513) (hi:=761629184) (u:=12965) (v:=15671) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148518400=761608229 :=
  positive_midpoint (a:=17148334811) (b:=17148518400) (c:=17148641280) (lo:=761600548) (mid:=761608229) (hi:=761613513) (u:=7681) (v:=5284) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148395520=761603034 :=
  positive_midpoint (a:=17148334811) (b:=17148395520) (c:=17148518400) (lo:=761600548) (mid:=761603034) (hi:=761608229) (u:=2486) (v:=5195) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148570067=761610424 :=
  positive_midpoint (a:=17148518400) (b:=17148570067) (c:=17148641280) (lo:=761608229) (mid:=761610424) (hi:=761613513) (u:=2195) (v:=3089) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148887040=761623893 :=
  positive_midpoint (a:=17148641280) (b:=17148887040) (c:=17149009920) (lo:=761613513) (mid:=761623893) (hi:=761629184) (u:=10380) (v:=5291) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148764160=761618747 :=
  positive_midpoint (a:=17148641280) (b:=17148764160) (c:=17148887040) (lo:=761613513) (mid:=761618747) (hi:=761623893) (u:=5234) (v:=5146) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17148922962=761625444 :=
  positive_midpoint (a:=17148887040) (b:=17148922962) (c:=17149009920) (lo:=761623893) (mid:=761625444) (hi:=761629184) (u:=1551) (v:=3740) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150730240=761702016 :=
  positive_midpoint (a:=17149009920) (b:=17150730240) (c:=17152276193) (lo:=761629184) (mid:=761702016) (hi:=761767587) (u:=72832) (v:=65571) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149992960=761670804 :=
  positive_midpoint (a:=17149009920) (b:=17149992960) (c:=17150730240) (lo:=761629184) (mid:=761670804) (hi:=761702016) (u:=41620) (v:=31212) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149501440=761649977 :=
  positive_midpoint (a:=17149009920) (b:=17149501440) (c:=17149992960) (lo:=761629184) (mid:=761649977) (hi:=761670804) (u:=20793) (v:=20827) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149255680=761639651 :=
  positive_midpoint (a:=17149009920) (b:=17149255680) (c:=17149501440) (lo:=761629184) (mid:=761639651) (hi:=761649977) (u:=10467) (v:=10326) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149132800=761634436 :=
  positive_midpoint (a:=17149009920) (b:=17149132800) (c:=17149255680) (lo:=761629184) (mid:=761634436) (hi:=761639651) (u:=5252) (v:=5215) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149378560=761644827 :=
  positive_midpoint (a:=17149255680) (b:=17149378560) (c:=17149501440) (lo:=761639651) (mid:=761644827) (hi:=761649977) (u:=5176) (v:=5150) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149747200=761660403 :=
  positive_midpoint (a:=17149501440) (b:=17149747200) (c:=17149992960) (lo:=761649977) (mid:=761660403) (hi:=761670804) (u:=10426) (v:=10401) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149624320=761655168 :=
  positive_midpoint (a:=17149501440) (b:=17149624320) (c:=17149747200) (lo:=761649977) (mid:=761655168) (hi:=761660403) (u:=5191) (v:=5235) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17149870080=761665630 :=
  positive_midpoint (a:=17149747200) (b:=17149870080) (c:=17149992960) (lo:=761660403) (mid:=761665630) (hi:=761670804) (u:=5227) (v:=5174) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150361600=761686413 :=
  positive_midpoint (a:=17149992960) (b:=17150361600) (c:=17150730240) (lo:=761670804) (mid:=761686413) (hi:=761702016) (u:=15609) (v:=15603) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150115840=761675938 :=
  positive_midpoint (a:=17149992960) (b:=17150115840) (c:=17150361600) (lo:=761670804) (mid:=761675938) (hi:=761686413) (u:=5134) (v:=10475) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150099385=761675247 :=
  positive_midpoint (a:=17149992960) (b:=17150099385) (c:=17150115840) (lo:=761670804) (mid:=761675247) (hi:=761675938) (u:=4443) (v:=691) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150238720=761681167 :=
  positive_midpoint (a:=17150115840) (b:=17150238720) (c:=17150361600) (lo:=761675938) (mid:=761681167) (hi:=761686413) (u:=5229) (v:=5246) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150607360=761696794 :=
  positive_midpoint (a:=17150361600) (b:=17150607360) (c:=17150730240) (lo:=761686413) (mid:=761696794) (hi:=761702016) (u:=10381) (v:=5222) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150484480=761691642 :=
  positive_midpoint (a:=17150361600) (b:=17150484480) (c:=17150607360) (lo:=761686413) (mid:=761691642) (hi:=761696794) (u:=5229) (v:=5152) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150628828=761697670 :=
  positive_midpoint (a:=17150607360) (b:=17150628828) (c:=17150730240) (lo:=761696794) (mid:=761697670) (hi:=761702016) (u:=876) (v:=4346) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151713280=761743763 :=
  positive_midpoint (a:=17150730240) (b:=17151713280) (c:=17152276193) (lo:=761702016) (mid:=761743763) (hi:=761767587) (u:=41747) (v:=23824) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151221760=761723035 :=
  positive_midpoint (a:=17150730240) (b:=17151221760) (c:=17151713280) (lo:=761702016) (mid:=761723035) (hi:=761743763) (u:=21019) (v:=20728) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150976000=761712482 :=
  positive_midpoint (a:=17150730240) (b:=17150976000) (c:=17151221760) (lo:=761702016) (mid:=761712482) (hi:=761723035) (u:=10466) (v:=10553) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17150853120=761707257 :=
  positive_midpoint (a:=17150730240) (b:=17150853120) (c:=17150976000) (lo:=761702016) (mid:=761707257) (hi:=761712482) (u:=5241) (v:=5225) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151098880=761717781 :=
  positive_midpoint (a:=17150976000) (b:=17151098880) (c:=17151221760) (lo:=761712482) (mid:=761717781) (hi:=761723035) (u:=5299) (v:=5254) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151467520=761733381 :=
  positive_midpoint (a:=17151221760) (b:=17151467520) (c:=17151713280) (lo:=761723035) (mid:=761733381) (hi:=761743763) (u:=10346) (v:=10382) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151344640=761728252 :=
  positive_midpoint (a:=17151221760) (b:=17151344640) (c:=17151467520) (lo:=761723035) (mid:=761728252) (hi:=761733381) (u:=5217) (v:=5129) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151590400=761738528 :=
  positive_midpoint (a:=17151467520) (b:=17151590400) (c:=17151713280) (lo:=761733381) (mid:=761738528) (hi:=761743763) (u:=5147) (v:=5235) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152040836=761757585 :=
  positive_midpoint (a:=17151713280) (b:=17152040836) (c:=17152276193) (lo:=761743763) (mid:=761757585) (hi:=761767587) (u:=13822) (v:=10002) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151836160=761748918 :=
  positive_midpoint (a:=17151713280) (b:=17151836160) (c:=17152040836) (lo:=761743763) (mid:=761748918) (hi:=761757585) (u:=5155) (v:=8667) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151746649=761745195 :=
  positive_midpoint (a:=17151713280) (b:=17151746649) (c:=17151836160) (lo:=761743763) (mid:=761745195) (hi:=761748918) (u:=1432) (v:=3723) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17151959040=761754135 :=
  positive_midpoint (a:=17151836160) (b:=17151959040) (c:=17152040836) (lo:=761748918) (mid:=761754135) (hi:=761757585) (u:=5217) (v:=3450) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152099675=761760044 :=
  positive_midpoint (a:=17152040836) (b:=17152099675) (c:=17152276193) (lo:=761757585) (mid:=761760044) (hi:=761767587) (u:=2459) (v:=7543) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152081920=761759306 :=
  positive_midpoint (a:=17152040836) (b:=17152081920) (c:=17152099675) (lo:=761757585) (mid:=761759306) (hi:=761760044) (u:=1721) (v:=738) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152204800=761764583 :=
  positive_midpoint (a:=17152099675) (b:=17152204800) (c:=17152276193) (lo:=761760044) (mid:=761764583) (hi:=761767587) (u:=4539) (v:=3004) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank583213FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17146394199:ℕ).primeCounting=761518112 := c65 h0 h1
theorem rank583207FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17146570600:ℕ).primeCounting=761525669 := c68 h0 h1
theorem rank583189FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17147099825:ℕ).primeCounting=761548133 := c73 h0 h1
theorem rank583181FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17147335046:ℕ).primeCounting=761558107 := c76 h0 h1
theorem rank583171FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17147629083:ℕ).primeCounting=761570607 := c79 h0 h1
theorem rank583169FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17147687891:ℕ).primeCounting=761573118 := c81 h0 h1
theorem rank583153FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17148158373:ℕ).primeCounting=761593090 := c86 h0 h1
theorem rank583147FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17148334810:ℕ).primeCounting=761600548 := c88 h0 h1
theorem rank583139FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17148570066:ℕ).primeCounting=761610424 := c91 h0 h1
theorem rank583127FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17148922961:ℕ).primeCounting=761625444 := c95 h0 h1
theorem rank583087FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17150099384:ℕ).primeCounting=761675247 := c105 h0 h1
theorem rank583069FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17150628827:ℕ).primeCounting=761697670 := c111 h0 h1
theorem rank583031FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17151746648:ℕ).primeCounting=761745195 := c121 h0 h1
theorem rank583021FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17152040835:ℕ).primeCounting=761757585 := c124 h0 h1
theorem rank583019FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17152099674:ℕ).primeCounting=761760044 := c126 h0 h1
end ConfirmedCensus17140408320To17643724800
