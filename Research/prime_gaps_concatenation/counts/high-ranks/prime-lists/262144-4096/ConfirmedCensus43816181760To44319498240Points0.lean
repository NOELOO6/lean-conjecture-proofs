module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c32 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819868160=1868132153 :=
  positive_midpoint (a:=43816181760) (b:=43819868160) (c:=43823431680) (lo:=1867981604) (mid:=1868132153) (hi:=1868277479) (u:=150549) (v:=145326) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818024960=1868056903 :=
  positive_midpoint (a:=43816181760) (b:=43818024960) (c:=43819868160) (lo:=1867981604) (mid:=1868056903) (hi:=1868132153) (u:=75299) (v:=75250) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817041920=1868016691 :=
  positive_midpoint (a:=43816181760) (b:=43817041920) (c:=43818024960) (lo:=1867981604) (mid:=1868016691) (hi:=1868056903) (u:=35087) (v:=40212) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816673280=1868001755 :=
  positive_midpoint (a:=43816181760) (b:=43816673280) (c:=43817041920) (lo:=1867981604) (mid:=1868001755) (hi:=1868016691) (u:=20151) (v:=14936) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816427520=1867991648 :=
  positive_midpoint (a:=43816181760) (b:=43816427520) (c:=43816673280) (lo:=1867981604) (mid:=1867991648) (hi:=1868001755) (u:=10044) (v:=10107) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816304640=1867986634 :=
  positive_midpoint (a:=43816181760) (b:=43816304640) (c:=43816427520) (lo:=1867981604) (mid:=1867986634) (hi:=1867991648) (u:=5030) (v:=5014) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816550400=1867996707 :=
  positive_midpoint (a:=43816427520) (b:=43816550400) (c:=43816673280) (lo:=1867991648) (mid:=1867996707) (hi:=1868001755) (u:=5059) (v:=5048) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816796160=1868006722 :=
  positive_midpoint (a:=43816673280) (b:=43816796160) (c:=43817041920) (lo:=1868001755) (mid:=1868006722) (hi:=1868016691) (u:=4967) (v:=9969) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816793225=1868006602 :=
  positive_midpoint (a:=43816673280) (b:=43816793225) (c:=43816796160) (lo:=1868001755) (mid:=1868006602) (hi:=1868006722) (u:=4847) (v:=120) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816919040=1868011721 :=
  positive_midpoint (a:=43816796160) (b:=43816919040) (c:=43817041920) (lo:=1868006722) (mid:=1868011721) (hi:=1868016691) (u:=4999) (v:=4970) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817533440=1868036819 :=
  positive_midpoint (a:=43817041920) (b:=43817533440) (c:=43818024960) (lo:=1868016691) (mid:=1868036819) (hi:=1868056903) (u:=20128) (v:=20084) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817287680=1868026734 :=
  positive_midpoint (a:=43817041920) (b:=43817287680) (c:=43817533440) (lo:=1868016691) (mid:=1868026734) (hi:=1868036819) (u:=10043) (v:=10085) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817164800=1868021753 :=
  positive_midpoint (a:=43817041920) (b:=43817164800) (c:=43817287680) (lo:=1868016691) (mid:=1868021753) (hi:=1868026734) (u:=5062) (v:=4981) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817410560=1868031767 :=
  positive_midpoint (a:=43817287680) (b:=43817410560) (c:=43817533440) (lo:=1868026734) (mid:=1868031767) (hi:=1868036819) (u:=5033) (v:=5052) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817779200=1868046842 :=
  positive_midpoint (a:=43817533440) (b:=43817779200) (c:=43818024960) (lo:=1868036819) (mid:=1868046842) (hi:=1868056903) (u:=10023) (v:=10061) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817656320=1868041869 :=
  positive_midpoint (a:=43817533440) (b:=43817656320) (c:=43817779200) (lo:=1868036819) (mid:=1868041869) (hi:=1868046842) (u:=5050) (v:=4973) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43817902080=1868051921 :=
  positive_midpoint (a:=43817779200) (b:=43817902080) (c:=43818024960) (lo:=1868046842) (mid:=1868051921) (hi:=1868056903) (u:=5079) (v:=4982) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819008000=1868096799 :=
  positive_midpoint (a:=43818024960) (b:=43819008000) (c:=43819868160) (lo:=1868056903) (mid:=1868096799) (hi:=1868132153) (u:=39896) (v:=35354) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818516480=1868076775 :=
  positive_midpoint (a:=43818024960) (b:=43818516480) (c:=43819008000) (lo:=1868056903) (mid:=1868076775) (hi:=1868096799) (u:=19872) (v:=20024) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818270720=1868066833 :=
  positive_midpoint (a:=43818024960) (b:=43818270720) (c:=43818516480) (lo:=1868056903) (mid:=1868066833) (hi:=1868076775) (u:=9930) (v:=9942) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818147840=1868061818 :=
  positive_midpoint (a:=43818024960) (b:=43818147840) (c:=43818270720) (lo:=1868056903) (mid:=1868061818) (hi:=1868066833) (u:=4915) (v:=5015) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818393600=1868071829 :=
  positive_midpoint (a:=43818270720) (b:=43818393600) (c:=43818516480) (lo:=1868066833) (mid:=1868071829) (hi:=1868076775) (u:=4996) (v:=4946) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818762240=1868086731 :=
  positive_midpoint (a:=43818516480) (b:=43818762240) (c:=43819008000) (lo:=1868076775) (mid:=1868086731) (hi:=1868096799) (u:=9956) (v:=10068) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818639360=1868081778 :=
  positive_midpoint (a:=43818516480) (b:=43818639360) (c:=43818762240) (lo:=1868076775) (mid:=1868081778) (hi:=1868086731) (u:=5003) (v:=4953) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43818885120=1868091741 :=
  positive_midpoint (a:=43818762240) (b:=43818885120) (c:=43819008000) (lo:=1868086731) (mid:=1868091741) (hi:=1868096799) (u:=5010) (v:=5058) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819376640=1868111972 :=
  positive_midpoint (a:=43819008000) (b:=43819376640) (c:=43819868160) (lo:=1868096799) (mid:=1868111972) (hi:=1868132153) (u:=15173) (v:=20181) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819130880=1868101756 :=
  positive_midpoint (a:=43819008000) (b:=43819130880) (c:=43819376640) (lo:=1868096799) (mid:=1868101756) (hi:=1868111972) (u:=4957) (v:=10216) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819097239=1868100376 :=
  positive_midpoint (a:=43819008000) (b:=43819097239) (c:=43819130880) (lo:=1868096799) (mid:=1868100376) (hi:=1868101756) (u:=3577) (v:=1380) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819253760=1868106863 :=
  positive_midpoint (a:=43819130880) (b:=43819253760) (c:=43819376640) (lo:=1868101756) (mid:=1868106863) (hi:=1868111972) (u:=5107) (v:=5109) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819622400=1868122020 :=
  positive_midpoint (a:=43819376640) (b:=43819622400) (c:=43819868160) (lo:=1868111972) (mid:=1868122020) (hi:=1868132153) (u:=10048) (v:=10133) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819499520=1868117001 :=
  positive_midpoint (a:=43819376640) (b:=43819499520) (c:=43819622400) (lo:=1868111972) (mid:=1868117001) (hi:=1868122020) (u:=5029) (v:=5019) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819745280=1868127110 :=
  positive_midpoint (a:=43819622400) (b:=43819745280) (c:=43819868160) (lo:=1868122020) (mid:=1868127110) (hi:=1868132153) (u:=5090) (v:=5043) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821588480=1868202365 :=
  positive_midpoint (a:=43819868160) (b:=43821588480) (c:=43823431680) (lo:=1868132153) (mid:=1868202365) (hi:=1868277479) (u:=70212) (v:=75114) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820728320=1868167247 :=
  positive_midpoint (a:=43819868160) (b:=43820728320) (c:=43821588480) (lo:=1868132153) (mid:=1868167247) (hi:=1868202365) (u:=35094) (v:=35118) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820359680=1868152080 :=
  positive_midpoint (a:=43819868160) (b:=43820359680) (c:=43820728320) (lo:=1868132153) (mid:=1868152080) (hi:=1868167247) (u:=19927) (v:=15167) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820113920=1868142177 :=
  positive_midpoint (a:=43819868160) (b:=43820113920) (c:=43820359680) (lo:=1868132153) (mid:=1868142177) (hi:=1868152080) (u:=10024) (v:=9903) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43819991040=1868137191 :=
  positive_midpoint (a:=43819868160) (b:=43819991040) (c:=43820113920) (lo:=1868132153) (mid:=1868137191) (hi:=1868142177) (u:=5038) (v:=4986) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820236800=1868147092 :=
  positive_midpoint (a:=43820113920) (b:=43820236800) (c:=43820359680) (lo:=1868142177) (mid:=1868147092) (hi:=1868152080) (u:=4915) (v:=4988) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820605440=1868162219 :=
  positive_midpoint (a:=43820359680) (b:=43820605440) (c:=43820728320) (lo:=1868152080) (mid:=1868162219) (hi:=1868167247) (u:=10139) (v:=5028) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820482560=1868157134 :=
  positive_midpoint (a:=43820359680) (b:=43820482560) (c:=43820605440) (lo:=1868152080) (mid:=1868157134) (hi:=1868162219) (u:=5054) (v:=5085) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820633384=1868163391 :=
  positive_midpoint (a:=43820605440) (b:=43820633384) (c:=43820728320) (lo:=1868162219) (mid:=1868163391) (hi:=1868167247) (u:=1172) (v:=3856) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821219840=1868187282 :=
  positive_midpoint (a:=43820728320) (b:=43821219840) (c:=43821588480) (lo:=1868167247) (mid:=1868187282) (hi:=1868202365) (u:=20035) (v:=15083) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820974080=1868177232 :=
  positive_midpoint (a:=43820728320) (b:=43820974080) (c:=43821219840) (lo:=1868167247) (mid:=1868177232) (hi:=1868187282) (u:=9985) (v:=10050) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43820851200=1868172231 :=
  positive_midpoint (a:=43820728320) (b:=43820851200) (c:=43820974080) (lo:=1868167247) (mid:=1868172231) (hi:=1868177232) (u:=4984) (v:=5001) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821096960=1868182258 :=
  positive_midpoint (a:=43820974080) (b:=43821096960) (c:=43821219840) (lo:=1868177232) (mid:=1868182258) (hi:=1868187282) (u:=5026) (v:=5024) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821401497=1868194774 :=
  positive_midpoint (a:=43821219840) (b:=43821401497) (c:=43821588480) (lo:=1868187282) (mid:=1868194774) (hi:=1868202365) (u:=7492) (v:=7591) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821342720=1868192359 :=
  positive_midpoint (a:=43821219840) (b:=43821342720) (c:=43821401497) (lo:=1868187282) (mid:=1868192359) (hi:=1868194774) (u:=5077) (v:=2415) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821465600=1868197322 :=
  positive_midpoint (a:=43821401497) (b:=43821465600) (c:=43821588480) (lo:=1868194774) (mid:=1868197322) (hi:=1868202365) (u:=2548) (v:=5043) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822448640=1868237392 :=
  positive_midpoint (a:=43821588480) (b:=43822448640) (c:=43823431680) (lo:=1868202365) (mid:=1868237392) (hi:=1868277479) (u:=35027) (v:=40087) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821957120=1868217288 :=
  positive_midpoint (a:=43821588480) (b:=43821957120) (c:=43822448640) (lo:=1868202365) (mid:=1868217288) (hi:=1868237392) (u:=14923) (v:=20104) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821785563=1868210289 :=
  positive_midpoint (a:=43821588480) (b:=43821785563) (c:=43821957120) (lo:=1868202365) (mid:=1868210289) (hi:=1868217288) (u:=7924) (v:=6999) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821711360=1868207315 :=
  positive_midpoint (a:=43821588480) (b:=43821711360) (c:=43821785563) (lo:=1868202365) (mid:=1868207315) (hi:=1868210289) (u:=4950) (v:=2974) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43821834240=1868212305 :=
  positive_midpoint (a:=43821785563) (b:=43821834240) (c:=43821957120) (lo:=1868210289) (mid:=1868212305) (hi:=1868217288) (u:=2016) (v:=4983) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822202880=1868227382 :=
  positive_midpoint (a:=43821957120) (b:=43822202880) (c:=43822448640) (lo:=1868217288) (mid:=1868227382) (hi:=1868237392) (u:=10094) (v:=10010) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822080000=1868222338 :=
  positive_midpoint (a:=43821957120) (b:=43822080000) (c:=43822202880) (lo:=1868217288) (mid:=1868222338) (hi:=1868227382) (u:=5050) (v:=5044) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822325760=1868232421 :=
  positive_midpoint (a:=43822202880) (b:=43822325760) (c:=43822448640) (lo:=1868227382) (mid:=1868232421) (hi:=1868237392) (u:=5039) (v:=4971) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822940160=1868257485 :=
  positive_midpoint (a:=43822448640) (b:=43822940160) (c:=43823431680) (lo:=1868237392) (mid:=1868257485) (hi:=1868277479) (u:=20093) (v:=19994) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822694400=1868247381 :=
  positive_midpoint (a:=43822448640) (b:=43822694400) (c:=43822940160) (lo:=1868237392) (mid:=1868247381) (hi:=1868257485) (u:=9989) (v:=10104) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822571520=1868242367 :=
  positive_midpoint (a:=43822448640) (b:=43822571520) (c:=43822694400) (lo:=1868237392) (mid:=1868242367) (hi:=1868247381) (u:=4975) (v:=5014) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43822817280=1868252439 :=
  positive_midpoint (a:=43822694400) (b:=43822817280) (c:=43822940160) (lo:=1868247381) (mid:=1868252439) (hi:=1868257485) (u:=5058) (v:=5046) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823185920=1868267449 :=
  positive_midpoint (a:=43822940160) (b:=43823185920) (c:=43823431680) (lo:=1868257485) (mid:=1868267449) (hi:=1868277479) (u:=9964) (v:=10030) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823063040=1868262449 :=
  positive_midpoint (a:=43822940160) (b:=43823063040) (c:=43823185920) (lo:=1868257485) (mid:=1868262449) (hi:=1868267449) (u:=4964) (v:=5000) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823308800=1868272478 :=
  positive_midpoint (a:=43823185920) (b:=43823308800) (c:=43823431680) (lo:=1868267449) (mid:=1868272478) (hi:=1868277479) (u:=5029) (v:=5001) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank228223FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43816793224:ℕ).primeCounting=1868006602 := c5 h0 h1
theorem rank228211FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43819097238:ℕ).primeCounting=1868100376 := c25 h0 h1
theorem rank228203FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43820633383:ℕ).primeCounting=1868163391 := c39 h0 h1
theorem rank228199FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43821401496:ℕ).primeCounting=1868194774 := c46 h0 h1
theorem rank228197FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43821785562:ℕ).primeCounting=1868210289 := c50 h0 h1
end ConfirmedCensus43816181760To44319498240
