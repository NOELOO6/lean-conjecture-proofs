module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c96 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237204480=1309838319 :=
  positive_midpoint (a:=30233763840) (b:=30237204480) (c:=30240645120) (lo:=1309696089) (mid:=1309838319) (hi:=1309981208) (u:=142230) (v:=142889) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235607040=1309772029 :=
  positive_midpoint (a:=30233763840) (b:=30235607040) (c:=30237204480) (lo:=1309696089) (mid:=1309772029) (hi:=1309838319) (u:=75940) (v:=66290) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234624000=1309731630 :=
  positive_midpoint (a:=30233763840) (b:=30234624000) (c:=30235607040) (lo:=1309696089) (mid:=1309731630) (hi:=1309772029) (u:=35541) (v:=40399) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234255360=1309716500 :=
  positive_midpoint (a:=30233763840) (b:=30234255360) (c:=30234624000) (lo:=1309696089) (mid:=1309716500) (hi:=1309731630) (u:=20411) (v:=15130) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234009600=1309706260 :=
  positive_midpoint (a:=30233763840) (b:=30234009600) (c:=30234255360) (lo:=1309696089) (mid:=1309706260) (hi:=1309716500) (u:=10171) (v:=10240) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233886720=1309701130 :=
  positive_midpoint (a:=30233763840) (b:=30233886720) (c:=30234009600) (lo:=1309696089) (mid:=1309701130) (hi:=1309706260) (u:=5041) (v:=5130) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234132480=1309711370 :=
  positive_midpoint (a:=30234009600) (b:=30234132480) (c:=30234255360) (lo:=1309706260) (mid:=1309711370) (hi:=1309716500) (u:=5110) (v:=5130) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234407361=1309722696 :=
  positive_midpoint (a:=30234255360) (b:=30234407361) (c:=30234624000) (lo:=1309716500) (mid:=1309722696) (hi:=1309731630) (u:=6196) (v:=8934) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234378240=1309721530 :=
  positive_midpoint (a:=30234255360) (b:=30234378240) (c:=30234407361) (lo:=1309716500) (mid:=1309721530) (hi:=1309722696) (u:=5030) (v:=1166) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234501120=1309726570 :=
  positive_midpoint (a:=30234407361) (b:=30234501120) (c:=30234624000) (lo:=1309722696) (mid:=1309726570) (hi:=1309731630) (u:=3874) (v:=5060) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235115520=1309751820 :=
  positive_midpoint (a:=30234624000) (b:=30235115520) (c:=30235607040) (lo:=1309731630) (mid:=1309751820) (hi:=1309772029) (u:=20190) (v:=20209) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234869760=1309741720 :=
  positive_midpoint (a:=30234624000) (b:=30234869760) (c:=30235115520) (lo:=1309731630) (mid:=1309741720) (hi:=1309751820) (u:=10090) (v:=10100) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234746880=1309736684 :=
  positive_midpoint (a:=30234624000) (b:=30234746880) (c:=30234869760) (lo:=1309731630) (mid:=1309736684) (hi:=1309741720) (u:=5054) (v:=5036) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30234992640=1309746727 :=
  positive_midpoint (a:=30234869760) (b:=30234992640) (c:=30235115520) (lo:=1309741720) (mid:=1309746727) (hi:=1309751820) (u:=5007) (v:=5093) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235361280=1309761841 :=
  positive_midpoint (a:=30235115520) (b:=30235361280) (c:=30235607040) (lo:=1309751820) (mid:=1309761841) (hi:=1309772029) (u:=10021) (v:=10188) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235238400=1309756860 :=
  positive_midpoint (a:=30235115520) (b:=30235238400) (c:=30235361280) (lo:=1309751820) (mid:=1309756860) (hi:=1309761841) (u:=5040) (v:=4981) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235484160=1309766947 :=
  positive_midpoint (a:=30235361280) (b:=30235484160) (c:=30235607040) (lo:=1309761841) (mid:=1309766947) (hi:=1309772029) (u:=5106) (v:=5082) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236467200=1309807726 :=
  positive_midpoint (a:=30235607040) (b:=30236467200) (c:=30237204480) (lo:=1309772029) (mid:=1309807726) (hi:=1309838319) (u:=35697) (v:=30593) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236052865=1309790582 :=
  positive_midpoint (a:=30235607040) (b:=30236052865) (c:=30236467200) (lo:=1309772029) (mid:=1309790582) (hi:=1309807726) (u:=18553) (v:=17144) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235852800=1309782192 :=
  positive_midpoint (a:=30235607040) (b:=30235852800) (c:=30236052865) (lo:=1309772029) (mid:=1309782192) (hi:=1309790582) (u:=10163) (v:=8390) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235729920=1309777087 :=
  positive_midpoint (a:=30235607040) (b:=30235729920) (c:=30235852800) (lo:=1309772029) (mid:=1309777087) (hi:=1309782192) (u:=5058) (v:=5105) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30235975680=1309787322 :=
  positive_midpoint (a:=30235852800) (b:=30235975680) (c:=30236052865) (lo:=1309782192) (mid:=1309787322) (hi:=1309790582) (u:=5130) (v:=3260) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236221440=1309797557 :=
  positive_midpoint (a:=30236052865) (b:=30236221440) (c:=30236467200) (lo:=1309790582) (mid:=1309797557) (hi:=1309807726) (u:=6975) (v:=10169) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236098560=1309792449 :=
  positive_midpoint (a:=30236052865) (b:=30236098560) (c:=30236221440) (lo:=1309790582) (mid:=1309792449) (hi:=1309797557) (u:=1867) (v:=5108) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236344320=1309802664 :=
  positive_midpoint (a:=30236221440) (b:=30236344320) (c:=30236467200) (lo:=1309797557) (mid:=1309802664) (hi:=1309807726) (u:=5107) (v:=5062) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236958720=1309828040 :=
  positive_midpoint (a:=30236467200) (b:=30236958720) (c:=30237204480) (lo:=1309807726) (mid:=1309828040) (hi:=1309838319) (u:=20314) (v:=10279) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236712960=1309818006 :=
  positive_midpoint (a:=30236467200) (b:=30236712960) (c:=30236958720) (lo:=1309807726) (mid:=1309818006) (hi:=1309828040) (u:=10280) (v:=10034) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236590080=1309812885 :=
  positive_midpoint (a:=30236467200) (b:=30236590080) (c:=30236712960) (lo:=1309807726) (mid:=1309812885) (hi:=1309818006) (u:=5159) (v:=5121) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236835840=1309823011 :=
  positive_midpoint (a:=30236712960) (b:=30236835840) (c:=30236958720) (lo:=1309818006) (mid:=1309823011) (hi:=1309828040) (u:=5005) (v:=5029) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237081600=1309833183 :=
  positive_midpoint (a:=30236958720) (b:=30237081600) (c:=30237204480) (lo:=1309828040) (mid:=1309833183) (hi:=1309838319) (u:=5143) (v:=5136) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30236967112=1309828375 :=
  positive_midpoint (a:=30236958720) (b:=30236967112) (c:=30237081600) (lo:=1309828040) (mid:=1309828375) (hi:=1309833183) (u:=335) (v:=4808) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237149968=1309836053 :=
  positive_midpoint (a:=30237081600) (b:=30237149968) (c:=30237204480) (lo:=1309833183) (mid:=1309836053) (hi:=1309838319) (u:=2870) (v:=2266) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239047680=1309914871 :=
  positive_midpoint (a:=30237204480) (b:=30239047680) (c:=30240645120) (lo:=1309838319) (mid:=1309914871) (hi:=1309981208) (u:=76552) (v:=66337) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238187520=1309879265 :=
  positive_midpoint (a:=30237204480) (b:=30238187520) (c:=30239047680) (lo:=1309838319) (mid:=1309879265) (hi:=1309914871) (u:=40946) (v:=35606) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237696000=1309858797 :=
  positive_midpoint (a:=30237204480) (b:=30237696000) (c:=30238187520) (lo:=1309838319) (mid:=1309858797) (hi:=1309879265) (u:=20478) (v:=20468) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237450240=1309848578 :=
  positive_midpoint (a:=30237204480) (b:=30237450240) (c:=30237696000) (lo:=1309838319) (mid:=1309848578) (hi:=1309858797) (u:=10259) (v:=10219) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237327360=1309843361 :=
  positive_midpoint (a:=30237204480) (b:=30237327360) (c:=30237450240) (lo:=1309838319) (mid:=1309843361) (hi:=1309848578) (u:=5042) (v:=5217) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237573120=1309853596 :=
  positive_midpoint (a:=30237450240) (b:=30237573120) (c:=30237696000) (lo:=1309848578) (mid:=1309853596) (hi:=1309858797) (u:=5018) (v:=5201) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237941760=1309868972 :=
  positive_midpoint (a:=30237696000) (b:=30237941760) (c:=30238187520) (lo:=1309858797) (mid:=1309868972) (hi:=1309879265) (u:=10175) (v:=10293) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30237818880=1309863877 :=
  positive_midpoint (a:=30237696000) (b:=30237818880) (c:=30237941760) (lo:=1309858797) (mid:=1309863877) (hi:=1309868972) (u:=5080) (v:=5095) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238064640=1309874108 :=
  positive_midpoint (a:=30237941760) (b:=30238064640) (c:=30238187520) (lo:=1309868972) (mid:=1309874108) (hi:=1309879265) (u:=5136) (v:=5157) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238612895=1309896870 :=
  positive_midpoint (a:=30238187520) (b:=30238612895) (c:=30239047680) (lo:=1309879265) (mid:=1309896870) (hi:=1309914871) (u:=17605) (v:=18001) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238433280=1309889414 :=
  positive_midpoint (a:=30238187520) (b:=30238433280) (c:=30238612895) (lo:=1309879265) (mid:=1309889414) (hi:=1309896870) (u:=10149) (v:=7456) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238310400=1309884328 :=
  positive_midpoint (a:=30238187520) (b:=30238310400) (c:=30238433280) (lo:=1309879265) (mid:=1309884328) (hi:=1309889414) (u:=5063) (v:=5086) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238556160=1309894510 :=
  positive_midpoint (a:=30238433280) (b:=30238556160) (c:=30238612895) (lo:=1309889414) (mid:=1309894510) (hi:=1309896870) (u:=5096) (v:=2360) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238801920=1309904735 :=
  positive_midpoint (a:=30238612895) (b:=30238801920) (c:=30239047680) (lo:=1309896870) (mid:=1309904735) (hi:=1309914871) (u:=7865) (v:=10136) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238679040=1309899666 :=
  positive_midpoint (a:=30238612895) (b:=30238679040) (c:=30238801920) (lo:=1309896870) (mid:=1309899666) (hi:=1309904735) (u:=2796) (v:=5069) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30238924800=1309909781 :=
  positive_midpoint (a:=30238801920) (b:=30238924800) (c:=30239047680) (lo:=1309904735) (mid:=1309909781) (hi:=1309914871) (u:=5046) (v:=5090) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239893072=1309950158 :=
  positive_midpoint (a:=30239047680) (b:=30239893072) (c:=30240645120) (lo:=1309914871) (mid:=1309950158) (hi:=1309981208) (u:=35287) (v:=31050) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239416320=1309930277 :=
  positive_midpoint (a:=30239047680) (b:=30239416320) (c:=30239893072) (lo:=1309914871) (mid:=1309930277) (hi:=1309950158) (u:=15406) (v:=19881) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239170560=1309919989 :=
  positive_midpoint (a:=30239047680) (b:=30239170560) (c:=30239416320) (lo:=1309914871) (mid:=1309919989) (hi:=1309930277) (u:=5118) (v:=10288) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239161529=1309919589 :=
  positive_midpoint (a:=30239047680) (b:=30239161529) (c:=30239170560) (lo:=1309914871) (mid:=1309919589) (hi:=1309919989) (u:=4718) (v:=400) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239293440=1309925073 :=
  positive_midpoint (a:=30239170560) (b:=30239293440) (c:=30239416320) (lo:=1309919989) (mid:=1309925073) (hi:=1309930277) (u:=5084) (v:=5204) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239662080=1309940565 :=
  positive_midpoint (a:=30239416320) (b:=30239662080) (c:=30239893072) (lo:=1309930277) (mid:=1309940565) (hi:=1309950158) (u:=10288) (v:=9593) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239539200=1309935386 :=
  positive_midpoint (a:=30239416320) (b:=30239539200) (c:=30239662080) (lo:=1309930277) (mid:=1309935386) (hi:=1309940565) (u:=5109) (v:=5179) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239784960=1309945587 :=
  positive_midpoint (a:=30239662080) (b:=30239784960) (c:=30239893072) (lo:=1309940565) (mid:=1309945587) (hi:=1309950158) (u:=5022) (v:=4571) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240276480=1309966051 :=
  positive_midpoint (a:=30239893072) (b:=30240276480) (c:=30240645120) (lo:=1309950158) (mid:=1309966051) (hi:=1309981208) (u:=15893) (v:=15157) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240030720=1309955882 :=
  positive_midpoint (a:=30239893072) (b:=30240030720) (c:=30240276480) (lo:=1309950158) (mid:=1309955882) (hi:=1309966051) (u:=5724) (v:=10169) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30239907840=1309950750 :=
  positive_midpoint (a:=30239893072) (b:=30239907840) (c:=30240030720) (lo:=1309950158) (mid:=1309950750) (hi:=1309955882) (u:=592) (v:=5132) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240153600=1309960906 :=
  positive_midpoint (a:=30240030720) (b:=30240153600) (c:=30240276480) (lo:=1309955882) (mid:=1309960906) (hi:=1309966051) (u:=5024) (v:=5145) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240441753=1309972873 :=
  positive_midpoint (a:=30240276480) (b:=30240441753) (c:=30240645120) (lo:=1309966051) (mid:=1309972873) (hi:=1309981208) (u:=6822) (v:=8335) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240399360=1309971132 :=
  positive_midpoint (a:=30240276480) (b:=30240399360) (c:=30240441753) (lo:=1309966051) (mid:=1309971132) (hi:=1309972873) (u:=5081) (v:=1741) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240522240=1309976160 :=
  positive_midpoint (a:=30240441753) (b:=30240522240) (c:=30240645120) (lo:=1309972873) (mid:=1309976160) (hi:=1309981208) (u:=3287) (v:=5048) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank330749FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30234407360:ℕ).primeCounting=1309722696 := c70 h0 h1
theorem rank330731FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30236052864:ℕ).primeCounting=1309790582 := c84 h0 h1
theorem rank330721FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30236967111:ℕ).primeCounting=1309828375 := c93 h0 h1
theorem rank330719FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30237149967:ℕ).primeCounting=1309836053 := c95 h0 h1
theorem rank330703FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30238612894:ℕ).primeCounting=1309896870 := c108 h0 h1
theorem rank330697FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30239161528:ℕ).primeCounting=1309919589 := c113 h0 h1
theorem rank330689FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30239893071:ℕ).primeCounting=1309950158 := c120 h0 h1
theorem rank330683FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30240441752:ℕ).primeCounting=1309972873 := c126 h0 h1
end ConfirmedCensus30226636800To30729953280
