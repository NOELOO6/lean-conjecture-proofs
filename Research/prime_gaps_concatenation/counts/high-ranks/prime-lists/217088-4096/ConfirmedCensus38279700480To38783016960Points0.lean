module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38279700480To38783016960Boundaries
import ConfirmedCensus38279700480To38783016960Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38279700480To38783016960
theorem c32 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283386880=1641578069 :=
  positive_midpoint (a:=38279700480) (b:=38283386880) (c:=38287319040) (lo:=1641426989) (mid:=1641578069) (hi:=1641738955) (u:=151080) (v:=160886) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281468324=1641499344 :=
  positive_midpoint (a:=38279700480) (b:=38281468324) (c:=38283386880) (lo:=1641426989) (mid:=1641499344) (hi:=1641578069) (u:=72355) (v:=78725) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280589062=1641463410 :=
  positive_midpoint (a:=38279700480) (b:=38280589062) (c:=38281468324) (lo:=1641426989) (mid:=1641463410) (hi:=1641499344) (u:=36421) (v:=35934) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280192000=1641447049 :=
  positive_midpoint (a:=38279700480) (b:=38280192000) (c:=38280589062) (lo:=1641426989) (mid:=1641447049) (hi:=1641463410) (u:=20060) (v:=16361) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38279946240=1641437000 :=
  positive_midpoint (a:=38279700480) (b:=38279946240) (c:=38280192000) (lo:=1641426989) (mid:=1641437000) (hi:=1641447049) (u:=10011) (v:=10049) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38279823360=1641432018 :=
  positive_midpoint (a:=38279700480) (b:=38279823360) (c:=38279946240) (lo:=1641426989) (mid:=1641432018) (hi:=1641437000) (u:=5029) (v:=4982) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280069120=1641442037 :=
  positive_midpoint (a:=38279946240) (b:=38280069120) (c:=38280192000) (lo:=1641437000) (mid:=1641442037) (hi:=1641447049) (u:=5037) (v:=5012) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280437760=1641457120 :=
  positive_midpoint (a:=38280192000) (b:=38280437760) (c:=38280589062) (lo:=1641447049) (mid:=1641457120) (hi:=1641463410) (u:=10071) (v:=6290) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280314880=1641452184 :=
  positive_midpoint (a:=38280192000) (b:=38280314880) (c:=38280437760) (lo:=1641447049) (mid:=1641452184) (hi:=1641457120) (u:=5135) (v:=4936) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280560640=1641462257 :=
  positive_midpoint (a:=38280437760) (b:=38280560640) (c:=38280589062) (lo:=1641457120) (mid:=1641462257) (hi:=1641463410) (u:=5137) (v:=1153) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281052160=1641482306 :=
  positive_midpoint (a:=38280589062) (b:=38281052160) (c:=38281468324) (lo:=1641463410) (mid:=1641482306) (hi:=1641499344) (u:=18896) (v:=17038) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280806400=1641472283 :=
  positive_midpoint (a:=38280589062) (b:=38280806400) (c:=38281052160) (lo:=1641463410) (mid:=1641472283) (hi:=1641482306) (u:=8873) (v:=10023) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280683520=1641467257 :=
  positive_midpoint (a:=38280589062) (b:=38280683520) (c:=38280806400) (lo:=1641463410) (mid:=1641467257) (hi:=1641472283) (u:=3847) (v:=5026) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38280929280=1641477299 :=
  positive_midpoint (a:=38280806400) (b:=38280929280) (c:=38281052160) (lo:=1641472283) (mid:=1641477299) (hi:=1641482306) (u:=5016) (v:=5007) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281297920=1641492475 :=
  positive_midpoint (a:=38281052160) (b:=38281297920) (c:=38281468324) (lo:=1641482306) (mid:=1641492475) (hi:=1641499344) (u:=10169) (v:=6869) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281175040=1641487362 :=
  positive_midpoint (a:=38281052160) (b:=38281175040) (c:=38281297920) (lo:=1641482306) (mid:=1641487362) (hi:=1641492475) (u:=5056) (v:=5113) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281420800=1641497418 :=
  positive_midpoint (a:=38281297920) (b:=38281420800) (c:=38281468324) (lo:=1641492475) (mid:=1641497418) (hi:=1641499344) (u:=4943) (v:=1926) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282403840=1641537583 :=
  positive_midpoint (a:=38281468324) (b:=38282403840) (c:=38283386880) (lo:=1641499344) (mid:=1641537583) (hi:=1641578069) (u:=38239) (v:=40486) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281912320=1641517562 :=
  positive_midpoint (a:=38281468324) (b:=38281912320) (c:=38282403840) (lo:=1641499344) (mid:=1641517562) (hi:=1641537583) (u:=18218) (v:=20021) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281666560=1641507486 :=
  positive_midpoint (a:=38281468324) (b:=38281666560) (c:=38281912320) (lo:=1641499344) (mid:=1641507486) (hi:=1641517562) (u:=8142) (v:=10076) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281543680=1641502459 :=
  positive_midpoint (a:=38281468324) (b:=38281543680) (c:=38281666560) (lo:=1641499344) (mid:=1641502459) (hi:=1641507486) (u:=3115) (v:=5027) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38281789440=1641512457 :=
  positive_midpoint (a:=38281666560) (b:=38281789440) (c:=38281912320) (lo:=1641507486) (mid:=1641512457) (hi:=1641517562) (u:=4971) (v:=5105) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282158080=1641527596 :=
  positive_midpoint (a:=38281912320) (b:=38282158080) (c:=38282403840) (lo:=1641517562) (mid:=1641527596) (hi:=1641537583) (u:=10034) (v:=9987) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282035200=1641522516 :=
  positive_midpoint (a:=38281912320) (b:=38282035200) (c:=38282158080) (lo:=1641517562) (mid:=1641522516) (hi:=1641527596) (u:=4954) (v:=5080) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282280960=1641532610 :=
  positive_midpoint (a:=38282158080) (b:=38282280960) (c:=38282403840) (lo:=1641527596) (mid:=1641532610) (hi:=1641537583) (u:=5014) (v:=4973) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282895360=1641557743 :=
  positive_midpoint (a:=38282403840) (b:=38282895360) (c:=38283386880) (lo:=1641537583) (mid:=1641557743) (hi:=1641578069) (u:=20160) (v:=20326) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282649600=1641547683 :=
  positive_midpoint (a:=38282403840) (b:=38282649600) (c:=38282895360) (lo:=1641537583) (mid:=1641547683) (hi:=1641557743) (u:=10100) (v:=10060) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282526720=1641542631 :=
  positive_midpoint (a:=38282403840) (b:=38282526720) (c:=38282649600) (lo:=1641537583) (mid:=1641542631) (hi:=1641547683) (u:=5048) (v:=5052) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38282772480=1641552735 :=
  positive_midpoint (a:=38282649600) (b:=38282772480) (c:=38282895360) (lo:=1641547683) (mid:=1641552735) (hi:=1641557743) (u:=5052) (v:=5008) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283141120=1641567863 :=
  positive_midpoint (a:=38282895360) (b:=38283141120) (c:=38283386880) (lo:=1641557743) (mid:=1641567863) (hi:=1641578069) (u:=10120) (v:=10206) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283018240=1641562823 :=
  positive_midpoint (a:=38282895360) (b:=38283018240) (c:=38283141120) (lo:=1641557743) (mid:=1641562823) (hi:=1641567863) (u:=5080) (v:=5040) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283264000=1641572872 :=
  positive_midpoint (a:=38283141120) (b:=38283264000) (c:=38283386880) (lo:=1641567863) (mid:=1641572872) (hi:=1641578069) (u:=5009) (v:=5197) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285352960=1641658572 :=
  positive_midpoint (a:=38283386880) (b:=38285352960) (c:=38287319040) (lo:=1641578069) (mid:=1641658572) (hi:=1641738955) (u:=80503) (v:=80383) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284369920=1641618282 :=
  positive_midpoint (a:=38283386880) (b:=38284369920) (c:=38285352960) (lo:=1641578069) (mid:=1641618282) (hi:=1641658572) (u:=40213) (v:=40290) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283878400=1641598270 :=
  positive_midpoint (a:=38283386880) (b:=38283878400) (c:=38284369920) (lo:=1641578069) (mid:=1641598270) (hi:=1641618282) (u:=20201) (v:=20012) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283632640=1641588172 :=
  positive_midpoint (a:=38283386880) (b:=38283632640) (c:=38283878400) (lo:=1641578069) (mid:=1641588172) (hi:=1641598270) (u:=10103) (v:=10098) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283509760=1641583068 :=
  positive_midpoint (a:=38283386880) (b:=38283509760) (c:=38283632640) (lo:=1641578069) (mid:=1641583068) (hi:=1641588172) (u:=4999) (v:=5104) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38283755520=1641593181 :=
  positive_midpoint (a:=38283632640) (b:=38283755520) (c:=38283878400) (lo:=1641588172) (mid:=1641593181) (hi:=1641598270) (u:=5009) (v:=5089) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284124160=1641608344 :=
  positive_midpoint (a:=38283878400) (b:=38284124160) (c:=38284369920) (lo:=1641598270) (mid:=1641608344) (hi:=1641618282) (u:=10074) (v:=9938) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284001280=1641603338 :=
  positive_midpoint (a:=38283878400) (b:=38284001280) (c:=38284124160) (lo:=1641598270) (mid:=1641603338) (hi:=1641608344) (u:=5068) (v:=5006) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284247040=1641613288 :=
  positive_midpoint (a:=38284124160) (b:=38284247040) (c:=38284369920) (lo:=1641608344) (mid:=1641613288) (hi:=1641618282) (u:=4944) (v:=4994) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284861440=1641638353 :=
  positive_midpoint (a:=38284369920) (b:=38284861440) (c:=38285352960) (lo:=1641618282) (mid:=1641638353) (hi:=1641658572) (u:=20071) (v:=20219) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284615680=1641628340 :=
  positive_midpoint (a:=38284369920) (b:=38284615680) (c:=38284861440) (lo:=1641618282) (mid:=1641628340) (hi:=1641638353) (u:=10058) (v:=10013) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284492800=1641623292 :=
  positive_midpoint (a:=38284369920) (b:=38284492800) (c:=38284615680) (lo:=1641618282) (mid:=1641623292) (hi:=1641628340) (u:=5010) (v:=5048) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284738560=1641633384 :=
  positive_midpoint (a:=38284615680) (b:=38284738560) (c:=38284861440) (lo:=1641628340) (mid:=1641633384) (hi:=1641638353) (u:=5044) (v:=4969) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285107200=1641648450 :=
  positive_midpoint (a:=38284861440) (b:=38285107200) (c:=38285352960) (lo:=1641638353) (mid:=1641648450) (hi:=1641658572) (u:=10097) (v:=10122) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38284984320=1641643404 :=
  positive_midpoint (a:=38284861440) (b:=38284984320) (c:=38285107200) (lo:=1641638353) (mid:=1641643404) (hi:=1641648450) (u:=5051) (v:=5046) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285230080=1641653501 :=
  positive_midpoint (a:=38285107200) (b:=38285230080) (c:=38285352960) (lo:=1641648450) (mid:=1641653501) (hi:=1641658572) (u:=5051) (v:=5071) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286336000=1641698825 :=
  positive_midpoint (a:=38285352960) (b:=38286336000) (c:=38287319040) (lo:=1641658572) (mid:=1641698825) (hi:=1641738955) (u:=40253) (v:=40130) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285844480=1641678616 :=
  positive_midpoint (a:=38285352960) (b:=38285844480) (c:=38286336000) (lo:=1641658572) (mid:=1641678616) (hi:=1641698825) (u:=20044) (v:=20209) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285598720=1641668626 :=
  positive_midpoint (a:=38285352960) (b:=38285598720) (c:=38285844480) (lo:=1641658572) (mid:=1641668626) (hi:=1641678616) (u:=10054) (v:=9990) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285475840=1641663595 :=
  positive_midpoint (a:=38285352960) (b:=38285475840) (c:=38285598720) (lo:=1641658572) (mid:=1641663595) (hi:=1641668626) (u:=5023) (v:=5031) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285721600=1641673583 :=
  positive_midpoint (a:=38285598720) (b:=38285721600) (c:=38285844480) (lo:=1641668626) (mid:=1641673583) (hi:=1641678616) (u:=4957) (v:=5033) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286090240=1641688593 :=
  positive_midpoint (a:=38285844480) (b:=38286090240) (c:=38286336000) (lo:=1641678616) (mid:=1641688593) (hi:=1641698825) (u:=9977) (v:=10232) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38285967360=1641683574 :=
  positive_midpoint (a:=38285844480) (b:=38285967360) (c:=38286090240) (lo:=1641678616) (mid:=1641683574) (hi:=1641688593) (u:=4958) (v:=5019) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286213120=1641693691 :=
  positive_midpoint (a:=38286090240) (b:=38286213120) (c:=38286336000) (lo:=1641688593) (mid:=1641693691) (hi:=1641698825) (u:=5098) (v:=5134) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286827520=1641718821 :=
  positive_midpoint (a:=38286336000) (b:=38286827520) (c:=38287319040) (lo:=1641698825) (mid:=1641718821) (hi:=1641738955) (u:=19996) (v:=20134) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286581760=1641708783 :=
  positive_midpoint (a:=38286336000) (b:=38286581760) (c:=38286827520) (lo:=1641698825) (mid:=1641708783) (hi:=1641718821) (u:=9958) (v:=10038) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286458880=1641703811 :=
  positive_midpoint (a:=38286336000) (b:=38286458880) (c:=38286581760) (lo:=1641698825) (mid:=1641703811) (hi:=1641708783) (u:=4986) (v:=4972) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286704640=1641713831 :=
  positive_midpoint (a:=38286581760) (b:=38286704640) (c:=38286827520) (lo:=1641708783) (mid:=1641713831) (hi:=1641718821) (u:=5048) (v:=4990) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38287073280=1641728880 :=
  positive_midpoint (a:=38286827520) (b:=38287073280) (c:=38287319040) (lo:=1641718821) (mid:=1641728880) (hi:=1641738955) (u:=10059) (v:=10075) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38286950400=1641723827 :=
  positive_midpoint (a:=38286827520) (b:=38286950400) (c:=38287073280) (lo:=1641718821) (mid:=1641723827) (hi:=1641728880) (u:=5006) (v:=5053) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38287196160=1641733969 :=
  positive_midpoint (a:=38287073280) (b:=38287196160) (c:=38287319040) (lo:=1641728880) (mid:=1641733969) (hi:=1641738955) (u:=5089) (v:=4986) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank261229FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38280589061:ℕ).primeCounting=1641463410 := c8 h0 h1
theorem rank261223FromCounts (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : (38281468323:ℕ).primeCounting=1641499344 := c16 h0 h1
end ConfirmedCensus38279700480To38783016960
