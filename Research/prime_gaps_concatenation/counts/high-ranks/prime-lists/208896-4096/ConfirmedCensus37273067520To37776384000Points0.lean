module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus37273067520To37776384000Boundaries
import ConfirmedCensus37273067520To37776384000Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37273067520To37776384000
theorem c32 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276631040=1600239354 :=
  positive_midpoint (a:=37273067520) (b:=37276631040) (c:=37280440320) (lo:=1600093325) (mid:=1600239354) (hi:=1600395472) (u:=146029) (v:=156118) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274910720=1600168927 :=
  positive_midpoint (a:=37273067520) (b:=37274910720) (c:=37276631040) (lo:=1600093325) (mid:=1600168927) (hi:=1600239354) (u:=75602) (v:=70427) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274050560=1600133719 :=
  positive_midpoint (a:=37273067520) (b:=37274050560) (c:=37274910720) (lo:=1600093325) (mid:=1600133719) (hi:=1600168927) (u:=40394) (v:=35208) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273559040=1600113510 :=
  positive_midpoint (a:=37273067520) (b:=37273559040) (c:=37274050560) (lo:=1600093325) (mid:=1600113510) (hi:=1600133719) (u:=20185) (v:=20209) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273313280=1600103426 :=
  positive_midpoint (a:=37273067520) (b:=37273313280) (c:=37273559040) (lo:=1600093325) (mid:=1600103426) (hi:=1600113510) (u:=10101) (v:=10084) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273190400=1600098411 :=
  positive_midpoint (a:=37273067520) (b:=37273190400) (c:=37273313280) (lo:=1600093325) (mid:=1600098411) (hi:=1600103426) (u:=5086) (v:=5015) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273436160=1600108496 :=
  positive_midpoint (a:=37273313280) (b:=37273436160) (c:=37273559040) (lo:=1600103426) (mid:=1600108496) (hi:=1600113510) (u:=5070) (v:=5014) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273804800=1600123649 :=
  positive_midpoint (a:=37273559040) (b:=37273804800) (c:=37274050560) (lo:=1600113510) (mid:=1600123649) (hi:=1600133719) (u:=10139) (v:=10070) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273681920=1600118579 :=
  positive_midpoint (a:=37273559040) (b:=37273681920) (c:=37273804800) (lo:=1600113510) (mid:=1600118579) (hi:=1600123649) (u:=5069) (v:=5070) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273927680=1600128683 :=
  positive_midpoint (a:=37273804800) (b:=37273927680) (c:=37274050560) (lo:=1600123649) (mid:=1600128683) (hi:=1600133719) (u:=5034) (v:=5036) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274419200=1600148744 :=
  positive_midpoint (a:=37274050560) (b:=37274419200) (c:=37274910720) (lo:=1600133719) (mid:=1600148744) (hi:=1600168927) (u:=15025) (v:=20183) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274173440=1600138827 :=
  positive_midpoint (a:=37274050560) (b:=37274173440) (c:=37274419200) (lo:=1600133719) (mid:=1600138827) (hi:=1600148744) (u:=5108) (v:=9917) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274072528=1600134639 :=
  positive_midpoint (a:=37274050560) (b:=37274072528) (c:=37274173440) (lo:=1600133719) (mid:=1600134639) (hi:=1600138827) (u:=920) (v:=4188) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274296320=1600143804 :=
  positive_midpoint (a:=37274173440) (b:=37274296320) (c:=37274419200) (lo:=1600138827) (mid:=1600143804) (hi:=1600148744) (u:=4977) (v:=4940) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274664960=1600158852 :=
  positive_midpoint (a:=37274419200) (b:=37274664960) (c:=37274910720) (lo:=1600148744) (mid:=1600158852) (hi:=1600168927) (u:=10108) (v:=10075) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274542080=1600153794 :=
  positive_midpoint (a:=37274419200) (b:=37274542080) (c:=37274664960) (lo:=1600148744) (mid:=1600153794) (hi:=1600158852) (u:=5050) (v:=5058) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37274787840=1600163922 :=
  positive_midpoint (a:=37274664960) (b:=37274787840) (c:=37274910720) (lo:=1600158852) (mid:=1600163922) (hi:=1600168927) (u:=5070) (v:=5005) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275770880=1600204017 :=
  positive_midpoint (a:=37274910720) (b:=37275770880) (c:=37276631040) (lo:=1600168927) (mid:=1600204017) (hi:=1600239354) (u:=35090) (v:=35337) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275402240=1600188942 :=
  positive_midpoint (a:=37274910720) (b:=37275402240) (c:=37275770880) (lo:=1600168927) (mid:=1600188942) (hi:=1600204017) (u:=20015) (v:=15075) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275156480=1600178915 :=
  positive_midpoint (a:=37274910720) (b:=37275156480) (c:=37275402240) (lo:=1600168927) (mid:=1600178915) (hi:=1600188942) (u:=9988) (v:=10027) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275033600=1600173941 :=
  positive_midpoint (a:=37274910720) (b:=37275033600) (c:=37275156480) (lo:=1600168927) (mid:=1600173941) (hi:=1600178915) (u:=5014) (v:=4974) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275279360=1600183929 :=
  positive_midpoint (a:=37275156480) (b:=37275279360) (c:=37275402240) (lo:=1600178915) (mid:=1600183929) (hi:=1600188942) (u:=5014) (v:=5013) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275648000=1600199000 :=
  positive_midpoint (a:=37275402240) (b:=37275648000) (c:=37275770880) (lo:=1600188942) (mid:=1600199000) (hi:=1600204017) (u:=10058) (v:=5017) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275525120=1600193935 :=
  positive_midpoint (a:=37275402240) (b:=37275525120) (c:=37275648000) (lo:=1600188942) (mid:=1600193935) (hi:=1600199000) (u:=4993) (v:=5065) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275739831=1600202741 :=
  positive_midpoint (a:=37275648000) (b:=37275739831) (c:=37275770880) (lo:=1600199000) (mid:=1600202741) (hi:=1600204017) (u:=3741) (v:=1276) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276262400=1600224227 :=
  positive_midpoint (a:=37275770880) (b:=37276262400) (c:=37276631040) (lo:=1600204017) (mid:=1600224227) (hi:=1600239354) (u:=20210) (v:=15127) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276016640=1600214088 :=
  positive_midpoint (a:=37275770880) (b:=37276016640) (c:=37276262400) (lo:=1600204017) (mid:=1600214088) (hi:=1600224227) (u:=10071) (v:=10139) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37275893760=1600209085 :=
  positive_midpoint (a:=37275770880) (b:=37275893760) (c:=37276016640) (lo:=1600204017) (mid:=1600209085) (hi:=1600214088) (u:=5068) (v:=5003) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276139520=1600219141 :=
  positive_midpoint (a:=37276016640) (b:=37276139520) (c:=37276262400) (lo:=1600214088) (mid:=1600219141) (hi:=1600224227) (u:=5053) (v:=5086) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276385280=1600229269 :=
  positive_midpoint (a:=37276262400) (b:=37276385280) (c:=37276631040) (lo:=1600224227) (mid:=1600229269) (hi:=1600239354) (u:=5042) (v:=10085) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276295631=1600225587 :=
  positive_midpoint (a:=37276262400) (b:=37276295631) (c:=37276385280) (lo:=1600224227) (mid:=1600225587) (hi:=1600229269) (u:=1360) (v:=3682) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276508160=1600234303 :=
  positive_midpoint (a:=37276385280) (b:=37276508160) (c:=37276631040) (lo:=1600229269) (mid:=1600234303) (hi:=1600239354) (u:=5034) (v:=5051) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278474240=1600314886 :=
  positive_midpoint (a:=37276631040) (b:=37278474240) (c:=37280440320) (lo:=1600239354) (mid:=1600314886) (hi:=1600395472) (u:=75532) (v:=80586) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277614080=1600279650 :=
  positive_midpoint (a:=37276631040) (b:=37277614080) (c:=37278474240) (lo:=1600239354) (mid:=1600279650) (hi:=1600314886) (u:=40296) (v:=35236) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277122560=1600259619 :=
  positive_midpoint (a:=37276631040) (b:=37277122560) (c:=37277614080) (lo:=1600239354) (mid:=1600259619) (hi:=1600279650) (u:=20265) (v:=20031) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276876800=1600249417 :=
  positive_midpoint (a:=37276631040) (b:=37276876800) (c:=37277122560) (lo:=1600239354) (mid:=1600249417) (hi:=1600259619) (u:=10063) (v:=10202) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276753920=1600244392 :=
  positive_midpoint (a:=37276631040) (b:=37276753920) (c:=37276876800) (lo:=1600239354) (mid:=1600244392) (hi:=1600249417) (u:=5038) (v:=5025) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37276999680=1600254533 :=
  positive_midpoint (a:=37276876800) (b:=37276999680) (c:=37277122560) (lo:=1600249417) (mid:=1600254533) (hi:=1600259619) (u:=5116) (v:=5086) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277368320=1600269664 :=
  positive_midpoint (a:=37277122560) (b:=37277368320) (c:=37277614080) (lo:=1600259619) (mid:=1600269664) (hi:=1600279650) (u:=10045) (v:=9986) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277245440=1600264710 :=
  positive_midpoint (a:=37277122560) (b:=37277245440) (c:=37277368320) (lo:=1600259619) (mid:=1600264710) (hi:=1600269664) (u:=5091) (v:=4954) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277491200=1600274653 :=
  positive_midpoint (a:=37277368320) (b:=37277491200) (c:=37277614080) (lo:=1600269664) (mid:=1600274653) (hi:=1600279650) (u:=4989) (v:=4997) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278105600=1600299882 :=
  positive_midpoint (a:=37277614080) (b:=37278105600) (c:=37278474240) (lo:=1600279650) (mid:=1600299882) (hi:=1600314886) (u:=20232) (v:=15004) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277859840=1600289781 :=
  positive_midpoint (a:=37277614080) (b:=37277859840) (c:=37278105600) (lo:=1600279650) (mid:=1600289781) (hi:=1600299882) (u:=10131) (v:=10101) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277736960=1600284698 :=
  positive_midpoint (a:=37277614080) (b:=37277736960) (c:=37277859840) (lo:=1600279650) (mid:=1600284698) (hi:=1600289781) (u:=5048) (v:=5083) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37277982720=1600294797 :=
  positive_midpoint (a:=37277859840) (b:=37277982720) (c:=37278105600) (lo:=1600289781) (mid:=1600294797) (hi:=1600299882) (u:=5016) (v:=5085) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278241064=1600305395 :=
  positive_midpoint (a:=37278105600) (b:=37278241064) (c:=37278474240) (lo:=1600299882) (mid:=1600305395) (hi:=1600314886) (u:=5513) (v:=9491) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278228480=1600304872 :=
  positive_midpoint (a:=37278105600) (b:=37278228480) (c:=37278241064) (lo:=1600299882) (mid:=1600304872) (hi:=1600305395) (u:=4990) (v:=523) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278351360=1600309883 :=
  positive_midpoint (a:=37278241064) (b:=37278351360) (c:=37278474240) (lo:=1600305395) (mid:=1600309883) (hi:=1600314886) (u:=4488) (v:=5003) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279457280=1600355080 :=
  positive_midpoint (a:=37278474240) (b:=37279457280) (c:=37280440320) (lo:=1600314886) (mid:=1600355080) (hi:=1600395472) (u:=40194) (v:=40392) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278965760=1600334915 :=
  positive_midpoint (a:=37278474240) (b:=37278965760) (c:=37279457280) (lo:=1600314886) (mid:=1600334915) (hi:=1600355080) (u:=20029) (v:=20165) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278720000=1600324859 :=
  positive_midpoint (a:=37278474240) (b:=37278720000) (c:=37278965760) (lo:=1600314886) (mid:=1600324859) (hi:=1600334915) (u:=9973) (v:=10056) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278597120=1600319907 :=
  positive_midpoint (a:=37278474240) (b:=37278597120) (c:=37278720000) (lo:=1600314886) (mid:=1600319907) (hi:=1600324859) (u:=5021) (v:=4952) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37278842880=1600329904 :=
  positive_midpoint (a:=37278720000) (b:=37278842880) (c:=37278965760) (lo:=1600324859) (mid:=1600329904) (hi:=1600334915) (u:=5045) (v:=5011) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279211520=1600344971 :=
  positive_midpoint (a:=37278965760) (b:=37279211520) (c:=37279457280) (lo:=1600334915) (mid:=1600344971) (hi:=1600355080) (u:=10056) (v:=10109) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279088640=1600339908 :=
  positive_midpoint (a:=37278965760) (b:=37279088640) (c:=37279211520) (lo:=1600334915) (mid:=1600339908) (hi:=1600344971) (u:=4993) (v:=5063) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279334400=1600350027 :=
  positive_midpoint (a:=37279211520) (b:=37279334400) (c:=37279457280) (lo:=1600344971) (mid:=1600350027) (hi:=1600355080) (u:=5056) (v:=5053) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279948800=1600375174 :=
  positive_midpoint (a:=37279457280) (b:=37279948800) (c:=37280440320) (lo:=1600355080) (mid:=1600375174) (hi:=1600395472) (u:=20094) (v:=20298) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279703040=1600365192 :=
  positive_midpoint (a:=37279457280) (b:=37279703040) (c:=37279948800) (lo:=1600355080) (mid:=1600365192) (hi:=1600375174) (u:=10112) (v:=9982) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279580160=1600360120 :=
  positive_midpoint (a:=37279457280) (b:=37279580160) (c:=37279703040) (lo:=1600355080) (mid:=1600360120) (hi:=1600365192) (u:=5040) (v:=5072) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37279825920=1600370174 :=
  positive_midpoint (a:=37279703040) (b:=37279825920) (c:=37279948800) (lo:=1600365192) (mid:=1600370174) (hi:=1600375174) (u:=4982) (v:=5000) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37280194560=1600385376 :=
  positive_midpoint (a:=37279948800) (b:=37280194560) (c:=37280440320) (lo:=1600375174) (mid:=1600385376) (hi:=1600395472) (u:=10202) (v:=10096) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37280071680=1600380320 :=
  positive_midpoint (a:=37279948800) (b:=37280071680) (c:=37280194560) (lo:=1600375174) (mid:=1600380320) (hi:=1600385376) (u:=5146) (v:=5056) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37280317440=1600390430 :=
  positive_midpoint (a:=37280194560) (b:=37280317440) (c:=37280440320) (lo:=1600385376) (mid:=1600390430) (hi:=1600395472) (u:=5054) (v:=5042) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank268283FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37274072527:ℕ).primeCounting=1600134639 := c9 h0 h1
theorem rank268271FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37275739830:ℕ).primeCounting=1600202741 := c23 h0 h1
theorem rank268267FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37276295630:ℕ).primeCounting=1600225587 := c29 h0 h1
theorem rank268253FromCounts (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : (37278241063:ℕ).primeCounting=1600305395 := c46 h0 h1
end ConfirmedCensus37273067520To37776384000
