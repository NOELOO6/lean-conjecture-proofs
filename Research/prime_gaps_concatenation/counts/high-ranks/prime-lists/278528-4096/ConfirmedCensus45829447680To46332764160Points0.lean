module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus45829447680To46332764160Boundaries
import ConfirmedCensus45829447680To46332764160Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus45829447680To46332764160
theorem c32 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833256960=1950226758 :=
  positive_midpoint (a:=45829447680) (b:=45833256960) (c:=45837066240) (lo:=1950071367) (mid:=1950226758) (hi:=1950382113) (u:=155391) (v:=155355) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831404596=1950151193 :=
  positive_midpoint (a:=45829447680) (b:=45831404596) (c:=45833256960) (lo:=1950071367) (mid:=1950151193) (hi:=1950226758) (u:=79826) (v:=75565) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830430720=1950111491 :=
  positive_midpoint (a:=45829447680) (b:=45830430720) (c:=45831404596) (lo:=1950071367) (mid:=1950111491) (hi:=1950151193) (u:=40124) (v:=39702) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45829939200=1950091448 :=
  positive_midpoint (a:=45829447680) (b:=45829939200) (c:=45830430720) (lo:=1950071367) (mid:=1950091448) (hi:=1950111491) (u:=20081) (v:=20043) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45829693440=1950081420 :=
  positive_midpoint (a:=45829447680) (b:=45829693440) (c:=45829939200) (lo:=1950071367) (mid:=1950081420) (hi:=1950091448) (u:=10053) (v:=10028) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45829570560=1950076376 :=
  positive_midpoint (a:=45829447680) (b:=45829570560) (c:=45829693440) (lo:=1950071367) (mid:=1950076376) (hi:=1950081420) (u:=5009) (v:=5044) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45829816320=1950086442 :=
  positive_midpoint (a:=45829693440) (b:=45829816320) (c:=45829939200) (lo:=1950081420) (mid:=1950086442) (hi:=1950091448) (u:=5022) (v:=5006) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830184960=1950101464 :=
  positive_midpoint (a:=45829939200) (b:=45830184960) (c:=45830430720) (lo:=1950091448) (mid:=1950101464) (hi:=1950111491) (u:=10016) (v:=10027) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830062080=1950096486 :=
  positive_midpoint (a:=45829939200) (b:=45830062080) (c:=45830184960) (lo:=1950091448) (mid:=1950096486) (hi:=1950101464) (u:=5038) (v:=4978) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830307840=1950106495 :=
  positive_midpoint (a:=45830184960) (b:=45830307840) (c:=45830430720) (lo:=1950101464) (mid:=1950106495) (hi:=1950111491) (u:=5031) (v:=4996) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830922240=1950131547 :=
  positive_midpoint (a:=45830430720) (b:=45830922240) (c:=45831404596) (lo:=1950111491) (mid:=1950131547) (hi:=1950151193) (u:=20056) (v:=19646) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830676480=1950121500 :=
  positive_midpoint (a:=45830430720) (b:=45830676480) (c:=45830922240) (lo:=1950111491) (mid:=1950121500) (hi:=1950131547) (u:=10009) (v:=10047) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830553600=1950116530 :=
  positive_midpoint (a:=45830430720) (b:=45830553600) (c:=45830676480) (lo:=1950111491) (mid:=1950116530) (hi:=1950121500) (u:=5039) (v:=4970) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45830799360=1950126573 :=
  positive_midpoint (a:=45830676480) (b:=45830799360) (c:=45830922240) (lo:=1950121500) (mid:=1950126573) (hi:=1950131547) (u:=5073) (v:=4974) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831168000=1950141600 :=
  positive_midpoint (a:=45830922240) (b:=45831168000) (c:=45831404596) (lo:=1950131547) (mid:=1950141600) (hi:=1950151193) (u:=10053) (v:=9593) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831045120=1950136576 :=
  positive_midpoint (a:=45830922240) (b:=45831045120) (c:=45831168000) (lo:=1950131547) (mid:=1950136576) (hi:=1950141600) (u:=5029) (v:=5024) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831290880=1950146540 :=
  positive_midpoint (a:=45831168000) (b:=45831290880) (c:=45831404596) (lo:=1950141600) (mid:=1950146540) (hi:=1950151193) (u:=4940) (v:=4653) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832273920=1950186699 :=
  positive_midpoint (a:=45831404596) (b:=45832273920) (c:=45833256960) (lo:=1950151193) (mid:=1950186699) (hi:=1950226758) (u:=35506) (v:=40059) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831782400=1950166637 :=
  positive_midpoint (a:=45831404596) (b:=45831782400) (c:=45832273920) (lo:=1950151193) (mid:=1950166637) (hi:=1950186699) (u:=15444) (v:=20062) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831536640=1950156604 :=
  positive_midpoint (a:=45831404596) (b:=45831536640) (c:=45831782400) (lo:=1950151193) (mid:=1950156604) (hi:=1950166637) (u:=5411) (v:=10033) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831413760=1950151592 :=
  positive_midpoint (a:=45831404596) (b:=45831413760) (c:=45831536640) (lo:=1950151193) (mid:=1950151592) (hi:=1950156604) (u:=399) (v:=5012) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831659520=1950161579 :=
  positive_midpoint (a:=45831536640) (b:=45831659520) (c:=45831782400) (lo:=1950156604) (mid:=1950161579) (hi:=1950166637) (u:=4975) (v:=5058) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832028160=1950176778 :=
  positive_midpoint (a:=45831782400) (b:=45832028160) (c:=45832273920) (lo:=1950166637) (mid:=1950176778) (hi:=1950186699) (u:=10141) (v:=9921) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45831905280=1950171736 :=
  positive_midpoint (a:=45831782400) (b:=45831905280) (c:=45832028160) (lo:=1950166637) (mid:=1950171736) (hi:=1950176778) (u:=5099) (v:=5042) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832151040=1950181713 :=
  positive_midpoint (a:=45832028160) (b:=45832151040) (c:=45832273920) (lo:=1950176778) (mid:=1950181713) (hi:=1950186699) (u:=4935) (v:=4986) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832765440=1950206871 :=
  positive_midpoint (a:=45832273920) (b:=45832765440) (c:=45833256960) (lo:=1950186699) (mid:=1950206871) (hi:=1950226758) (u:=20172) (v:=19887) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832519680=1950196872 :=
  positive_midpoint (a:=45832273920) (b:=45832519680) (c:=45832765440) (lo:=1950186699) (mid:=1950196872) (hi:=1950206871) (u:=10173) (v:=9999) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832396800=1950191738 :=
  positive_midpoint (a:=45832273920) (b:=45832396800) (c:=45832519680) (lo:=1950186699) (mid:=1950191738) (hi:=1950196872) (u:=5039) (v:=5134) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832642560=1950201964 :=
  positive_midpoint (a:=45832519680) (b:=45832642560) (c:=45832765440) (lo:=1950196872) (mid:=1950201964) (hi:=1950206871) (u:=5092) (v:=4907) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833011200=1950216820 :=
  positive_midpoint (a:=45832765440) (b:=45833011200) (c:=45833256960) (lo:=1950206871) (mid:=1950216820) (hi:=1950226758) (u:=9949) (v:=9938) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45832888320=1950211875 :=
  positive_midpoint (a:=45832765440) (b:=45832888320) (c:=45833011200) (lo:=1950206871) (mid:=1950211875) (hi:=1950216820) (u:=5004) (v:=4945) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833134080=1950221739 :=
  positive_midpoint (a:=45833011200) (b:=45833134080) (c:=45833256960) (lo:=1950216820) (mid:=1950221739) (hi:=1950226758) (u:=4919) (v:=5019) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835223040=1950306989 :=
  positive_midpoint (a:=45833256960) (b:=45835223040) (c:=45837066240) (lo:=1950226758) (mid:=1950306989) (hi:=1950382113) (u:=80231) (v:=75124) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834240000=1950266675 :=
  positive_midpoint (a:=45833256960) (b:=45834240000) (c:=45835223040) (lo:=1950226758) (mid:=1950266675) (hi:=1950306989) (u:=39917) (v:=40314) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833748480=1950246706 :=
  positive_midpoint (a:=45833256960) (b:=45833748480) (c:=45834240000) (lo:=1950226758) (mid:=1950246706) (hi:=1950266675) (u:=19948) (v:=19969) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833502720=1950236725 :=
  positive_midpoint (a:=45833256960) (b:=45833502720) (c:=45833748480) (lo:=1950226758) (mid:=1950236725) (hi:=1950246706) (u:=9967) (v:=9981) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833379840=1950231761 :=
  positive_midpoint (a:=45833256960) (b:=45833379840) (c:=45833502720) (lo:=1950226758) (mid:=1950231761) (hi:=1950236725) (u:=5003) (v:=4964) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833625600=1950241689 :=
  positive_midpoint (a:=45833502720) (b:=45833625600) (c:=45833748480) (lo:=1950236725) (mid:=1950241689) (hi:=1950246706) (u:=4964) (v:=5017) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833994240=1950256737 :=
  positive_midpoint (a:=45833748480) (b:=45833994240) (c:=45834240000) (lo:=1950246706) (mid:=1950256737) (hi:=1950266675) (u:=10031) (v:=9938) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45833871360=1950251729 :=
  positive_midpoint (a:=45833748480) (b:=45833871360) (c:=45833994240) (lo:=1950246706) (mid:=1950251729) (hi:=1950256737) (u:=5023) (v:=5008) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834117120=1950261723 :=
  positive_midpoint (a:=45833994240) (b:=45834117120) (c:=45834240000) (lo:=1950256737) (mid:=1950261723) (hi:=1950266675) (u:=4986) (v:=4952) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834731520=1950286934 :=
  positive_midpoint (a:=45834240000) (b:=45834731520) (c:=45835223040) (lo:=1950266675) (mid:=1950286934) (hi:=1950306989) (u:=20259) (v:=20055) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834485760=1950276864 :=
  positive_midpoint (a:=45834240000) (b:=45834485760) (c:=45834731520) (lo:=1950266675) (mid:=1950276864) (hi:=1950286934) (u:=10189) (v:=10070) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834362880=1950271806 :=
  positive_midpoint (a:=45834240000) (b:=45834362880) (c:=45834485760) (lo:=1950266675) (mid:=1950271806) (hi:=1950276864) (u:=5131) (v:=5058) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834608640=1950281917 :=
  positive_midpoint (a:=45834485760) (b:=45834608640) (c:=45834731520) (lo:=1950276864) (mid:=1950281917) (hi:=1950286934) (u:=5053) (v:=5017) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834977280=1950296970 :=
  positive_midpoint (a:=45834731520) (b:=45834977280) (c:=45835223040) (lo:=1950286934) (mid:=1950296970) (hi:=1950306989) (u:=10036) (v:=10019) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45834854400=1950291904 :=
  positive_midpoint (a:=45834731520) (b:=45834854400) (c:=45834977280) (lo:=1950286934) (mid:=1950291904) (hi:=1950296970) (u:=4970) (v:=5066) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835100160=1950301977 :=
  positive_midpoint (a:=45834977280) (b:=45835100160) (c:=45835223040) (lo:=1950296970) (mid:=1950301977) (hi:=1950306989) (u:=5007) (v:=5012) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836083200=1950342019 :=
  positive_midpoint (a:=45835223040) (b:=45836083200) (c:=45837066240) (lo:=1950306989) (mid:=1950342019) (hi:=1950382113) (u:=35030) (v:=40094) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835606016=1950322581 :=
  positive_midpoint (a:=45835223040) (b:=45835606016) (c:=45836083200) (lo:=1950306989) (mid:=1950322581) (hi:=1950342019) (u:=15592) (v:=19438) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835468800=1950317039 :=
  positive_midpoint (a:=45835223040) (b:=45835468800) (c:=45835606016) (lo:=1950306989) (mid:=1950317039) (hi:=1950322581) (u:=10050) (v:=5542) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835345920=1950311954 :=
  positive_midpoint (a:=45835223040) (b:=45835345920) (c:=45835468800) (lo:=1950306989) (mid:=1950311954) (hi:=1950317039) (u:=4965) (v:=5085) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835591680=1950322014 :=
  positive_midpoint (a:=45835468800) (b:=45835591680) (c:=45835606016) (lo:=1950317039) (mid:=1950322014) (hi:=1950322581) (u:=4975) (v:=567) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835837440=1950332081 :=
  positive_midpoint (a:=45835606016) (b:=45835837440) (c:=45836083200) (lo:=1950322581) (mid:=1950332081) (hi:=1950342019) (u:=9500) (v:=9938) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835714560=1950327065 :=
  positive_midpoint (a:=45835606016) (b:=45835714560) (c:=45835837440) (lo:=1950322581) (mid:=1950327065) (hi:=1950332081) (u:=4484) (v:=5016) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45835960320=1950337058 :=
  positive_midpoint (a:=45835837440) (b:=45835960320) (c:=45836083200) (lo:=1950332081) (mid:=1950337058) (hi:=1950342019) (u:=4977) (v:=4961) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836574720=1950362080 :=
  positive_midpoint (a:=45836083200) (b:=45836574720) (c:=45837066240) (lo:=1950342019) (mid:=1950362080) (hi:=1950382113) (u:=20061) (v:=20033) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836328960=1950352057 :=
  positive_midpoint (a:=45836083200) (b:=45836328960) (c:=45836574720) (lo:=1950342019) (mid:=1950352057) (hi:=1950362080) (u:=10038) (v:=10023) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836206080=1950347076 :=
  positive_midpoint (a:=45836083200) (b:=45836206080) (c:=45836328960) (lo:=1950342019) (mid:=1950347076) (hi:=1950352057) (u:=5057) (v:=4981) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836451840=1950357015 :=
  positive_midpoint (a:=45836328960) (b:=45836451840) (c:=45836574720) (lo:=1950352057) (mid:=1950357015) (hi:=1950362080) (u:=4958) (v:=5065) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836820480=1950372163 :=
  positive_midpoint (a:=45836574720) (b:=45836820480) (c:=45837066240) (lo:=1950362080) (mid:=1950372163) (hi:=1950382113) (u:=10083) (v:=9950) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836697600=1950367009 :=
  positive_midpoint (a:=45836574720) (b:=45836697600) (c:=45836820480) (lo:=1950362080) (mid:=1950367009) (hi:=1950372163) (u:=4929) (v:=5154) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45836943360=1950377055 :=
  positive_midpoint (a:=45836820480) (b:=45836943360) (c:=45837066240) (lo:=1950372163) (mid:=1950377055) (hi:=1950382113) (u:=4892) (v:=5058) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank218191FromCounts (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : (45831404595:ℕ).primeCounting=1950151193 := c16 h0 h1
theorem rank218171FromCounts (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : (45835606015:ℕ).primeCounting=1950322581 := c52 h0 h1
end ConfirmedCensus45829447680To46332764160
