import CapsuleBounds
import CensusBounds32768At388894720
import CensusBounds32768At388927488
import CensusBounds32768At388960256
import CensusBounds32768At388993024
import CensusBounds32768At389025792
import CensusBounds32768At389058560
import CensusBounds32768At389091328
import CensusBounds32768At389124096
import CensusBounds32768At389156864
import CensusBounds32768At389189632
import CensusBounds32768At389222400
import CensusBounds32768At389255168
import CensusBounds32768At389287936
import CensusBounds32768At389320704
import CensusBounds32768At389353472
import CensusBounds32768At389386240
import CensusBounds32768At389419008
import CensusBounds32768At389451776
import CensusBounds32768At389484544
import CensusBounds32768At389517312
import CensusBounds32768At389550080
import CensusBounds32768At389582848
import CensusBounds32768At389615616
import CensusBounds32768At389648384
import CensusBounds32768At389681152
import CensusBounds32768At389713920
import CensusBounds32768At389746688
import CensusBounds32768At389779456
import CensusBounds32768At389812224
import CensusBounds32768At389844992
import CensusBounds32768At389877760
import CensusBounds32768At389910528
import CensusBounds32768At389943296
import CensusBounds32768At389976064
import CensusBounds32768At390008832
import CensusBounds32768At390041600
import CensusBounds32768At390074368
import CensusBounds32768At390107136
import CensusBounds32768At390139904
import CensusBounds32768At390172672
import CensusBounds32768At390205440
import CensusBounds32768At390238208
import CensusBounds32768At390270976
import CensusBounds32768At390303744
import CensusBounds32768At390336512
import CensusBounds32768At390369280
import CensusBounds32768At390402048
import CensusBounds32768At390434816
import CensusBounds32768At390467584
import CensusBounds32768At390500352
import CensusBounds32768At390533120
import CensusBounds32768At390565888
import CensusBounds32768At390598656
import CensusBounds32768At390631424
import CensusBounds32768At390664192
import CensusBounds32768At390696960
import CensusBounds32768At390729728
import CensusBounds32768At390762496
import CensusBounds32768At390795264
import CensusBounds32768At390828032
import CensusBounds32768At390860800
import CensusBounds32768At390893568
import CensusBounds32768At390926336
import CensusBounds32768At390959104
import PrimeCensusAnchors15End
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.Wheel30
namespace ConfirmedCensus11666841600To11729756160
private theorem c0 : Nat.count Nat.Prime 11666841600=527192998 := FiroozCount.PrimeCensusAnchors15.tile512
private theorem c851 : Nat.count Nat.Prime 11729756160=529907158 := FiroozCount.PrimeCensusAnchors15.tile1024
private theorem b1_3 : Nat.count Nat.Prime 11667154743≤Nat.count Nat.Prime 11666964480+8193 :=
  join_count_delta (a:=11666964480) (b:=11667087360) (c:=11667154743) (u:=5298) (v:=2895) (w:=8193) CensusBounds32768At388894720.bound11666964480_11667087360 CensusBounds32768At388894720.bound11667087360_11667154743 (by decide)
private theorem b0_3 : Nat.count Nat.Prime 11667154743≤Nat.count Nat.Prime 11666841600+13551 :=
  join_count_delta (a:=11666841600) (b:=11666964480) (c:=11667154743) (u:=5358) (v:=8193) (w:=13551) CensusBounds32768At388894720.bound11666841600_11666964480 b1_3 (by decide)
private theorem b4_6 : Nat.count Nat.Prime 11667333120≤Nat.count Nat.Prime 11667210240+5300 :=
  join_count_delta (a:=11667210240) (b:=11667263642) (c:=11667333120) (u:=2297) (v:=3003) (w:=5300) CensusBounds32768At388894720.bound11667210240_11667263642 CensusBounds32768At388894720.bound11667263642_11667333120 (by decide)
private theorem b3_6 : Nat.count Nat.Prime 11667333120≤Nat.count Nat.Prime 11667154743+7713 :=
  join_count_delta (a:=11667154743) (b:=11667210240) (c:=11667333120) (u:=2413) (v:=5300) (w:=7713) CensusBounds32768At388894720.bound11667154743_11667210240 b4_6 (by decide)
private theorem b0_6 : Nat.count Nat.Prime 11667333120≤Nat.count Nat.Prime 11666841600+21264 :=
  join_count_delta (a:=11666841600) (b:=11667154743) (c:=11667333120) (u:=13551) (v:=7713) (w:=21264) b0_3 b3_6 (by decide)
private theorem b7_9 : Nat.count Nat.Prime 11667508672≤Nat.count Nat.Prime 11667456000+2254 :=
  join_count_delta (a:=11667456000) (b:=11667481446) (c:=11667508672) (u:=1114) (v:=1140) (w:=2254) CensusBounds32768At388894720.bound11667456000_11667481446 CensusBounds32768At388894720.bound11667481446_11667508672 (by decide)
private theorem b6_9 : Nat.count Nat.Prime 11667508672≤Nat.count Nat.Prime 11667333120+7532 :=
  join_count_delta (a:=11667333120) (b:=11667456000) (c:=11667508672) (u:=5278) (v:=2254) (w:=7532) CensusBounds32768At388894720.bound11667333120_11667456000 b7_9 (by decide)
private theorem b9_11 : Nat.count Nat.Prime 11667672032≤Nat.count Nat.Prime 11667508672+7034 :=
  join_count_delta (a:=11667508672) (b:=11667578880) (c:=11667672032) (u:=3095) (v:=3939) (w:=7034) CensusBounds32768At388894720.bound11667508672_11667578880 CensusBounds32768At388894720.bound11667578880_11667672032 (by decide)
private theorem b11_13 : Nat.count Nat.Prime 11667824640≤Nat.count Nat.Prime 11667672032+6638 :=
  join_count_delta (a:=11667672032) (b:=11667701760) (c:=11667824640) (u:=1270) (v:=5368) (w:=6638) CensusBounds32768At388894720.bound11667672032_11667701760 CensusBounds32768At388894720.bound11667701760_11667824640 (by decide)
private theorem b9_13 : Nat.count Nat.Prime 11667824640≤Nat.count Nat.Prime 11667508672+13672 :=
  join_count_delta (a:=11667508672) (b:=11667672032) (c:=11667824640) (u:=7034) (v:=6638) (w:=13672) b9_11 b11_13 (by decide)
private theorem b6_13 : Nat.count Nat.Prime 11667824640≤Nat.count Nat.Prime 11667333120+21204 :=
  join_count_delta (a:=11667333120) (b:=11667508672) (c:=11667824640) (u:=7532) (v:=13672) (w:=21204) b6_9 b9_13 (by decide)
private theorem b0_13 : Nat.count Nat.Prime 11667824640≤Nat.count Nat.Prime 11666841600+42468 :=
  join_count_delta (a:=11666841600) (b:=11667333120) (c:=11667824640) (u:=21264) (v:=21204) (w:=42468) b0_6 b6_13 (by decide)
private theorem b14_16 : Nat.count Nat.Prime 11667971535≤Nat.count Nat.Prime 11667889851+3536 :=
  join_count_delta (a:=11667889851) (b:=11667947520) (c:=11667971535) (u:=2521) (v:=1015) (w:=3536) CensusBounds32768At388927488.bound11667889851_11667947520 CensusBounds32768At388927488.bound11667947520_11667971535 (by decide)
private theorem b13_16 : Nat.count Nat.Prime 11667971535≤Nat.count Nat.Prime 11667824640+6347 :=
  join_count_delta (a:=11667824640) (b:=11667889851) (c:=11667971535) (u:=2811) (v:=3536) (w:=6347) CensusBounds32768At388927488.bound11667824640_11667889851 b14_16 (by decide)
private theorem b17_19 : Nat.count Nat.Prime 11668193280≤Nat.count Nat.Prime 11668070400+5341 :=
  join_count_delta (a:=11668070400) (b:=11668080450) (c:=11668193280) (u:=424) (v:=4917) (w:=5341) CensusBounds32768At388927488.bound11668070400_11668080450 CensusBounds32768At388927488.bound11668080450_11668193280 (by decide)
private theorem b16_19 : Nat.count Nat.Prime 11668193280≤Nat.count Nat.Prime 11667971535+9690 :=
  join_count_delta (a:=11667971535) (b:=11668070400) (c:=11668193280) (u:=4349) (v:=5341) (w:=9690) CensusBounds32768At388927488.bound11667971535_11668070400 b17_19 (by decide)
private theorem b13_19 : Nat.count Nat.Prime 11668193280≤Nat.count Nat.Prime 11667824640+16037 :=
  join_count_delta (a:=11667824640) (b:=11667971535) (c:=11668193280) (u:=6347) (v:=9690) (w:=16037) b13_16 b16_19 (by decide)
private theorem b20_22 : Nat.count Nat.Prime 11668316160≤Nat.count Nat.Prime 11668216595+4245 :=
  join_count_delta (a:=11668216595) (b:=11668243825) (c:=11668316160) (u:=1169) (v:=3076) (w:=4245) CensusBounds32768At388927488.bound11668216595_11668243825 CensusBounds32768At388927488.bound11668243825_11668316160 (by decide)
private theorem b19_22 : Nat.count Nat.Prime 11668316160≤Nat.count Nat.Prime 11668193280+5280 :=
  join_count_delta (a:=11668193280) (b:=11668216595) (c:=11668316160) (u:=1035) (v:=4245) (w:=5280) CensusBounds32768At388927488.bound11668193280_11668216595 b20_22 (by decide)
private theorem b22_24 : Nat.count Nat.Prime 11668461666≤Nat.count Nat.Prime 11668316160+6275 :=
  join_count_delta (a:=11668316160) (b:=11668439040) (c:=11668461666) (u:=5318) (v:=957) (w:=6275) CensusBounds32768At388927488.bound11668316160_11668439040 CensusBounds32768At388927488.bound11668439040_11668461666 (by decide)
private theorem b24_26 : Nat.count Nat.Prime 11668561920≤Nat.count Nat.Prime 11668461666+4388 :=
  join_count_delta (a:=11668461666) (b:=11668488896) (c:=11668561920) (u:=1223) (v:=3165) (w:=4388) CensusBounds32768At388927488.bound11668461666_11668488896 CensusBounds32768At388927488.bound11668488896_11668561920 (by decide)
private theorem b22_26 : Nat.count Nat.Prime 11668561920≤Nat.count Nat.Prime 11668316160+10663 :=
  join_count_delta (a:=11668316160) (b:=11668461666) (c:=11668561920) (u:=6275) (v:=4388) (w:=10663) b22_24 b24_26 (by decide)
private theorem b19_26 : Nat.count Nat.Prime 11668561920≤Nat.count Nat.Prime 11668193280+15943 :=
  join_count_delta (a:=11668193280) (b:=11668316160) (c:=11668561920) (u:=5280) (v:=10663) (w:=15943) b19_22 b22_26 (by decide)
private theorem b13_26 : Nat.count Nat.Prime 11668561920≤Nat.count Nat.Prime 11667824640+31980 :=
  join_count_delta (a:=11667824640) (b:=11668193280) (c:=11668561920) (u:=16037) (v:=15943) (w:=31980) b13_19 b19_26 (by decide)
private theorem b0_26 : Nat.count Nat.Prime 11668561920≤Nat.count Nat.Prime 11666841600+74448 :=
  join_count_delta (a:=11666841600) (b:=11667824640) (c:=11668561920) (u:=42468) (v:=31980) (w:=74448) b0_13 b13_26 (by decide)
private theorem b27_29 : Nat.count Nat.Prime 11668807680≤Nat.count Nat.Prime 11668684800+5288 :=
  join_count_delta (a:=11668684800) (b:=11668706746) (c:=11668807680) (u:=932) (v:=4356) (w:=5288) CensusBounds32768At388927488.bound11668684800_11668706746 CensusBounds32768At388927488.bound11668706746_11668807680 (by decide)
private theorem b26_29 : Nat.count Nat.Prime 11668807680≤Nat.count Nat.Prime 11668561920+10603 :=
  join_count_delta (a:=11668561920) (b:=11668684800) (c:=11668807680) (u:=5315) (v:=5288) (w:=10603) CensusBounds32768At388927488.bound11668561920_11668684800 b27_29 (by decide)
private theorem b30_32 : Nat.count Nat.Prime 11669053440≤Nat.count Nat.Prime 11668930560+5232 :=
  join_count_delta (a:=11668930560) (b:=11669033536) (c:=11669053440) (u:=4413) (v:=819) (w:=5232) CensusBounds32768At388960256.bound11668930560_11669033536 CensusBounds32768At388960256.bound11669033536_11669053440 (by decide)
private theorem b29_32 : Nat.count Nat.Prime 11669053440≤Nat.count Nat.Prime 11668807680+10473 :=
  join_count_delta (a:=11668807680) (b:=11668930560) (c:=11669053440) (u:=5241) (v:=5232) (w:=10473) CensusBounds32768At388960256.bound11668807680_11668930560 b30_32 (by decide)
private theorem b26_32 : Nat.count Nat.Prime 11669053440≤Nat.count Nat.Prime 11668561920+21076 :=
  join_count_delta (a:=11668561920) (b:=11668807680) (c:=11669053440) (u:=10603) (v:=10473) (w:=21076) b26_29 b29_32 (by decide)
private theorem b33_35 : Nat.count Nat.Prime 11669305875≤Nat.count Nat.Prime 11669176320+5575 :=
  join_count_delta (a:=11669176320) (b:=11669299200) (c:=11669305875) (u:=5280) (v:=295) (w:=5575) CensusBounds32768At388960256.bound11669176320_11669299200 CensusBounds32768At388960256.bound11669299200_11669305875 (by decide)
private theorem b32_35 : Nat.count Nat.Prime 11669305875≤Nat.count Nat.Prime 11669053440+10922 :=
  join_count_delta (a:=11669053440) (b:=11669176320) (c:=11669305875) (u:=5347) (v:=5575) (w:=10922) CensusBounds32768At388960256.bound11669053440_11669176320 b33_35 (by decide)
private theorem b35_37 : Nat.count Nat.Prime 11669422080≤Nat.count Nat.Prime 11669305875+5033 :=
  join_count_delta (a:=11669305875) (b:=11669387579) (c:=11669422080) (u:=3522) (v:=1511) (w:=5033) CensusBounds32768At388960256.bound11669305875_11669387579 CensusBounds32768At388960256.bound11669387579_11669422080 (by decide)
private theorem b37_39 : Nat.count Nat.Prime 11669544960≤Nat.count Nat.Prime 11669422080+5276 :=
  join_count_delta (a:=11669422080) (b:=11669442049) (c:=11669544960) (u:=843) (v:=4433) (w:=5276) CensusBounds32768At388960256.bound11669422080_11669442049 CensusBounds32768At388960256.bound11669442049_11669544960 (by decide)
private theorem b35_39 : Nat.count Nat.Prime 11669544960≤Nat.count Nat.Prime 11669305875+10309 :=
  join_count_delta (a:=11669305875) (b:=11669422080) (c:=11669544960) (u:=5033) (v:=5276) (w:=10309) b35_37 b37_39 (by decide)
private theorem b32_39 : Nat.count Nat.Prime 11669544960≤Nat.count Nat.Prime 11669053440+21231 :=
  join_count_delta (a:=11669053440) (b:=11669305875) (c:=11669544960) (u:=10922) (v:=10309) (w:=21231) b32_35 b35_39 (by decide)
private theorem b26_39 : Nat.count Nat.Prime 11669544960≤Nat.count Nat.Prime 11668561920+42307 :=
  join_count_delta (a:=11668561920) (b:=11669053440) (c:=11669544960) (u:=21076) (v:=21231) (w:=42307) b26_32 b32_39 (by decide)
private theorem b40_42 : Nat.count Nat.Prime 11669790720≤Nat.count Nat.Prime 11669605463+7907 :=
  join_count_delta (a:=11669605463) (b:=11669667840) (c:=11669790720) (u:=2610) (v:=5297) (w:=7907) CensusBounds32768At388960256.bound11669605463_11669667840 CensusBounds32768At388960256.bound11669667840_11669790720 (by decide)
private theorem b39_42 : Nat.count Nat.Prime 11669790720≤Nat.count Nat.Prime 11669544960+10506 :=
  join_count_delta (a:=11669544960) (b:=11669605463) (c:=11669790720) (u:=2599) (v:=7907) (w:=10506) CensusBounds32768At388960256.bound11669544960_11669605463 b40_42 (by decide)
private theorem b42_44 : Nat.count Nat.Prime 11669913600≤Nat.count Nat.Prime 11669790720+5320 :=
  join_count_delta (a:=11669790720) (b:=11669850591) (c:=11669913600) (u:=2602) (v:=2718) (w:=5320) CensusBounds32768At388993024.bound11669790720_11669850591 CensusBounds32768At388993024.bound11669850591_11669913600 (by decide)
private theorem b44_46 : Nat.count Nat.Prime 11669959541≤Nat.count Nat.Prime 11669913600+1988 :=
  join_count_delta (a:=11669913600) (b:=11669932303) (c:=11669959541) (u:=810) (v:=1178) (w:=1988) CensusBounds32768At388993024.bound11669913600_11669932303 CensusBounds32768At388993024.bound11669932303_11669959541 (by decide)
private theorem b42_46 : Nat.count Nat.Prime 11669959541≤Nat.count Nat.Prime 11669790720+7308 :=
  join_count_delta (a:=11669790720) (b:=11669913600) (c:=11669959541) (u:=5320) (v:=1988) (w:=7308) b42_44 b44_46 (by decide)
private theorem b39_46 : Nat.count Nat.Prime 11669959541≤Nat.count Nat.Prime 11669544960+17814 :=
  join_count_delta (a:=11669544960) (b:=11669790720) (c:=11669959541) (u:=10506) (v:=7308) (w:=17814) b39_42 b42_46 (by decide)
private theorem b47_49 : Nat.count Nat.Prime 11670159360≤Nat.count Nat.Prime 11670014016+6291 :=
  join_count_delta (a:=11670014016) (b:=11670036480) (c:=11670159360) (u:=962) (v:=5329) (w:=6291) CensusBounds32768At388993024.bound11670014016_11670036480 CensusBounds32768At388993024.bound11670036480_11670159360 (by decide)
private theorem b46_49 : Nat.count Nat.Prime 11670159360≤Nat.count Nat.Prime 11669959541+8676 :=
  join_count_delta (a:=11669959541) (b:=11670014016) (c:=11670159360) (u:=2385) (v:=6291) (w:=8676) CensusBounds32768At388993024.bound11669959541_11670014016 b47_49 (by decide)
private theorem b49_51 : Nat.count Nat.Prime 11670405120≤Nat.count Nat.Prime 11670159360+10621 :=
  join_count_delta (a:=11670159360) (b:=11670282240) (c:=11670405120) (u:=5300) (v:=5321) (w:=10621) CensusBounds32768At388993024.bound11670159360_11670282240 CensusBounds32768At388993024.bound11670282240_11670405120 (by decide)
private theorem b51_53 : Nat.count Nat.Prime 11670613280≤Nat.count Nat.Prime 11670405120+8998 :=
  join_count_delta (a:=11670405120) (b:=11670528000) (c:=11670613280) (u:=5321) (v:=3677) (w:=8998) CensusBounds32768At388993024.bound11670405120_11670528000 CensusBounds32768At388993024.bound11670528000_11670613280 (by decide)
private theorem b49_53 : Nat.count Nat.Prime 11670613280≤Nat.count Nat.Prime 11670159360+19619 :=
  join_count_delta (a:=11670159360) (b:=11670405120) (c:=11670613280) (u:=10621) (v:=8998) (w:=19619) b49_51 b51_53 (by decide)
private theorem b46_53 : Nat.count Nat.Prime 11670613280≤Nat.count Nat.Prime 11669959541+28295 :=
  join_count_delta (a:=11669959541) (b:=11670159360) (c:=11670613280) (u:=8676) (v:=19619) (w:=28295) b46_49 b49_53 (by decide)
private theorem b39_53 : Nat.count Nat.Prime 11670613280≤Nat.count Nat.Prime 11669544960+46109 :=
  join_count_delta (a:=11669544960) (b:=11669959541) (c:=11670613280) (u:=17814) (v:=28295) (w:=46109) b39_46 b46_53 (by decide)
private theorem b26_53 : Nat.count Nat.Prime 11670613280≤Nat.count Nat.Prime 11668561920+88416 :=
  join_count_delta (a:=11668561920) (b:=11669544960) (c:=11670613280) (u:=42307) (v:=46109) (w:=88416) b26_39 b39_53 (by decide)
private theorem b0_53 : Nat.count Nat.Prime 11670613280≤Nat.count Nat.Prime 11666841600+162864 :=
  join_count_delta (a:=11666841600) (b:=11668561920) (c:=11670613280) (u:=74448) (v:=88416) (w:=162864) b0_26 b26_53 (by decide)
private theorem b54_56 : Nat.count Nat.Prime 11670773760≤Nat.count Nat.Prime 11670650880+5245 :=
  join_count_delta (a:=11670650880) (b:=11670695002) (c:=11670773760) (u:=1905) (v:=3340) (w:=5245) CensusBounds32768At388993024.bound11670650880_11670695002 CensusBounds32768At388993024.bound11670695002_11670773760 (by decide)
private theorem b53_56 : Nat.count Nat.Prime 11670773760≤Nat.count Nat.Prime 11670613280+6876 :=
  join_count_delta (a:=11670613280) (b:=11670650880) (c:=11670773760) (u:=1631) (v:=5245) (w:=6876) CensusBounds32768At388993024.bound11670613280_11670650880 b54_56 (by decide)
private theorem b57_59 : Nat.count Nat.Prime 11670912934≤Nat.count Nat.Prime 11670776726+5875 :=
  join_count_delta (a:=11670776726) (b:=11670896640) (c:=11670912934) (u:=5169) (v:=706) (w:=5875) CensusBounds32768At389025792.bound11670776726_11670896640 CensusBounds32768At389025792.bound11670896640_11670912934 (by decide)
private theorem b56_59 : Nat.count Nat.Prime 11670912934≤Nat.count Nat.Prime 11670773760+6002 :=
  join_count_delta (a:=11670773760) (b:=11670776726) (c:=11670912934) (u:=127) (v:=5875) (w:=6002) CensusBounds32768At389025792.bound11670773760_11670776726 b57_59 (by decide)
private theorem b53_59 : Nat.count Nat.Prime 11670912934≤Nat.count Nat.Prime 11670613280+12878 :=
  join_count_delta (a:=11670613280) (b:=11670773760) (c:=11670912934) (u:=6876) (v:=6002) (w:=12878) b53_56 b56_59 (by decide)
private theorem b60_62 : Nat.count Nat.Prime 11671158118≤Nat.count Nat.Prime 11671019520+6009 :=
  join_count_delta (a:=11671019520) (b:=11671142400) (c:=11671158118) (u:=5328) (v:=681) (w:=6009) CensusBounds32768At389025792.bound11671019520_11671142400 CensusBounds32768At389025792.bound11671142400_11671158118 (by decide)
private theorem b59_62 : Nat.count Nat.Prime 11671158118≤Nat.count Nat.Prime 11670912934+10592 :=
  join_count_delta (a:=11670912934) (b:=11671019520) (c:=11671158118) (u:=4583) (v:=6009) (w:=10592) CensusBounds32768At389025792.bound11670912934_11671019520 b60_62 (by decide)
private theorem b62_64 : Nat.count Nat.Prime 11671265280≤Nat.count Nat.Prime 11671158118+4646 :=
  join_count_delta (a:=11671158118) (b:=11671185361) (c:=11671265280) (u:=1212) (v:=3434) (w:=4646) CensusBounds32768At389025792.bound11671158118_11671185361 CensusBounds32768At389025792.bound11671185361_11671265280 (by decide)
private theorem b64_66 : Nat.count Nat.Prime 11671388160≤Nat.count Nat.Prime 11671265280+5250 :=
  join_count_delta (a:=11671265280) (b:=11671348823) (c:=11671388160) (u:=3577) (v:=1673) (w:=5250) CensusBounds32768At389025792.bound11671265280_11671348823 CensusBounds32768At389025792.bound11671348823_11671388160 (by decide)
private theorem b62_66 : Nat.count Nat.Prime 11671388160≤Nat.count Nat.Prime 11671158118+9896 :=
  join_count_delta (a:=11671158118) (b:=11671265280) (c:=11671388160) (u:=4646) (v:=5250) (w:=9896) b62_64 b64_66 (by decide)
private theorem b59_66 : Nat.count Nat.Prime 11671388160≤Nat.count Nat.Prime 11670912934+20488 :=
  join_count_delta (a:=11670912934) (b:=11671158118) (c:=11671388160) (u:=10592) (v:=9896) (w:=20488) b59_62 b62_66 (by decide)
private theorem b53_66 : Nat.count Nat.Prime 11671388160≤Nat.count Nat.Prime 11670613280+33366 :=
  join_count_delta (a:=11670613280) (b:=11670912934) (c:=11671388160) (u:=12878) (v:=20488) (w:=33366) b53_59 b59_66 (by decide)
private theorem b67_69 : Nat.count Nat.Prime 11671512290≤Nat.count Nat.Prime 11671485045+1175 :=
  join_count_delta (a:=11671485045) (b:=11671511040) (c:=11671512290) (u:=1120) (v:=55) (w:=1175) CensusBounds32768At389025792.bound11671485045_11671511040 CensusBounds32768At389025792.bound11671511040_11671512290 (by decide)
private theorem b66_69 : Nat.count Nat.Prime 11671512290≤Nat.count Nat.Prime 11671388160+5314 :=
  join_count_delta (a:=11671388160) (b:=11671485045) (c:=11671512290) (u:=4139) (v:=1175) (w:=5314) CensusBounds32768At389025792.bound11671388160_11671485045 b67_69 (by decide)
private theorem b70_72 : Nat.count Nat.Prime 11671879680≤Nat.count Nat.Prime 11671633920+10673 :=
  join_count_delta (a:=11671633920) (b:=11671756800) (c:=11671879680) (u:=5376) (v:=5297) (w:=10673) CensusBounds32768At389025792.bound11671633920_11671756800 CensusBounds32768At389058560.bound11671756800_11671879680 (by decide)
private theorem b69_72 : Nat.count Nat.Prime 11671879680≤Nat.count Nat.Prime 11671512290+15912 :=
  join_count_delta (a:=11671512290) (b:=11671633920) (c:=11671879680) (u:=5239) (v:=10673) (w:=15912) CensusBounds32768At389025792.bound11671512290_11671633920 b70_72 (by decide)
private theorem b66_72 : Nat.count Nat.Prime 11671879680≤Nat.count Nat.Prime 11671388160+21226 :=
  join_count_delta (a:=11671388160) (b:=11671512290) (c:=11671879680) (u:=5314) (v:=15912) (w:=21226) b66_69 b69_72 (by decide)
private theorem b73_75 : Nat.count Nat.Prime 11672125440≤Nat.count Nat.Prime 11671893730+10047 :=
  join_count_delta (a:=11671893730) (b:=11672002560) (c:=11672125440) (u:=4698) (v:=5349) (w:=10047) CensusBounds32768At389058560.bound11671893730_11672002560 CensusBounds32768At389058560.bound11672002560_11672125440 (by decide)
private theorem b72_75 : Nat.count Nat.Prime 11672125440≤Nat.count Nat.Prime 11671879680+10659 :=
  join_count_delta (a:=11671879680) (b:=11671893730) (c:=11672125440) (u:=612) (v:=10047) (w:=10659) CensusBounds32768At389058560.bound11671879680_11671893730 b73_75 (by decide)
private theorem b75_77 : Nat.count Nat.Prime 11672248320≤Nat.count Nat.Prime 11672125440+5275 :=
  join_count_delta (a:=11672125440) (b:=11672247947) (c:=11672248320) (u:=5259) (v:=16) (w:=5275) CensusBounds32768At389058560.bound11672125440_11672247947 CensusBounds32768At389058560.bound11672247947_11672248320 (by decide)
private theorem b77_79 : Nat.count Nat.Prime 11672411439≤Nat.count Nat.Prime 11672248320+7106 :=
  join_count_delta (a:=11672248320) (b:=11672371200) (c:=11672411439) (u:=5361) (v:=1745) (w:=7106) CensusBounds32768At389058560.bound11672248320_11672371200 CensusBounds32768At389058560.bound11672371200_11672411439 (by decide)
private theorem b75_79 : Nat.count Nat.Prime 11672411439≤Nat.count Nat.Prime 11672125440+12381 :=
  join_count_delta (a:=11672125440) (b:=11672248320) (c:=11672411439) (u:=5275) (v:=7106) (w:=12381) b75_77 b77_79 (by decide)
private theorem b72_79 : Nat.count Nat.Prime 11672411439≤Nat.count Nat.Prime 11671879680+23040 :=
  join_count_delta (a:=11671879680) (b:=11672125440) (c:=11672411439) (u:=10659) (v:=12381) (w:=23040) b72_75 b75_79 (by decide)
private theorem b66_79 : Nat.count Nat.Prime 11672411439≤Nat.count Nat.Prime 11671388160+44266 :=
  join_count_delta (a:=11671388160) (b:=11671879680) (c:=11672411439) (u:=21226) (v:=23040) (w:=44266) b66_72 b72_79 (by decide)
private theorem b53_79 : Nat.count Nat.Prime 11672411439≤Nat.count Nat.Prime 11670613280+77632 :=
  join_count_delta (a:=11670613280) (b:=11671388160) (c:=11672411439) (u:=33366) (v:=44266) (w:=77632) b53_66 b66_79 (by decide)
private theorem b80_82 : Nat.count Nat.Prime 11672547686≤Nat.count Nat.Prime 11672465937+3484 :=
  join_count_delta (a:=11672465937) (b:=11672494080) (c:=11672547686) (u:=1231) (v:=2253) (w:=3484) CensusBounds32768At389058560.bound11672465937_11672494080 CensusBounds32768At389058560.bound11672494080_11672547686 (by decide)
private theorem b79_82 : Nat.count Nat.Prime 11672547686≤Nat.count Nat.Prime 11672411439+5843 :=
  join_count_delta (a:=11672411439) (b:=11672465937) (c:=11672547686) (u:=2359) (v:=3484) (w:=5843) CensusBounds32768At389058560.bound11672411439_11672465937 b80_82 (by decide)
private theorem b83_85 : Nat.count Nat.Prime 11672711186≤Nat.count Nat.Prime 11672616960+4056 :=
  join_count_delta (a:=11672616960) (b:=11672656685) (c:=11672711186) (u:=1715) (v:=2341) (w:=4056) CensusBounds32768At389058560.bound11672616960_11672656685 CensusBounds32768At389058560.bound11672656685_11672711186 (by decide)
private theorem b82_85 : Nat.count Nat.Prime 11672711186≤Nat.count Nat.Prime 11672547686+7036 :=
  join_count_delta (a:=11672547686) (b:=11672616960) (c:=11672711186) (u:=2980) (v:=4056) (w:=7036) CensusBounds32768At389058560.bound11672547686_11672616960 b83_85 (by decide)
private theorem b79_85 : Nat.count Nat.Prime 11672711186≤Nat.count Nat.Prime 11672411439+12879 :=
  join_count_delta (a:=11672411439) (b:=11672547686) (c:=11672711186) (u:=5843) (v:=7036) (w:=12879) b79_82 b82_85 (by decide)
private theorem b86_88 : Nat.count Nat.Prime 11672792938≤Nat.count Nat.Prime 11672738437+2381 :=
  join_count_delta (a:=11672738437) (b:=11672739840) (c:=11672792938) (u:=71) (v:=2310) (w:=2381) CensusBounds32768At389058560.bound11672738437_11672739840 CensusBounds32768At389091328.bound11672739840_11672792938 (by decide)
private theorem b85_88 : Nat.count Nat.Prime 11672792938≤Nat.count Nat.Prime 11672711186+3569 :=
  join_count_delta (a:=11672711186) (b:=11672738437) (c:=11672792938) (u:=1188) (v:=2381) (w:=3569) CensusBounds32768At389058560.bound11672711186_11672738437 b86_88 (by decide)
private theorem b88_90 : Nat.count Nat.Prime 11672985600≤Nat.count Nat.Prime 11672792938+8192 :=
  join_count_delta (a:=11672792938) (b:=11672862720) (c:=11672985600) (u:=2959) (v:=5233) (w:=8192) CensusBounds32768At389091328.bound11672792938_11672862720 CensusBounds32768At389091328.bound11672862720_11672985600 (by decide)
private theorem b90_92 : Nat.count Nat.Prime 11673231360≤Nat.count Nat.Prime 11672985600+10711 :=
  join_count_delta (a:=11672985600) (b:=11673108480) (c:=11673231360) (u:=5372) (v:=5339) (w:=10711) CensusBounds32768At389091328.bound11672985600_11673108480 CensusBounds32768At389091328.bound11673108480_11673231360 (by decide)
private theorem b88_92 : Nat.count Nat.Prime 11673231360≤Nat.count Nat.Prime 11672792938+18903 :=
  join_count_delta (a:=11672792938) (b:=11672985600) (c:=11673231360) (u:=8192) (v:=10711) (w:=18903) b88_90 b90_92 (by decide)
private theorem b85_92 : Nat.count Nat.Prime 11673231360≤Nat.count Nat.Prime 11672711186+22472 :=
  join_count_delta (a:=11672711186) (b:=11672792938) (c:=11673231360) (u:=3569) (v:=18903) (w:=22472) b85_88 b88_92 (by decide)
private theorem b79_92 : Nat.count Nat.Prime 11673231360≤Nat.count Nat.Prime 11672411439+35351 :=
  join_count_delta (a:=11672411439) (b:=11672711186) (c:=11673231360) (u:=12879) (v:=22472) (w:=35351) b79_85 b85_92 (by decide)
private theorem b93_95 : Nat.count Nat.Prime 11673477120≤Nat.count Nat.Prime 11673354240+5296 :=
  join_count_delta (a:=11673354240) (b:=11673392487) (c:=11673477120) (u:=1657) (v:=3639) (w:=5296) CensusBounds32768At389091328.bound11673354240_11673392487 CensusBounds32768At389091328.bound11673392487_11673477120 (by decide)
private theorem b92_95 : Nat.count Nat.Prime 11673477120≤Nat.count Nat.Prime 11673231360+10700 :=
  join_count_delta (a:=11673231360) (b:=11673354240) (c:=11673477120) (u:=5404) (v:=5296) (w:=10700) CensusBounds32768At389091328.bound11673231360_11673354240 b93_95 (by decide)
private theorem b95_97 : Nat.count Nat.Prime 11673600000≤Nat.count Nat.Prime 11673477120+5305 :=
  join_count_delta (a:=11673477120) (b:=11673556011) (c:=11673600000) (u:=3419) (v:=1886) (w:=5305) CensusBounds32768At389091328.bound11673477120_11673556011 CensusBounds32768At389091328.bound11673556011_11673600000 (by decide)
private theorem b97_99 : Nat.count Nat.Prime 11673722880≤Nat.count Nat.Prime 11673600000+5322 :=
  join_count_delta (a:=11673600000) (b:=11673692284) (c:=11673722880) (u:=3964) (v:=1358) (w:=5322) CensusBounds32768At389091328.bound11673600000_11673692284 CensusBounds32768At389091328.bound11673692284_11673722880 (by decide)
private theorem b95_99 : Nat.count Nat.Prime 11673722880≤Nat.count Nat.Prime 11673477120+10627 :=
  join_count_delta (a:=11673477120) (b:=11673600000) (c:=11673722880) (u:=5305) (v:=5322) (w:=10627) b95_97 b97_99 (by decide)
private theorem b92_99 : Nat.count Nat.Prime 11673722880≤Nat.count Nat.Prime 11673231360+21327 :=
  join_count_delta (a:=11673231360) (b:=11673477120) (c:=11673722880) (u:=10700) (v:=10627) (w:=21327) b92_95 b95_99 (by decide)
private theorem b100_102 : Nat.count Nat.Prime 11674091520≤Nat.count Nat.Prime 11673845760+10659 :=
  join_count_delta (a:=11673845760) (b:=11673968640) (c:=11674091520) (u:=5359) (v:=5300) (w:=10659) CensusBounds32768At389124096.bound11673845760_11673968640 CensusBounds32768At389124096.bound11673968640_11674091520 (by decide)
private theorem b99_102 : Nat.count Nat.Prime 11674091520≤Nat.count Nat.Prime 11673722880+15928 :=
  join_count_delta (a:=11673722880) (b:=11673845760) (c:=11674091520) (u:=5269) (v:=10659) (w:=15928) CensusBounds32768At389124096.bound11673722880_11673845760 b100_102 (by decide)
private theorem b102_104 : Nat.count Nat.Prime 11674337280≤Nat.count Nat.Prime 11674091520+10560 :=
  join_count_delta (a:=11674091520) (b:=11674214400) (c:=11674337280) (u:=5347) (v:=5213) (w:=10560) CensusBounds32768At389124096.bound11674091520_11674214400 CensusBounds32768At389124096.bound11674214400_11674337280 (by decide)
private theorem b104_106 : Nat.count Nat.Prime 11674460160≤Nat.count Nat.Prime 11674337280+5313 :=
  join_count_delta (a:=11674337280) (b:=11674455475) (c:=11674460160) (u:=5131) (v:=182) (w:=5313) CensusBounds32768At389124096.bound11674337280_11674455475 CensusBounds32768At389124096.bound11674455475_11674460160 (by decide)
private theorem b102_106 : Nat.count Nat.Prime 11674460160≤Nat.count Nat.Prime 11674091520+15873 :=
  join_count_delta (a:=11674091520) (b:=11674337280) (c:=11674460160) (u:=10560) (v:=5313) (w:=15873) b102_104 b104_106 (by decide)
private theorem b99_106 : Nat.count Nat.Prime 11674460160≤Nat.count Nat.Prime 11673722880+31801 :=
  join_count_delta (a:=11673722880) (b:=11674091520) (c:=11674460160) (u:=15928) (v:=15873) (w:=31801) b99_102 b102_106 (by decide)
private theorem b92_106 : Nat.count Nat.Prime 11674460160≤Nat.count Nat.Prime 11673231360+53128 :=
  join_count_delta (a:=11673231360) (b:=11673722880) (c:=11674460160) (u:=21327) (v:=31801) (w:=53128) b92_99 b99_106 (by decide)
private theorem b79_106 : Nat.count Nat.Prime 11674460160≤Nat.count Nat.Prime 11672411439+88479 :=
  join_count_delta (a:=11672411439) (b:=11673231360) (c:=11674460160) (u:=35351) (v:=53128) (w:=88479) b79_92 b92_106 (by decide)
private theorem b53_106 : Nat.count Nat.Prime 11674460160≤Nat.count Nat.Prime 11670613280+166111 :=
  join_count_delta (a:=11670613280) (b:=11672411439) (c:=11674460160) (u:=77632) (v:=88479) (w:=166111) b53_79 b79_106 (by decide)
private theorem b0_106 : Nat.count Nat.Prime 11674460160≤Nat.count Nat.Prime 11666841600+328975 :=
  join_count_delta (a:=11666841600) (b:=11670613280) (c:=11674460160) (u:=162864) (v:=166111) (w:=328975) b0_53 b53_106 (by decide)
private theorem b107_109 : Nat.count Nat.Prime 11674700807≤Nat.count Nat.Prime 11674509992+8260 :=
  join_count_delta (a:=11674509992) (b:=11674583040) (c:=11674700807) (u:=3137) (v:=5123) (w:=8260) CensusBounds32768At389124096.bound11674509992_11674583040 CensusBounds32768At389124096.bound11674583040_11674700807 (by decide)
private theorem b106_109 : Nat.count Nat.Prime 11674700807≤Nat.count Nat.Prime 11674460160+10433 :=
  join_count_delta (a:=11674460160) (b:=11674509992) (c:=11674700807) (u:=2173) (v:=8260) (w:=10433) CensusBounds32768At389124096.bound11674460160_11674509992 b107_109 (by decide)
private theorem b110_112 : Nat.count Nat.Prime 11674782587≤Nat.count Nat.Prime 11674705920+3211 :=
  join_count_delta (a:=11674705920) (b:=11674755327) (c:=11674782587) (u:=2049) (v:=1162) (w:=3211) CensusBounds32768At389156864.bound11674705920_11674755327 CensusBounds32768At389156864.bound11674755327_11674782587 (by decide)
private theorem b109_112 : Nat.count Nat.Prime 11674782587≤Nat.count Nat.Prime 11674700807+3424 :=
  join_count_delta (a:=11674700807) (b:=11674705920) (c:=11674782587) (u:=213) (v:=3211) (w:=3424) CensusBounds32768At389124096.bound11674700807_11674705920 b110_112 (by decide)
private theorem b106_112 : Nat.count Nat.Prime 11674782587≤Nat.count Nat.Prime 11674460160+13857 :=
  join_count_delta (a:=11674460160) (b:=11674700807) (c:=11674782587) (u:=10433) (v:=3424) (w:=13857) b106_109 b109_112 (by decide)
private theorem b113_115 : Nat.count Nat.Prime 11675027933≤Nat.count Nat.Prime 11674828800+8454 :=
  join_count_delta (a:=11674828800) (b:=11674951680) (c:=11675027933) (u:=5223) (v:=3231) (w:=8454) CensusBounds32768At389156864.bound11674828800_11674951680 CensusBounds32768At389156864.bound11674951680_11675027933 (by decide)
private theorem b112_115 : Nat.count Nat.Prime 11675027933≤Nat.count Nat.Prime 11674782587+10434 :=
  join_count_delta (a:=11674782587) (b:=11674828800) (c:=11675027933) (u:=1980) (v:=8454) (w:=10434) CensusBounds32768At389156864.bound11674782587_11674828800 b113_115 (by decide)
private theorem b115_117 : Nat.count Nat.Prime 11675164241≤Nat.count Nat.Prime 11675027933+5837 :=
  join_count_delta (a:=11675027933) (b:=11675074560) (c:=11675164241) (u:=2023) (v:=3814) (w:=5837) CensusBounds32768At389156864.bound11675027933_11675074560 CensusBounds32768At389156864.bound11675074560_11675164241 (by decide)
private theorem b117_119 : Nat.count Nat.Prime 11675320320≤Nat.count Nat.Prime 11675164241+6830 :=
  join_count_delta (a:=11675164241) (b:=11675197440) (c:=11675320320) (u:=1425) (v:=5405) (w:=6830) CensusBounds32768At389156864.bound11675164241_11675197440 CensusBounds32768At389156864.bound11675197440_11675320320 (by decide)
private theorem b115_119 : Nat.count Nat.Prime 11675320320≤Nat.count Nat.Prime 11675027933+12667 :=
  join_count_delta (a:=11675027933) (b:=11675164241) (c:=11675320320) (u:=5837) (v:=6830) (w:=12667) b115_117 b117_119 (by decide)
private theorem b112_119 : Nat.count Nat.Prime 11675320320≤Nat.count Nat.Prime 11674782587+23101 :=
  join_count_delta (a:=11674782587) (b:=11675027933) (c:=11675320320) (u:=10434) (v:=12667) (w:=23101) b112_115 b115_119 (by decide)
private theorem b106_119 : Nat.count Nat.Prime 11675320320≤Nat.count Nat.Prime 11674460160+36958 :=
  join_count_delta (a:=11674460160) (b:=11674782587) (c:=11675320320) (u:=13857) (v:=23101) (w:=36958) b106_112 b112_119 (by decide)
private theorem b120_122 : Nat.count Nat.Prime 11675566080≤Nat.count Nat.Prime 11675327815+10362 :=
  join_count_delta (a:=11675327815) (b:=11675443200) (c:=11675566080) (u:=5000) (v:=5362) (w:=10362) CensusBounds32768At389156864.bound11675327815_11675443200 CensusBounds32768At389156864.bound11675443200_11675566080 (by decide)
private theorem b119_122 : Nat.count Nat.Prime 11675566080≤Nat.count Nat.Prime 11675320320+10668 :=
  join_count_delta (a:=11675320320) (b:=11675327815) (c:=11675566080) (u:=306) (v:=10362) (w:=10668) CensusBounds32768At389156864.bound11675320320_11675327815 b120_122 (by decide)
private theorem b123_125 : Nat.count Nat.Prime 11675688960≤Nat.count Nat.Prime 11675600447+3845 :=
  join_count_delta (a:=11675600447) (b:=11675654976) (c:=11675688960) (u:=2377) (v:=1468) (w:=3845) CensusBounds32768At389156864.bound11675600447_11675654976 CensusBounds32768At389156864.bound11675654976_11675688960 (by decide)
private theorem b122_125 : Nat.count Nat.Prime 11675688960≤Nat.count Nat.Prime 11675566080+5259 :=
  join_count_delta (a:=11675566080) (b:=11675600447) (c:=11675688960) (u:=1414) (v:=3845) (w:=5259) CensusBounds32768At389156864.bound11675566080_11675600447 b123_125 (by decide)
private theorem b119_125 : Nat.count Nat.Prime 11675688960≤Nat.count Nat.Prime 11675320320+15927 :=
  join_count_delta (a:=11675320320) (b:=11675566080) (c:=11675688960) (u:=10668) (v:=5259) (w:=15927) b119_122 b122_125 (by decide)
private theorem b126_128 : Nat.count Nat.Prime 11675934720≤Nat.count Nat.Prime 11675811840+5365 :=
  join_count_delta (a:=11675811840) (b:=11675845828) (c:=11675934720) (u:=1481) (v:=3884) (w:=5365) CensusBounds32768At389189632.bound11675811840_11675845828 CensusBounds32768At389189632.bound11675845828_11675934720 (by decide)
private theorem b125_128 : Nat.count Nat.Prime 11675934720≤Nat.count Nat.Prime 11675688960+10570 :=
  join_count_delta (a:=11675688960) (b:=11675811840) (c:=11675934720) (u:=5205) (v:=5365) (w:=10570) CensusBounds32768At389189632.bound11675688960_11675811840 b126_128 (by decide)
private theorem b128_130 : Nat.count Nat.Prime 11676057600≤Nat.count Nat.Prime 11675934720+5386 :=
  join_count_delta (a:=11675934720) (b:=11675982155) (c:=11676057600) (u:=2062) (v:=3324) (w:=5386) CensusBounds32768At389189632.bound11675934720_11675982155 CensusBounds32768At389189632.bound11675982155_11676057600 (by decide)
private theorem b130_132 : Nat.count Nat.Prime 11676227551≤Nat.count Nat.Prime 11676057600+7287 :=
  join_count_delta (a:=11676057600) (b:=11676180480) (c:=11676227551) (u:=5290) (v:=1997) (w:=7287) CensusBounds32768At389189632.bound11676057600_11676180480 CensusBounds32768At389189632.bound11676180480_11676227551 (by decide)
private theorem b128_132 : Nat.count Nat.Prime 11676227551≤Nat.count Nat.Prime 11675934720+12673 :=
  join_count_delta (a:=11675934720) (b:=11676057600) (c:=11676227551) (u:=5386) (v:=7287) (w:=12673) b128_130 b130_132 (by decide)
private theorem b125_132 : Nat.count Nat.Prime 11676227551≤Nat.count Nat.Prime 11675688960+23243 :=
  join_count_delta (a:=11675688960) (b:=11675934720) (c:=11676227551) (u:=10570) (v:=12673) (w:=23243) b125_128 b128_132 (by decide)
private theorem b119_132 : Nat.count Nat.Prime 11676227551≤Nat.count Nat.Prime 11675320320+39170 :=
  join_count_delta (a:=11675320320) (b:=11675688960) (c:=11676227551) (u:=15927) (v:=23243) (w:=39170) b119_125 b125_132 (by decide)
private theorem b106_132 : Nat.count Nat.Prime 11676227551≤Nat.count Nat.Prime 11674460160+76128 :=
  join_count_delta (a:=11674460160) (b:=11675320320) (c:=11676227551) (u:=36958) (v:=39170) (w:=76128) b106_119 b119_132 (by decide)
private theorem b133_135 : Nat.count Nat.Prime 11676500226≤Nat.count Nat.Prime 11676303360+8417 :=
  join_count_delta (a:=11676303360) (b:=11676426240) (c:=11676500226) (u:=5250) (v:=3167) (w:=8417) CensusBounds32768At389189632.bound11676303360_11676426240 CensusBounds32768At389189632.bound11676426240_11676500226 (by decide)
private theorem b132_135 : Nat.count Nat.Prime 11676500226≤Nat.count Nat.Prime 11676227551+11633 :=
  join_count_delta (a:=11676227551) (b:=11676303360) (c:=11676500226) (u:=3216) (v:=8417) (w:=11633) CensusBounds32768At389189632.bound11676227551_11676303360 b133_135 (by decide)
private theorem b136_138 : Nat.count Nat.Prime 11676636569≤Nat.count Nat.Prime 11676549120+3732 :=
  join_count_delta (a:=11676549120) (b:=11676554763) (c:=11676636569) (u:=243) (v:=3489) (w:=3732) CensusBounds32768At389189632.bound11676549120_11676554763 CensusBounds32768At389189632.bound11676554763_11676636569 (by decide)
private theorem b135_138 : Nat.count Nat.Prime 11676636569≤Nat.count Nat.Prime 11676500226+5862 :=
  join_count_delta (a:=11676500226) (b:=11676549120) (c:=11676636569) (u:=2130) (v:=3732) (w:=5862) CensusBounds32768At389189632.bound11676500226_11676549120 b136_138 (by decide)
private theorem b132_138 : Nat.count Nat.Prime 11676636569≤Nat.count Nat.Prime 11676227551+17495 :=
  join_count_delta (a:=11676227551) (b:=11676500226) (c:=11676636569) (u:=11633) (v:=5862) (w:=17495) b132_135 b135_138 (by decide)
private theorem b139_141 : Nat.count Nat.Prime 11676881993≤Nat.count Nat.Prime 11676672000+9068 :=
  join_count_delta (a:=11676672000) (b:=11676794880) (c:=11676881993) (u:=5243) (v:=3825) (w:=9068) CensusBounds32768At389222400.bound11676672000_11676794880 CensusBounds32768At389222400.bound11676794880_11676881993 (by decide)
private theorem b138_141 : Nat.count Nat.Prime 11676881993≤Nat.count Nat.Prime 11676636569+10579 :=
  join_count_delta (a:=11676636569) (b:=11676672000) (c:=11676881993) (u:=1511) (v:=9068) (w:=10579) CensusBounds32768At389189632.bound11676636569_11676672000 b139_141 (by decide)
private theorem b141_143 : Nat.count Nat.Prime 11676917760≤Nat.count Nat.Prime 11676881993+1541 :=
  join_count_delta (a:=11676881993) (b:=11676909263) (c:=11676917760) (u:=1201) (v:=340) (w:=1541) CensusBounds32768At389222400.bound11676881993_11676909263 CensusBounds32768At389222400.bound11676909263_11676917760 (by decide)
private theorem b143_145 : Nat.count Nat.Prime 11677045615≤Nat.count Nat.Prime 11676917760+5509 :=
  join_count_delta (a:=11676917760) (b:=11677040640) (c:=11677045615) (u:=5291) (v:=218) (w:=5509) CensusBounds32768At389222400.bound11676917760_11677040640 CensusBounds32768At389222400.bound11677040640_11677045615 (by decide)
private theorem b141_145 : Nat.count Nat.Prime 11677045615≤Nat.count Nat.Prime 11676881993+7050 :=
  join_count_delta (a:=11676881993) (b:=11676917760) (c:=11677045615) (u:=1541) (v:=5509) (w:=7050) b141_143 b143_145 (by decide)
private theorem b138_145 : Nat.count Nat.Prime 11677045615≤Nat.count Nat.Prime 11676636569+17629 :=
  join_count_delta (a:=11676636569) (b:=11676881993) (c:=11677045615) (u:=10579) (v:=7050) (w:=17629) b138_141 b141_145 (by decide)
private theorem b132_145 : Nat.count Nat.Prime 11677045615≤Nat.count Nat.Prime 11676227551+35124 :=
  join_count_delta (a:=11676227551) (b:=11676636569) (c:=11677045615) (u:=17495) (v:=17629) (w:=35124) b132_138 b138_145 (by decide)
private theorem b146_148 : Nat.count Nat.Prime 11677286400≤Nat.count Nat.Prime 11677163520+5252 :=
  join_count_delta (a:=11677163520) (b:=11677209241) (c:=11677286400) (u:=1936) (v:=3316) (w:=5252) CensusBounds32768At389222400.bound11677163520_11677209241 CensusBounds32768At389222400.bound11677209241_11677286400 (by decide)
private theorem b145_148 : Nat.count Nat.Prime 11677286400≤Nat.count Nat.Prime 11677045615+10283 :=
  join_count_delta (a:=11677045615) (b:=11677163520) (c:=11677286400) (u:=5031) (v:=5252) (w:=10283) CensusBounds32768At389222400.bound11677045615_11677163520 b146_148 (by decide)
private theorem b148_150 : Nat.count Nat.Prime 11677454689≤Nat.count Nat.Prime 11677286400+7317 :=
  join_count_delta (a:=11677286400) (b:=11677409280) (c:=11677454689) (u:=5334) (v:=1983) (w:=7317) CensusBounds32768At389222400.bound11677286400_11677409280 CensusBounds32768At389222400.bound11677409280_11677454689 (by decide)
private theorem b150_152 : Nat.count Nat.Prime 11677563780≤Nat.count Nat.Prime 11677454689+4715 :=
  join_count_delta (a:=11677454689) (b:=11677532160) (c:=11677563780) (u:=3365) (v:=1350) (w:=4715) CensusBounds32768At389222400.bound11677454689_11677532160 CensusBounds32768At389222400.bound11677532160_11677563780 (by decide)
private theorem b148_152 : Nat.count Nat.Prime 11677563780≤Nat.count Nat.Prime 11677286400+12032 :=
  join_count_delta (a:=11677286400) (b:=11677454689) (c:=11677563780) (u:=7317) (v:=4715) (w:=12032) b148_150 b150_152 (by decide)
private theorem b145_152 : Nat.count Nat.Prime 11677563780≤Nat.count Nat.Prime 11677045615+22315 :=
  join_count_delta (a:=11677045615) (b:=11677286400) (c:=11677563780) (u:=10283) (v:=12032) (w:=22315) b145_148 b148_152 (by decide)
private theorem b153_155 : Nat.count Nat.Prime 11677777920≤Nat.count Nat.Prime 11677655040+5316 :=
  join_count_delta (a:=11677655040) (b:=11677700148) (c:=11677777920) (u:=1908) (v:=3408) (w:=5316) CensusBounds32768At389255168.bound11677655040_11677700148 CensusBounds32768At389255168.bound11677700148_11677777920 (by decide)
private theorem b152_155 : Nat.count Nat.Prime 11677777920≤Nat.count Nat.Prime 11677563780+9311 :=
  join_count_delta (a:=11677563780) (b:=11677655040) (c:=11677777920) (u:=3995) (v:=5316) (w:=9311) CensusBounds32768At389222400.bound11677563780_11677655040 b153_155 (by decide)
private theorem b155_157 : Nat.count Nat.Prime 11678023680≤Nat.count Nat.Prime 11677777920+10644 :=
  join_count_delta (a:=11677777920) (b:=11677900800) (c:=11678023680) (u:=5310) (v:=5334) (w:=10644) CensusBounds32768At389255168.bound11677777920_11677900800 CensusBounds32768At389255168.bound11677900800_11678023680 (by decide)
private theorem b157_159 : Nat.count Nat.Prime 11678136544≤Nat.count Nat.Prime 11678023680+4916 :=
  join_count_delta (a:=11678023680) (b:=11678027442) (c:=11678136544) (u:=159) (v:=4757) (w:=4916) CensusBounds32768At389255168.bound11678023680_11678027442 CensusBounds32768At389255168.bound11678027442_11678136544 (by decide)
private theorem b155_159 : Nat.count Nat.Prime 11678136544≤Nat.count Nat.Prime 11677777920+15560 :=
  join_count_delta (a:=11677777920) (b:=11678023680) (c:=11678136544) (u:=10644) (v:=4916) (w:=15560) b155_157 b157_159 (by decide)
private theorem b152_159 : Nat.count Nat.Prime 11678136544≤Nat.count Nat.Prime 11677563780+24871 :=
  join_count_delta (a:=11677563780) (b:=11677777920) (c:=11678136544) (u:=9311) (v:=15560) (w:=24871) b152_155 b155_159 (by decide)
private theorem b145_159 : Nat.count Nat.Prime 11678136544≤Nat.count Nat.Prime 11677045615+47186 :=
  join_count_delta (a:=11677045615) (b:=11677563780) (c:=11678136544) (u:=22315) (v:=24871) (w:=47186) b145_152 b152_159 (by decide)
private theorem b132_159 : Nat.count Nat.Prime 11678136544≤Nat.count Nat.Prime 11676227551+82310 :=
  join_count_delta (a:=11676227551) (b:=11677045615) (c:=11678136544) (u:=35124) (v:=47186) (w:=82310) b132_145 b145_159 (by decide)
private theorem b106_159 : Nat.count Nat.Prime 11678136544≤Nat.count Nat.Prime 11674460160+158438 :=
  join_count_delta (a:=11674460160) (b:=11676227551) (c:=11678136544) (u:=76128) (v:=82310) (w:=158438) b106_132 b132_159 (by decide)
private theorem b160_162 : Nat.count Nat.Prime 11678392320≤Nat.count Nat.Prime 11678146560+10630 :=
  join_count_delta (a:=11678146560) (b:=11678269440) (c:=11678392320) (u:=5325) (v:=5305) (w:=10630) CensusBounds32768At389255168.bound11678146560_11678269440 CensusBounds32768At389255168.bound11678269440_11678392320 (by decide)
private theorem b159_162 : Nat.count Nat.Prime 11678392320≤Nat.count Nat.Prime 11678136544+11055 :=
  join_count_delta (a:=11678136544) (b:=11678146560) (c:=11678392320) (u:=425) (v:=10630) (w:=11055) CensusBounds32768At389255168.bound11678136544_11678146560 b160_162 (by decide)
private theorem b163_165 : Nat.count Nat.Prime 11678515200≤Nat.count Nat.Prime 11678436585+3485 :=
  join_count_delta (a:=11678436585) (b:=11678463862) (c:=11678515200) (u:=1186) (v:=2299) (w:=3485) CensusBounds32768At389255168.bound11678436585_11678463862 CensusBounds32768At389255168.bound11678463862_11678515200 (by decide)
private theorem b162_165 : Nat.count Nat.Prime 11678515200≤Nat.count Nat.Prime 11678392320+5401 :=
  join_count_delta (a:=11678392320) (b:=11678436585) (c:=11678515200) (u:=1916) (v:=3485) (w:=5401) CensusBounds32768At389255168.bound11678392320_11678436585 b163_165 (by decide)
private theorem b159_165 : Nat.count Nat.Prime 11678515200≤Nat.count Nat.Prime 11678136544+16456 :=
  join_count_delta (a:=11678136544) (b:=11678392320) (c:=11678515200) (u:=11055) (v:=5401) (w:=16456) b159_162 b162_165 (by decide)
private theorem b166_168 : Nat.count Nat.Prime 11678845757≤Nat.count Nat.Prime 11678638080+8893 :=
  join_count_delta (a:=11678638080) (b:=11678760960) (c:=11678845757) (u:=5290) (v:=3603) (w:=8893) CensusBounds32768At389287936.bound11678638080_11678760960 CensusBounds32768At389287936.bound11678760960_11678845757 (by decide)
private theorem b165_168 : Nat.count Nat.Prime 11678845757≤Nat.count Nat.Prime 11678515200+14114 :=
  join_count_delta (a:=11678515200) (b:=11678638080) (c:=11678845757) (u:=5221) (v:=8893) (w:=14114) CensusBounds32768At389255168.bound11678515200_11678638080 b166_168 (by decide)
private theorem b168_170 : Nat.count Nat.Prime 11678954874≤Nat.count Nat.Prime 11678845757+4667 :=
  join_count_delta (a:=11678845757) (b:=11678883840) (c:=11678954874) (u:=1624) (v:=3043) (w:=4667) CensusBounds32768At389287936.bound11678845757_11678883840 CensusBounds32768At389287936.bound11678883840_11678954874 (by decide)
private theorem b170_172 : Nat.count Nat.Prime 11679009434≤Nat.count Nat.Prime 11678954874+2328 :=
  join_count_delta (a:=11678954874) (b:=11679006720) (c:=11679009434) (u:=2207) (v:=121) (w:=2328) CensusBounds32768At389287936.bound11678954874_11679006720 CensusBounds32768At389287936.bound11679006720_11679009434 (by decide)
private theorem b168_172 : Nat.count Nat.Prime 11679009434≤Nat.count Nat.Prime 11678845757+6995 :=
  join_count_delta (a:=11678845757) (b:=11678954874) (c:=11679009434) (u:=4667) (v:=2328) (w:=6995) b168_170 b170_172 (by decide)
private theorem b165_172 : Nat.count Nat.Prime 11679009434≤Nat.count Nat.Prime 11678515200+21109 :=
  join_count_delta (a:=11678515200) (b:=11678845757) (c:=11679009434) (u:=14114) (v:=6995) (w:=21109) b165_168 b168_172 (by decide)
private theorem b159_172 : Nat.count Nat.Prime 11679009434≤Nat.count Nat.Prime 11678136544+37565 :=
  join_count_delta (a:=11678136544) (b:=11678515200) (c:=11679009434) (u:=16456) (v:=21109) (w:=37565) b159_165 b165_172 (by decide)
private theorem b173_175 : Nat.count Nat.Prime 11679336801≤Nat.count Nat.Prime 11679129600+8989 :=
  join_count_delta (a:=11679129600) (b:=11679252480) (c:=11679336801) (u:=5342) (v:=3647) (w:=8989) CensusBounds32768At389287936.bound11679129600_11679252480 CensusBounds32768At389287936.bound11679252480_11679336801 (by decide)
private theorem b172_175 : Nat.count Nat.Prime 11679336801≤Nat.count Nat.Prime 11679009434+14245 :=
  join_count_delta (a:=11679009434) (b:=11679129600) (c:=11679336801) (u:=5256) (v:=8989) (w:=14245) CensusBounds32768At389287936.bound11679009434_11679129600 b173_175 (by decide)
private theorem b176_178 : Nat.count Nat.Prime 11679621120≤Nat.count Nat.Prime 11679375360+10543 :=
  join_count_delta (a:=11679375360) (b:=11679498240) (c:=11679621120) (u:=5295) (v:=5248) (w:=10543) CensusBounds32768At389287936.bound11679375360_11679498240 CensusBounds32768At389287936.bound11679498240_11679621120 (by decide)
private theorem b175_178 : Nat.count Nat.Prime 11679621120≤Nat.count Nat.Prime 11679336801+12185 :=
  join_count_delta (a:=11679336801) (b:=11679375360) (c:=11679621120) (u:=1642) (v:=10543) (w:=12185) CensusBounds32768At389287936.bound11679336801_11679375360 b176_178 (by decide)
private theorem b172_178 : Nat.count Nat.Prime 11679621120≤Nat.count Nat.Prime 11679009434+26430 :=
  join_count_delta (a:=11679009434) (b:=11679336801) (c:=11679621120) (u:=14245) (v:=12185) (w:=26430) b172_175 b175_178 (by decide)
private theorem b179_181 : Nat.count Nat.Prime 11679773319≤Nat.count Nat.Prime 11679691470+3547 :=
  join_count_delta (a:=11679691470) (b:=11679744000) (c:=11679773319) (u:=2266) (v:=1281) (w:=3547) CensusBounds32768At389320704.bound11679691470_11679744000 CensusBounds32768At389320704.bound11679744000_11679773319 (by decide)
private theorem b178_181 : Nat.count Nat.Prime 11679773319≤Nat.count Nat.Prime 11679621120+6550 :=
  join_count_delta (a:=11679621120) (b:=11679691470) (c:=11679773319) (u:=3003) (v:=3547) (w:=6550) CensusBounds32768At389320704.bound11679621120_11679691470 b179_181 (by decide)
private theorem b181_183 : Nat.count Nat.Prime 11679937022≤Nat.count Nat.Prime 11679773319+7068 :=
  join_count_delta (a:=11679773319) (b:=11679866880) (c:=11679937022) (u:=3996) (v:=3072) (w:=7068) CensusBounds32768At389320704.bound11679773319_11679866880 CensusBounds32768At389320704.bound11679866880_11679937022 (by decide)
private theorem b183_185 : Nat.count Nat.Prime 11680112640≤Nat.count Nat.Prime 11679937022+7481 :=
  join_count_delta (a:=11679937022) (b:=11679989760) (c:=11680112640) (u:=2250) (v:=5231) (w:=7481) CensusBounds32768At389320704.bound11679937022_11679989760 CensusBounds32768At389320704.bound11679989760_11680112640 (by decide)
private theorem b181_185 : Nat.count Nat.Prime 11680112640≤Nat.count Nat.Prime 11679773319+14549 :=
  join_count_delta (a:=11679773319) (b:=11679937022) (c:=11680112640) (u:=7068) (v:=7481) (w:=14549) b181_183 b183_185 (by decide)
private theorem b178_185 : Nat.count Nat.Prime 11680112640≤Nat.count Nat.Prime 11679621120+21099 :=
  join_count_delta (a:=11679621120) (b:=11679773319) (c:=11680112640) (u:=6550) (v:=14549) (w:=21099) b178_181 b181_185 (by decide)
private theorem b172_185 : Nat.count Nat.Prime 11680112640≤Nat.count Nat.Prime 11679009434+47529 :=
  join_count_delta (a:=11679009434) (b:=11679621120) (c:=11680112640) (u:=26430) (v:=21099) (w:=47529) b172_178 b178_185 (by decide)
private theorem b159_185 : Nat.count Nat.Prime 11680112640≤Nat.count Nat.Prime 11678136544+85094 :=
  join_count_delta (a:=11678136544) (b:=11679009434) (c:=11680112640) (u:=37565) (v:=47529) (w:=85094) b159_172 b172_185 (by decide)
private theorem b186_188 : Nat.count Nat.Prime 11680237156≤Nat.count Nat.Prime 11680155300+3499 :=
  join_count_delta (a:=11680155300) (b:=11680235520) (c:=11680237156) (u:=3436) (v:=63) (w:=3499) CensusBounds32768At389320704.bound11680155300_11680235520 CensusBounds32768At389320704.bound11680235520_11680237156 (by decide)
private theorem b185_188 : Nat.count Nat.Prime 11680237156≤Nat.count Nat.Prime 11680112640+5370 :=
  join_count_delta (a:=11680112640) (b:=11680155300) (c:=11680237156) (u:=1871) (v:=3499) (w:=5370) CensusBounds32768At389320704.bound11680112640_11680155300 b186_188 (by decide)
private theorem b189_191 : Nat.count Nat.Prime 11680428158≤Nat.count Nat.Prime 11680346299+3430 :=
  join_count_delta (a:=11680346299) (b:=11680358400) (c:=11680428158) (u:=502) (v:=2928) (w:=3430) CensusBounds32768At389320704.bound11680346299_11680358400 CensusBounds32768At389320704.bound11680358400_11680428158 (by decide)
private theorem b188_191 : Nat.count Nat.Prime 11680428158≤Nat.count Nat.Prime 11680237156+8191 :=
  join_count_delta (a:=11680237156) (b:=11680346299) (c:=11680428158) (u:=4761) (v:=3430) (w:=8191) CensusBounds32768At389320704.bound11680237156_11680346299 b189_191 (by decide)
private theorem b185_191 : Nat.count Nat.Prime 11680428158≤Nat.count Nat.Prime 11680112640+13561 :=
  join_count_delta (a:=11680112640) (b:=11680237156) (c:=11680428158) (u:=5370) (v:=8191) (w:=13561) b185_188 b188_191 (by decide)
private theorem b192_194 : Nat.count Nat.Prime 11680646454≤Nat.count Nat.Prime 11680481280+7111 :=
  join_count_delta (a:=11680481280) (b:=11680604160) (c:=11680646454) (u:=5319) (v:=1792) (w:=7111) CensusBounds32768At389320704.bound11680481280_11680604160 CensusBounds32768At389353472.bound11680604160_11680646454 (by decide)
private theorem b191_194 : Nat.count Nat.Prime 11680646454≤Nat.count Nat.Prime 11680428158+9358 :=
  join_count_delta (a:=11680428158) (b:=11680481280) (c:=11680646454) (u:=2247) (v:=7111) (w:=9358) CensusBounds32768At389320704.bound11680428158_11680481280 b192_194 (by decide)
private theorem b194_196 : Nat.count Nat.Prime 11680728317≤Nat.count Nat.Prime 11680646454+3489 :=
  join_count_delta (a:=11680646454) (b:=11680727040) (c:=11680728317) (u:=3425) (v:=64) (w:=3489) CensusBounds32768At389353472.bound11680646454_11680727040 CensusBounds32768At389353472.bound11680727040_11680728317 (by decide)
private theorem b196_198 : Nat.count Nat.Prime 11680892047≤Nat.count Nat.Prime 11680728317+7120 :=
  join_count_delta (a:=11680728317) (b:=11680849920) (c:=11680892047) (u:=5272) (v:=1848) (w:=7120) CensusBounds32768At389353472.bound11680728317_11680849920 CensusBounds32768At389353472.bound11680849920_11680892047 (by decide)
private theorem b194_198 : Nat.count Nat.Prime 11680892047≤Nat.count Nat.Prime 11680646454+10609 :=
  join_count_delta (a:=11680646454) (b:=11680728317) (c:=11680892047) (u:=3489) (v:=7120) (w:=10609) b194_196 b196_198 (by decide)
private theorem b191_198 : Nat.count Nat.Prime 11680892047≤Nat.count Nat.Prime 11680428158+19967 :=
  join_count_delta (a:=11680428158) (b:=11680646454) (c:=11680892047) (u:=9358) (v:=10609) (w:=19967) b191_194 b194_198 (by decide)
private theorem b185_198 : Nat.count Nat.Prime 11680892047≤Nat.count Nat.Prime 11680112640+33528 :=
  join_count_delta (a:=11680112640) (b:=11680428158) (c:=11680892047) (u:=13561) (v:=19967) (w:=33528) b185_191 b191_198 (by decide)
private theorem b199_201 : Nat.count Nat.Prime 11681137650≤Nat.count Nat.Prime 11680972800+7213 :=
  join_count_delta (a:=11680972800) (b:=11681095680) (c:=11681137650) (u:=5392) (v:=1821) (w:=7213) CensusBounds32768At389353472.bound11680972800_11681095680 CensusBounds32768At389353472.bound11681095680_11681137650 (by decide)
private theorem b198_201 : Nat.count Nat.Prime 11681137650≤Nat.count Nat.Prime 11680892047+10622 :=
  join_count_delta (a:=11680892047) (b:=11680972800) (c:=11681137650) (u:=3409) (v:=7213) (w:=10622) CensusBounds32768At389353472.bound11680892047_11680972800 b199_201 (by decide)
private theorem b201_203 : Nat.count Nat.Prime 11681246810≤Nat.count Nat.Prime 11681137650+4766 :=
  join_count_delta (a:=11681137650) (b:=11681218560) (c:=11681246810) (u:=3557) (v:=1209) (w:=4766) CensusBounds32768At389353472.bound11681137650_11681218560 CensusBounds32768At389353472.bound11681218560_11681246810 (by decide)
private theorem b203_205 : Nat.count Nat.Prime 11681410554≤Nat.count Nat.Prime 11681246810+7125 :=
  join_count_delta (a:=11681246810) (b:=11681341440) (c:=11681410554) (u:=4159) (v:=2966) (w:=7125) CensusBounds32768At389353472.bound11681246810_11681341440 CensusBounds32768At389353472.bound11681341440_11681410554 (by decide)
private theorem b201_205 : Nat.count Nat.Prime 11681410554≤Nat.count Nat.Prime 11681137650+11891 :=
  join_count_delta (a:=11681137650) (b:=11681246810) (c:=11681410554) (u:=4766) (v:=7125) (w:=11891) b201_203 b203_205 (by decide)
private theorem b198_205 : Nat.count Nat.Prime 11681410554≤Nat.count Nat.Prime 11680892047+22513 :=
  join_count_delta (a:=11680892047) (b:=11681137650) (c:=11681410554) (u:=10622) (v:=11891) (w:=22513) b198_201 b201_205 (by decide)
private theorem b206_208 : Nat.count Nat.Prime 11681587200≤Nat.count Nat.Prime 11681464320+5294 :=
  join_count_delta (a:=11681464320) (b:=11681465137) (c:=11681587200) (u:=38) (v:=5256) (w:=5294) CensusBounds32768At389353472.bound11681464320_11681465137 CensusBounds32768At389353472.bound11681465137_11681587200 (by decide)
private theorem b205_208 : Nat.count Nat.Prime 11681587200≤Nat.count Nat.Prime 11681410554+7631 :=
  join_count_delta (a:=11681410554) (b:=11681464320) (c:=11681587200) (u:=2337) (v:=5294) (w:=7631) CensusBounds32768At389353472.bound11681410554_11681464320 b206_208 (by decide)
private theorem b208_210 : Nat.count Nat.Prime 11681710080≤Nat.count Nat.Prime 11681587200+5276 :=
  join_count_delta (a:=11681587200) (b:=11681656179) (c:=11681710080) (u:=2921) (v:=2355) (w:=5276) CensusBounds32768At389386240.bound11681587200_11681656179 CensusBounds32768At389386240.bound11681656179_11681710080 (by decide)
private theorem b210_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11681710080+10650 :=
  join_count_delta (a:=11681710080) (b:=11681832960) (c:=11681955840) (u:=5302) (v:=5348) (w:=10650) CensusBounds32768At389386240.bound11681710080_11681832960 CensusBounds32768At389386240.bound11681832960_11681955840 (by decide)
private theorem b208_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11681587200+15926 :=
  join_count_delta (a:=11681587200) (b:=11681710080) (c:=11681955840) (u:=5276) (v:=10650) (w:=15926) b208_210 b210_212 (by decide)
private theorem b205_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11681410554+23557 :=
  join_count_delta (a:=11681410554) (b:=11681587200) (c:=11681955840) (u:=7631) (v:=15926) (w:=23557) b205_208 b208_212 (by decide)
private theorem b198_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11680892047+46070 :=
  join_count_delta (a:=11680892047) (b:=11681410554) (c:=11681955840) (u:=22513) (v:=23557) (w:=46070) b198_205 b205_212 (by decide)
private theorem b185_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11680112640+79598 :=
  join_count_delta (a:=11680112640) (b:=11680892047) (c:=11681955840) (u:=33528) (v:=46070) (w:=79598) b185_198 b198_212 (by decide)
private theorem b159_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11678136544+164692 :=
  join_count_delta (a:=11678136544) (b:=11680112640) (c:=11681955840) (u:=85094) (v:=79598) (w:=164692) b159_185 b185_212 (by decide)
private theorem b106_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11674460160+323130 :=
  join_count_delta (a:=11674460160) (b:=11678136544) (c:=11681955840) (u:=158438) (v:=164692) (w:=323130) b106_159 b159_212 (by decide)
private theorem b0_212 : Nat.count Nat.Prime 11681955840≤Nat.count Nat.Prime 11666841600+652105 :=
  join_count_delta (a:=11666841600) (b:=11674460160) (c:=11681955840) (u:=328975) (v:=323130) (w:=652105) b0_106 b106_212 (by decide)
private theorem b213_215 : Nat.count Nat.Prime 11682201600≤Nat.count Nat.Prime 11681956401+10525 :=
  join_count_delta (a:=11681956401) (b:=11682078720) (c:=11682201600) (u:=5248) (v:=5277) (w:=10525) CensusBounds32768At389386240.bound11681956401_11682078720 CensusBounds32768At389386240.bound11682078720_11682201600 (by decide)
private theorem b212_215 : Nat.count Nat.Prime 11682201600≤Nat.count Nat.Prime 11681955840+10548 :=
  join_count_delta (a:=11681955840) (b:=11681956401) (c:=11682201600) (u:=23) (v:=10525) (w:=10548) CensusBounds32768At389386240.bound11681955840_11681956401 b213_215 (by decide)
private theorem b216_218 : Nat.count Nat.Prime 11682393115≤Nat.count Nat.Prime 11682283934+4780 :=
  join_count_delta (a:=11682283934) (b:=11682324480) (c:=11682393115) (u:=1765) (v:=3015) (w:=4780) CensusBounds32768At389386240.bound11682283934_11682324480 CensusBounds32768At389386240.bound11682324480_11682393115 (by decide)
private theorem b215_218 : Nat.count Nat.Prime 11682393115≤Nat.count Nat.Prime 11682201600+8402 :=
  join_count_delta (a:=11682201600) (b:=11682283934) (c:=11682393115) (u:=3622) (v:=4780) (w:=8402) CensusBounds32768At389386240.bound11682201600_11682283934 b216_218 (by decide)
private theorem b212_218 : Nat.count Nat.Prime 11682393115≤Nat.count Nat.Prime 11681955840+18950 :=
  join_count_delta (a:=11681955840) (b:=11682201600) (c:=11682393115) (u:=10548) (v:=8402) (w:=18950) b212_215 b215_218 (by decide)
private theorem b219_221 : Nat.count Nat.Prime 11682570240≤Nat.count Nat.Prime 11682447360+5356 :=
  join_count_delta (a:=11682447360) (b:=11682475003) (c:=11682570240) (u:=1247) (v:=4109) (w:=5356) CensusBounds32768At389386240.bound11682447360_11682475003 CensusBounds32768At389386240.bound11682475003_11682570240 (by decide)
private theorem b218_221 : Nat.count Nat.Prime 11682570240≤Nat.count Nat.Prime 11682393115+7659 :=
  join_count_delta (a:=11682393115) (b:=11682447360) (c:=11682570240) (u:=2303) (v:=5356) (w:=7659) CensusBounds32768At389386240.bound11682393115_11682447360 b219_221 (by decide)
private theorem b221_223 : Nat.count Nat.Prime 11682816000≤Nat.count Nat.Prime 11682570240+10534 :=
  join_count_delta (a:=11682570240) (b:=11682693120) (c:=11682816000) (u:=5309) (v:=5225) (w:=10534) CensusBounds32768At389419008.bound11682570240_11682693120 CensusBounds32768At389419008.bound11682693120_11682816000 (by decide)
private theorem b223_225 : Nat.count Nat.Prime 11682966352≤Nat.count Nat.Prime 11682816000+6480 :=
  join_count_delta (a:=11682816000) (b:=11682938880) (c:=11682966352) (u:=5308) (v:=1172) (w:=6480) CensusBounds32768At389419008.bound11682816000_11682938880 CensusBounds32768At389419008.bound11682938880_11682966352 (by decide)
private theorem b221_225 : Nat.count Nat.Prime 11682966352≤Nat.count Nat.Prime 11682570240+17014 :=
  join_count_delta (a:=11682570240) (b:=11682816000) (c:=11682966352) (u:=10534) (v:=6480) (w:=17014) b221_223 b223_225 (by decide)
private theorem b218_225 : Nat.count Nat.Prime 11682966352≤Nat.count Nat.Prime 11682393115+24673 :=
  join_count_delta (a:=11682393115) (b:=11682570240) (c:=11682966352) (u:=7659) (v:=17014) (w:=24673) b218_221 b221_225 (by decide)
private theorem b212_225 : Nat.count Nat.Prime 11682966352≤Nat.count Nat.Prime 11681955840+43623 :=
  join_count_delta (a:=11681955840) (b:=11682393115) (c:=11682966352) (u:=18950) (v:=24673) (w:=43623) b212_218 b218_225 (by decide)
private theorem b226_228 : Nat.count Nat.Prime 11683184640≤Nat.count Nat.Prime 11683061760+5293 :=
  join_count_delta (a:=11683061760) (b:=11683102846) (c:=11683184640) (u:=1759) (v:=3534) (w:=5293) CensusBounds32768At389419008.bound11683061760_11683102846 CensusBounds32768At389419008.bound11683102846_11683184640 (by decide)
private theorem b225_228 : Nat.count Nat.Prime 11683184640≤Nat.count Nat.Prime 11682966352+9362 :=
  join_count_delta (a:=11682966352) (b:=11683061760) (c:=11683184640) (u:=4069) (v:=5293) (w:=9362) CensusBounds32768At389419008.bound11682966352_11683061760 b226_228 (by decide)
private theorem b229_231 : Nat.count Nat.Prime 11683348542≤Nat.count Nat.Prime 11683293942+2323 :=
  join_count_delta (a:=11683293942) (b:=11683307520) (c:=11683348542) (u:=562) (v:=1761) (w:=2323) CensusBounds32768At389419008.bound11683293942_11683307520 CensusBounds32768At389419008.bound11683307520_11683348542 (by decide)
private theorem b228_231 : Nat.count Nat.Prime 11683348542≤Nat.count Nat.Prime 11683184640+7076 :=
  join_count_delta (a:=11683184640) (b:=11683293942) (c:=11683348542) (u:=4753) (v:=2323) (w:=7076) CensusBounds32768At389419008.bound11683184640_11683293942 b229_231 (by decide)
private theorem b225_231 : Nat.count Nat.Prime 11683348542≤Nat.count Nat.Prime 11682966352+16438 :=
  join_count_delta (a:=11682966352) (b:=11683184640) (c:=11683348542) (u:=9362) (v:=7076) (w:=16438) b225_228 b228_231 (by decide)
private theorem b232_234 : Nat.count Nat.Prime 11683594248≤Nat.count Nat.Prime 11683430400+7117 :=
  join_count_delta (a:=11683430400) (b:=11683553280) (c:=11683594248) (u:=5336) (v:=1781) (w:=7117) CensusBounds32768At389419008.bound11683430400_11683553280 CensusBounds32768At389451776.bound11683553280_11683594248 (by decide)
private theorem b231_234 : Nat.count Nat.Prime 11683594248≤Nat.count Nat.Prime 11683348542+10644 :=
  join_count_delta (a:=11683348542) (b:=11683430400) (c:=11683594248) (u:=3527) (v:=7117) (w:=10644) CensusBounds32768At389419008.bound11683348542_11683430400 b232_234 (by decide)
private theorem b234_236 : Nat.count Nat.Prime 11683758058≤Nat.count Nat.Prime 11683594248+7149 :=
  join_count_delta (a:=11683594248) (b:=11683676160) (c:=11683758058) (u:=3519) (v:=3630) (w:=7149) CensusBounds32768At389451776.bound11683594248_11683676160 CensusBounds32768At389451776.bound11683676160_11683758058 (by decide)
private theorem b236_238 : Nat.count Nat.Prime 11683799040≤Nat.count Nat.Prime 11683758058+1765 :=
  join_count_delta (a:=11683758058) (b:=11683785360) (c:=11683799040) (u:=1160) (v:=605) (w:=1765) CensusBounds32768At389451776.bound11683758058_11683785360 CensusBounds32768At389451776.bound11683785360_11683799040 (by decide)
private theorem b234_238 : Nat.count Nat.Prime 11683799040≤Nat.count Nat.Prime 11683594248+8914 :=
  join_count_delta (a:=11683594248) (b:=11683758058) (c:=11683799040) (u:=7149) (v:=1765) (w:=8914) b234_236 b236_238 (by decide)
private theorem b231_238 : Nat.count Nat.Prime 11683799040≤Nat.count Nat.Prime 11683348542+19558 :=
  join_count_delta (a:=11683348542) (b:=11683594248) (c:=11683799040) (u:=10644) (v:=8914) (w:=19558) b231_234 b234_238 (by decide)
private theorem b225_238 : Nat.count Nat.Prime 11683799040≤Nat.count Nat.Prime 11682966352+35996 :=
  join_count_delta (a:=11682966352) (b:=11683348542) (c:=11683799040) (u:=16438) (v:=19558) (w:=35996) b225_231 b231_238 (by decide)
private theorem b212_238 : Nat.count Nat.Prime 11683799040≤Nat.count Nat.Prime 11681955840+79619 :=
  join_count_delta (a:=11681955840) (b:=11682966352) (c:=11683799040) (u:=43623) (v:=35996) (w:=79619) b212_225 b225_238 (by decide)
private theorem b239_241 : Nat.count Nat.Prime 11684112995≤Nat.count Nat.Prime 11683921920+8281 :=
  join_count_delta (a:=11683921920) (b:=11684044800) (c:=11684112995) (u:=5243) (v:=3038) (w:=8281) CensusBounds32768At389451776.bound11683921920_11684044800 CensusBounds32768At389451776.bound11684044800_11684112995 (by decide)
private theorem b238_241 : Nat.count Nat.Prime 11684112995≤Nat.count Nat.Prime 11683799040+13567 :=
  join_count_delta (a:=11683799040) (b:=11683921920) (c:=11684112995) (u:=5286) (v:=8281) (w:=13567) CensusBounds32768At389451776.bound11683799040_11683921920 b239_241 (by decide)
private theorem b242_244 : Nat.count Nat.Prime 11684276820≤Nat.count Nat.Prime 11684167680+4803 :=
  join_count_delta (a:=11684167680) (b:=11684194907) (c:=11684276820) (u:=1195) (v:=3608) (w:=4803) CensusBounds32768At389451776.bound11684167680_11684194907 CensusBounds32768At389451776.bound11684194907_11684276820 (by decide)
private theorem b241_244 : Nat.count Nat.Prime 11684276820≤Nat.count Nat.Prime 11684112995+7173 :=
  join_count_delta (a:=11684112995) (b:=11684167680) (c:=11684276820) (u:=2370) (v:=4803) (w:=7173) CensusBounds32768At389451776.bound11684112995_11684167680 b242_244 (by decide)
private theorem b238_244 : Nat.count Nat.Prime 11684276820≤Nat.count Nat.Prime 11683799040+20740 :=
  join_count_delta (a:=11683799040) (b:=11684112995) (c:=11684276820) (u:=13567) (v:=7173) (w:=20740) b238_241 b241_244 (by decide)
private theorem b245_247 : Nat.count Nat.Prime 11684536320≤Nat.count Nat.Prime 11684290560+10648 :=
  join_count_delta (a:=11684290560) (b:=11684413440) (c:=11684536320) (u:=5293) (v:=5355) (w:=10648) CensusBounds32768At389451776.bound11684290560_11684413440 CensusBounds32768At389451776.bound11684413440_11684536320 (by decide)
private theorem b244_247 : Nat.count Nat.Prime 11684536320≤Nat.count Nat.Prime 11684276820+11211 :=
  join_count_delta (a:=11684276820) (b:=11684290560) (c:=11684536320) (u:=563) (v:=10648) (w:=11211) CensusBounds32768At389451776.bound11684276820_11684290560 b245_247 (by decide)
private theorem b247_249 : Nat.count Nat.Prime 11684686401≤Nat.count Nat.Prime 11684536320+6436 :=
  join_count_delta (a:=11684536320) (b:=11684659200) (c:=11684686401) (u:=5242) (v:=1194) (w:=6436) CensusBounds32768At389484544.bound11684536320_11684659200 CensusBounds32768At389484544.bound11684659200_11684686401 (by decide)
private theorem b249_251 : Nat.count Nat.Prime 11684904960≤Nat.count Nat.Prime 11684686401+9433 :=
  join_count_delta (a:=11684686401) (b:=11684782080) (c:=11684904960) (u:=4125) (v:=5308) (w:=9433) CensusBounds32768At389484544.bound11684686401_11684782080 CensusBounds32768At389484544.bound11684782080_11684904960 (by decide)
private theorem b247_251 : Nat.count Nat.Prime 11684904960≤Nat.count Nat.Prime 11684536320+15869 :=
  join_count_delta (a:=11684536320) (b:=11684686401) (c:=11684904960) (u:=6436) (v:=9433) (w:=15869) b247_249 b249_251 (by decide)
private theorem b244_251 : Nat.count Nat.Prime 11684904960≤Nat.count Nat.Prime 11684276820+27080 :=
  join_count_delta (a:=11684276820) (b:=11684536320) (c:=11684904960) (u:=11211) (v:=15869) (w:=27080) b244_247 b247_251 (by decide)
private theorem b238_251 : Nat.count Nat.Prime 11684904960≤Nat.count Nat.Prime 11683799040+47820 :=
  join_count_delta (a:=11683799040) (b:=11684276820) (c:=11684904960) (u:=20740) (v:=27080) (w:=47820) b238_244 b244_251 (by decide)
private theorem b252_254 : Nat.count Nat.Prime 11685150720≤Nat.count Nat.Prime 11685027840+5303 :=
  join_count_delta (a:=11685027840) (b:=11685150628) (c:=11685150720) (u:=5299) (v:=4) (w:=5303) CensusBounds32768At389484544.bound11685027840_11685150628 CensusBounds32768At389484544.bound11685150628_11685150720 (by decide)
private theorem b251_254 : Nat.count Nat.Prime 11685150720≤Nat.count Nat.Prime 11684904960+10642 :=
  join_count_delta (a:=11684904960) (b:=11685027840) (c:=11685150720) (u:=5339) (v:=5303) (w:=10642) CensusBounds32768At389484544.bound11684904960_11685027840 b252_254 (by decide)
private theorem b254_256 : Nat.count Nat.Prime 11685273600≤Nat.count Nat.Prime 11685150720+5297 :=
  join_count_delta (a:=11685150720) (b:=11685232554) (c:=11685273600) (u:=3569) (v:=1728) (w:=5297) CensusBounds32768At389484544.bound11685150720_11685232554 CensusBounds32768At389484544.bound11685232554_11685273600 (by decide)
private theorem b256_258 : Nat.count Nat.Prime 11685519360≤Nat.count Nat.Prime 11685273600+10579 :=
  join_count_delta (a:=11685273600) (b:=11685396480) (c:=11685519360) (u:=5270) (v:=5309) (w:=10579) CensusBounds32768At389484544.bound11685273600_11685396480 CensusBounds32768At389484544.bound11685396480_11685519360 (by decide)
private theorem b254_258 : Nat.count Nat.Prime 11685519360≤Nat.count Nat.Prime 11685150720+15876 :=
  join_count_delta (a:=11685150720) (b:=11685273600) (c:=11685519360) (u:=5297) (v:=10579) (w:=15876) b254_256 b256_258 (by decide)
private theorem b251_258 : Nat.count Nat.Prime 11685519360≤Nat.count Nat.Prime 11684904960+26518 :=
  join_count_delta (a:=11684904960) (b:=11685150720) (c:=11685519360) (u:=10642) (v:=15876) (w:=26518) b251_254 b254_258 (by decide)
private theorem b259_261 : Nat.count Nat.Prime 11685806070≤Nat.count Nat.Prime 11685642240+7120 :=
  join_count_delta (a:=11685642240) (b:=11685765120) (c:=11685806070) (u:=5328) (v:=1792) (w:=7120) CensusBounds32768At389517312.bound11685642240_11685765120 CensusBounds32768At389517312.bound11685765120_11685806070 (by decide)
private theorem b258_261 : Nat.count Nat.Prime 11685806070≤Nat.count Nat.Prime 11685519360+12450 :=
  join_count_delta (a:=11685519360) (b:=11685642240) (c:=11685806070) (u:=5330) (v:=7120) (w:=12450) CensusBounds32768At389517312.bound11685519360_11685642240 b259_261 (by decide)
private theorem b261_263 : Nat.count Nat.Prime 11685888000≤Nat.count Nat.Prime 11685806070+3511 :=
  join_count_delta (a:=11685806070) (b:=11685833382) (c:=11685888000) (u:=1170) (v:=2341) (w:=3511) CensusBounds32768At389517312.bound11685806070_11685833382 CensusBounds32768At389517312.bound11685833382_11685888000 (by decide)
private theorem b263_265 : Nat.count Nat.Prime 11685915317≤Nat.count Nat.Prime 11685888000+1188 :=
  join_count_delta (a:=11685888000) (b:=11685888005) (c:=11685915317) (u:=0) (v:=1188) (w:=1188) CensusBounds32768At389517312.bound11685888000_11685888005 CensusBounds32768At389517312.bound11685888005_11685915317 (by decide)
private theorem b261_265 : Nat.count Nat.Prime 11685915317≤Nat.count Nat.Prime 11685806070+4699 :=
  join_count_delta (a:=11685806070) (b:=11685888000) (c:=11685915317) (u:=3511) (v:=1188) (w:=4699) b261_263 b263_265 (by decide)
private theorem b258_265 : Nat.count Nat.Prime 11685915317≤Nat.count Nat.Prime 11685519360+17149 :=
  join_count_delta (a:=11685519360) (b:=11685806070) (c:=11685915317) (u:=12450) (v:=4699) (w:=17149) b258_261 b261_265 (by decide)
private theorem b251_265 : Nat.count Nat.Prime 11685915317≤Nat.count Nat.Prime 11684904960+43667 :=
  join_count_delta (a:=11684904960) (b:=11685519360) (c:=11685915317) (u:=26518) (v:=17149) (w:=43667) b251_258 b258_265 (by decide)
private theorem b238_265 : Nat.count Nat.Prime 11685915317≤Nat.count Nat.Prime 11683799040+91487 :=
  join_count_delta (a:=11683799040) (b:=11684904960) (c:=11685915317) (u:=47820) (v:=43667) (w:=91487) b238_251 b251_265 (by decide)
private theorem b212_265 : Nat.count Nat.Prime 11685915317≤Nat.count Nat.Prime 11681955840+171106 :=
  join_count_delta (a:=11681955840) (b:=11683799040) (c:=11685915317) (u:=79619) (v:=91487) (w:=171106) b212_238 b238_265 (by decide)
private theorem b266_268 : Nat.count Nat.Prime 11686051880≤Nat.count Nat.Prime 11685969942+3499 :=
  join_count_delta (a:=11685969942) (b:=11686010880) (c:=11686051880) (u:=1748) (v:=1751) (w:=3499) CensusBounds32768At389517312.bound11685969942_11686010880 CensusBounds32768At389517312.bound11686010880_11686051880 (by decide)
private theorem b265_268 : Nat.count Nat.Prime 11686051880≤Nat.count Nat.Prime 11685915317+5850 :=
  join_count_delta (a:=11685915317) (b:=11685969942) (c:=11686051880) (u:=2351) (v:=3499) (w:=5850) CensusBounds32768At389517312.bound11685915317_11685969942 b266_268 (by decide)
private theorem b269_271 : Nat.count Nat.Prime 11686161132≤Nat.count Nat.Prime 11686079192+3561 :=
  join_count_delta (a:=11686079192) (b:=11686133760) (c:=11686161132) (u:=2391) (v:=1170) (w:=3561) CensusBounds32768At389517312.bound11686079192_11686133760 CensusBounds32768At389517312.bound11686133760_11686161132 (by decide)
private theorem b268_271 : Nat.count Nat.Prime 11686161132≤Nat.count Nat.Prime 11686051880+4734 :=
  join_count_delta (a:=11686051880) (b:=11686079192) (c:=11686161132) (u:=1173) (v:=3561) (w:=4734) CensusBounds32768At389517312.bound11686051880_11686079192 b269_271 (by decide)
private theorem b265_271 : Nat.count Nat.Prime 11686161132≤Nat.count Nat.Prime 11685915317+10584 :=
  join_count_delta (a:=11685915317) (b:=11686051880) (c:=11686161132) (u:=5850) (v:=4734) (w:=10584) b265_268 b268_271 (by decide)
private theorem b272_274 : Nat.count Nat.Prime 11686379520≤Nat.count Nat.Prime 11686215758+7036 :=
  join_count_delta (a:=11686215758) (b:=11686256640) (c:=11686379520) (u:=1702) (v:=5334) (w:=7036) CensusBounds32768At389517312.bound11686215758_11686256640 CensusBounds32768At389517312.bound11686256640_11686379520 (by decide)
private theorem b271_274 : Nat.count Nat.Prime 11686379520≤Nat.count Nat.Prime 11686161132+9380 :=
  join_count_delta (a:=11686161132) (b:=11686215758) (c:=11686379520) (u:=2344) (v:=7036) (w:=9380) CensusBounds32768At389517312.bound11686161132_11686215758 b272_274 (by decide)
private theorem b274_276 : Nat.count Nat.Prime 11686502400≤Nat.count Nat.Prime 11686379520+5330 :=
  join_count_delta (a:=11686379520) (b:=11686379642) (c:=11686502400) (u:=5) (v:=5325) (w:=5330) CensusBounds32768At389517312.bound11686379520_11686379642 CensusBounds32768At389517312.bound11686379642_11686502400 (by decide)
private theorem b276_278 : Nat.count Nat.Prime 11686625280≤Nat.count Nat.Prime 11686502400+5194 :=
  join_count_delta (a:=11686502400) (b:=11686570845) (c:=11686625280) (u:=2860) (v:=2334) (w:=5194) CensusBounds32768At389550080.bound11686502400_11686570845 CensusBounds32768At389550080.bound11686570845_11686625280 (by decide)
private theorem b274_278 : Nat.count Nat.Prime 11686625280≤Nat.count Nat.Prime 11686379520+10524 :=
  join_count_delta (a:=11686379520) (b:=11686502400) (c:=11686625280) (u:=5330) (v:=5194) (w:=10524) b274_276 b276_278 (by decide)
private theorem b271_278 : Nat.count Nat.Prime 11686625280≤Nat.count Nat.Prime 11686161132+19904 :=
  join_count_delta (a:=11686161132) (b:=11686379520) (c:=11686625280) (u:=9380) (v:=10524) (w:=19904) b271_274 b274_278 (by decide)
private theorem b265_278 : Nat.count Nat.Prime 11686625280≤Nat.count Nat.Prime 11685915317+30488 :=
  join_count_delta (a:=11685915317) (b:=11686161132) (c:=11686625280) (u:=10584) (v:=19904) (w:=30488) b265_271 b271_278 (by decide)
private theorem b279_281 : Nat.count Nat.Prime 11686789371≤Nat.count Nat.Prime 11686734739+2396 :=
  join_count_delta (a:=11686734739) (b:=11686748160) (c:=11686789371) (u:=580) (v:=1816) (w:=2396) CensusBounds32768At389550080.bound11686734739_11686748160 CensusBounds32768At389550080.bound11686748160_11686789371 (by decide)
private theorem b278_281 : Nat.count Nat.Prime 11686789371≤Nat.count Nat.Prime 11686625280+7137 :=
  join_count_delta (a:=11686625280) (b:=11686734739) (c:=11686789371) (u:=4741) (v:=2396) (w:=7137) CensusBounds32768At389550080.bound11686625280_11686734739 b279_281 (by decide)
private theorem b282_284 : Nat.count Nat.Prime 11687116800≤Nat.count Nat.Prime 11686871040+10713 :=
  join_count_delta (a:=11686871040) (b:=11686993920) (c:=11687116800) (u:=5366) (v:=5347) (w:=10713) CensusBounds32768At389550080.bound11686871040_11686993920 CensusBounds32768At389550080.bound11686993920_11687116800 (by decide)
private theorem b281_284 : Nat.count Nat.Prime 11687116800≤Nat.count Nat.Prime 11686789371+14190 :=
  join_count_delta (a:=11686789371) (b:=11686871040) (c:=11687116800) (u:=3477) (v:=10713) (w:=14190) CensusBounds32768At389550080.bound11686789371_11686871040 b282_284 (by decide)
private theorem b278_284 : Nat.count Nat.Prime 11687116800≤Nat.count Nat.Prime 11686625280+21327 :=
  join_count_delta (a:=11686625280) (b:=11686789371) (c:=11687116800) (u:=7137) (v:=14190) (w:=21327) b278_281 b281_284 (by decide)
private theorem b285_287 : Nat.count Nat.Prime 11687362560≤Nat.count Nat.Prime 11687144492+9401 :=
  join_count_delta (a:=11687144492) (b:=11687239680) (c:=11687362560) (u:=4117) (v:=5284) (w:=9401) CensusBounds32768At389550080.bound11687144492_11687239680 CensusBounds32768At389550080.bound11687239680_11687362560 (by decide)
private theorem b284_287 : Nat.count Nat.Prime 11687362560≤Nat.count Nat.Prime 11687116800+10578 :=
  join_count_delta (a:=11687116800) (b:=11687144492) (c:=11687362560) (u:=1177) (v:=9401) (w:=10578) CensusBounds32768At389550080.bound11687116800_11687144492 b285_287 (by decide)
private theorem b287_289 : Nat.count Nat.Prime 11687485440≤Nat.count Nat.Prime 11687362560+5333 :=
  join_count_delta (a:=11687362560) (b:=11687444996) (c:=11687485440) (u:=3636) (v:=1697) (w:=5333) CensusBounds32768At389550080.bound11687362560_11687444996 CensusBounds32768At389550080.bound11687444996_11687485440 (by decide)
private theorem b289_291 : Nat.count Nat.Prime 11687608914≤Nat.count Nat.Prime 11687485440+5397 :=
  join_count_delta (a:=11687485440) (b:=11687608320) (c:=11687608914) (u:=5377) (v:=20) (w:=5397) CensusBounds32768At389582848.bound11687485440_11687608320 CensusBounds32768At389582848.bound11687608320_11687608914 (by decide)
private theorem b287_291 : Nat.count Nat.Prime 11687608914≤Nat.count Nat.Prime 11687362560+10730 :=
  join_count_delta (a:=11687362560) (b:=11687485440) (c:=11687608914) (u:=5333) (v:=5397) (w:=10730) b287_289 b289_291 (by decide)
private theorem b284_291 : Nat.count Nat.Prime 11687608914≤Nat.count Nat.Prime 11687116800+21308 :=
  join_count_delta (a:=11687116800) (b:=11687362560) (c:=11687608914) (u:=10578) (v:=10730) (w:=21308) b284_287 b287_291 (by decide)
private theorem b278_291 : Nat.count Nat.Prime 11687608914≤Nat.count Nat.Prime 11686625280+42635 :=
  join_count_delta (a:=11686625280) (b:=11687116800) (c:=11687608914) (u:=21327) (v:=21308) (w:=42635) b278_284 b284_291 (by decide)
private theorem b265_291 : Nat.count Nat.Prime 11687608914≤Nat.count Nat.Prime 11685915317+73123 :=
  join_count_delta (a:=11685915317) (b:=11686625280) (c:=11687608914) (u:=30488) (v:=42635) (w:=73123) b265_278 b278_291 (by decide)
private theorem b292_294 : Nat.count Nat.Prime 11687854080≤Nat.count Nat.Prime 11687690875+6983 :=
  join_count_delta (a:=11687690875) (b:=11687731200) (c:=11687854080) (u:=1723) (v:=5260) (w:=6983) CensusBounds32768At389582848.bound11687690875_11687731200 CensusBounds32768At389582848.bound11687731200_11687854080 (by decide)
private theorem b291_294 : Nat.count Nat.Prime 11687854080≤Nat.count Nat.Prime 11687608914+10503 :=
  join_count_delta (a:=11687608914) (b:=11687690875) (c:=11687854080) (u:=3520) (v:=6983) (w:=10503) CensusBounds32768At389582848.bound11687608914_11687690875 b292_294 (by decide)
private theorem b295_297 : Nat.count Nat.Prime 11688099840≤Nat.count Nat.Prime 11687964086+5895 :=
  join_count_delta (a:=11687964086) (b:=11687976960) (c:=11688099840) (u:=577) (v:=5318) (w:=5895) CensusBounds32768At389582848.bound11687964086_11687976960 CensusBounds32768At389582848.bound11687976960_11688099840 (by decide)
private theorem b294_297 : Nat.count Nat.Prime 11688099840≤Nat.count Nat.Prime 11687854080+10603 :=
  join_count_delta (a:=11687854080) (b:=11687964086) (c:=11688099840) (u:=4708) (v:=5895) (w:=10603) CensusBounds32768At389582848.bound11687854080_11687964086 b295_297 (by decide)
private theorem b291_297 : Nat.count Nat.Prime 11688099840≤Nat.count Nat.Prime 11687608914+21106 :=
  join_count_delta (a:=11687608914) (b:=11687854080) (c:=11688099840) (u:=10503) (v:=10603) (w:=21106) b291_294 b294_297 (by decide)
private theorem b298_300 : Nat.count Nat.Prime 11688468480≤Nat.count Nat.Prime 11688222720+10645 :=
  join_count_delta (a:=11688222720) (b:=11688345600) (c:=11688468480) (u:=5299) (v:=5346) (w:=10645) CensusBounds32768At389582848.bound11688222720_11688345600 CensusBounds32768At389582848.bound11688345600_11688468480 (by decide)
private theorem b297_300 : Nat.count Nat.Prime 11688468480≤Nat.count Nat.Prime 11688099840+16016 :=
  join_count_delta (a:=11688099840) (b:=11688222720) (c:=11688468480) (u:=5371) (v:=10645) (w:=16016) CensusBounds32768At389582848.bound11688099840_11688222720 b298_300 (by decide)
private theorem b300_302 : Nat.count Nat.Prime 11688701818≤Nat.count Nat.Prime 11688468480+9922 :=
  join_count_delta (a:=11688468480) (b:=11688591360) (c:=11688701818) (u:=5205) (v:=4717) (w:=9922) CensusBounds32768At389615616.bound11688468480_11688591360 CensusBounds32768At389615616.bound11688591360_11688701818 (by decide)
private theorem b302_304 : Nat.count Nat.Prime 11688783794≤Nat.count Nat.Prime 11688701818+3613 :=
  join_count_delta (a:=11688701818) (b:=11688714240) (c:=11688783794) (u:=580) (v:=3033) (w:=3613) CensusBounds32768At389615616.bound11688701818_11688714240 CensusBounds32768At389615616.bound11688714240_11688783794 (by decide)
private theorem b300_304 : Nat.count Nat.Prime 11688783794≤Nat.count Nat.Prime 11688468480+13535 :=
  join_count_delta (a:=11688468480) (b:=11688701818) (c:=11688783794) (u:=9922) (v:=3613) (w:=13535) b300_302 b302_304 (by decide)
private theorem b297_304 : Nat.count Nat.Prime 11688783794≤Nat.count Nat.Prime 11688099840+29551 :=
  join_count_delta (a:=11688099840) (b:=11688468480) (c:=11688783794) (u:=16016) (v:=13535) (w:=29551) b297_300 b300_304 (by decide)
private theorem b291_304 : Nat.count Nat.Prime 11688783794≤Nat.count Nat.Prime 11687608914+50657 :=
  join_count_delta (a:=11687608914) (b:=11688099840) (c:=11688783794) (u:=21106) (v:=29551) (w:=50657) b291_297 b297_304 (by decide)
private theorem b305_307 : Nat.count Nat.Prime 11688960000≤Nat.count Nat.Prime 11688837120+5290 :=
  join_count_delta (a:=11688837120) (b:=11688920423) (c:=11688960000) (u:=3605) (v:=1685) (w:=5290) CensusBounds32768At389615616.bound11688837120_11688920423 CensusBounds32768At389615616.bound11688920423_11688960000 (by decide)
private theorem b304_307 : Nat.count Nat.Prime 11688960000≤Nat.count Nat.Prime 11688783794+7561 :=
  join_count_delta (a:=11688783794) (b:=11688837120) (c:=11688960000) (u:=2271) (v:=5290) (w:=7561) CensusBounds32768At389615616.bound11688783794_11688837120 b305_307 (by decide)
private theorem b307_309 : Nat.count Nat.Prime 11689084383≤Nat.count Nat.Prime 11688960000+5277 :=
  join_count_delta (a:=11688960000) (b:=11689082880) (c:=11689084383) (u:=5209) (v:=68) (w:=5277) CensusBounds32768At389615616.bound11688960000_11689082880 CensusBounds32768At389615616.bound11689082880_11689084383 (by decide)
private theorem b309_311 : Nat.count Nat.Prime 11689328640≤Nat.count Nat.Prime 11689084383+10527 :=
  join_count_delta (a:=11689084383) (b:=11689205760) (c:=11689328640) (u:=5227) (v:=5300) (w:=10527) CensusBounds32768At389615616.bound11689084383_11689205760 CensusBounds32768At389615616.bound11689205760_11689328640 (by decide)
private theorem b307_311 : Nat.count Nat.Prime 11689328640≤Nat.count Nat.Prime 11688960000+15804 :=
  join_count_delta (a:=11688960000) (b:=11689084383) (c:=11689328640) (u:=5277) (v:=10527) (w:=15804) b307_309 b309_311 (by decide)
private theorem b304_311 : Nat.count Nat.Prime 11689328640≤Nat.count Nat.Prime 11688783794+23365 :=
  join_count_delta (a:=11688783794) (b:=11688960000) (c:=11689328640) (u:=7561) (v:=15804) (w:=23365) b304_307 b307_311 (by decide)
private theorem b312_314 : Nat.count Nat.Prime 11689574400≤Nat.count Nat.Prime 11689451520+5227 :=
  join_count_delta (a:=11689451520) (b:=11689521630) (c:=11689574400) (u:=2968) (v:=2259) (w:=5227) CensusBounds32768At389648384.bound11689451520_11689521630 CensusBounds32768At389648384.bound11689521630_11689574400 (by decide)
private theorem b311_314 : Nat.count Nat.Prime 11689574400≤Nat.count Nat.Prime 11689328640+10551 :=
  join_count_delta (a:=11689328640) (b:=11689451520) (c:=11689574400) (u:=5324) (v:=5227) (w:=10551) CensusBounds32768At389615616.bound11689328640_11689451520 b312_314 (by decide)
private theorem b314_316 : Nat.count Nat.Prime 11689697280≤Nat.count Nat.Prime 11689574400+5327 :=
  join_count_delta (a:=11689574400) (b:=11689603618) (c:=11689697280) (u:=1287) (v:=4040) (w:=5327) CensusBounds32768At389648384.bound11689574400_11689603618 CensusBounds32768At389648384.bound11689603618_11689697280 (by decide)
private theorem b316_318 : Nat.count Nat.Prime 11689943040≤Nat.count Nat.Prime 11689697280+10561 :=
  join_count_delta (a:=11689697280) (b:=11689820160) (c:=11689943040) (u:=5245) (v:=5316) (w:=10561) CensusBounds32768At389648384.bound11689697280_11689820160 CensusBounds32768At389648384.bound11689820160_11689943040 (by decide)
private theorem b314_318 : Nat.count Nat.Prime 11689943040≤Nat.count Nat.Prime 11689574400+15888 :=
  join_count_delta (a:=11689574400) (b:=11689697280) (c:=11689943040) (u:=5327) (v:=10561) (w:=15888) b314_316 b316_318 (by decide)
private theorem b311_318 : Nat.count Nat.Prime 11689943040≤Nat.count Nat.Prime 11689328640+26439 :=
  join_count_delta (a:=11689328640) (b:=11689574400) (c:=11689943040) (u:=10551) (v:=15888) (w:=26439) b311_314 b314_318 (by decide)
private theorem b304_318 : Nat.count Nat.Prime 11689943040≤Nat.count Nat.Prime 11688783794+49804 :=
  join_count_delta (a:=11688783794) (b:=11689328640) (c:=11689943040) (u:=23365) (v:=26439) (w:=49804) b304_311 b311_318 (by decide)
private theorem b291_318 : Nat.count Nat.Prime 11689943040≤Nat.count Nat.Prime 11687608914+100461 :=
  join_count_delta (a:=11687608914) (b:=11688783794) (c:=11689943040) (u:=50657) (v:=49804) (w:=100461) b291_304 b304_318 (by decide)
private theorem b265_318 : Nat.count Nat.Prime 11689943040≤Nat.count Nat.Prime 11685915317+173584 :=
  join_count_delta (a:=11685915317) (b:=11687608914) (c:=11689943040) (u:=73123) (v:=100461) (w:=173584) b265_291 b291_318 (by decide)
private theorem b212_318 : Nat.count Nat.Prime 11689943040≤Nat.count Nat.Prime 11681955840+344690 :=
  join_count_delta (a:=11681955840) (b:=11685915317) (c:=11689943040) (u:=171106) (v:=173584) (w:=344690) b212_265 b265_318 (by decide)
private theorem b319_321 : Nat.count Nat.Prime 11690068235≤Nat.count Nat.Prime 11690013573+2405 :=
  join_count_delta (a:=11690013573) (b:=11690065920) (c:=11690068235) (u:=2304) (v:=101) (w:=2405) CensusBounds32768At389648384.bound11690013573_11690065920 CensusBounds32768At389648384.bound11690065920_11690068235 (by decide)
private theorem b318_321 : Nat.count Nat.Prime 11690068235≤Nat.count Nat.Prime 11689943040+5430 :=
  join_count_delta (a:=11689943040) (b:=11690013573) (c:=11690068235) (u:=3025) (v:=2405) (w:=5430) CensusBounds32768At389648384.bound11689943040_11690013573 b319_321 (by decide)
private theorem b322_324 : Nat.count Nat.Prime 11690311680≤Nat.count Nat.Prime 11690177563+5803 :=
  join_count_delta (a:=11690177563) (b:=11690188800) (c:=11690311680) (u:=473) (v:=5330) (w:=5803) CensusBounds32768At389648384.bound11690177563_11690188800 CensusBounds32768At389648384.bound11690188800_11690311680 (by decide)
private theorem b321_324 : Nat.count Nat.Prime 11690311680≤Nat.count Nat.Prime 11690068235+10448 :=
  join_count_delta (a:=11690068235) (b:=11690177563) (c:=11690311680) (u:=4645) (v:=5803) (w:=10448) CensusBounds32768At389648384.bound11690068235_11690177563 b322_324 (by decide)
private theorem b318_324 : Nat.count Nat.Prime 11690311680≤Nat.count Nat.Prime 11689943040+15878 :=
  join_count_delta (a:=11689943040) (b:=11690068235) (c:=11690311680) (u:=5430) (v:=10448) (w:=15878) b318_321 b321_324 (by decide)
private theorem b325_327 : Nat.count Nat.Prime 11690478223≤Nat.count Nat.Prime 11690423556+2370 :=
  join_count_delta (a:=11690423556) (b:=11690434560) (c:=11690478223) (u:=474) (v:=1896) (w:=2370) CensusBounds32768At389648384.bound11690423556_11690434560 CensusBounds32768At389681152.bound11690434560_11690478223 (by decide)
private theorem b324_327 : Nat.count Nat.Prime 11690478223≤Nat.count Nat.Prime 11690311680+7151 :=
  join_count_delta (a:=11690311680) (b:=11690423556) (c:=11690478223) (u:=4781) (v:=2370) (w:=7151) CensusBounds32768At389648384.bound11690311680_11690423556 b325_327 (by decide)
private theorem b327_329 : Nat.count Nat.Prime 11690560224≤Nat.count Nat.Prime 11690478223+3589 :=
  join_count_delta (a:=11690478223) (b:=11690557440) (c:=11690560224) (u:=3471) (v:=118) (w:=3589) CensusBounds32768At389681152.bound11690478223_11690557440 CensusBounds32768At389681152.bound11690557440_11690560224 (by decide)
private theorem b329_331 : Nat.count Nat.Prime 11690751564≤Nat.count Nat.Prime 11690560224+8354 :=
  join_count_delta (a:=11690560224) (b:=11690680320) (c:=11690751564) (u:=5186) (v:=3168) (w:=8354) CensusBounds32768At389681152.bound11690560224_11690680320 CensusBounds32768At389681152.bound11690680320_11690751564 (by decide)
private theorem b327_331 : Nat.count Nat.Prime 11690751564≤Nat.count Nat.Prime 11690478223+11943 :=
  join_count_delta (a:=11690478223) (b:=11690560224) (c:=11690751564) (u:=3589) (v:=8354) (w:=11943) b327_329 b329_331 (by decide)
private theorem b324_331 : Nat.count Nat.Prime 11690751564≤Nat.count Nat.Prime 11690311680+19094 :=
  join_count_delta (a:=11690311680) (b:=11690478223) (c:=11690751564) (u:=7151) (v:=11943) (w:=19094) b324_327 b327_331 (by decide)
private theorem b318_331 : Nat.count Nat.Prime 11690751564≤Nat.count Nat.Prime 11689943040+34972 :=
  join_count_delta (a:=11689943040) (b:=11690311680) (c:=11690751564) (u:=15878) (v:=19094) (w:=34972) b318_324 b324_331 (by decide)
private theorem b332_334 : Nat.count Nat.Prime 11690926080≤Nat.count Nat.Prime 11690803200+5303 :=
  join_count_delta (a:=11690803200) (b:=11690806234) (c:=11690926080) (u:=126) (v:=5177) (w:=5303) CensusBounds32768At389681152.bound11690803200_11690806234 CensusBounds32768At389681152.bound11690806234_11690926080 (by decide)
private theorem b331_334 : Nat.count Nat.Prime 11690926080≤Nat.count Nat.Prime 11690751564+7502 :=
  join_count_delta (a:=11690751564) (b:=11690803200) (c:=11690926080) (u:=2199) (v:=5303) (w:=7502) CensusBounds32768At389681152.bound11690751564_11690803200 b332_334 (by decide)
private theorem b335_337 : Nat.count Nat.Prime 11691171840≤Nat.count Nat.Prime 11690997582+7549 :=
  join_count_delta (a:=11690997582) (b:=11691048960) (c:=11691171840) (u:=2197) (v:=5352) (w:=7549) CensusBounds32768At389681152.bound11690997582_11691048960 CensusBounds32768At389681152.bound11691048960_11691171840 (by decide)
private theorem b334_337 : Nat.count Nat.Prime 11691171840≤Nat.count Nat.Prime 11690926080+10571 :=
  join_count_delta (a:=11690926080) (b:=11690997582) (c:=11691171840) (u:=3022) (v:=7549) (w:=10571) CensusBounds32768At389681152.bound11690926080_11690997582 b335_337 (by decide)
private theorem b331_337 : Nat.count Nat.Prime 11691171840≤Nat.count Nat.Prime 11690751564+18073 :=
  join_count_delta (a:=11690751564) (b:=11690926080) (c:=11691171840) (u:=7502) (v:=10571) (w:=18073) b331_334 b334_337 (by decide)
private theorem b338_340 : Nat.count Nat.Prime 11691417600≤Nat.count Nat.Prime 11691294720+5320 :=
  join_count_delta (a:=11691294720) (b:=11691380297) (c:=11691417600) (u:=3706) (v:=1614) (w:=5320) CensusBounds32768At389681152.bound11691294720_11691380297 CensusBounds32768At389681152.bound11691380297_11691417600 (by decide)
private theorem b337_340 : Nat.count Nat.Prime 11691417600≤Nat.count Nat.Prime 11691171840+10768 :=
  join_count_delta (a:=11691171840) (b:=11691294720) (c:=11691417600) (u:=5448) (v:=5320) (w:=10768) CensusBounds32768At389681152.bound11691171840_11691294720 b338_340 (by decide)
private theorem b340_342 : Nat.count Nat.Prime 11691571663≤Nat.count Nat.Prime 11691417600+6696 :=
  join_count_delta (a:=11691417600) (b:=11691540480) (c:=11691571663) (u:=5346) (v:=1350) (w:=6696) CensusBounds32768At389713920.bound11691417600_11691540480 CensusBounds32768At389713920.bound11691540480_11691571663 (by decide)
private theorem b342_344 : Nat.count Nat.Prime 11691663360≤Nat.count Nat.Prime 11691571663+3941 :=
  join_count_delta (a:=11691571663) (b:=11691653680) (c:=11691663360) (u:=3531) (v:=410) (w:=3941) CensusBounds32768At389713920.bound11691571663_11691653680 CensusBounds32768At389713920.bound11691653680_11691663360 (by decide)
private theorem b340_344 : Nat.count Nat.Prime 11691663360≤Nat.count Nat.Prime 11691417600+10637 :=
  join_count_delta (a:=11691417600) (b:=11691571663) (c:=11691663360) (u:=6696) (v:=3941) (w:=10637) b340_342 b342_344 (by decide)
private theorem b337_344 : Nat.count Nat.Prime 11691663360≤Nat.count Nat.Prime 11691171840+21405 :=
  join_count_delta (a:=11691171840) (b:=11691417600) (c:=11691663360) (u:=10768) (v:=10637) (w:=21405) b337_340 b340_344 (by decide)
private theorem b331_344 : Nat.count Nat.Prime 11691663360≤Nat.count Nat.Prime 11690751564+39478 :=
  join_count_delta (a:=11690751564) (b:=11691171840) (c:=11691663360) (u:=18073) (v:=21405) (w:=39478) b331_337 b337_344 (by decide)
private theorem b318_344 : Nat.count Nat.Prime 11691663360≤Nat.count Nat.Prime 11689943040+74450 :=
  join_count_delta (a:=11689943040) (b:=11690751564) (c:=11691663360) (u:=34972) (v:=39478) (w:=74450) b318_331 b331_344 (by decide)
private theorem b345_347 : Nat.count Nat.Prime 11691899735≤Nat.count Nat.Prime 11691708358+8305 :=
  join_count_delta (a:=11691708358) (b:=11691786240) (c:=11691899735) (u:=3367) (v:=4938) (w:=8305) CensusBounds32768At389713920.bound11691708358_11691786240 CensusBounds32768At389713920.bound11691786240_11691899735 (by decide)
private theorem b344_347 : Nat.count Nat.Prime 11691899735≤Nat.count Nat.Prime 11691663360+10281 :=
  join_count_delta (a:=11691663360) (b:=11691708358) (c:=11691899735) (u:=1976) (v:=8305) (w:=10281) CensusBounds32768At389713920.bound11691663360_11691708358 b345_347 (by decide)
private theorem b348_350 : Nat.count Nat.Prime 11692118460≤Nat.count Nat.Prime 11691909120+8966 :=
  join_count_delta (a:=11691909120) (b:=11692032000) (c:=11692118460) (u:=5268) (v:=3698) (w:=8966) CensusBounds32768At389713920.bound11691909120_11692032000 CensusBounds32768At389713920.bound11692032000_11692118460 (by decide)
private theorem b347_350 : Nat.count Nat.Prime 11692118460≤Nat.count Nat.Prime 11691899735+9380 :=
  join_count_delta (a:=11691899735) (b:=11691909120) (c:=11692118460) (u:=414) (v:=8966) (w:=9380) CensusBounds32768At389713920.bound11691899735_11691909120 b348_350 (by decide)
private theorem b344_350 : Nat.count Nat.Prime 11692118460≤Nat.count Nat.Prime 11691663360+19661 :=
  join_count_delta (a:=11691663360) (b:=11691899735) (c:=11692118460) (u:=10281) (v:=9380) (w:=19661) b344_347 b347_350 (by decide)
private theorem b351_353 : Nat.count Nat.Prime 11692227826≤Nat.count Nat.Prime 11692154880+3158 :=
  join_count_delta (a:=11692154880) (b:=11692200484) (c:=11692227826) (u:=1986) (v:=1172) (w:=3158) CensusBounds32768At389713920.bound11692154880_11692200484 CensusBounds32768At389713920.bound11692200484_11692227826 (by decide)
private theorem b350_353 : Nat.count Nat.Prime 11692227826≤Nat.count Nat.Prime 11692118460+4719 :=
  join_count_delta (a:=11692118460) (b:=11692154880) (c:=11692227826) (u:=1561) (v:=3158) (w:=4719) CensusBounds32768At389713920.bound11692118460_11692154880 b351_353 (by decide)
private theorem b353_355 : Nat.count Nat.Prime 11692400640≤Nat.count Nat.Prime 11692227826+7450 :=
  join_count_delta (a:=11692227826) (b:=11692277760) (c:=11692400640) (u:=2155) (v:=5295) (w:=7450) CensusBounds32768At389713920.bound11692227826_11692277760 CensusBounds32768At389713920.bound11692277760_11692400640 (by decide)
private theorem b355_357 : Nat.count Nat.Prime 11692610621≤Nat.count Nat.Prime 11692400640+9023 :=
  join_count_delta (a:=11692400640) (b:=11692523520) (c:=11692610621) (u:=5300) (v:=3723) (w:=9023) CensusBounds32768At389746688.bound11692400640_11692523520 CensusBounds32768At389746688.bound11692523520_11692610621 (by decide)
private theorem b353_357 : Nat.count Nat.Prime 11692610621≤Nat.count Nat.Prime 11692227826+16473 :=
  join_count_delta (a:=11692227826) (b:=11692400640) (c:=11692610621) (u:=7450) (v:=9023) (w:=16473) b353_355 b355_357 (by decide)
private theorem b350_357 : Nat.count Nat.Prime 11692610621≤Nat.count Nat.Prime 11692118460+21192 :=
  join_count_delta (a:=11692118460) (b:=11692227826) (c:=11692610621) (u:=4719) (v:=16473) (w:=21192) b350_353 b353_357 (by decide)
private theorem b344_357 : Nat.count Nat.Prime 11692610621≤Nat.count Nat.Prime 11691663360+40853 :=
  join_count_delta (a:=11691663360) (b:=11692118460) (c:=11692610621) (u:=19661) (v:=21192) (w:=40853) b344_350 b350_357 (by decide)
private theorem b358_360 : Nat.count Nat.Prime 11692774684≤Nat.count Nat.Prime 11692646400+5513 :=
  join_count_delta (a:=11692646400) (b:=11692769280) (c:=11692774684) (u:=5296) (v:=217) (w:=5513) CensusBounds32768At389746688.bound11692646400_11692769280 CensusBounds32768At389746688.bound11692769280_11692774684 (by decide)
private theorem b357_360 : Nat.count Nat.Prime 11692774684≤Nat.count Nat.Prime 11692610621+7077 :=
  join_count_delta (a:=11692610621) (b:=11692646400) (c:=11692774684) (u:=1564) (v:=5513) (w:=7077) CensusBounds32768At389746688.bound11692610621_11692646400 b358_360 (by decide)
private theorem b360_362 : Nat.count Nat.Prime 11692892160≤Nat.count Nat.Prime 11692774684+5013 :=
  join_count_delta (a:=11692774684) (b:=11692884062) (c:=11692892160) (u:=4676) (v:=337) (w:=5013) CensusBounds32768At389746688.bound11692774684_11692884062 CensusBounds32768At389746688.bound11692884062_11692892160 (by decide)
private theorem b362_364 : Nat.count Nat.Prime 11693130170≤Nat.count Nat.Prime 11692892160+10307 :=
  join_count_delta (a:=11692892160) (b:=11693015040) (c:=11693130170) (u:=5374) (v:=4933) (w:=10307) CensusBounds32768At389746688.bound11692892160_11693015040 CensusBounds32768At389746688.bound11693015040_11693130170 (by decide)
private theorem b360_364 : Nat.count Nat.Prime 11693130170≤Nat.count Nat.Prime 11692774684+15320 :=
  join_count_delta (a:=11692774684) (b:=11692892160) (c:=11693130170) (u:=5013) (v:=10307) (w:=15320) b360_362 b362_364 (by decide)
private theorem b357_364 : Nat.count Nat.Prime 11693130170≤Nat.count Nat.Prime 11692610621+22397 :=
  join_count_delta (a:=11692610621) (b:=11692774684) (c:=11693130170) (u:=7077) (v:=15320) (w:=22397) b357_360 b360_364 (by decide)
private theorem b365_367 : Nat.count Nat.Prime 11693260800≤Nat.count Nat.Prime 11693137920+5320 :=
  join_count_delta (a:=11693137920) (b:=11693184862) (c:=11693260800) (u:=2065) (v:=3255) (w:=5320) CensusBounds32768At389746688.bound11693137920_11693184862 CensusBounds32768At389746688.bound11693184862_11693260800 (by decide)
private theorem b364_367 : Nat.count Nat.Prime 11693260800≤Nat.count Nat.Prime 11693130170+5654 :=
  join_count_delta (a:=11693130170) (b:=11693137920) (c:=11693260800) (u:=334) (v:=5320) (w:=5654) CensusBounds32768At389746688.bound11693130170_11693137920 b365_367 (by decide)
private theorem b367_369 : Nat.count Nat.Prime 11693348941≤Nat.count Nat.Prime 11693260800+3789 :=
  join_count_delta (a:=11693260800) (b:=11693294247) (c:=11693348941) (u:=1454) (v:=2335) (w:=3789) CensusBounds32768At389746688.bound11693260800_11693294247 CensusBounds32768At389746688.bound11693294247_11693348941 (by decide)
private theorem b369_371 : Nat.count Nat.Prime 11693506560≤Nat.count Nat.Prime 11693348941+6764 :=
  join_count_delta (a:=11693348941) (b:=11693383680) (c:=11693506560) (u:=1482) (v:=5282) (w:=6764) CensusBounds32768At389746688.bound11693348941_11693383680 CensusBounds32768At389779456.bound11693383680_11693506560 (by decide)
private theorem b367_371 : Nat.count Nat.Prime 11693506560≤Nat.count Nat.Prime 11693260800+10553 :=
  join_count_delta (a:=11693260800) (b:=11693348941) (c:=11693506560) (u:=3789) (v:=6764) (w:=10553) b367_369 b369_371 (by decide)
private theorem b364_371 : Nat.count Nat.Prime 11693506560≤Nat.count Nat.Prime 11693130170+16207 :=
  join_count_delta (a:=11693130170) (b:=11693260800) (c:=11693506560) (u:=5654) (v:=10553) (w:=16207) b364_367 b367_371 (by decide)
private theorem b357_371 : Nat.count Nat.Prime 11693506560≤Nat.count Nat.Prime 11692610621+38604 :=
  join_count_delta (a:=11692610621) (b:=11693130170) (c:=11693506560) (u:=22397) (v:=16207) (w:=38604) b357_364 b364_371 (by decide)
private theorem b344_371 : Nat.count Nat.Prime 11693506560≤Nat.count Nat.Prime 11691663360+79457 :=
  join_count_delta (a:=11691663360) (b:=11692610621) (c:=11693506560) (u:=40853) (v:=38604) (w:=79457) b344_357 b357_371 (by decide)
private theorem b318_371 : Nat.count Nat.Prime 11693506560≤Nat.count Nat.Prime 11689943040+153907 :=
  join_count_delta (a:=11689943040) (b:=11691663360) (c:=11693506560) (u:=74450) (v:=79457) (w:=153907) b318_344 b344_371 (by decide)
private theorem b372_374 : Nat.count Nat.Prime 11693875200≤Nat.count Nat.Prime 11693629440+10675 :=
  join_count_delta (a:=11693629440) (b:=11693752320) (c:=11693875200) (u:=5315) (v:=5360) (w:=10675) CensusBounds32768At389779456.bound11693629440_11693752320 CensusBounds32768At389779456.bound11693752320_11693875200 (by decide)
private theorem b371_374 : Nat.count Nat.Prime 11693875200≤Nat.count Nat.Prime 11693506560+16030 :=
  join_count_delta (a:=11693506560) (b:=11693629440) (c:=11693875200) (u:=5355) (v:=10675) (w:=16030) CensusBounds32768At389779456.bound11693506560_11693629440 b372_374 (by decide)
private theorem b375_377 : Nat.count Nat.Prime 11694114703≤Nat.count Nat.Prime 11693950603+7087 :=
  join_count_delta (a:=11693950603) (b:=11693998080) (c:=11694114703) (u:=2012) (v:=5075) (w:=7087) CensusBounds32768At389779456.bound11693950603_11693998080 CensusBounds32768At389779456.bound11693998080_11694114703 (by decide)
private theorem b374_377 : Nat.count Nat.Prime 11694114703≤Nat.count Nat.Prime 11693875200+10394 :=
  join_count_delta (a:=11693875200) (b:=11693950603) (c:=11694114703) (u:=3307) (v:=7087) (w:=10394) CensusBounds32768At389779456.bound11693875200_11693950603 b375_377 (by decide)
private theorem b371_377 : Nat.count Nat.Prime 11694114703≤Nat.count Nat.Prime 11693506560+26424 :=
  join_count_delta (a:=11693506560) (b:=11693875200) (c:=11694114703) (u:=16030) (v:=10394) (w:=26424) b371_374 b374_377 (by decide)
private theorem b378_380 : Nat.count Nat.Prime 11694278808≤Nat.count Nat.Prime 11694120960+6835 :=
  join_count_delta (a:=11694120960) (b:=11694243840) (c:=11694278808) (u:=5352) (v:=1483) (w:=6835) CensusBounds32768At389779456.bound11694120960_11694243840 CensusBounds32768At389779456.bound11694243840_11694278808 (by decide)
private theorem b377_380 : Nat.count Nat.Prime 11694278808≤Nat.count Nat.Prime 11694114703+7119 :=
  join_count_delta (a:=11694114703) (b:=11694120960) (c:=11694278808) (u:=284) (v:=6835) (w:=7119) CensusBounds32768At389779456.bound11694114703_11694120960 b378_380 (by decide)
private theorem b380_382 : Nat.count Nat.Prime 11694489600≤Nat.count Nat.Prime 11694278808+9086 :=
  join_count_delta (a:=11694278808) (b:=11694366720) (c:=11694489600) (u:=3753) (v:=5333) (w:=9086) CensusBounds32768At389779456.bound11694278808_11694366720 CensusBounds32768At389812224.bound11694366720_11694489600 (by decide)
private theorem b382_384 : Nat.count Nat.Prime 11694689091≤Nat.count Nat.Prime 11694489600+8689 :=
  join_count_delta (a:=11694489600) (b:=11694612480) (c:=11694689091) (u:=5357) (v:=3332) (w:=8689) CensusBounds32768At389812224.bound11694489600_11694612480 CensusBounds32768At389812224.bound11694612480_11694689091 (by decide)
private theorem b380_384 : Nat.count Nat.Prime 11694689091≤Nat.count Nat.Prime 11694278808+17775 :=
  join_count_delta (a:=11694278808) (b:=11694489600) (c:=11694689091) (u:=9086) (v:=8689) (w:=17775) b380_382 b382_384 (by decide)
private theorem b377_384 : Nat.count Nat.Prime 11694689091≤Nat.count Nat.Prime 11694114703+24894 :=
  join_count_delta (a:=11694114703) (b:=11694278808) (c:=11694689091) (u:=7119) (v:=17775) (w:=24894) b377_380 b380_384 (by decide)
private theorem b371_384 : Nat.count Nat.Prime 11694689091≤Nat.count Nat.Prime 11693506560+51318 :=
  join_count_delta (a:=11693506560) (b:=11694114703) (c:=11694689091) (u:=26424) (v:=24894) (w:=51318) b371_377 b377_384 (by decide)
private theorem b385_387 : Nat.count Nat.Prime 11694858240≤Nat.count Nat.Prime 11694735360+5274 :=
  join_count_delta (a:=11694735360) (b:=11694825859) (c:=11694858240) (u:=3872) (v:=1402) (w:=5274) CensusBounds32768At389812224.bound11694735360_11694825859 CensusBounds32768At389812224.bound11694825859_11694858240 (by decide)
private theorem b384_387 : Nat.count Nat.Prime 11694858240≤Nat.count Nat.Prime 11694689091+7287 :=
  join_count_delta (a:=11694689091) (b:=11694735360) (c:=11694858240) (u:=2013) (v:=5274) (w:=7287) CensusBounds32768At389812224.bound11694689091_11694735360 b385_387 (by decide)
private theorem b387_389 : Nat.count Nat.Prime 11694989984≤Nat.count Nat.Prime 11694858240+5663 :=
  join_count_delta (a:=11694858240) (b:=11694981120) (c:=11694989984) (u:=5278) (v:=385) (w:=5663) CensusBounds32768At389812224.bound11694858240_11694981120 CensusBounds32768At389812224.bound11694981120_11694989984 (by decide)
private theorem b389_391 : Nat.count Nat.Prime 11695099403≤Nat.count Nat.Prime 11694989984+4741 :=
  join_count_delta (a:=11694989984) (b:=11695072048) (c:=11695099403) (u:=3580) (v:=1161) (w:=4741) CensusBounds32768At389812224.bound11694989984_11695072048 CensusBounds32768At389812224.bound11695072048_11695099403 (by decide)
private theorem b387_391 : Nat.count Nat.Prime 11695099403≤Nat.count Nat.Prime 11694858240+10404 :=
  join_count_delta (a:=11694858240) (b:=11694989984) (c:=11695099403) (u:=5663) (v:=4741) (w:=10404) b387_389 b389_391 (by decide)
private theorem b384_391 : Nat.count Nat.Prime 11695099403≤Nat.count Nat.Prime 11694689091+17691 :=
  join_count_delta (a:=11694689091) (b:=11694858240) (c:=11695099403) (u:=7287) (v:=10404) (w:=17691) b384_387 b387_391 (by decide)
private theorem b392_394 : Nat.count Nat.Prime 11695349760≤Nat.count Nat.Prime 11695104000+10632 :=
  join_count_delta (a:=11695104000) (b:=11695226880) (c:=11695349760) (u:=5314) (v:=5318) (w:=10632) CensusBounds32768At389812224.bound11695104000_11695226880 CensusBounds32768At389812224.bound11695226880_11695349760 (by decide)
private theorem b391_394 : Nat.count Nat.Prime 11695349760≤Nat.count Nat.Prime 11695099403+10835 :=
  join_count_delta (a:=11695099403) (b:=11695104000) (c:=11695349760) (u:=203) (v:=10632) (w:=10835) CensusBounds32768At389812224.bound11695099403_11695104000 b392_394 (by decide)
private theorem b394_396 : Nat.count Nat.Prime 11695482387≤Nat.count Nat.Prime 11695349760+5762 :=
  join_count_delta (a:=11695349760) (b:=11695472640) (c:=11695482387) (u:=5311) (v:=451) (w:=5762) CensusBounds32768At389844992.bound11695349760_11695472640 CensusBounds32768At389844992.bound11695472640_11695482387 (by decide)
private theorem b396_398 : Nat.count Nat.Prime 11695718400≤Nat.count Nat.Prime 11695482387+10277 :=
  join_count_delta (a:=11695482387) (b:=11695595520) (c:=11695718400) (u:=4877) (v:=5400) (w:=10277) CensusBounds32768At389844992.bound11695482387_11695595520 CensusBounds32768At389844992.bound11695595520_11695718400 (by decide)
private theorem b394_398 : Nat.count Nat.Prime 11695718400≤Nat.count Nat.Prime 11695349760+16039 :=
  join_count_delta (a:=11695349760) (b:=11695482387) (c:=11695718400) (u:=5762) (v:=10277) (w:=16039) b394_396 b396_398 (by decide)
private theorem b391_398 : Nat.count Nat.Prime 11695718400≤Nat.count Nat.Prime 11695099403+26874 :=
  join_count_delta (a:=11695099403) (b:=11695349760) (c:=11695718400) (u:=10835) (v:=16039) (w:=26874) b391_394 b394_398 (by decide)
private theorem b384_398 : Nat.count Nat.Prime 11695718400≤Nat.count Nat.Prime 11694689091+44565 :=
  join_count_delta (a:=11694689091) (b:=11695099403) (c:=11695718400) (u:=17691) (v:=26874) (w:=44565) b384_391 b391_398 (by decide)
private theorem b371_398 : Nat.count Nat.Prime 11695718400≤Nat.count Nat.Prime 11693506560+95883 :=
  join_count_delta (a:=11693506560) (b:=11694689091) (c:=11695718400) (u:=51318) (v:=44565) (w:=95883) b371_384 b384_398 (by decide)
private theorem b399_401 : Nat.count Nat.Prime 11695964160≤Nat.count Nat.Prime 11695841280+5312 :=
  join_count_delta (a:=11695841280) (b:=11695920113) (c:=11695964160) (u:=3406) (v:=1906) (w:=5312) CensusBounds32768At389844992.bound11695841280_11695920113 CensusBounds32768At389844992.bound11695920113_11695964160 (by decide)
private theorem b398_401 : Nat.count Nat.Prime 11695964160≤Nat.count Nat.Prime 11695718400+10568 :=
  join_count_delta (a:=11695718400) (b:=11695841280) (c:=11695964160) (u:=5256) (v:=5312) (w:=10568) CensusBounds32768At389844992.bound11695718400_11695841280 b399_401 (by decide)
private theorem b402_404 : Nat.count Nat.Prime 11696209920≤Nat.count Nat.Prime 11696002190+8898 :=
  join_count_delta (a:=11696002190) (b:=11696087040) (c:=11696209920) (u:=3649) (v:=5249) (w:=8898) CensusBounds32768At389844992.bound11696002190_11696087040 CensusBounds32768At389844992.bound11696087040_11696209920 (by decide)
private theorem b401_404 : Nat.count Nat.Prime 11696209920≤Nat.count Nat.Prime 11695964160+10590 :=
  join_count_delta (a:=11695964160) (b:=11696002190) (c:=11696209920) (u:=1692) (v:=8898) (w:=10590) CensusBounds32768At389844992.bound11695964160_11696002190 b402_404 (by decide)
private theorem b398_404 : Nat.count Nat.Prime 11696209920≤Nat.count Nat.Prime 11695718400+21158 :=
  join_count_delta (a:=11695718400) (b:=11695964160) (c:=11696209920) (u:=10568) (v:=10590) (w:=21158) b398_401 b401_404 (by decide)
private theorem b405_407 : Nat.count Nat.Prime 11696455680≤Nat.count Nat.Prime 11696332800+5344 :=
  join_count_delta (a:=11696332800) (b:=11696412594) (c:=11696455680) (u:=3420) (v:=1924) (w:=5344) CensusBounds32768At389877760.bound11696332800_11696412594 CensusBounds32768At389877760.bound11696412594_11696455680 (by decide)
private theorem b404_407 : Nat.count Nat.Prime 11696455680≤Nat.count Nat.Prime 11696209920+10686 :=
  join_count_delta (a:=11696209920) (b:=11696332800) (c:=11696455680) (u:=5342) (v:=5344) (w:=10686) CensusBounds32768At389844992.bound11696209920_11696332800 b405_407 (by decide)
private theorem b407_409 : Nat.count Nat.Prime 11696576763≤Nat.count Nat.Prime 11696455680+5259 :=
  join_count_delta (a:=11696455680) (b:=11696494678) (c:=11696576763) (u:=1705) (v:=3554) (w:=5259) CensusBounds32768At389877760.bound11696455680_11696494678 CensusBounds32768At389877760.bound11696494678_11696576763 (by decide)
private theorem b409_411 : Nat.count Nat.Prime 11696701440≤Nat.count Nat.Prime 11696576763+5424 :=
  join_count_delta (a:=11696576763) (b:=11696578560) (c:=11696701440) (u:=86) (v:=5338) (w:=5424) CensusBounds32768At389877760.bound11696576763_11696578560 CensusBounds32768At389877760.bound11696578560_11696701440 (by decide)
private theorem b407_411 : Nat.count Nat.Prime 11696701440≤Nat.count Nat.Prime 11696455680+10683 :=
  join_count_delta (a:=11696455680) (b:=11696576763) (c:=11696701440) (u:=5259) (v:=5424) (w:=10683) b407_409 b409_411 (by decide)
private theorem b404_411 : Nat.count Nat.Prime 11696701440≤Nat.count Nat.Prime 11696209920+21369 :=
  join_count_delta (a:=11696209920) (b:=11696455680) (c:=11696701440) (u:=10686) (v:=10683) (w:=21369) b404_407 b407_411 (by decide)
private theorem b398_411 : Nat.count Nat.Prime 11696701440≤Nat.count Nat.Prime 11695718400+42527 :=
  join_count_delta (a:=11695718400) (b:=11696209920) (c:=11696701440) (u:=21158) (v:=21369) (w:=42527) b398_404 b404_411 (by decide)
private theorem b412_414 : Nat.count Nat.Prime 11696905116≤Nat.count Nat.Prime 11696824320+3489 :=
  join_count_delta (a:=11696824320) (b:=11696877753) (c:=11696905116) (u:=2327) (v:=1162) (w:=3489) CensusBounds32768At389877760.bound11696824320_11696877753 CensusBounds32768At389877760.bound11696877753_11696905116 (by decide)
private theorem b411_414 : Nat.count Nat.Prime 11696905116≤Nat.count Nat.Prime 11696701440+8711 :=
  join_count_delta (a:=11696701440) (b:=11696824320) (c:=11696905116) (u:=5222) (v:=3489) (w:=8711) CensusBounds32768At389877760.bound11696701440_11696824320 b412_414 (by decide)
private theorem b414_416 : Nat.count Nat.Prime 11696959844≤Nat.count Nat.Prime 11696905116+2316 :=
  join_count_delta (a:=11696905116) (b:=11696947200) (c:=11696959844) (u:=1800) (v:=516) (w:=2316) CensusBounds32768At389877760.bound11696905116_11696947200 CensusBounds32768At389877760.bound11696947200_11696959844 (by decide)
private theorem b416_418 : Nat.count Nat.Prime 11697070080≤Nat.count Nat.Prime 11696959844+4737 :=
  join_count_delta (a:=11696959844) (b:=11696987208) (c:=11697070080) (u:=1176) (v:=3561) (w:=4737) CensusBounds32768At389877760.bound11696959844_11696987208 CensusBounds32768At389877760.bound11696987208_11697070080 (by decide)
private theorem b414_418 : Nat.count Nat.Prime 11697070080≤Nat.count Nat.Prime 11696905116+7053 :=
  join_count_delta (a:=11696905116) (b:=11696959844) (c:=11697070080) (u:=2316) (v:=4737) (w:=7053) b414_416 b416_418 (by decide)
private theorem b411_418 : Nat.count Nat.Prime 11697070080≤Nat.count Nat.Prime 11696701440+15764 :=
  join_count_delta (a:=11696701440) (b:=11696905116) (c:=11697070080) (u:=8711) (v:=7053) (w:=15764) b411_414 b414_418 (by decide)
private theorem b419_421 : Nat.count Nat.Prime 11697315584≤Nat.count Nat.Prime 11697192960+5306 :=
  join_count_delta (a:=11697192960) (b:=11697288218) (c:=11697315584) (u:=4117) (v:=1189) (w:=5306) CensusBounds32768At389877760.bound11697192960_11697288218 CensusBounds32768At389877760.bound11697288218_11697315584 (by decide)
private theorem b418_421 : Nat.count Nat.Prime 11697315584≤Nat.count Nat.Prime 11697070080+10574 :=
  join_count_delta (a:=11697070080) (b:=11697192960) (c:=11697315584) (u:=5268) (v:=5306) (w:=10574) CensusBounds32768At389877760.bound11697070080_11697192960 b419_421 (by decide)
private theorem b421_423 : Nat.count Nat.Prime 11697438720≤Nat.count Nat.Prime 11697315584+5375 :=
  join_count_delta (a:=11697315584) (b:=11697315840) (c:=11697438720) (u:=6) (v:=5369) (w:=5375) CensusBounds32768At389877760.bound11697315584_11697315840 CensusBounds32768At389910528.bound11697315840_11697438720 (by decide)
private theorem b423_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11697438720+5256 :=
  join_count_delta (a:=11697438720) (b:=11697534511) (c:=11697561600) (u:=4081) (v:=1175) (w:=5256) CensusBounds32768At389910528.bound11697438720_11697534511 CensusBounds32768At389910528.bound11697534511_11697561600 (by decide)
private theorem b421_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11697315584+10631 :=
  join_count_delta (a:=11697315584) (b:=11697438720) (c:=11697561600) (u:=5375) (v:=5256) (w:=10631) b421_423 b423_425 (by decide)
private theorem b418_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11697070080+21205 :=
  join_count_delta (a:=11697070080) (b:=11697315584) (c:=11697561600) (u:=10574) (v:=10631) (w:=21205) b418_421 b421_425 (by decide)
private theorem b411_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11696701440+36969 :=
  join_count_delta (a:=11696701440) (b:=11697070080) (c:=11697561600) (u:=15764) (v:=21205) (w:=36969) b411_418 b418_425 (by decide)
private theorem b398_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11695718400+79496 :=
  join_count_delta (a:=11695718400) (b:=11696701440) (c:=11697561600) (u:=42527) (v:=36969) (w:=79496) b398_411 b411_425 (by decide)
private theorem b371_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11693506560+175379 :=
  join_count_delta (a:=11693506560) (b:=11695718400) (c:=11697561600) (u:=95883) (v:=79496) (w:=175379) b371_398 b398_425 (by decide)
private theorem b318_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11689943040+329286 :=
  join_count_delta (a:=11689943040) (b:=11693506560) (c:=11697561600) (u:=153907) (v:=175379) (w:=329286) b318_371 b371_425 (by decide)
private theorem b212_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11681955840+673976 :=
  join_count_delta (a:=11681955840) (b:=11689943040) (c:=11697561600) (u:=344690) (v:=329286) (w:=673976) b212_318 b318_425 (by decide)
private theorem b0_425 : Nat.count Nat.Prime 11697561600≤Nat.count Nat.Prime 11666841600+1326081 :=
  join_count_delta (a:=11666841600) (b:=11681955840) (c:=11697561600) (u:=652105) (v:=673976) (w:=1326081) b0_212 b212_425 (by decide)
private theorem b426_428 : Nat.count Nat.Prime 11697807360≤Nat.count Nat.Prime 11697684480+5425 :=
  join_count_delta (a:=11697684480) (b:=11697698712) (c:=11697807360) (u:=643) (v:=4782) (w:=5425) CensusBounds32768At389910528.bound11697684480_11697698712 CensusBounds32768At389910528.bound11697698712_11697807360 (by decide)
private theorem b425_428 : Nat.count Nat.Prime 11697807360≤Nat.count Nat.Prime 11697561600+10742 :=
  join_count_delta (a:=11697561600) (b:=11697684480) (c:=11697807360) (u:=5317) (v:=5425) (w:=10742) CensusBounds32768At389910528.bound11697561600_11697684480 b426_428 (by decide)
private theorem b429_431 : Nat.count Nat.Prime 11698053120≤Nat.count Nat.Prime 11697930240+5339 :=
  join_count_delta (a:=11697930240) (b:=11697972391) (c:=11698053120) (u:=1842) (v:=3497) (w:=5339) CensusBounds32768At389910528.bound11697930240_11697972391 CensusBounds32768At389910528.bound11697972391_11698053120 (by decide)
private theorem b428_431 : Nat.count Nat.Prime 11698053120≤Nat.count Nat.Prime 11697807360+10668 :=
  join_count_delta (a:=11697807360) (b:=11697930240) (c:=11698053120) (u:=5329) (v:=5339) (w:=10668) CensusBounds32768At389910528.bound11697807360_11697930240 b429_431 (by decide)
private theorem b425_431 : Nat.count Nat.Prime 11698053120≤Nat.count Nat.Prime 11697561600+21410 :=
  join_count_delta (a:=11697561600) (b:=11697807360) (c:=11698053120) (u:=10742) (v:=10668) (w:=21410) b425_428 b428_431 (by decide)
private theorem b432_434 : Nat.count Nat.Prime 11698421760≤Nat.count Nat.Prime 11698176000+10594 :=
  join_count_delta (a:=11698176000) (b:=11698298880) (c:=11698421760) (u:=5257) (v:=5337) (w:=10594) CensusBounds32768At389910528.bound11698176000_11698298880 CensusBounds32768At389943296.bound11698298880_11698421760 (by decide)
private theorem b431_434 : Nat.count Nat.Prime 11698421760≤Nat.count Nat.Prime 11698053120+15916 :=
  join_count_delta (a:=11698053120) (b:=11698176000) (c:=11698421760) (u:=5322) (v:=10594) (w:=15916) CensusBounds32768At389910528.bound11698053120_11698176000 b432_434 (by decide)
private theorem b434_436 : Nat.count Nat.Prime 11698547158≤Nat.count Nat.Prime 11698421760+5390 :=
  join_count_delta (a:=11698421760) (b:=11698544640) (c:=11698547158) (u:=5280) (v:=110) (w:=5390) CensusBounds32768At389943296.bound11698421760_11698544640 CensusBounds32768At389943296.bound11698544640_11698547158 (by decide)
private theorem b436_438 : Nat.count Nat.Prime 11698667520≤Nat.count Nat.Prime 11698547158+5216 :=
  join_count_delta (a:=11698547158) (b:=11698629272) (c:=11698667520) (u:=3566) (v:=1650) (w:=5216) CensusBounds32768At389943296.bound11698547158_11698629272 CensusBounds32768At389943296.bound11698629272_11698667520 (by decide)
private theorem b434_438 : Nat.count Nat.Prime 11698667520≤Nat.count Nat.Prime 11698421760+10606 :=
  join_count_delta (a:=11698421760) (b:=11698547158) (c:=11698667520) (u:=5390) (v:=5216) (w:=10606) b434_436 b436_438 (by decide)
private theorem b431_438 : Nat.count Nat.Prime 11698667520≤Nat.count Nat.Prime 11698053120+26522 :=
  join_count_delta (a:=11698053120) (b:=11698421760) (c:=11698667520) (u:=15916) (v:=10606) (w:=26522) b431_434 b434_438 (by decide)
private theorem b425_438 : Nat.count Nat.Prime 11698667520≤Nat.count Nat.Prime 11697561600+47932 :=
  join_count_delta (a:=11697561600) (b:=11698053120) (c:=11698667520) (u:=21410) (v:=26522) (w:=47932) b425_431 b431_438 (by decide)
private theorem b439_441 : Nat.count Nat.Prime 11699036160≤Nat.count Nat.Prime 11698790400+10544 :=
  join_count_delta (a:=11698790400) (b:=11698913280) (c:=11699036160) (u:=5269) (v:=5275) (w:=10544) CensusBounds32768At389943296.bound11698790400_11698913280 CensusBounds32768At389943296.bound11698913280_11699036160 (by decide)
private theorem b438_441 : Nat.count Nat.Prime 11699036160≤Nat.count Nat.Prime 11698667520+15880 :=
  join_count_delta (a:=11698667520) (b:=11698790400) (c:=11699036160) (u:=5336) (v:=10544) (w:=15880) CensusBounds32768At389943296.bound11698667520_11698790400 b439_441 (by decide)
private theorem b442_444 : Nat.count Nat.Prime 11699281920≤Nat.count Nat.Prime 11699039860+10463 :=
  join_count_delta (a:=11699039860) (b:=11699159040) (c:=11699281920) (u:=5178) (v:=5285) (w:=10463) CensusBounds32768At389943296.bound11699039860_11699159040 CensusBounds32768At389943296.bound11699159040_11699281920 (by decide)
private theorem b441_444 : Nat.count Nat.Prime 11699281920≤Nat.count Nat.Prime 11699036160+10624 :=
  join_count_delta (a:=11699036160) (b:=11699039860) (c:=11699281920) (u:=161) (v:=10463) (w:=10624) CensusBounds32768At389943296.bound11699036160_11699039860 b442_444 (by decide)
private theorem b438_444 : Nat.count Nat.Prime 11699281920≤Nat.count Nat.Prime 11698667520+26504 :=
  join_count_delta (a:=11698667520) (b:=11699036160) (c:=11699281920) (u:=15880) (v:=10624) (w:=26504) b438_441 b441_444 (by decide)
private theorem b445_447 : Nat.count Nat.Prime 11699527680≤Nat.count Nat.Prime 11699368352+6857 :=
  join_count_delta (a:=11699368352) (b:=11699404800) (c:=11699527680) (u:=1569) (v:=5288) (w:=6857) CensusBounds32768At389976064.bound11699368352_11699404800 CensusBounds32768At389976064.bound11699404800_11699527680 (by decide)
private theorem b444_447 : Nat.count Nat.Prime 11699527680≤Nat.count Nat.Prime 11699281920+10614 :=
  join_count_delta (a:=11699281920) (b:=11699368352) (c:=11699527680) (u:=3757) (v:=6857) (w:=10614) CensusBounds32768At389976064.bound11699281920_11699368352 b445_447 (by decide)
private theorem b447_449 : Nat.count Nat.Prime 11699650560≤Nat.count Nat.Prime 11699527680+5296 :=
  join_count_delta (a:=11699527680) (b:=11699614732) (c:=11699650560) (u:=3763) (v:=1533) (w:=5296) CensusBounds32768At389976064.bound11699527680_11699614732 CensusBounds32768At389976064.bound11699614732_11699650560 (by decide)
private theorem b449_451 : Nat.count Nat.Prime 11699833746≤Nat.count Nat.Prime 11699650560+7979 :=
  join_count_delta (a:=11699650560) (b:=11699773440) (c:=11699833746) (u:=5376) (v:=2603) (w:=7979) CensusBounds32768At389976064.bound11699650560_11699773440 CensusBounds32768At389976064.bound11699773440_11699833746 (by decide)
private theorem b447_451 : Nat.count Nat.Prime 11699833746≤Nat.count Nat.Prime 11699527680+13275 :=
  join_count_delta (a:=11699527680) (b:=11699650560) (c:=11699833746) (u:=5296) (v:=7979) (w:=13275) b447_449 b449_451 (by decide)
private theorem b444_451 : Nat.count Nat.Prime 11699833746≤Nat.count Nat.Prime 11699281920+23889 :=
  join_count_delta (a:=11699281920) (b:=11699527680) (c:=11699833746) (u:=10614) (v:=13275) (w:=23889) b444_447 b447_451 (by decide)
private theorem b438_451 : Nat.count Nat.Prime 11699833746≤Nat.count Nat.Prime 11698667520+50393 :=
  join_count_delta (a:=11698667520) (b:=11699281920) (c:=11699833746) (u:=26504) (v:=23889) (w:=50393) b438_444 b444_451 (by decide)
private theorem b425_451 : Nat.count Nat.Prime 11699833746≤Nat.count Nat.Prime 11697561600+98325 :=
  join_count_delta (a:=11697561600) (b:=11698667520) (c:=11699833746) (u:=47932) (v:=50393) (w:=98325) b425_438 b438_451 (by decide)
private theorem b452_454 : Nat.count Nat.Prime 11700142080≤Nat.count Nat.Prime 11699896320+10523 :=
  join_count_delta (a:=11699896320) (b:=11700019200) (c:=11700142080) (u:=5229) (v:=5294) (w:=10523) CensusBounds32768At389976064.bound11699896320_11700019200 CensusBounds32768At389976064.bound11700019200_11700142080 (by decide)
private theorem b451_454 : Nat.count Nat.Prime 11700142080≤Nat.count Nat.Prime 11699833746+13190 :=
  join_count_delta (a:=11699833746) (b:=11699896320) (c:=11700142080) (u:=2667) (v:=10523) (w:=13190) CensusBounds32768At389976064.bound11699833746_11699896320 b452_454 (by decide)
private theorem b455_457 : Nat.count Nat.Prime 11700387840≤Nat.count Nat.Prime 11700244419+6146 :=
  join_count_delta (a:=11700244419) (b:=11700264960) (c:=11700387840) (u:=896) (v:=5250) (w:=6146) CensusBounds32768At389976064.bound11700244419_11700264960 CensusBounds32768At390008832.bound11700264960_11700387840 (by decide)
private theorem b454_457 : Nat.count Nat.Prime 11700387840≤Nat.count Nat.Prime 11700142080+10555 :=
  join_count_delta (a:=11700142080) (b:=11700244419) (c:=11700387840) (u:=4409) (v:=6146) (w:=10555) CensusBounds32768At389976064.bound11700142080_11700244419 b455_457 (by decide)
private theorem b451_457 : Nat.count Nat.Prime 11700387840≤Nat.count Nat.Prime 11699833746+23745 :=
  join_count_delta (a:=11699833746) (b:=11700142080) (c:=11700387840) (u:=13190) (v:=10555) (w:=23745) b451_454 b454_457 (by decide)
private theorem b458_460 : Nat.count Nat.Prime 11700737264≤Nat.count Nat.Prime 11700510720+9834 :=
  join_count_delta (a:=11700510720) (b:=11700633600) (c:=11700737264) (u:=5352) (v:=4482) (w:=9834) CensusBounds32768At390008832.bound11700510720_11700633600 CensusBounds32768At390008832.bound11700633600_11700737264 (by decide)
private theorem b457_460 : Nat.count Nat.Prime 11700737264≤Nat.count Nat.Prime 11700387840+15143 :=
  join_count_delta (a:=11700387840) (b:=11700510720) (c:=11700737264) (u:=5309) (v:=9834) (w:=15143) CensusBounds32768At390008832.bound11700387840_11700510720 b458_460 (by decide)
private theorem b460_462 : Nat.count Nat.Prime 11700879360≤Nat.count Nat.Prime 11700737264+6090 :=
  join_count_delta (a:=11700737264) (b:=11700756480) (c:=11700879360) (u:=812) (v:=5278) (w:=6090) CensusBounds32768At390008832.bound11700737264_11700756480 CensusBounds32768At390008832.bound11700756480_11700879360 (by decide)
private theorem b462_464 : Nat.count Nat.Prime 11701002240≤Nat.count Nat.Prime 11700879360+5258 :=
  join_count_delta (a:=11700879360) (b:=11700983702) (c:=11701002240) (u:=4445) (v:=813) (w:=5258) CensusBounds32768At390008832.bound11700879360_11700983702 CensusBounds32768At390008832.bound11700983702_11701002240 (by decide)
private theorem b460_464 : Nat.count Nat.Prime 11701002240≤Nat.count Nat.Prime 11700737264+11348 :=
  join_count_delta (a:=11700737264) (b:=11700879360) (c:=11701002240) (u:=6090) (v:=5258) (w:=11348) b460_462 b462_464 (by decide)
private theorem b457_464 : Nat.count Nat.Prime 11701002240≤Nat.count Nat.Prime 11700387840+26491 :=
  join_count_delta (a:=11700387840) (b:=11700737264) (c:=11701002240) (u:=15143) (v:=11348) (w:=26491) b457_460 b460_464 (by decide)
private theorem b451_464 : Nat.count Nat.Prime 11701002240≤Nat.count Nat.Prime 11699833746+50236 :=
  join_count_delta (a:=11699833746) (b:=11700387840) (c:=11701002240) (u:=23745) (v:=26491) (w:=50236) b451_457 b457_464 (by decide)
private theorem b465_467 : Nat.count Nat.Prime 11701148000≤Nat.count Nat.Prime 11701093234+2426 :=
  join_count_delta (a:=11701093234) (b:=11701125120) (c:=11701148000) (u:=1416) (v:=1010) (w:=2426) CensusBounds32768At390008832.bound11701093234_11701125120 CensusBounds32768At390008832.bound11701125120_11701148000 (by decide)
private theorem b464_467 : Nat.count Nat.Prime 11701148000≤Nat.count Nat.Prime 11701002240+6357 :=
  join_count_delta (a:=11701002240) (b:=11701093234) (c:=11701148000) (u:=3931) (v:=2426) (w:=6357) CensusBounds32768At390008832.bound11701002240_11701093234 b465_467 (by decide)
private theorem b467_469 : Nat.count Nat.Prime 11701370880≤Nat.count Nat.Prime 11701148000+9650 :=
  join_count_delta (a:=11701148000) (b:=11701248000) (c:=11701370880) (u:=4319) (v:=5331) (w:=9650) CensusBounds32768At390008832.bound11701148000_11701248000 CensusBounds32768At390041600.bound11701248000_11701370880 (by decide)
private theorem b469_471 : Nat.count Nat.Prime 11701476610≤Nat.count Nat.Prime 11701370880+4585 :=
  join_count_delta (a:=11701370880) (b:=11701394456) (c:=11701476610) (u:=1032) (v:=3553) (w:=4585) CensusBounds32768At390041600.bound11701370880_11701394456 CensusBounds32768At390041600.bound11701394456_11701476610 (by decide)
private theorem b467_471 : Nat.count Nat.Prime 11701476610≤Nat.count Nat.Prime 11701148000+14235 :=
  join_count_delta (a:=11701148000) (b:=11701370880) (c:=11701476610) (u:=9650) (v:=4585) (w:=14235) b467_469 b469_471 (by decide)
private theorem b464_471 : Nat.count Nat.Prime 11701476610≤Nat.count Nat.Prime 11701002240+20592 :=
  join_count_delta (a:=11701002240) (b:=11701148000) (c:=11701476610) (u:=6357) (v:=14235) (w:=20592) b464_467 b467_471 (by decide)
private theorem b472_474 : Nat.count Nat.Prime 11701616640≤Nat.count Nat.Prime 11701493760+5226 :=
  join_count_delta (a:=11701493760) (b:=11701558765) (c:=11701616640) (u:=2719) (v:=2507) (w:=5226) CensusBounds32768At390041600.bound11701493760_11701558765 CensusBounds32768At390041600.bound11701558765_11701616640 (by decide)
private theorem b471_474 : Nat.count Nat.Prime 11701616640≤Nat.count Nat.Prime 11701476610+5972 :=
  join_count_delta (a:=11701476610) (b:=11701493760) (c:=11701616640) (u:=746) (v:=5226) (w:=5972) CensusBounds32768At390041600.bound11701476610_11701493760 b472_474 (by decide)
private theorem b474_476 : Nat.count Nat.Prime 11701805238≤Nat.count Nat.Prime 11701616640+8125 :=
  join_count_delta (a:=11701616640) (b:=11701739520) (c:=11701805238) (u:=5314) (v:=2811) (w:=8125) CensusBounds32768At390041600.bound11701616640_11701739520 CensusBounds32768At390041600.bound11701739520_11701805238 (by decide)
private theorem b476_478 : Nat.count Nat.Prime 11701985280≤Nat.count Nat.Prime 11701805238+7753 :=
  join_count_delta (a:=11701805238) (b:=11701862400) (c:=11701985280) (u:=2483) (v:=5270) (w:=7753) CensusBounds32768At390041600.bound11701805238_11701862400 CensusBounds32768At390041600.bound11701862400_11701985280 (by decide)
private theorem b474_478 : Nat.count Nat.Prime 11701985280≤Nat.count Nat.Prime 11701616640+15878 :=
  join_count_delta (a:=11701616640) (b:=11701805238) (c:=11701985280) (u:=8125) (v:=7753) (w:=15878) b474_476 b476_478 (by decide)
private theorem b471_478 : Nat.count Nat.Prime 11701985280≤Nat.count Nat.Prime 11701476610+21850 :=
  join_count_delta (a:=11701476610) (b:=11701616640) (c:=11701985280) (u:=5972) (v:=15878) (w:=21850) b471_474 b474_478 (by decide)
private theorem b464_478 : Nat.count Nat.Prime 11701985280≤Nat.count Nat.Prime 11701002240+42442 :=
  join_count_delta (a:=11701002240) (b:=11701476610) (c:=11701985280) (u:=20592) (v:=21850) (w:=42442) b464_471 b471_478 (by decide)
private theorem b451_478 : Nat.count Nat.Prime 11701985280≤Nat.count Nat.Prime 11699833746+92678 :=
  join_count_delta (a:=11699833746) (b:=11701002240) (c:=11701985280) (u:=50236) (v:=42442) (w:=92678) b451_464 b464_478 (by decide)
private theorem b425_478 : Nat.count Nat.Prime 11701985280≤Nat.count Nat.Prime 11697561600+191003 :=
  join_count_delta (a:=11697561600) (b:=11699833746) (c:=11701985280) (u:=98325) (v:=92678) (w:=191003) b425_451 b451_478 (by decide)
private theorem b479_481 : Nat.count Nat.Prime 11702298215≤Nat.count Nat.Prime 11702108160+8326 :=
  join_count_delta (a:=11702108160) (b:=11702231040) (c:=11702298215) (u:=5394) (v:=2932) (w:=8326) CensusBounds32768At390041600.bound11702108160_11702231040 CensusBounds32768At390074368.bound11702231040_11702298215 (by decide)
private theorem b478_481 : Nat.count Nat.Prime 11702298215≤Nat.count Nat.Prime 11701985280+13639 :=
  join_count_delta (a:=11701985280) (b:=11702108160) (c:=11702298215) (u:=5313) (v:=8326) (w:=13639) CensusBounds32768At390041600.bound11701985280_11702108160 b479_481 (by decide)
private theorem b482_484 : Nat.count Nat.Prime 11702476800≤Nat.count Nat.Prime 11702353920+5192 :=
  join_count_delta (a:=11702353920) (b:=11702380382) (c:=11702476800) (u:=1100) (v:=4092) (w:=5192) CensusBounds32768At390074368.bound11702353920_11702380382 CensusBounds32768At390074368.bound11702380382_11702476800 (by decide)
private theorem b481_484 : Nat.count Nat.Prime 11702476800≤Nat.count Nat.Prime 11702298215+7610 :=
  join_count_delta (a:=11702298215) (b:=11702353920) (c:=11702476800) (u:=2418) (v:=5192) (w:=7610) CensusBounds32768At390074368.bound11702298215_11702353920 b482_484 (by decide)
private theorem b478_484 : Nat.count Nat.Prime 11702476800≤Nat.count Nat.Prime 11701985280+21249 :=
  join_count_delta (a:=11701985280) (b:=11702298215) (c:=11702476800) (u:=13639) (v:=7610) (w:=21249) b478_481 b481_484 (by decide)
private theorem b485_487 : Nat.count Nat.Prime 11702845440≤Nat.count Nat.Prime 11702599680+10654 :=
  join_count_delta (a:=11702599680) (b:=11702722560) (c:=11702845440) (u:=5404) (v:=5250) (w:=10654) CensusBounds32768At390074368.bound11702599680_11702722560 CensusBounds32768At390074368.bound11702722560_11702845440 (by decide)
private theorem b484_487 : Nat.count Nat.Prime 11702845440≤Nat.count Nat.Prime 11702476800+16030 :=
  join_count_delta (a:=11702476800) (b:=11702599680) (c:=11702845440) (u:=5376) (v:=10654) (w:=16030) CensusBounds32768At390074368.bound11702476800_11702599680 b485_487 (by decide)
private theorem b487_489 : Nat.count Nat.Prime 11703037758≤Nat.count Nat.Prime 11702845440+8309 :=
  join_count_delta (a:=11702845440) (b:=11702968320) (c:=11703037758) (u:=5306) (v:=3003) (w:=8309) CensusBounds32768At390074368.bound11702845440_11702968320 CensusBounds32768At390074368.bound11702968320_11703037758 (by decide)
private theorem b489_491 : Nat.count Nat.Prime 11703202114≤Nat.count Nat.Prime 11703037758+7008 :=
  join_count_delta (a:=11703037758) (b:=11703091200) (c:=11703202114) (u:=2280) (v:=4728) (w:=7008) CensusBounds32768At390074368.bound11703037758_11703091200 CensusBounds32768At390074368.bound11703091200_11703202114 (by decide)
private theorem b487_491 : Nat.count Nat.Prime 11703202114≤Nat.count Nat.Prime 11702845440+15317 :=
  join_count_delta (a:=11702845440) (b:=11703037758) (c:=11703202114) (u:=8309) (v:=7008) (w:=15317) b487_489 b489_491 (by decide)
private theorem b484_491 : Nat.count Nat.Prime 11703202114≤Nat.count Nat.Prime 11702476800+31347 :=
  join_count_delta (a:=11702476800) (b:=11702845440) (c:=11703202114) (u:=16030) (v:=15317) (w:=31347) b484_487 b487_491 (by decide)
private theorem b478_491 : Nat.count Nat.Prime 11703202114≤Nat.count Nat.Prime 11701985280+52596 :=
  join_count_delta (a:=11701985280) (b:=11702476800) (c:=11703202114) (u:=21249) (v:=31347) (w:=52596) b478_484 b484_491 (by decide)
private theorem b492_494 : Nat.count Nat.Prime 11703311687≤Nat.count Nat.Prime 11703214080+4235 :=
  join_count_delta (a:=11703214080) (b:=11703284293) (c:=11703311687) (u:=3028) (v:=1207) (w:=4235) CensusBounds32768At390107136.bound11703214080_11703284293 CensusBounds32768At390107136.bound11703284293_11703311687 (by decide)
private theorem b491_494 : Nat.count Nat.Prime 11703311687≤Nat.count Nat.Prime 11703202114+4753 :=
  join_count_delta (a:=11703202114) (b:=11703214080) (c:=11703311687) (u:=518) (v:=4235) (w:=4753) CensusBounds32768At390074368.bound11703202114_11703214080 b492_494 (by decide)
private theorem b495_497 : Nat.count Nat.Prime 11703530839≤Nat.count Nat.Prime 11703336960+8304 :=
  join_count_delta (a:=11703336960) (b:=11703459840) (c:=11703530839) (u:=5257) (v:=3047) (w:=8304) CensusBounds32768At390107136.bound11703336960_11703459840 CensusBounds32768At390107136.bound11703459840_11703530839 (by decide)
private theorem b494_497 : Nat.count Nat.Prime 11703530839≤Nat.count Nat.Prime 11703311687+9430 :=
  join_count_delta (a:=11703311687) (b:=11703336960) (c:=11703530839) (u:=1126) (v:=8304) (w:=9430) CensusBounds32768At390107136.bound11703311687_11703336960 b495_497 (by decide)
private theorem b491_497 : Nat.count Nat.Prime 11703530839≤Nat.count Nat.Prime 11703202114+14183 :=
  join_count_delta (a:=11703202114) (b:=11703311687) (c:=11703530839) (u:=4753) (v:=9430) (w:=14183) b491_494 b494_497 (by decide)
private theorem b498_500 : Nat.count Nat.Prime 11703705600≤Nat.count Nat.Prime 11703582720+5224 :=
  join_count_delta (a:=11703582720) (b:=11703695208) (c:=11703705600) (u:=4801) (v:=423) (w:=5224) CensusBounds32768At390107136.bound11703582720_11703695208 CensusBounds32768At390107136.bound11703695208_11703705600 (by decide)
private theorem b497_500 : Nat.count Nat.Prime 11703705600≤Nat.count Nat.Prime 11703530839+7429 :=
  join_count_delta (a:=11703530839) (b:=11703582720) (c:=11703705600) (u:=2205) (v:=5224) (w:=7429) CensusBounds32768At390107136.bound11703530839_11703582720 b498_500 (by decide)
private theorem b500_502 : Nat.count Nat.Prime 11703828480≤Nat.count Nat.Prime 11703705600+5371 :=
  join_count_delta (a:=11703705600) (b:=11703804790) (c:=11703828480) (u:=4366) (v:=1005) (w:=5371) CensusBounds32768At390107136.bound11703705600_11703804790 CensusBounds32768At390107136.bound11703804790_11703828480 (by decide)
private theorem b502_504 : Nat.count Nat.Prime 11703886978≤Nat.count Nat.Prime 11703828480+2582 :=
  join_count_delta (a:=11703828480) (b:=11703859582) (c:=11703886978) (u:=1369) (v:=1213) (w:=2582) CensusBounds32768At390107136.bound11703828480_11703859582 CensusBounds32768At390107136.bound11703859582_11703886978 (by decide)
private theorem b500_504 : Nat.count Nat.Prime 11703886978≤Nat.count Nat.Prime 11703705600+7953 :=
  join_count_delta (a:=11703705600) (b:=11703828480) (c:=11703886978) (u:=5371) (v:=2582) (w:=7953) b500_502 b502_504 (by decide)
private theorem b497_504 : Nat.count Nat.Prime 11703886978≤Nat.count Nat.Prime 11703530839+15382 :=
  join_count_delta (a:=11703530839) (b:=11703705600) (c:=11703886978) (u:=7429) (v:=7953) (w:=15382) b497_500 b500_504 (by decide)
private theorem b491_504 : Nat.count Nat.Prime 11703886978≤Nat.count Nat.Prime 11703202114+29565 :=
  join_count_delta (a:=11703202114) (b:=11703530839) (c:=11703886978) (u:=14183) (v:=15382) (w:=29565) b491_497 b497_504 (by decide)
private theorem b478_504 : Nat.count Nat.Prime 11703886978≤Nat.count Nat.Prime 11701985280+82161 :=
  join_count_delta (a:=11701985280) (b:=11703202114) (c:=11703886978) (u:=52596) (v:=29565) (w:=82161) b478_491 b491_504 (by decide)
private theorem b505_507 : Nat.count Nat.Prime 11704074240≤Nat.count Nat.Prime 11703951360+5353 :=
  join_count_delta (a:=11703951360) (b:=11704023961) (c:=11704074240) (u:=3191) (v:=2162) (w:=5353) CensusBounds32768At390107136.bound11703951360_11704023961 CensusBounds32768At390107136.bound11704023961_11704074240 (by decide)
private theorem b504_507 : Nat.count Nat.Prime 11704074240≤Nat.count Nat.Prime 11703886978+8103 :=
  join_count_delta (a:=11703886978) (b:=11703951360) (c:=11704074240) (u:=2750) (v:=5353) (w:=8103) CensusBounds32768At390107136.bound11703886978_11703951360 b505_507 (by decide)
private theorem b508_510 : Nat.count Nat.Prime 11704320000≤Nat.count Nat.Prime 11704197120+5344 :=
  join_count_delta (a:=11704197120) (b:=11704297936) (c:=11704320000) (u:=4396) (v:=948) (w:=5344) CensusBounds32768At390139904.bound11704197120_11704297936 CensusBounds32768At390139904.bound11704297936_11704320000 (by decide)
private theorem b507_510 : Nat.count Nat.Prime 11704320000≤Nat.count Nat.Prime 11704074240+10691 :=
  join_count_delta (a:=11704074240) (b:=11704197120) (c:=11704320000) (u:=5347) (v:=5344) (w:=10691) CensusBounds32768At390107136.bound11704074240_11704197120 b508_510 (by decide)
private theorem b504_510 : Nat.count Nat.Prime 11704320000≤Nat.count Nat.Prime 11703886978+18794 :=
  join_count_delta (a:=11703886978) (b:=11704074240) (c:=11704320000) (u:=8103) (v:=10691) (w:=18794) b504_507 b507_510 (by decide)
private theorem b511_513 : Nat.count Nat.Prime 11704565760≤Nat.count Nat.Prime 11704352732+9202 :=
  join_count_delta (a:=11704352732) (b:=11704442880) (c:=11704565760) (u:=3876) (v:=5326) (w:=9202) CensusBounds32768At390139904.bound11704352732_11704442880 CensusBounds32768At390139904.bound11704442880_11704565760 (by decide)
private theorem b510_513 : Nat.count Nat.Prime 11704565760≤Nat.count Nat.Prime 11704320000+10623 :=
  join_count_delta (a:=11704320000) (b:=11704352732) (c:=11704565760) (u:=1421) (v:=9202) (w:=10623) CensusBounds32768At390139904.bound11704320000_11704352732 b511_513 (by decide)
private theorem b513_515 : Nat.count Nat.Prime 11704688640≤Nat.count Nat.Prime 11704565760+5313 :=
  join_count_delta (a:=11704565760) (b:=11704626722) (c:=11704688640) (u:=2665) (v:=2648) (w:=5313) CensusBounds32768At390139904.bound11704565760_11704626722 CensusBounds32768At390139904.bound11704626722_11704688640 (by decide)
private theorem b515_517 : Nat.count Nat.Prime 11704791123≤Nat.count Nat.Prime 11704688640+4481 :=
  join_count_delta (a:=11704688640) (b:=11704763722) (c:=11704791123) (u:=3293) (v:=1188) (w:=4481) CensusBounds32768At390139904.bound11704688640_11704763722 CensusBounds32768At390139904.bound11704763722_11704791123 (by decide)
private theorem b513_517 : Nat.count Nat.Prime 11704791123≤Nat.count Nat.Prime 11704565760+9794 :=
  join_count_delta (a:=11704565760) (b:=11704688640) (c:=11704791123) (u:=5313) (v:=4481) (w:=9794) b513_515 b515_517 (by decide)
private theorem b510_517 : Nat.count Nat.Prime 11704791123≤Nat.count Nat.Prime 11704320000+20417 :=
  join_count_delta (a:=11704320000) (b:=11704565760) (c:=11704791123) (u:=10623) (v:=9794) (w:=20417) b510_513 b513_517 (by decide)
private theorem b504_517 : Nat.count Nat.Prime 11704791123≤Nat.count Nat.Prime 11703886978+39211 :=
  join_count_delta (a:=11703886978) (b:=11704320000) (c:=11704791123) (u:=18794) (v:=20417) (w:=39211) b504_510 b510_517 (by decide)
private theorem b518_520 : Nat.count Nat.Prime 11705037732≤Nat.count Nat.Prime 11704811520+9872 :=
  join_count_delta (a:=11704811520) (b:=11704934400) (c:=11705037732) (u:=5316) (v:=4556) (w:=9872) CensusBounds32768At390139904.bound11704811520_11704934400 CensusBounds32768At390139904.bound11704934400_11705037732 (by decide)
private theorem b517_520 : Nat.count Nat.Prime 11705037732≤Nat.count Nat.Prime 11704791123+10722 :=
  join_count_delta (a:=11704791123) (b:=11704811520) (c:=11705037732) (u:=850) (v:=9872) (w:=10722) CensusBounds32768At390139904.bound11704791123_11704811520 b518_520 (by decide)
private theorem b520_522 : Nat.count Nat.Prime 11705119937≤Nat.count Nat.Prime 11705037732+3561 :=
  join_count_delta (a:=11705037732) (b:=11705057280) (c:=11705119937) (u:=863) (v:=2698) (w:=3561) CensusBounds32768At390139904.bound11705037732_11705057280 CensusBounds32768At390139904.bound11705057280_11705119937 (by decide)
private theorem b522_524 : Nat.count Nat.Prime 11705180160≤Nat.count Nat.Prime 11705119937+2570 :=
  join_count_delta (a:=11705119937) (b:=11705174741) (c:=11705180160) (u:=2358) (v:=212) (w:=2570) CensusBounds32768At390139904.bound11705119937_11705174741 CensusBounds32768At390139904.bound11705174741_11705180160 (by decide)
private theorem b520_524 : Nat.count Nat.Prime 11705180160≤Nat.count Nat.Prime 11705037732+6131 :=
  join_count_delta (a:=11705037732) (b:=11705119937) (c:=11705180160) (u:=3561) (v:=2570) (w:=6131) b520_522 b522_524 (by decide)
private theorem b517_524 : Nat.count Nat.Prime 11705180160≤Nat.count Nat.Prime 11704791123+16853 :=
  join_count_delta (a:=11704791123) (b:=11705037732) (c:=11705180160) (u:=10722) (v:=6131) (w:=16853) b517_520 b520_524 (by decide)
private theorem b525_527 : Nat.count Nat.Prime 11705448770≤Nat.count Nat.Prime 11705303040+6246 :=
  join_count_delta (a:=11705303040) (b:=11705425920) (c:=11705448770) (u:=5283) (v:=963) (w:=6246) CensusBounds32768At390172672.bound11705303040_11705425920 CensusBounds32768At390172672.bound11705425920_11705448770 (by decide)
private theorem b524_527 : Nat.count Nat.Prime 11705448770≤Nat.count Nat.Prime 11705180160+11545 :=
  join_count_delta (a:=11705180160) (b:=11705303040) (c:=11705448770) (u:=5299) (v:=6246) (w:=11545) CensusBounds32768At390172672.bound11705180160_11705303040 b525_527 (by decide)
private theorem b527_529 : Nat.count Nat.Prime 11705548800≤Nat.count Nat.Prime 11705448770+4293 :=
  join_count_delta (a:=11705448770) (b:=11705503577) (c:=11705548800) (u:=2373) (v:=1920) (w:=4293) CensusBounds32768At390172672.bound11705448770_11705503577 CensusBounds32768At390172672.bound11705503577_11705548800 (by decide)
private theorem b529_531 : Nat.count Nat.Prime 11705794560≤Nat.count Nat.Prime 11705548800+10643 :=
  join_count_delta (a:=11705548800) (b:=11705671680) (c:=11705794560) (u:=5399) (v:=5244) (w:=10643) CensusBounds32768At390172672.bound11705548800_11705671680 CensusBounds32768At390172672.bound11705671680_11705794560 (by decide)
private theorem b527_531 : Nat.count Nat.Prime 11705794560≤Nat.count Nat.Prime 11705448770+14936 :=
  join_count_delta (a:=11705448770) (b:=11705548800) (c:=11705794560) (u:=4293) (v:=10643) (w:=14936) b527_529 b529_531 (by decide)
private theorem b524_531 : Nat.count Nat.Prime 11705794560≤Nat.count Nat.Prime 11705180160+26481 :=
  join_count_delta (a:=11705180160) (b:=11705448770) (c:=11705794560) (u:=11545) (v:=14936) (w:=26481) b524_527 b527_531 (by decide)
private theorem b517_531 : Nat.count Nat.Prime 11705794560≤Nat.count Nat.Prime 11704791123+43334 :=
  join_count_delta (a:=11704791123) (b:=11705180160) (c:=11705794560) (u:=16853) (v:=26481) (w:=43334) b517_524 b524_531 (by decide)
private theorem b504_531 : Nat.count Nat.Prime 11705794560≤Nat.count Nat.Prime 11703886978+82545 :=
  join_count_delta (a:=11703886978) (b:=11704791123) (c:=11705794560) (u:=39211) (v:=43334) (w:=82545) b504_517 b517_531 (by decide)
private theorem b478_531 : Nat.count Nat.Prime 11705794560≤Nat.count Nat.Prime 11701985280+164706 :=
  join_count_delta (a:=11701985280) (b:=11703886978) (c:=11705794560) (u:=82161) (v:=82545) (w:=164706) b478_504 b504_531 (by decide)
private theorem b425_531 : Nat.count Nat.Prime 11705794560≤Nat.count Nat.Prime 11697561600+355709 :=
  join_count_delta (a:=11697561600) (b:=11701985280) (c:=11705794560) (u:=191003) (v:=164706) (w:=355709) b425_478 b478_531 (by decide)
private theorem b532_534 : Nat.count Nat.Prime 11706040320≤Nat.count Nat.Prime 11705917440+5202 :=
  join_count_delta (a:=11705917440) (b:=11705996866) (c:=11706040320) (u:=3317) (v:=1885) (w:=5202) CensusBounds32768At390172672.bound11705917440_11705996866 CensusBounds32768At390172672.bound11705996866_11706040320 (by decide)
private theorem b531_534 : Nat.count Nat.Prime 11706040320≤Nat.count Nat.Prime 11705794560+10486 :=
  join_count_delta (a:=11705794560) (b:=11705917440) (c:=11706040320) (u:=5284) (v:=5202) (w:=10486) CensusBounds32768At390172672.bound11705794560_11705917440 b532_534 (by decide)
private theorem b535_537 : Nat.count Nat.Prime 11706286080≤Nat.count Nat.Prime 11706079084+8912 :=
  join_count_delta (a:=11706079084) (b:=11706163200) (c:=11706286080) (u:=3584) (v:=5328) (w:=8912) CensusBounds32768At390172672.bound11706079084_11706163200 CensusBounds32768At390205440.bound11706163200_11706286080 (by decide)
private theorem b534_537 : Nat.count Nat.Prime 11706286080≤Nat.count Nat.Prime 11706040320+10563 :=
  join_count_delta (a:=11706040320) (b:=11706079084) (c:=11706286080) (u:=1651) (v:=8912) (w:=10563) CensusBounds32768At390172672.bound11706040320_11706079084 b535_537 (by decide)
private theorem b531_537 : Nat.count Nat.Prime 11706286080≤Nat.count Nat.Prime 11705794560+21049 :=
  join_count_delta (a:=11705794560) (b:=11706040320) (c:=11706286080) (u:=10486) (v:=10563) (w:=21049) b531_534 b534_537 (by decide)
private theorem b538_540 : Nat.count Nat.Prime 11706654720≤Nat.count Nat.Prime 11706408960+10495 :=
  join_count_delta (a:=11706408960) (b:=11706531840) (c:=11706654720) (u:=5250) (v:=5245) (w:=10495) CensusBounds32768At390205440.bound11706408960_11706531840 CensusBounds32768At390205440.bound11706531840_11706654720 (by decide)
private theorem b537_540 : Nat.count Nat.Prime 11706654720≤Nat.count Nat.Prime 11706286080+15792 :=
  join_count_delta (a:=11706286080) (b:=11706408960) (c:=11706654720) (u:=5297) (v:=10495) (w:=15792) CensusBounds32768At390205440.bound11706286080_11706408960 b538_540 (by decide)
private theorem b540_542 : Nat.count Nat.Prime 11706777600≤Nat.count Nat.Prime 11706654720+5226 :=
  join_count_delta (a:=11706654720) (b:=11706682058) (c:=11706777600) (u:=1176) (v:=4050) (w:=5226) CensusBounds32768At390205440.bound11706654720_11706682058 CensusBounds32768At390205440.bound11706682058_11706777600 (by decide)
private theorem b542_544 : Nat.count Nat.Prime 11707023360≤Nat.count Nat.Prime 11706777600+10521 :=
  join_count_delta (a:=11706777600) (b:=11706900480) (c:=11707023360) (u:=5220) (v:=5301) (w:=10521) CensusBounds32768At390205440.bound11706777600_11706900480 CensusBounds32768At390205440.bound11706900480_11707023360 (by decide)
private theorem b540_544 : Nat.count Nat.Prime 11707023360≤Nat.count Nat.Prime 11706654720+15747 :=
  join_count_delta (a:=11706654720) (b:=11706777600) (c:=11707023360) (u:=5226) (v:=10521) (w:=15747) b540_542 b542_544 (by decide)
private theorem b537_544 : Nat.count Nat.Prime 11707023360≤Nat.count Nat.Prime 11706286080+31539 :=
  join_count_delta (a:=11706286080) (b:=11706654720) (c:=11707023360) (u:=15792) (v:=15747) (w:=31539) b537_540 b540_544 (by decide)
private theorem b531_544 : Nat.count Nat.Prime 11707023360≤Nat.count Nat.Prime 11705794560+52588 :=
  join_count_delta (a:=11705794560) (b:=11706286080) (c:=11707023360) (u:=21049) (v:=31539) (w:=52588) b531_537 b537_544 (by decide)
private theorem b545_547 : Nat.count Nat.Prime 11707269120≤Nat.count Nat.Prime 11707146240+5343 :=
  join_count_delta (a:=11707146240) (b:=11707257681) (c:=11707269120) (u:=4809) (v:=534) (w:=5343) CensusBounds32768At390238208.bound11707146240_11707257681 CensusBounds32768At390238208.bound11707257681_11707269120 (by decide)
private theorem b544_547 : Nat.count Nat.Prime 11707269120≤Nat.count Nat.Prime 11707023360+10627 :=
  join_count_delta (a:=11707023360) (b:=11707146240) (c:=11707269120) (u:=5284) (v:=5343) (w:=10627) CensusBounds32768At390205440.bound11707023360_11707146240 b545_547 (by decide)
private theorem b548_550 : Nat.count Nat.Prime 11707514880≤Nat.count Nat.Prime 11707392000+5245 :=
  join_count_delta (a:=11707392000) (b:=11707422155) (c:=11707514880) (u:=1299) (v:=3946) (w:=5245) CensusBounds32768At390238208.bound11707392000_11707422155 CensusBounds32768At390238208.bound11707422155_11707514880 (by decide)
private theorem b547_550 : Nat.count Nat.Prime 11707514880≤Nat.count Nat.Prime 11707269120+10528 :=
  join_count_delta (a:=11707269120) (b:=11707392000) (c:=11707514880) (u:=5283) (v:=5245) (w:=10528) CensusBounds32768At390238208.bound11707269120_11707392000 b548_550 (by decide)
private theorem b544_550 : Nat.count Nat.Prime 11707514880≤Nat.count Nat.Prime 11707023360+21155 :=
  join_count_delta (a:=11707023360) (b:=11707269120) (c:=11707514880) (u:=10627) (v:=10528) (w:=21155) b544_547 b547_550 (by decide)
private theorem b551_553 : Nat.count Nat.Prime 11707668875≤Nat.count Nat.Prime 11707559220+4817 :=
  join_count_delta (a:=11707559220) (b:=11707637760) (c:=11707668875) (u:=3413) (v:=1404) (w:=4817) CensusBounds32768At390238208.bound11707559220_11707637760 CensusBounds32768At390238208.bound11707637760_11707668875 (by decide)
private theorem b550_553 : Nat.count Nat.Prime 11707668875≤Nat.count Nat.Prime 11707514880+6712 :=
  join_count_delta (a:=11707514880) (b:=11707559220) (c:=11707668875) (u:=1895) (v:=4817) (w:=6712) CensusBounds32768At390238208.bound11707514880_11707559220 b551_553 (by decide)
private theorem b553_555 : Nat.count Nat.Prime 11707833361≤Nat.count Nat.Prime 11707668875+7107 :=
  join_count_delta (a:=11707668875) (b:=11707760640) (c:=11707833361) (u:=3977) (v:=3130) (w:=7107) CensusBounds32768At390238208.bound11707668875_11707760640 CensusBounds32768At390238208.bound11707760640_11707833361 (by decide)
private theorem b555_557 : Nat.count Nat.Prime 11707915605≤Nat.count Nat.Prime 11707833361+3515 :=
  join_count_delta (a:=11707833361) (b:=11707883520) (c:=11707915605) (u:=2123) (v:=1392) (w:=3515) CensusBounds32768At390238208.bound11707833361_11707883520 CensusBounds32768At390238208.bound11707883520_11707915605 (by decide)
private theorem b553_557 : Nat.count Nat.Prime 11707915605≤Nat.count Nat.Prime 11707668875+10622 :=
  join_count_delta (a:=11707668875) (b:=11707833361) (c:=11707915605) (u:=7107) (v:=3515) (w:=10622) b553_555 b555_557 (by decide)
private theorem b550_557 : Nat.count Nat.Prime 11707915605≤Nat.count Nat.Prime 11707514880+17334 :=
  join_count_delta (a:=11707514880) (b:=11707668875) (c:=11707915605) (u:=6712) (v:=10622) (w:=17334) b550_553 b553_557 (by decide)
private theorem b544_557 : Nat.count Nat.Prime 11707915605≤Nat.count Nat.Prime 11707023360+38489 :=
  join_count_delta (a:=11707023360) (b:=11707514880) (c:=11707915605) (u:=21155) (v:=17334) (w:=38489) b544_550 b550_557 (by decide)
private theorem b531_557 : Nat.count Nat.Prime 11707915605≤Nat.count Nat.Prime 11705794560+91077 :=
  join_count_delta (a:=11705794560) (b:=11707023360) (c:=11707915605) (u:=52588) (v:=38489) (w:=91077) b531_544 b544_557 (by decide)
private theorem b558_560 : Nat.count Nat.Prime 11708129280≤Nat.count Nat.Prime 11708006400+5316 :=
  join_count_delta (a:=11708006400) (b:=11708080098) (c:=11708129280) (u:=3175) (v:=2141) (w:=5316) CensusBounds32768At390238208.bound11708006400_11708080098 CensusBounds32768At390238208.bound11708080098_11708129280 (by decide)
private theorem b557_560 : Nat.count Nat.Prime 11708129280≤Nat.count Nat.Prime 11707915605+9250 :=
  join_count_delta (a:=11707915605) (b:=11708006400) (c:=11708129280) (u:=3934) (v:=5316) (w:=9250) CensusBounds32768At390238208.bound11707915605_11708006400 b558_560 (by decide)
private theorem b561_563 : Nat.count Nat.Prime 11708326845≤Nat.count Nat.Prime 11708244595+3566 :=
  join_count_delta (a:=11708244595) (b:=11708252160) (c:=11708326845) (u:=333) (v:=3233) (w:=3566) CensusBounds32768At390270976.bound11708244595_11708252160 CensusBounds32768At390270976.bound11708252160_11708326845 (by decide)
private theorem b560_563 : Nat.count Nat.Prime 11708326845≤Nat.count Nat.Prime 11708129280+8527 :=
  join_count_delta (a:=11708129280) (b:=11708244595) (c:=11708326845) (u:=4961) (v:=3566) (w:=8527) CensusBounds32768At390270976.bound11708129280_11708244595 b561_563 (by decide)
private theorem b557_563 : Nat.count Nat.Prime 11708326845≤Nat.count Nat.Prime 11707915605+17777 :=
  join_count_delta (a:=11707915605) (b:=11708129280) (c:=11708326845) (u:=9250) (v:=8527) (w:=17777) b557_560 b560_563 (by decide)
private theorem b564_566 : Nat.count Nat.Prime 11708463932≤Nat.count Nat.Prime 11708375040+3851 :=
  join_count_delta (a:=11708375040) (b:=11708381680) (c:=11708463932) (u:=272) (v:=3579) (w:=3851) CensusBounds32768At390270976.bound11708375040_11708381680 CensusBounds32768At390270976.bound11708381680_11708463932 (by decide)
private theorem b563_566 : Nat.count Nat.Prime 11708463932≤Nat.count Nat.Prime 11708326845+5926 :=
  join_count_delta (a:=11708326845) (b:=11708375040) (c:=11708463932) (u:=2075) (v:=3851) (w:=5926) CensusBounds32768At390270976.bound11708326845_11708375040 b564_566 (by decide)
private theorem b566_568 : Nat.count Nat.Prime 11708620800≤Nat.count Nat.Prime 11708463932+6692 :=
  join_count_delta (a:=11708463932) (b:=11708497920) (c:=11708620800) (u:=1435) (v:=5257) (w:=6692) CensusBounds32768At390270976.bound11708463932_11708497920 CensusBounds32768At390270976.bound11708497920_11708620800 (by decide)
private theorem b568_570 : Nat.count Nat.Prime 11708866560≤Nat.count Nat.Prime 11708620800+10556 :=
  join_count_delta (a:=11708620800) (b:=11708743680) (c:=11708866560) (u:=5351) (v:=5205) (w:=10556) CensusBounds32768At390270976.bound11708620800_11708743680 CensusBounds32768At390270976.bound11708743680_11708866560 (by decide)
private theorem b566_570 : Nat.count Nat.Prime 11708866560≤Nat.count Nat.Prime 11708463932+17248 :=
  join_count_delta (a:=11708463932) (b:=11708620800) (c:=11708866560) (u:=6692) (v:=10556) (w:=17248) b566_568 b568_570 (by decide)
private theorem b563_570 : Nat.count Nat.Prime 11708866560≤Nat.count Nat.Prime 11708326845+23174 :=
  join_count_delta (a:=11708326845) (b:=11708463932) (c:=11708866560) (u:=5926) (v:=17248) (w:=23174) b563_566 b566_570 (by decide)
private theorem b557_570 : Nat.count Nat.Prime 11708866560≤Nat.count Nat.Prime 11707915605+40951 :=
  join_count_delta (a:=11707915605) (b:=11708326845) (c:=11708866560) (u:=17777) (v:=23174) (w:=40951) b557_563 b563_570 (by decide)
private theorem b571_573 : Nat.count Nat.Prime 11708989440≤Nat.count Nat.Prime 11708875211+4938 :=
  join_count_delta (a:=11708875211) (b:=11708957470) (c:=11708989440) (u:=3573) (v:=1365) (w:=4938) CensusBounds32768At390270976.bound11708875211_11708957470 CensusBounds32768At390270976.bound11708957470_11708989440 (by decide)
private theorem b570_573 : Nat.count Nat.Prime 11708989440≤Nat.count Nat.Prime 11708866560+5313 :=
  join_count_delta (a:=11708866560) (b:=11708875211) (c:=11708989440) (u:=375) (v:=4938) (w:=5313) CensusBounds32768At390270976.bound11708866560_11708875211 b571_573 (by decide)
private theorem b573_575 : Nat.count Nat.Prime 11709067151≤Nat.count Nat.Prime 11708989440+3367 :=
  join_count_delta (a:=11708989440) (b:=11709039730) (c:=11709067151) (u:=2207) (v:=1160) (w:=3367) CensusBounds32768At390270976.bound11708989440_11709039730 CensusBounds32768At390270976.bound11709039730_11709067151 (by decide)
private theorem b575_577 : Nat.count Nat.Prime 11709149413≤Nat.count Nat.Prime 11709067151+3552 :=
  join_count_delta (a:=11709067151) (b:=11709112320) (c:=11709149413) (u:=1963) (v:=1589) (w:=3552) CensusBounds32768At390270976.bound11709067151_11709112320 CensusBounds32768At390303744.bound11709112320_11709149413 (by decide)
private theorem b573_577 : Nat.count Nat.Prime 11709149413≤Nat.count Nat.Prime 11708989440+6919 :=
  join_count_delta (a:=11708989440) (b:=11709067151) (c:=11709149413) (u:=3367) (v:=3552) (w:=6919) b573_575 b575_577 (by decide)
private theorem b570_577 : Nat.count Nat.Prime 11709149413≤Nat.count Nat.Prime 11708866560+12232 :=
  join_count_delta (a:=11708866560) (b:=11708989440) (c:=11709149413) (u:=5313) (v:=6919) (w:=12232) b570_573 b573_577 (by decide)
private theorem b578_580 : Nat.count Nat.Prime 11709368784≤Nat.count Nat.Prime 11709235200+5704 :=
  join_count_delta (a:=11709235200) (b:=11709358080) (c:=11709368784) (u:=5222) (v:=482) (w:=5704) CensusBounds32768At390303744.bound11709235200_11709358080 CensusBounds32768At390303744.bound11709358080_11709368784 (by decide)
private theorem b577_580 : Nat.count Nat.Prime 11709368784≤Nat.count Nat.Prime 11709149413+9389 :=
  join_count_delta (a:=11709149413) (b:=11709235200) (c:=11709368784) (u:=3685) (v:=5704) (w:=9389) CensusBounds32768At390303744.bound11709149413_11709235200 b578_580 (by decide)
private theorem b580_582 : Nat.count Nat.Prime 11709603840≤Nat.count Nat.Prime 11709368784+10147 :=
  join_count_delta (a:=11709368784) (b:=11709480960) (c:=11709603840) (u:=4806) (v:=5341) (w:=10147) CensusBounds32768At390303744.bound11709368784_11709480960 CensusBounds32768At390303744.bound11709480960_11709603840 (by decide)
private theorem b582_584 : Nat.count Nat.Prime 11709726720≤Nat.count Nat.Prime 11709603840+5261 :=
  join_count_delta (a:=11709603840) (b:=11709615586) (c:=11709726720) (u:=500) (v:=4761) (w:=5261) CensusBounds32768At390303744.bound11709603840_11709615586 CensusBounds32768At390303744.bound11709615586_11709726720 (by decide)
private theorem b580_584 : Nat.count Nat.Prime 11709726720≤Nat.count Nat.Prime 11709368784+15408 :=
  join_count_delta (a:=11709368784) (b:=11709603840) (c:=11709726720) (u:=10147) (v:=5261) (w:=15408) b580_582 b582_584 (by decide)
private theorem b577_584 : Nat.count Nat.Prime 11709726720≤Nat.count Nat.Prime 11709149413+24797 :=
  join_count_delta (a:=11709149413) (b:=11709368784) (c:=11709726720) (u:=9389) (v:=15408) (w:=24797) b577_580 b580_584 (by decide)
private theorem b570_584 : Nat.count Nat.Prime 11709726720≤Nat.count Nat.Prime 11708866560+37029 :=
  join_count_delta (a:=11708866560) (b:=11709149413) (c:=11709726720) (u:=12232) (v:=24797) (w:=37029) b570_577 b577_584 (by decide)
private theorem b557_584 : Nat.count Nat.Prime 11709726720≤Nat.count Nat.Prime 11707915605+77980 :=
  join_count_delta (a:=11707915605) (b:=11708866560) (c:=11709726720) (u:=40951) (v:=37029) (w:=77980) b557_570 b570_584 (by decide)
private theorem b531_584 : Nat.count Nat.Prime 11709726720≤Nat.count Nat.Prime 11705794560+169057 :=
  join_count_delta (a:=11705794560) (b:=11707915605) (c:=11709726720) (u:=91077) (v:=77980) (w:=169057) b531_557 b557_584 (by decide)
private theorem b585_587 : Nat.count Nat.Prime 11709972480≤Nat.count Nat.Prime 11709849600+5312 :=
  join_count_delta (a:=11709849600) (b:=11709862398) (c:=11709972480) (u:=545) (v:=4767) (w:=5312) CensusBounds32768At390303744.bound11709849600_11709862398 CensusBounds32768At390303744.bound11709862398_11709972480 (by decide)
private theorem b584_587 : Nat.count Nat.Prime 11709972480≤Nat.count Nat.Prime 11709726720+10660 :=
  join_count_delta (a:=11709726720) (b:=11709849600) (c:=11709972480) (u:=5348) (v:=5312) (w:=10660) CensusBounds32768At390303744.bound11709726720_11709849600 b585_587 (by decide)
private theorem b588_590 : Nat.count Nat.Prime 11710218240≤Nat.count Nat.Prime 11710026945+8341 :=
  join_count_delta (a:=11710026945) (b:=11710095360) (c:=11710218240) (u:=2967) (v:=5374) (w:=8341) CensusBounds32768At390303744.bound11710026945_11710095360 CensusBounds32768At390336512.bound11710095360_11710218240 (by decide)
private theorem b587_590 : Nat.count Nat.Prime 11710218240≤Nat.count Nat.Prime 11709972480+10679 :=
  join_count_delta (a:=11709972480) (b:=11710026945) (c:=11710218240) (u:=2338) (v:=8341) (w:=10679) CensusBounds32768At390303744.bound11709972480_11710026945 b588_590 (by decide)
private theorem b584_590 : Nat.count Nat.Prime 11710218240≤Nat.count Nat.Prime 11709726720+21339 :=
  join_count_delta (a:=11709726720) (b:=11709972480) (c:=11710218240) (u:=10660) (v:=10679) (w:=21339) b584_587 b587_590 (by decide)
private theorem b591_593 : Nat.count Nat.Prime 11710464000≤Nat.count Nat.Prime 11710301201+6972 :=
  join_count_delta (a:=11710301201) (b:=11710341120) (c:=11710464000) (u:=1676) (v:=5296) (w:=6972) CensusBounds32768At390336512.bound11710301201_11710341120 CensusBounds32768At390336512.bound11710341120_11710464000 (by decide)
private theorem b590_593 : Nat.count Nat.Prime 11710464000≤Nat.count Nat.Prime 11710218240+10514 :=
  join_count_delta (a:=11710218240) (b:=11710301201) (c:=11710464000) (u:=3542) (v:=6972) (w:=10514) CensusBounds32768At390336512.bound11710218240_11710301201 b591_593 (by decide)
private theorem b593_595 : Nat.count Nat.Prime 11710586880≤Nat.count Nat.Prime 11710464000+5380 :=
  join_count_delta (a:=11710464000) (b:=11710520615) (c:=11710586880) (u:=2450) (v:=2930) (w:=5380) CensusBounds32768At390336512.bound11710464000_11710520615 CensusBounds32768At390336512.bound11710520615_11710586880 (by decide)
private theorem b595_597 : Nat.count Nat.Prime 11710794894≤Nat.count Nat.Prime 11710586880+8964 :=
  join_count_delta (a:=11710586880) (b:=11710709760) (c:=11710794894) (u:=5231) (v:=3733) (w:=8964) CensusBounds32768At390336512.bound11710586880_11710709760 CensusBounds32768At390336512.bound11710709760_11710794894 (by decide)
private theorem b593_597 : Nat.count Nat.Prime 11710794894≤Nat.count Nat.Prime 11710464000+14344 :=
  join_count_delta (a:=11710464000) (b:=11710586880) (c:=11710794894) (u:=5380) (v:=8964) (w:=14344) b593_595 b595_597 (by decide)
private theorem b590_597 : Nat.count Nat.Prime 11710794894≤Nat.count Nat.Prime 11710218240+24858 :=
  join_count_delta (a:=11710218240) (b:=11710464000) (c:=11710794894) (u:=10514) (v:=14344) (w:=24858) b590_593 b593_597 (by decide)
private theorem b584_597 : Nat.count Nat.Prime 11710794894≤Nat.count Nat.Prime 11709726720+46197 :=
  join_count_delta (a:=11709726720) (b:=11710218240) (c:=11710794894) (u:=21339) (v:=24858) (w:=46197) b584_590 b590_597 (by decide)
private theorem b598_600 : Nat.count Nat.Prime 11710955520≤Nat.count Nat.Prime 11710832640+5339 :=
  join_count_delta (a:=11710832640) (b:=11710932038) (c:=11710955520) (u:=4321) (v:=1018) (w:=5339) CensusBounds32768At390336512.bound11710832640_11710932038 CensusBounds32768At390336512.bound11710932038_11710955520 (by decide)
private theorem b597_600 : Nat.count Nat.Prime 11710955520≤Nat.count Nat.Prime 11710794894+6941 :=
  join_count_delta (a:=11710794894) (b:=11710832640) (c:=11710955520) (u:=1602) (v:=5339) (w:=6941) CensusBounds32768At390336512.bound11710794894_11710832640 b598_600 (by decide)
private theorem b600_602 : Nat.count Nat.Prime 11711078400≤Nat.count Nat.Prime 11710955520+5326 :=
  join_count_delta (a:=11710955520) (b:=11710959468) (c:=11711078400) (u:=169) (v:=5157) (w:=5326) CensusBounds32768At390336512.bound11710955520_11710959468 CensusBounds32768At390336512.bound11710959468_11711078400 (by decide)
private theorem b602_604 : Nat.count Nat.Prime 11711201280≤Nat.count Nat.Prime 11711078400+5308 :=
  join_count_delta (a:=11711078400) (b:=11711124046) (c:=11711201280) (u:=1951) (v:=3357) (w:=5308) CensusBounds32768At390369280.bound11711078400_11711124046 CensusBounds32768At390369280.bound11711124046_11711201280 (by decide)
private theorem b600_604 : Nat.count Nat.Prime 11711201280≤Nat.count Nat.Prime 11710955520+10634 :=
  join_count_delta (a:=11710955520) (b:=11711078400) (c:=11711201280) (u:=5326) (v:=5308) (w:=10634) b600_602 b602_604 (by decide)
private theorem b597_604 : Nat.count Nat.Prime 11711201280≤Nat.count Nat.Prime 11710794894+17575 :=
  join_count_delta (a:=11710794894) (b:=11710955520) (c:=11711201280) (u:=6941) (v:=10634) (w:=17575) b597_600 b600_604 (by decide)
private theorem b605_607 : Nat.count Nat.Prime 11711447040≤Nat.count Nat.Prime 11711324160+5361 :=
  join_count_delta (a:=11711324160) (b:=11711343491) (c:=11711447040) (u:=852) (v:=4509) (w:=5361) CensusBounds32768At390369280.bound11711324160_11711343491 CensusBounds32768At390369280.bound11711343491_11711447040 (by decide)
private theorem b604_607 : Nat.count Nat.Prime 11711447040≤Nat.count Nat.Prime 11711201280+10641 :=
  join_count_delta (a:=11711201280) (b:=11711324160) (c:=11711447040) (u:=5280) (v:=5361) (w:=10641) CensusBounds32768At390369280.bound11711201280_11711324160 b605_607 (by decide)
private theorem b607_609 : Nat.count Nat.Prime 11711692800≤Nat.count Nat.Prime 11711447040+10551 :=
  join_count_delta (a:=11711447040) (b:=11711569920) (c:=11711692800) (u:=5270) (v:=5281) (w:=10551) CensusBounds32768At390369280.bound11711447040_11711569920 CensusBounds32768At390369280.bound11711569920_11711692800 (by decide)
private theorem b609_611 : Nat.count Nat.Prime 11711815680≤Nat.count Nat.Prime 11711692800+5303 :=
  join_count_delta (a:=11711692800) (b:=11711754972) (c:=11711815680) (u:=2703) (v:=2600) (w:=5303) CensusBounds32768At390369280.bound11711692800_11711754972 CensusBounds32768At390369280.bound11711754972_11711815680 (by decide)
private theorem b607_611 : Nat.count Nat.Prime 11711815680≤Nat.count Nat.Prime 11711447040+15854 :=
  join_count_delta (a:=11711447040) (b:=11711692800) (c:=11711815680) (u:=10551) (v:=5303) (w:=15854) b607_609 b609_611 (by decide)
private theorem b604_611 : Nat.count Nat.Prime 11711815680≤Nat.count Nat.Prime 11711201280+26495 :=
  join_count_delta (a:=11711201280) (b:=11711447040) (c:=11711815680) (u:=10641) (v:=15854) (w:=26495) b604_607 b607_611 (by decide)
private theorem b597_611 : Nat.count Nat.Prime 11711815680≤Nat.count Nat.Prime 11710794894+44070 :=
  join_count_delta (a:=11710794894) (b:=11711201280) (c:=11711815680) (u:=17575) (v:=26495) (w:=44070) b597_604 b604_611 (by decide)
private theorem b584_611 : Nat.count Nat.Prime 11711815680≤Nat.count Nat.Prime 11709726720+90267 :=
  join_count_delta (a:=11709726720) (b:=11710794894) (c:=11711815680) (u:=46197) (v:=44070) (w:=90267) b584_597 b597_611 (by decide)
private theorem b612_614 : Nat.count Nat.Prime 11712029309≤Nat.count Nat.Prime 11711837272+8244 :=
  join_count_delta (a:=11711837272) (b:=11711938560) (c:=11712029309) (u:=4373) (v:=3871) (w:=8244) CensusBounds32768At390369280.bound11711837272_11711938560 CensusBounds32768At390369280.bound11711938560_11712029309 (by decide)
private theorem b611_614 : Nat.count Nat.Prime 11712029309≤Nat.count Nat.Prime 11711815680+9176 :=
  join_count_delta (a:=11711815680) (b:=11711837272) (c:=11712029309) (u:=932) (v:=8244) (w:=9176) CensusBounds32768At390369280.bound11711815680_11711837272 b612_614 (by decide)
private theorem b615_617 : Nat.count Nat.Prime 11712166482≤Nat.count Nat.Prime 11712061440+4485 :=
  join_count_delta (a:=11712061440) (b:=11712084178) (c:=11712166482) (u:=955) (v:=3530) (w:=4485) CensusBounds32768At390402048.bound11712061440_11712084178 CensusBounds32768At390402048.bound11712084178_11712166482 (by decide)
private theorem b614_617 : Nat.count Nat.Prime 11712166482≤Nat.count Nat.Prime 11712029309+5878 :=
  join_count_delta (a:=11712029309) (b:=11712061440) (c:=11712166482) (u:=1393) (v:=4485) (w:=5878) CensusBounds32768At390369280.bound11712029309_11712061440 b615_617 (by decide)
private theorem b611_617 : Nat.count Nat.Prime 11712166482≤Nat.count Nat.Prime 11711815680+15054 :=
  join_count_delta (a:=11711815680) (b:=11712029309) (c:=11712166482) (u:=9176) (v:=5878) (w:=15054) b611_614 b614_617 (by decide)
private theorem b618_620 : Nat.count Nat.Prime 11712307200≤Nat.count Nat.Prime 11712184320+5304 :=
  join_count_delta (a:=11712184320) (b:=11712248787) (c:=11712307200) (u:=2823) (v:=2481) (w:=5304) CensusBounds32768At390402048.bound11712184320_11712248787 CensusBounds32768At390402048.bound11712248787_11712307200 (by decide)
private theorem b617_620 : Nat.count Nat.Prime 11712307200≤Nat.count Nat.Prime 11712166482+6064 :=
  join_count_delta (a:=11712166482) (b:=11712184320) (c:=11712307200) (u:=760) (v:=5304) (w:=6064) CensusBounds32768At390402048.bound11712166482_11712184320 b618_620 (by decide)
private theorem b620_622 : Nat.count Nat.Prime 11712430080≤Nat.count Nat.Prime 11712307200+5361 :=
  join_count_delta (a:=11712307200) (b:=11712358530) (c:=11712430080) (u:=2261) (v:=3100) (w:=5361) CensusBounds32768At390402048.bound11712307200_11712358530 CensusBounds32768At390402048.bound11712358530_11712430080 (by decide)
private theorem b622_624 : Nat.count Nat.Prime 11712552960≤Nat.count Nat.Prime 11712430080+5252 :=
  join_count_delta (a:=11712430080) (b:=11712440838) (c:=11712552960) (u:=453) (v:=4799) (w:=5252) CensusBounds32768At390402048.bound11712430080_11712440838 CensusBounds32768At390402048.bound11712440838_11712552960 (by decide)
private theorem b620_624 : Nat.count Nat.Prime 11712552960≤Nat.count Nat.Prime 11712307200+10613 :=
  join_count_delta (a:=11712307200) (b:=11712430080) (c:=11712552960) (u:=5361) (v:=5252) (w:=10613) b620_622 b622_624 (by decide)
private theorem b617_624 : Nat.count Nat.Prime 11712552960≤Nat.count Nat.Prime 11712166482+16677 :=
  join_count_delta (a:=11712166482) (b:=11712307200) (c:=11712552960) (u:=6064) (v:=10613) (w:=16677) b617_620 b620_624 (by decide)
private theorem b611_624 : Nat.count Nat.Prime 11712552960≤Nat.count Nat.Prime 11711815680+31731 :=
  join_count_delta (a:=11711815680) (b:=11712166482) (c:=11712552960) (u:=15054) (v:=16677) (w:=31731) b611_617 b617_624 (by decide)
private theorem b625_627 : Nat.count Nat.Prime 11712852396≤Nat.count Nat.Prime 11712675840+7579 :=
  join_count_delta (a:=11712675840) (b:=11712798720) (c:=11712852396) (u:=5254) (v:=2325) (w:=7579) CensusBounds32768At390402048.bound11712675840_11712798720 CensusBounds32768At390402048.bound11712798720_11712852396 (by decide)
private theorem b624_627 : Nat.count Nat.Prime 11712852396≤Nat.count Nat.Prime 11712552960+12732 :=
  join_count_delta (a:=11712552960) (b:=11712675840) (c:=11712852396) (u:=5153) (v:=7579) (w:=12732) CensusBounds32768At390402048.bound11712552960_11712675840 b625_627 (by decide)
private theorem b627_629 : Nat.count Nat.Prime 11712921600≤Nat.count Nat.Prime 11712852396+2972 :=
  join_count_delta (a:=11712852396) (b:=11712907273) (c:=11712921600) (u:=2340) (v:=632) (w:=2972) CensusBounds32768At390402048.bound11712852396_11712907273 CensusBounds32768At390402048.bound11712907273_11712921600 (by decide)
private theorem b629_631 : Nat.count Nat.Prime 11713167360≤Nat.count Nat.Prime 11712921600+10418 :=
  join_count_delta (a:=11712921600) (b:=11713044480) (c:=11713167360) (u:=5238) (v:=5180) (w:=10418) CensusBounds32768At390402048.bound11712921600_11713044480 CensusBounds32768At390434816.bound11713044480_11713167360 (by decide)
private theorem b627_631 : Nat.count Nat.Prime 11713167360≤Nat.count Nat.Prime 11712852396+13390 :=
  join_count_delta (a:=11712852396) (b:=11712921600) (c:=11713167360) (u:=2972) (v:=10418) (w:=13390) b627_629 b629_631 (by decide)
private theorem b624_631 : Nat.count Nat.Prime 11713167360≤Nat.count Nat.Prime 11712552960+26122 :=
  join_count_delta (a:=11712552960) (b:=11712852396) (c:=11713167360) (u:=12732) (v:=13390) (w:=26122) b624_627 b627_631 (by decide)
private theorem b632_634 : Nat.count Nat.Prime 11713290240≤Nat.count Nat.Prime 11713181664+4642 :=
  join_count_delta (a:=11713181664) (b:=11713263984) (c:=11713290240) (u:=3502) (v:=1140) (w:=4642) CensusBounds32768At390434816.bound11713181664_11713263984 CensusBounds32768At390434816.bound11713263984_11713290240 (by decide)
private theorem b631_634 : Nat.count Nat.Prime 11713290240≤Nat.count Nat.Prime 11713167360+5260 :=
  join_count_delta (a:=11713167360) (b:=11713181664) (c:=11713290240) (u:=618) (v:=4642) (w:=5260) CensusBounds32768At390434816.bound11713167360_11713181664 b632_634 (by decide)
private theorem b634_636 : Nat.count Nat.Prime 11713483509≤Nat.count Nat.Prime 11713290240+8286 :=
  join_count_delta (a:=11713290240) (b:=11713413120) (c:=11713483509) (u:=5235) (v:=3051) (w:=8286) CensusBounds32768At390434816.bound11713290240_11713413120 CensusBounds32768At390434816.bound11713413120_11713483509 (by decide)
private theorem b636_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11713483509+7563 :=
  join_count_delta (a:=11713483509) (b:=11713536000) (c:=11713658880) (u:=2243) (v:=5320) (w:=7563) CensusBounds32768At390434816.bound11713483509_11713536000 CensusBounds32768At390434816.bound11713536000_11713658880 (by decide)
private theorem b634_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11713290240+15849 :=
  join_count_delta (a:=11713290240) (b:=11713483509) (c:=11713658880) (u:=8286) (v:=7563) (w:=15849) b634_636 b636_638 (by decide)
private theorem b631_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11713167360+21109 :=
  join_count_delta (a:=11713167360) (b:=11713290240) (c:=11713658880) (u:=5260) (v:=15849) (w:=21109) b631_634 b634_638 (by decide)
private theorem b624_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11712552960+47231 :=
  join_count_delta (a:=11712552960) (b:=11713167360) (c:=11713658880) (u:=26122) (v:=21109) (w:=47231) b624_631 b631_638 (by decide)
private theorem b611_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11711815680+78962 :=
  join_count_delta (a:=11711815680) (b:=11712552960) (c:=11713658880) (u:=31731) (v:=47231) (w:=78962) b611_624 b624_638 (by decide)
private theorem b584_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11709726720+169229 :=
  join_count_delta (a:=11709726720) (b:=11711815680) (c:=11713658880) (u:=90267) (v:=78962) (w:=169229) b584_611 b611_638 (by decide)
private theorem b531_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11705794560+338286 :=
  join_count_delta (a:=11705794560) (b:=11709726720) (c:=11713658880) (u:=169057) (v:=169229) (w:=338286) b531_584 b584_638 (by decide)
private theorem b425_638 : Nat.count Nat.Prime 11713658880≤Nat.count Nat.Prime 11697561600+693995 :=
  join_count_delta (a:=11697561600) (b:=11705794560) (c:=11713658880) (u:=355709) (v:=338286) (w:=693995) b425_531 b531_638 (by decide)
private theorem b639_641 : Nat.count Nat.Prime 11713812811≤Nat.count Nat.Prime 11713675600+5981 :=
  join_count_delta (a:=11713675600) (b:=11713781760) (c:=11713812811) (u:=4615) (v:=1366) (w:=5981) CensusBounds32768At390434816.bound11713675600_11713781760 CensusBounds32768At390434816.bound11713781760_11713812811 (by decide)
private theorem b638_641 : Nat.count Nat.Prime 11713812811≤Nat.count Nat.Prime 11713658880+6713 :=
  join_count_delta (a:=11713658880) (b:=11713675600) (c:=11713812811) (u:=732) (v:=5981) (w:=6713) CensusBounds32768At390434816.bound11713658880_11713675600 b639_641 (by decide)
private theorem b642_644 : Nat.count Nat.Prime 11714027520≤Nat.count Nat.Prime 11713895140+5631 :=
  join_count_delta (a:=11713895140) (b:=11713904640) (c:=11714027520) (u:=410) (v:=5221) (w:=5631) CensusBounds32768At390434816.bound11713895140_11713904640 CensusBounds32768At390434816.bound11713904640_11714027520 (by decide)
private theorem b641_644 : Nat.count Nat.Prime 11714027520≤Nat.count Nat.Prime 11713812811+9253 :=
  join_count_delta (a:=11713812811) (b:=11713895140) (c:=11714027520) (u:=3622) (v:=5631) (w:=9253) CensusBounds32768At390434816.bound11713812811_11713895140 b642_644 (by decide)
private theorem b638_644 : Nat.count Nat.Prime 11714027520≤Nat.count Nat.Prime 11713658880+15966 :=
  join_count_delta (a:=11713658880) (b:=11713812811) (c:=11714027520) (u:=6713) (v:=9253) (w:=15966) b638_641 b641_644 (by decide)
private theorem b645_647 : Nat.count Nat.Prime 11714169577≤Nat.count Nat.Prime 11714142133+1197 :=
  join_count_delta (a:=11714142133) (b:=11714150400) (c:=11714169577) (u:=360) (v:=837) (w:=1197) CensusBounds32768At390467584.bound11714142133_11714150400 CensusBounds32768At390467584.bound11714150400_11714169577 (by decide)
private theorem b644_647 : Nat.count Nat.Prime 11714169577≤Nat.count Nat.Prime 11714027520+6155 :=
  join_count_delta (a:=11714027520) (b:=11714142133) (c:=11714169577) (u:=4958) (v:=1197) (w:=6155) CensusBounds32768At390467584.bound11714027520_11714142133 b645_647 (by decide)
private theorem b647_649 : Nat.count Nat.Prime 11714273280≤Nat.count Nat.Prime 11714169577+4462 :=
  join_count_delta (a:=11714169577) (b:=11714224466) (c:=11714273280) (u:=2355) (v:=2107) (w:=4462) CensusBounds32768At390467584.bound11714169577_11714224466 CensusBounds32768At390467584.bound11714224466_11714273280 (by decide)
private theorem b649_651 : Nat.count Nat.Prime 11714519040≤Nat.count Nat.Prime 11714273280+10711 :=
  join_count_delta (a:=11714273280) (b:=11714396160) (c:=11714519040) (u:=5336) (v:=5375) (w:=10711) CensusBounds32768At390467584.bound11714273280_11714396160 CensusBounds32768At390467584.bound11714396160_11714519040 (by decide)
private theorem b647_651 : Nat.count Nat.Prime 11714519040≤Nat.count Nat.Prime 11714169577+15173 :=
  join_count_delta (a:=11714169577) (b:=11714273280) (c:=11714519040) (u:=4462) (v:=10711) (w:=15173) b647_649 b649_651 (by decide)
private theorem b644_651 : Nat.count Nat.Prime 11714519040≤Nat.count Nat.Prime 11714027520+21328 :=
  join_count_delta (a:=11714027520) (b:=11714169577) (c:=11714519040) (u:=6155) (v:=15173) (w:=21328) b644_647 b647_651 (by decide)
private theorem b638_651 : Nat.count Nat.Prime 11714519040≤Nat.count Nat.Prime 11713658880+37294 :=
  join_count_delta (a:=11713658880) (b:=11714027520) (c:=11714519040) (u:=15966) (v:=21328) (w:=37294) b638_644 b644_651 (by decide)
private theorem b652_654 : Nat.count Nat.Prime 11714764800≤Nat.count Nat.Prime 11714581257+7854 :=
  join_count_delta (a:=11714581257) (b:=11714641920) (c:=11714764800) (u:=2625) (v:=5229) (w:=7854) CensusBounds32768At390467584.bound11714581257_11714641920 CensusBounds32768At390467584.bound11714641920_11714764800 (by decide)
private theorem b651_654 : Nat.count Nat.Prime 11714764800≤Nat.count Nat.Prime 11714519040+10548 :=
  join_count_delta (a:=11714519040) (b:=11714581257) (c:=11714764800) (u:=2694) (v:=7854) (w:=10548) CensusBounds32768At390467584.bound11714519040_11714581257 b652_654 (by decide)
private theorem b655_657 : Nat.count Nat.Prime 11715130208≤Nat.count Nat.Prime 11714887680+10481 :=
  join_count_delta (a:=11714887680) (b:=11715010560) (c:=11715130208) (u:=5367) (v:=5114) (w:=10481) CensusBounds32768At390467584.bound11714887680_11715010560 CensusBounds32768At390500352.bound11715010560_11715130208 (by decide)
private theorem b654_657 : Nat.count Nat.Prime 11715130208≤Nat.count Nat.Prime 11714764800+15796 :=
  join_count_delta (a:=11714764800) (b:=11714887680) (c:=11715130208) (u:=5315) (v:=10481) (w:=15796) CensusBounds32768At390467584.bound11714764800_11714887680 b655_657 (by decide)
private theorem b651_657 : Nat.count Nat.Prime 11715130208≤Nat.count Nat.Prime 11714519040+26344 :=
  join_count_delta (a:=11714519040) (b:=11714764800) (c:=11715130208) (u:=10548) (v:=15796) (w:=26344) b651_654 b654_657 (by decide)
private theorem b658_660 : Nat.count Nat.Prime 11715379200≤Nat.count Nat.Prime 11715133440+10489 :=
  join_count_delta (a:=11715133440) (b:=11715256320) (c:=11715379200) (u:=5217) (v:=5272) (w:=10489) CensusBounds32768At390500352.bound11715133440_11715256320 CensusBounds32768At390500352.bound11715256320_11715379200 (by decide)
private theorem b657_660 : Nat.count Nat.Prime 11715379200≤Nat.count Nat.Prime 11715130208+10617 :=
  join_count_delta (a:=11715130208) (b:=11715133440) (c:=11715379200) (u:=128) (v:=10489) (w:=10617) CensusBounds32768At390500352.bound11715130208_11715133440 b658_660 (by decide)
private theorem b660_662 : Nat.count Nat.Prime 11715487054≤Nat.count Nat.Prime 11715379200+4612 :=
  join_count_delta (a:=11715379200) (b:=11715404703) (c:=11715487054) (u:=1092) (v:=3520) (w:=4612) CensusBounds32768At390500352.bound11715379200_11715404703 CensusBounds32768At390500352.bound11715404703_11715487054 (by decide)
private theorem b662_664 : Nat.count Nat.Prime 11715624960≤Nat.count Nat.Prime 11715487054+5972 :=
  join_count_delta (a:=11715487054) (b:=11715502080) (c:=11715624960) (u:=640) (v:=5332) (w:=5972) CensusBounds32768At390500352.bound11715487054_11715502080 CensusBounds32768At390500352.bound11715502080_11715624960 (by decide)
private theorem b660_664 : Nat.count Nat.Prime 11715624960≤Nat.count Nat.Prime 11715379200+10584 :=
  join_count_delta (a:=11715379200) (b:=11715487054) (c:=11715624960) (u:=4612) (v:=5972) (w:=10584) b660_662 b662_664 (by decide)
private theorem b657_664 : Nat.count Nat.Prime 11715624960≤Nat.count Nat.Prime 11715130208+21201 :=
  join_count_delta (a:=11715130208) (b:=11715379200) (c:=11715624960) (u:=10617) (v:=10584) (w:=21201) b657_660 b660_664 (by decide)
private theorem b651_664 : Nat.count Nat.Prime 11715624960≤Nat.count Nat.Prime 11714519040+47545 :=
  join_count_delta (a:=11714519040) (b:=11715130208) (c:=11715624960) (u:=26344) (v:=21201) (w:=47545) b651_657 b657_664 (by decide)
private theorem b638_664 : Nat.count Nat.Prime 11715624960≤Nat.count Nat.Prime 11713658880+84839 :=
  join_count_delta (a:=11713658880) (b:=11714519040) (c:=11715624960) (u:=37294) (v:=47545) (w:=84839) b638_651 b651_664 (by decide)
private theorem b665_667 : Nat.count Nat.Prime 11715870720≤Nat.count Nat.Prime 11715747840+5255 :=
  join_count_delta (a:=11715747840) (b:=11715816470) (c:=11715870720) (u:=2881) (v:=2374) (w:=5255) CensusBounds32768At390500352.bound11715747840_11715816470 CensusBounds32768At390500352.bound11715816470_11715870720 (by decide)
private theorem b664_667 : Nat.count Nat.Prime 11715870720≤Nat.count Nat.Prime 11715624960+10525 :=
  join_count_delta (a:=11715624960) (b:=11715747840) (c:=11715870720) (u:=5270) (v:=5255) (w:=10525) CensusBounds32768At390500352.bound11715624960_11715747840 b665_667 (by decide)
private theorem b668_670 : Nat.count Nat.Prime 11716063544≤Nat.count Nat.Prime 11715871374+8183 :=
  join_count_delta (a:=11715871374) (b:=11715993600) (c:=11716063544) (u:=5211) (v:=2972) (w:=8183) CensusBounds32768At390500352.bound11715871374_11715993600 CensusBounds32768At390533120.bound11715993600_11716063544 (by decide)
private theorem b667_670 : Nat.count Nat.Prime 11716063544≤Nat.count Nat.Prime 11715870720+8203 :=
  join_count_delta (a:=11715870720) (b:=11715871374) (c:=11716063544) (u:=20) (v:=8183) (w:=8203) CensusBounds32768At390500352.bound11715870720_11715871374 b668_670 (by decide)
private theorem b664_670 : Nat.count Nat.Prime 11716063544≤Nat.count Nat.Prime 11715624960+18728 :=
  join_count_delta (a:=11715624960) (b:=11715870720) (c:=11716063544) (u:=10525) (v:=8203) (w:=18728) b664_667 b667_670 (by decide)
private theorem b671_673 : Nat.count Nat.Prime 11716362240≤Nat.count Nat.Prime 11716116480+10575 :=
  join_count_delta (a:=11716116480) (b:=11716239360) (c:=11716362240) (u:=5294) (v:=5281) (w:=10575) CensusBounds32768At390533120.bound11716116480_11716239360 CensusBounds32768At390533120.bound11716239360_11716362240 (by decide)
private theorem b670_673 : Nat.count Nat.Prime 11716362240≤Nat.count Nat.Prime 11716063544+12851 :=
  join_count_delta (a:=11716063544) (b:=11716116480) (c:=11716362240) (u:=2276) (v:=10575) (w:=12851) CensusBounds32768At390533120.bound11716063544_11716116480 b671_673 (by decide)
private theorem b673_675 : Nat.count Nat.Prime 11716557723≤Nat.count Nat.Prime 11716362240+8409 :=
  join_count_delta (a:=11716362240) (b:=11716485120) (c:=11716557723) (u:=5326) (v:=3083) (w:=8409) CensusBounds32768At390533120.bound11716362240_11716485120 CensusBounds32768At390533120.bound11716485120_11716557723 (by decide)
private theorem b675_677 : Nat.count Nat.Prime 11716722458≤Nat.count Nat.Prime 11716557723+7026 :=
  join_count_delta (a:=11716557723) (b:=11716608000) (c:=11716722458) (u:=2168) (v:=4858) (w:=7026) CensusBounds32768At390533120.bound11716557723_11716608000 CensusBounds32768At390533120.bound11716608000_11716722458 (by decide)
private theorem b673_677 : Nat.count Nat.Prime 11716722458≤Nat.count Nat.Prime 11716362240+15435 :=
  join_count_delta (a:=11716362240) (b:=11716557723) (c:=11716722458) (u:=8409) (v:=7026) (w:=15435) b673_675 b675_677 (by decide)
private theorem b670_677 : Nat.count Nat.Prime 11716722458≤Nat.count Nat.Prime 11716063544+28286 :=
  join_count_delta (a:=11716063544) (b:=11716362240) (c:=11716722458) (u:=12851) (v:=15435) (w:=28286) b670_673 b673_677 (by decide)
private theorem b664_677 : Nat.count Nat.Prime 11716722458≤Nat.count Nat.Prime 11715624960+47014 :=
  join_count_delta (a:=11715624960) (b:=11716063544) (c:=11716722458) (u:=18728) (v:=28286) (w:=47014) b664_670 b670_677 (by decide)
private theorem b678_680 : Nat.count Nat.Prime 11716853760≤Nat.count Nat.Prime 11716730880+5237 :=
  join_count_delta (a:=11716730880) (b:=11716777371) (c:=11716853760) (u:=1940) (v:=3297) (w:=5237) CensusBounds32768At390533120.bound11716730880_11716777371 CensusBounds32768At390533120.bound11716777371_11716853760 (by decide)
private theorem b677_680 : Nat.count Nat.Prime 11716853760≤Nat.count Nat.Prime 11716722458+5605 :=
  join_count_delta (a:=11716722458) (b:=11716730880) (c:=11716853760) (u:=368) (v:=5237) (w:=5605) CensusBounds32768At390533120.bound11716722458_11716730880 b678_680 (by decide)
private theorem b680_682 : Nat.count Nat.Prime 11717099520≤Nat.count Nat.Prime 11716853760+10654 :=
  join_count_delta (a:=11716853760) (b:=11716976640) (c:=11717099520) (u:=5366) (v:=5288) (w:=10654) CensusBounds32768At390533120.bound11716853760_11716976640 CensusBounds32768At390565888.bound11716976640_11717099520 (by decide)
private theorem b682_684 : Nat.count Nat.Prime 11717299069≤Nat.count Nat.Prime 11717099520+8612 :=
  join_count_delta (a:=11717099520) (b:=11717222400) (c:=11717299069) (u:=5260) (v:=3352) (w:=8612) CensusBounds32768At390565888.bound11717099520_11717222400 CensusBounds32768At390565888.bound11717222400_11717299069 (by decide)
private theorem b680_684 : Nat.count Nat.Prime 11717299069≤Nat.count Nat.Prime 11716853760+19266 :=
  join_count_delta (a:=11716853760) (b:=11717099520) (c:=11717299069) (u:=10654) (v:=8612) (w:=19266) b680_682 b682_684 (by decide)
private theorem b677_684 : Nat.count Nat.Prime 11717299069≤Nat.count Nat.Prime 11716722458+24871 :=
  join_count_delta (a:=11716722458) (b:=11716853760) (c:=11717299069) (u:=5605) (v:=19266) (w:=24871) b677_680 b680_684 (by decide)
private theorem b685_687 : Nat.count Nat.Prime 11717463826≤Nat.count Nat.Prime 11717345280+5099 :=
  join_count_delta (a:=11717345280) (b:=11717436366) (c:=11717463826) (u:=3900) (v:=1199) (w:=5099) CensusBounds32768At390565888.bound11717345280_11717436366 CensusBounds32768At390565888.bound11717436366_11717463826 (by decide)
private theorem b684_687 : Nat.count Nat.Prime 11717463826≤Nat.count Nat.Prime 11717299069+7087 :=
  join_count_delta (a:=11717299069) (b:=11717345280) (c:=11717463826) (u:=1988) (v:=5099) (w:=7087) CensusBounds32768At390565888.bound11717299069_11717345280 b685_687 (by decide)
private theorem b687_689 : Nat.count Nat.Prime 11717591040≤Nat.count Nat.Prime 11717463826+5534 :=
  join_count_delta (a:=11717463826) (b:=11717468160) (c:=11717591040) (u:=198) (v:=5336) (w:=5534) CensusBounds32768At390565888.bound11717463826_11717468160 CensusBounds32768At390565888.bound11717468160_11717591040 (by decide)
private theorem b689_691 : Nat.count Nat.Prime 11717793353≤Nat.count Nat.Prime 11717591040+8729 :=
  join_count_delta (a:=11717591040) (b:=11717713920) (c:=11717793353) (u:=5302) (v:=3427) (w:=8729) CensusBounds32768At390565888.bound11717591040_11717713920 CensusBounds32768At390565888.bound11717713920_11717793353 (by decide)
private theorem b687_691 : Nat.count Nat.Prime 11717793353≤Nat.count Nat.Prime 11717463826+14263 :=
  join_count_delta (a:=11717463826) (b:=11717591040) (c:=11717793353) (u:=5534) (v:=8729) (w:=14263) b687_689 b689_691 (by decide)
private theorem b684_691 : Nat.count Nat.Prime 11717793353≤Nat.count Nat.Prime 11717299069+21350 :=
  join_count_delta (a:=11717299069) (b:=11717463826) (c:=11717793353) (u:=7087) (v:=14263) (w:=21350) b684_687 b687_691 (by decide)
private theorem b677_691 : Nat.count Nat.Prime 11717793353≤Nat.count Nat.Prime 11716722458+46221 :=
  join_count_delta (a:=11716722458) (b:=11717299069) (c:=11717793353) (u:=24871) (v:=21350) (w:=46221) b677_684 b684_691 (by decide)
private theorem b664_691 : Nat.count Nat.Prime 11717793353≤Nat.count Nat.Prime 11715624960+93235 :=
  join_count_delta (a:=11715624960) (b:=11716722458) (c:=11717793353) (u:=47014) (v:=46221) (w:=93235) b664_677 b677_691 (by decide)
private theorem b638_691 : Nat.count Nat.Prime 11717793353≤Nat.count Nat.Prime 11713658880+178074 :=
  join_count_delta (a:=11713658880) (b:=11715624960) (c:=11717793353) (u:=84839) (v:=93235) (w:=178074) b638_664 b664_691 (by decide)
private theorem b692_694 : Nat.count Nat.Prime 11718013047≤Nat.count Nat.Prime 11717836800+7662 :=
  join_count_delta (a:=11717836800) (b:=11717959680) (c:=11718013047) (u:=5362) (v:=2300) (w:=7662) CensusBounds32768At390565888.bound11717836800_11717959680 CensusBounds32768At390598656.bound11717959680_11718013047 (by decide)
private theorem b691_694 : Nat.count Nat.Prime 11718013047≤Nat.count Nat.Prime 11717793353+9526 :=
  join_count_delta (a:=11717793353) (b:=11717836800) (c:=11718013047) (u:=1864) (v:=7662) (w:=9526) CensusBounds32768At390565888.bound11717793353_11717836800 b692_694 (by decide)
private theorem b695_697 : Nat.count Nat.Prime 11718328320≤Nat.count Nat.Prime 11718082560+10484 :=
  join_count_delta (a:=11718082560) (b:=11718205440) (c:=11718328320) (u:=5193) (v:=5291) (w:=10484) CensusBounds32768At390598656.bound11718082560_11718205440 CensusBounds32768At390598656.bound11718205440_11718328320 (by decide)
private theorem b694_697 : Nat.count Nat.Prime 11718328320≤Nat.count Nat.Prime 11718013047+13491 :=
  join_count_delta (a:=11718013047) (b:=11718082560) (c:=11718328320) (u:=3007) (v:=10484) (w:=13491) CensusBounds32768At390598656.bound11718013047_11718082560 b695_697 (by decide)
private theorem b691_697 : Nat.count Nat.Prime 11718328320≤Nat.count Nat.Prime 11717793353+23017 :=
  join_count_delta (a:=11717793353) (b:=11718013047) (c:=11718328320) (u:=9526) (v:=13491) (w:=23017) b691_694 b694_697 (by decide)
private theorem b698_700 : Nat.count Nat.Prime 11718574080≤Nat.count Nat.Prime 11718424997+6477 :=
  join_count_delta (a:=11718424997) (b:=11718451200) (c:=11718574080) (u:=1144) (v:=5333) (w:=6477) CensusBounds32768At390598656.bound11718424997_11718451200 CensusBounds32768At390598656.bound11718451200_11718574080 (by decide)
private theorem b697_700 : Nat.count Nat.Prime 11718574080≤Nat.count Nat.Prime 11718328320+10631 :=
  join_count_delta (a:=11718328320) (b:=11718424997) (c:=11718574080) (u:=4154) (v:=6477) (w:=10631) CensusBounds32768At390598656.bound11718328320_11718424997 b698_700 (by decide)
private theorem b700_702 : Nat.count Nat.Prime 11718696960≤Nat.count Nat.Prime 11718574080+5239 :=
  join_count_delta (a:=11718574080) (b:=11718672181) (c:=11718696960) (u:=4186) (v:=1053) (w:=5239) CensusBounds32768At390598656.bound11718574080_11718672181 CensusBounds32768At390598656.bound11718672181_11718696960 (by decide)
private theorem b702_704 : Nat.count Nat.Prime 11718942720≤Nat.count Nat.Prime 11718696960+10675 :=
  join_count_delta (a:=11718696960) (b:=11718819840) (c:=11718942720) (u:=5300) (v:=5375) (w:=10675) CensusBounds32768At390598656.bound11718696960_11718819840 CensusBounds32768At390598656.bound11718819840_11718942720 (by decide)
private theorem b700_704 : Nat.count Nat.Prime 11718942720≤Nat.count Nat.Prime 11718574080+15914 :=
  join_count_delta (a:=11718574080) (b:=11718696960) (c:=11718942720) (u:=5239) (v:=10675) (w:=15914) b700_702 b702_704 (by decide)
private theorem b697_704 : Nat.count Nat.Prime 11718942720≤Nat.count Nat.Prime 11718328320+26545 :=
  join_count_delta (a:=11718328320) (b:=11718574080) (c:=11718942720) (u:=10631) (v:=15914) (w:=26545) b697_700 b700_704 (by decide)
private theorem b691_704 : Nat.count Nat.Prime 11718942720≤Nat.count Nat.Prime 11717793353+49562 :=
  join_count_delta (a:=11717793353) (b:=11718328320) (c:=11718942720) (u:=23017) (v:=26545) (w:=49562) b691_697 b697_704 (by decide)
private theorem b705_707 : Nat.count Nat.Prime 11719188480≤Nat.count Nat.Prime 11718946842+10510 :=
  join_count_delta (a:=11718946842) (b:=11719065600) (c:=11719188480) (u:=5180) (v:=5330) (w:=10510) CensusBounds32768At390631424.bound11718946842_11719065600 CensusBounds32768At390631424.bound11719065600_11719188480 (by decide)
private theorem b704_707 : Nat.count Nat.Prime 11719188480≤Nat.count Nat.Prime 11718942720+10695 :=
  join_count_delta (a:=11718942720) (b:=11718946842) (c:=11719188480) (u:=185) (v:=10510) (w:=10695) CensusBounds32768At390631424.bound11718942720_11718946842 b705_707 (by decide)
private theorem b708_710 : Nat.count Nat.Prime 11719358858≤Nat.count Nat.Prime 11719311360+2046 :=
  join_count_delta (a:=11719311360) (b:=11719331389) (c:=11719358858) (u:=871) (v:=1175) (w:=2046) CensusBounds32768At390631424.bound11719311360_11719331389 CensusBounds32768At390631424.bound11719331389_11719358858 (by decide)
private theorem b707_710 : Nat.count Nat.Prime 11719358858≤Nat.count Nat.Prime 11719188480+7296 :=
  join_count_delta (a:=11719188480) (b:=11719311360) (c:=11719358858) (u:=5250) (v:=2046) (w:=7296) CensusBounds32768At390631424.bound11719188480_11719311360 b708_710 (by decide)
private theorem b704_710 : Nat.count Nat.Prime 11719358858≤Nat.count Nat.Prime 11718942720+17991 :=
  join_count_delta (a:=11718942720) (b:=11719188480) (c:=11719358858) (u:=10695) (v:=7296) (w:=17991) b704_707 b707_710 (by decide)
private theorem b711_713 : Nat.count Nat.Prime 11719557120≤Nat.count Nat.Prime 11719434240+5330 :=
  join_count_delta (a:=11719434240) (b:=11719441264) (c:=11719557120) (u:=308) (v:=5022) (w:=5330) CensusBounds32768At390631424.bound11719434240_11719441264 CensusBounds32768At390631424.bound11719441264_11719557120 (by decide)
private theorem b710_713 : Nat.count Nat.Prime 11719557120≤Nat.count Nat.Prime 11719358858+8584 :=
  join_count_delta (a:=11719358858) (b:=11719434240) (c:=11719557120) (u:=3254) (v:=5330) (w:=8584) CensusBounds32768At390631424.bound11719358858_11719434240 b711_713 (by decide)
private theorem b713_715 : Nat.count Nat.Prime 11719802880≤Nat.count Nat.Prime 11719557120+10706 :=
  join_count_delta (a:=11719557120) (b:=11719680000) (c:=11719802880) (u:=5292) (v:=5414) (w:=10706) CensusBounds32768At390631424.bound11719557120_11719680000 CensusBounds32768At390631424.bound11719680000_11719802880 (by decide)
private theorem b715_717 : Nat.count Nat.Prime 11720018143≤Nat.count Nat.Prime 11719802880+9300 :=
  join_count_delta (a:=11719802880) (b:=11719925760) (c:=11720018143) (u:=5344) (v:=3956) (w:=9300) CensusBounds32768At390631424.bound11719802880_11719925760 CensusBounds32768At390664192.bound11719925760_11720018143 (by decide)
private theorem b713_717 : Nat.count Nat.Prime 11720018143≤Nat.count Nat.Prime 11719557120+20006 :=
  join_count_delta (a:=11719557120) (b:=11719802880) (c:=11720018143) (u:=10706) (v:=9300) (w:=20006) b713_715 b715_717 (by decide)
private theorem b710_717 : Nat.count Nat.Prime 11720018143≤Nat.count Nat.Prime 11719358858+28590 :=
  join_count_delta (a:=11719358858) (b:=11719557120) (c:=11720018143) (u:=8584) (v:=20006) (w:=28590) b710_713 b713_717 (by decide)
private theorem b704_717 : Nat.count Nat.Prime 11720018143≤Nat.count Nat.Prime 11718942720+46581 :=
  join_count_delta (a:=11718942720) (b:=11719358858) (c:=11720018143) (u:=17991) (v:=28590) (w:=46581) b704_710 b710_717 (by decide)
private theorem b691_717 : Nat.count Nat.Prime 11720018143≤Nat.count Nat.Prime 11717793353+96143 :=
  join_count_delta (a:=11717793353) (b:=11718942720) (c:=11720018143) (u:=49562) (v:=46581) (w:=96143) b691_704 b704_717 (by decide)
private theorem b718_720 : Nat.count Nat.Prime 11720294400≤Nat.count Nat.Prime 11720048640+10599 :=
  join_count_delta (a:=11720048640) (b:=11720171520) (c:=11720294400) (u:=5252) (v:=5347) (w:=10599) CensusBounds32768At390664192.bound11720048640_11720171520 CensusBounds32768At390664192.bound11720171520_11720294400 (by decide)
private theorem b717_720 : Nat.count Nat.Prime 11720294400≤Nat.count Nat.Prime 11720018143+11900 :=
  join_count_delta (a:=11720018143) (b:=11720048640) (c:=11720294400) (u:=1301) (v:=10599) (w:=11900) CensusBounds32768At390664192.bound11720018143_11720048640 b718_720 (by decide)
private theorem b721_723 : Nat.count Nat.Prime 11720430234≤Nat.count Nat.Prime 11720347814+3567 :=
  join_count_delta (a:=11720347814) (b:=11720417280) (c:=11720430234) (u:=2992) (v:=575) (w:=3567) CensusBounds32768At390664192.bound11720347814_11720417280 CensusBounds32768At390664192.bound11720417280_11720430234 (by decide)
private theorem b720_723 : Nat.count Nat.Prime 11720430234≤Nat.count Nat.Prime 11720294400+5897 :=
  join_count_delta (a:=11720294400) (b:=11720347814) (c:=11720430234) (u:=2330) (v:=3567) (w:=5897) CensusBounds32768At390664192.bound11720294400_11720347814 b721_723 (by decide)
private theorem b717_723 : Nat.count Nat.Prime 11720430234≤Nat.count Nat.Prime 11720018143+17797 :=
  join_count_delta (a:=11720018143) (b:=11720294400) (c:=11720430234) (u:=11900) (v:=5897) (w:=17797) b717_720 b720_723 (by decide)
private theorem b724_726 : Nat.count Nat.Prime 11720732453≤Nat.count Nat.Prime 11720540160+8306 :=
  join_count_delta (a:=11720540160) (b:=11720663040) (c:=11720732453) (u:=5339) (v:=2967) (w:=8306) CensusBounds32768At390664192.bound11720540160_11720663040 CensusBounds32768At390664192.bound11720663040_11720732453 (by decide)
private theorem b723_726 : Nat.count Nat.Prime 11720732453≤Nat.count Nat.Prime 11720430234+13006 :=
  join_count_delta (a:=11720430234) (b:=11720540160) (c:=11720732453) (u:=4700) (v:=8306) (w:=13006) CensusBounds32768At390664192.bound11720430234_11720540160 b724_726 (by decide)
private theorem b726_728 : Nat.count Nat.Prime 11720785920≤Nat.count Nat.Prime 11720732453+2233 :=
  join_count_delta (a:=11720732453) (b:=11720759928) (c:=11720785920) (u:=1151) (v:=1082) (w:=2233) CensusBounds32768At390664192.bound11720732453_11720759928 CensusBounds32768At390664192.bound11720759928_11720785920 (by decide)
private theorem b728_730 : Nat.count Nat.Prime 11721031680≤Nat.count Nat.Prime 11720785920+10542 :=
  join_count_delta (a:=11720785920) (b:=11720908800) (c:=11721031680) (u:=5255) (v:=5287) (w:=10542) CensusBounds32768At390664192.bound11720785920_11720908800 CensusBounds32768At390696960.bound11720908800_11721031680 (by decide)
private theorem b726_730 : Nat.count Nat.Prime 11721031680≤Nat.count Nat.Prime 11720732453+12775 :=
  join_count_delta (a:=11720732453) (b:=11720785920) (c:=11721031680) (u:=2233) (v:=10542) (w:=12775) b726_728 b728_730 (by decide)
private theorem b723_730 : Nat.count Nat.Prime 11721031680≤Nat.count Nat.Prime 11720430234+25781 :=
  join_count_delta (a:=11720430234) (b:=11720732453) (c:=11721031680) (u:=13006) (v:=12775) (w:=25781) b723_726 b726_730 (by decide)
private theorem b717_730 : Nat.count Nat.Prime 11721031680≤Nat.count Nat.Prime 11720018143+43578 :=
  join_count_delta (a:=11720018143) (b:=11720430234) (c:=11721031680) (u:=17797) (v:=25781) (w:=43578) b717_723 b723_730 (by decide)
private theorem b731_733 : Nat.count Nat.Prime 11721277440≤Nat.count Nat.Prime 11721144594+5715 :=
  join_count_delta (a:=11721144594) (b:=11721154560) (c:=11721277440) (u:=460) (v:=5255) (w:=5715) CensusBounds32768At390696960.bound11721144594_11721154560 CensusBounds32768At390696960.bound11721154560_11721277440 (by decide)
private theorem b730_733 : Nat.count Nat.Prime 11721277440≤Nat.count Nat.Prime 11721031680+10617 :=
  join_count_delta (a:=11721031680) (b:=11721144594) (c:=11721277440) (u:=4902) (v:=5715) (w:=10617) CensusBounds32768At390696960.bound11721031680_11721144594 b731_733 (by decide)
private theorem b733_735 : Nat.count Nat.Prime 11721501806≤Nat.count Nat.Prime 11721277440+9698 :=
  join_count_delta (a:=11721277440) (b:=11721400320) (c:=11721501806) (u:=5305) (v:=4393) (w:=9698) CensusBounds32768At390696960.bound11721277440_11721400320 CensusBounds32768At390696960.bound11721400320_11721501806 (by decide)
private theorem b735_737 : Nat.count Nat.Prime 11721639201≤Nat.count Nat.Prime 11721501806+5891 :=
  join_count_delta (a:=11721501806) (b:=11721523200) (c:=11721639201) (u:=921) (v:=4970) (w:=5891) CensusBounds32768At390696960.bound11721501806_11721523200 CensusBounds32768At390696960.bound11721523200_11721639201 (by decide)
private theorem b733_737 : Nat.count Nat.Prime 11721639201≤Nat.count Nat.Prime 11721277440+15589 :=
  join_count_delta (a:=11721277440) (b:=11721501806) (c:=11721639201) (u:=9698) (v:=5891) (w:=15589) b733_735 b735_737 (by decide)
private theorem b730_737 : Nat.count Nat.Prime 11721639201≤Nat.count Nat.Prime 11721031680+26206 :=
  join_count_delta (a:=11721031680) (b:=11721277440) (c:=11721639201) (u:=10617) (v:=15589) (w:=26206) b730_733 b733_737 (by decide)
private theorem b738_740 : Nat.count Nat.Prime 11721891840≤Nat.count Nat.Prime 11721646080+10530 :=
  join_count_delta (a:=11721646080) (b:=11721768960) (c:=11721891840) (u:=5262) (v:=5268) (w:=10530) CensusBounds32768At390696960.bound11721646080_11721768960 CensusBounds32768At390696960.bound11721768960_11721891840 (by decide)
private theorem b737_740 : Nat.count Nat.Prime 11721891840≤Nat.count Nat.Prime 11721639201+10839 :=
  join_count_delta (a:=11721639201) (b:=11721646080) (c:=11721891840) (u:=309) (v:=10530) (w:=10839) CensusBounds32768At390696960.bound11721639201_11721646080 b738_740 (by decide)
private theorem b740_742 : Nat.count Nat.Prime 11722014720≤Nat.count Nat.Prime 11721891840+5341 :=
  join_count_delta (a:=11721891840) (b:=11721914002) (c:=11722014720) (u:=966) (v:=4375) (w:=5341) CensusBounds32768At390729728.bound11721891840_11721914002 CensusBounds32768At390729728.bound11721914002_11722014720 (by decide)
private theorem b742_744 : Nat.count Nat.Prime 11722137600≤Nat.count Nat.Prime 11722014720+5282 :=
  join_count_delta (a:=11722014720) (b:=11722078888) (c:=11722137600) (u:=2777) (v:=2505) (w:=5282) CensusBounds32768At390729728.bound11722014720_11722078888 CensusBounds32768At390729728.bound11722078888_11722137600 (by decide)
private theorem b740_744 : Nat.count Nat.Prime 11722137600≤Nat.count Nat.Prime 11721891840+10623 :=
  join_count_delta (a:=11721891840) (b:=11722014720) (c:=11722137600) (u:=5341) (v:=5282) (w:=10623) b740_742 b742_744 (by decide)
private theorem b737_744 : Nat.count Nat.Prime 11722137600≤Nat.count Nat.Prime 11721639201+21462 :=
  join_count_delta (a:=11721639201) (b:=11721891840) (c:=11722137600) (u:=10839) (v:=10623) (w:=21462) b737_740 b740_744 (by decide)
private theorem b730_744 : Nat.count Nat.Prime 11722137600≤Nat.count Nat.Prime 11721031680+47668 :=
  join_count_delta (a:=11721031680) (b:=11721639201) (c:=11722137600) (u:=26206) (v:=21462) (w:=47668) b730_737 b737_744 (by decide)
private theorem b717_744 : Nat.count Nat.Prime 11722137600≤Nat.count Nat.Prime 11720018143+91246 :=
  join_count_delta (a:=11720018143) (b:=11721031680) (c:=11722137600) (u:=43578) (v:=47668) (w:=91246) b717_730 b730_744 (by decide)
private theorem b691_744 : Nat.count Nat.Prime 11722137600≤Nat.count Nat.Prime 11717793353+187389 :=
  join_count_delta (a:=11717793353) (b:=11720018143) (c:=11722137600) (u:=96143) (v:=91246) (w:=187389) b691_717 b717_744 (by decide)
private theorem b638_744 : Nat.count Nat.Prime 11722137600≤Nat.count Nat.Prime 11713658880+365463 :=
  join_count_delta (a:=11713658880) (b:=11717793353) (c:=11722137600) (u:=178074) (v:=187389) (w:=365463) b638_691 b691_744 (by decide)
private theorem b745_747 : Nat.count Nat.Prime 11722383360≤Nat.count Nat.Prime 11722243779+6026 :=
  join_count_delta (a:=11722243779) (b:=11722260480) (c:=11722383360) (u:=733) (v:=5293) (w:=6026) CensusBounds32768At390729728.bound11722243779_11722260480 CensusBounds32768At390729728.bound11722260480_11722383360 (by decide)
private theorem b744_747 : Nat.count Nat.Prime 11722383360≤Nat.count Nat.Prime 11722137600+10613 :=
  join_count_delta (a:=11722137600) (b:=11722243779) (c:=11722383360) (u:=4587) (v:=6026) (w:=10613) CensusBounds32768At390729728.bound11722137600_11722243779 b745_747 (by decide)
private theorem b748_750 : Nat.count Nat.Prime 11722629120≤Nat.count Nat.Prime 11722506240+5331 :=
  join_count_delta (a:=11722506240) (b:=11722546091) (c:=11722629120) (u:=1716) (v:=3615) (w:=5331) CensusBounds32768At390729728.bound11722506240_11722546091 CensusBounds32768At390729728.bound11722546091_11722629120 (by decide)
private theorem b747_750 : Nat.count Nat.Prime 11722629120≤Nat.count Nat.Prime 11722383360+10607 :=
  join_count_delta (a:=11722383360) (b:=11722506240) (c:=11722629120) (u:=5276) (v:=5331) (w:=10607) CensusBounds32768At390729728.bound11722383360_11722506240 b748_750 (by decide)
private theorem b744_750 : Nat.count Nat.Prime 11722629120≤Nat.count Nat.Prime 11722137600+21220 :=
  join_count_delta (a:=11722137600) (b:=11722383360) (c:=11722629120) (u:=10613) (v:=10607) (w:=21220) b744_747 b747_750 (by decide)
private theorem b751_753 : Nat.count Nat.Prime 11722874880≤Nat.count Nat.Prime 11722656026+9547 :=
  join_count_delta (a:=11722656026) (b:=11722752000) (c:=11722874880) (u:=4129) (v:=5418) (w:=9547) CensusBounds32768At390729728.bound11722656026_11722752000 CensusBounds32768At390729728.bound11722752000_11722874880 (by decide)
private theorem b750_753 : Nat.count Nat.Prime 11722874880≤Nat.count Nat.Prime 11722629120+10689 :=
  join_count_delta (a:=11722629120) (b:=11722656026) (c:=11722874880) (u:=1142) (v:=9547) (w:=10689) CensusBounds32768At390729728.bound11722629120_11722656026 b751_753 (by decide)
private theorem b753_755 : Nat.count Nat.Prime 11722903389≤Nat.count Nat.Prime 11722874880+1246 :=
  join_count_delta (a:=11722874880) (b:=11722875903) (c:=11722903389) (u:=33) (v:=1213) (w:=1246) CensusBounds32768At390762496.bound11722874880_11722875903 CensusBounds32768At390762496.bound11722875903_11722903389 (by decide)
private theorem b755_757 : Nat.count Nat.Prime 11723120640≤Nat.count Nat.Prime 11722903389+9297 :=
  join_count_delta (a:=11722903389) (b:=11722997760) (c:=11723120640) (u:=4010) (v:=5287) (w:=9297) CensusBounds32768At390762496.bound11722903389_11722997760 CensusBounds32768At390762496.bound11722997760_11723120640 (by decide)
private theorem b753_757 : Nat.count Nat.Prime 11723120640≤Nat.count Nat.Prime 11722874880+10543 :=
  join_count_delta (a:=11722874880) (b:=11722903389) (c:=11723120640) (u:=1246) (v:=9297) (w:=10543) b753_755 b755_757 (by decide)
private theorem b750_757 : Nat.count Nat.Prime 11723120640≤Nat.count Nat.Prime 11722629120+21232 :=
  join_count_delta (a:=11722629120) (b:=11722874880) (c:=11723120640) (u:=10689) (v:=10543) (w:=21232) b750_753 b753_757 (by decide)
private theorem b744_757 : Nat.count Nat.Prime 11723120640≤Nat.count Nat.Prime 11722137600+42452 :=
  join_count_delta (a:=11722137600) (b:=11722629120) (c:=11723120640) (u:=21220) (v:=21232) (w:=42452) b744_750 b750_757 (by decide)
private theorem b758_760 : Nat.count Nat.Prime 11723366400≤Nat.count Nat.Prime 11723233221+5721 :=
  join_count_delta (a:=11723233221) (b:=11723243520) (c:=11723366400) (u:=437) (v:=5284) (w:=5721) CensusBounds32768At390762496.bound11723233221_11723243520 CensusBounds32768At390762496.bound11723243520_11723366400 (by decide)
private theorem b757_760 : Nat.count Nat.Prime 11723366400≤Nat.count Nat.Prime 11723120640+10604 :=
  join_count_delta (a:=11723120640) (b:=11723233221) (c:=11723366400) (u:=4883) (v:=5721) (w:=10604) CensusBounds32768At390762496.bound11723120640_11723233221 b758_760 (by decide)
private theorem b761_763 : Nat.count Nat.Prime 11723489280≤Nat.count Nat.Prime 11723370657+5148 :=
  join_count_delta (a:=11723370657) (b:=11723480608) (c:=11723489280) (u:=4775) (v:=373) (w:=5148) CensusBounds32768At390762496.bound11723370657_11723480608 CensusBounds32768At390762496.bound11723480608_11723489280 (by decide)
private theorem b760_763 : Nat.count Nat.Prime 11723489280≤Nat.count Nat.Prime 11723366400+5315 :=
  join_count_delta (a:=11723366400) (b:=11723370657) (c:=11723489280) (u:=167) (v:=5148) (w:=5315) CensusBounds32768At390762496.bound11723366400_11723370657 b761_763 (by decide)
private theorem b757_763 : Nat.count Nat.Prime 11723489280≤Nat.count Nat.Prime 11723120640+15919 :=
  join_count_delta (a:=11723120640) (b:=11723366400) (c:=11723489280) (u:=10604) (v:=5315) (w:=15919) b757_760 b760_763 (by decide)
private theorem b764_766 : Nat.count Nat.Prime 11723857920≤Nat.count Nat.Prime 11723612160+10599 :=
  join_count_delta (a:=11723612160) (b:=11723735040) (c:=11723857920) (u:=5274) (v:=5325) (w:=10599) CensusBounds32768At390762496.bound11723612160_11723735040 CensusBounds32768At390762496.bound11723735040_11723857920 (by decide)
private theorem b763_766 : Nat.count Nat.Prime 11723857920≤Nat.count Nat.Prime 11723489280+15930 :=
  join_count_delta (a:=11723489280) (b:=11723612160) (c:=11723857920) (u:=5331) (v:=10599) (w:=15930) CensusBounds32768At390762496.bound11723489280_11723612160 b764_766 (by decide)
private theorem b766_768 : Nat.count Nat.Prime 11723975413≤Nat.count Nat.Prime 11723857920+4984 :=
  join_count_delta (a:=11723857920) (b:=11723892943) (c:=11723975413) (u:=1455) (v:=3529) (w:=4984) CensusBounds32768At390795264.bound11723857920_11723892943 CensusBounds32768At390795264.bound11723892943_11723975413 (by decide)
private theorem b768_770 : Nat.count Nat.Prime 11724103680≤Nat.count Nat.Prime 11723975413+5566 :=
  join_count_delta (a:=11723975413) (b:=11723980800) (c:=11724103680) (u:=241) (v:=5325) (w:=5566) CensusBounds32768At390795264.bound11723975413_11723980800 CensusBounds32768At390795264.bound11723980800_11724103680 (by decide)
private theorem b766_770 : Nat.count Nat.Prime 11724103680≤Nat.count Nat.Prime 11723857920+10550 :=
  join_count_delta (a:=11723857920) (b:=11723975413) (c:=11724103680) (u:=4984) (v:=5566) (w:=10550) b766_768 b768_770 (by decide)
private theorem b763_770 : Nat.count Nat.Prime 11724103680≤Nat.count Nat.Prime 11723489280+26480 :=
  join_count_delta (a:=11723489280) (b:=11723857920) (c:=11724103680) (u:=15930) (v:=10550) (w:=26480) b763_766 b766_770 (by decide)
private theorem b757_770 : Nat.count Nat.Prime 11724103680≤Nat.count Nat.Prime 11723120640+42399 :=
  join_count_delta (a:=11723120640) (b:=11723489280) (c:=11724103680) (u:=15919) (v:=26480) (w:=42399) b757_763 b763_770 (by decide)
private theorem b744_770 : Nat.count Nat.Prime 11724103680≤Nat.count Nat.Prime 11722137600+84851 :=
  join_count_delta (a:=11722137600) (b:=11723120640) (c:=11724103680) (u:=42452) (v:=42399) (w:=84851) b744_757 b757_770 (by decide)
private theorem b771_773 : Nat.count Nat.Prime 11724349440≤Nat.count Nat.Prime 11724195340+6678 :=
  join_count_delta (a:=11724195340) (b:=11724226560) (c:=11724349440) (u:=1350) (v:=5328) (w:=6678) CensusBounds32768At390795264.bound11724195340_11724226560 CensusBounds32768At390795264.bound11724226560_11724349440 (by decide)
private theorem b770_773 : Nat.count Nat.Prime 11724349440≤Nat.count Nat.Prime 11724103680+10603 :=
  join_count_delta (a:=11724103680) (b:=11724195340) (c:=11724349440) (u:=3925) (v:=6678) (w:=10603) CensusBounds32768At390795264.bound11724103680_11724195340 b771_773 (by decide)
private theorem b774_776 : Nat.count Nat.Prime 11724595200≤Nat.count Nat.Prime 11724472320+5256 :=
  join_count_delta (a:=11724472320) (b:=11724525245) (c:=11724595200) (u:=2297) (v:=2959) (w:=5256) CensusBounds32768At390795264.bound11724472320_11724525245 CensusBounds32768At390795264.bound11724525245_11724595200 (by decide)
private theorem b773_776 : Nat.count Nat.Prime 11724595200≤Nat.count Nat.Prime 11724349440+10565 :=
  join_count_delta (a:=11724349440) (b:=11724472320) (c:=11724595200) (u:=5309) (v:=5256) (w:=10565) CensusBounds32768At390795264.bound11724349440_11724472320 b774_776 (by decide)
private theorem b770_776 : Nat.count Nat.Prime 11724595200≤Nat.count Nat.Prime 11724103680+21168 :=
  join_count_delta (a:=11724103680) (b:=11724349440) (c:=11724595200) (u:=10603) (v:=10565) (w:=21168) b770_773 b773_776 (by decide)
private theorem b777_779 : Nat.count Nat.Prime 11724840960≤Nat.count Nat.Prime 11724718080+5238 :=
  join_count_delta (a:=11724718080) (b:=11724800181) (c:=11724840960) (u:=3491) (v:=1747) (w:=5238) CensusBounds32768At390795264.bound11724718080_11724800181 CensusBounds32768At390795264.bound11724800181_11724840960 (by decide)
private theorem b776_779 : Nat.count Nat.Prime 11724840960≤Nat.count Nat.Prime 11724595200+10564 :=
  join_count_delta (a:=11724595200) (b:=11724718080) (c:=11724840960) (u:=5326) (v:=5238) (w:=10564) CensusBounds32768At390795264.bound11724595200_11724718080 b777_779 (by decide)
private theorem b779_781 : Nat.count Nat.Prime 11724963840≤Nat.count Nat.Prime 11724840960+5257 :=
  join_count_delta (a:=11724840960) (b:=11724855169) (c:=11724963840) (u:=594) (v:=4663) (w:=5257) CensusBounds32768At390828032.bound11724840960_11724855169 CensusBounds32768At390828032.bound11724855169_11724963840 (by decide)
private theorem b781_783 : Nat.count Nat.Prime 11725086720≤Nat.count Nat.Prime 11724963840+5257 :=
  join_count_delta (a:=11724963840) (b:=11724965148) (c:=11725086720) (u:=55) (v:=5202) (w:=5257) CensusBounds32768At390828032.bound11724963840_11724965148 CensusBounds32768At390828032.bound11724965148_11725086720 (by decide)
private theorem b779_783 : Nat.count Nat.Prime 11725086720≤Nat.count Nat.Prime 11724840960+10514 :=
  join_count_delta (a:=11724840960) (b:=11724963840) (c:=11725086720) (u:=5257) (v:=5257) (w:=10514) b779_781 b781_783 (by decide)
private theorem b776_783 : Nat.count Nat.Prime 11725086720≤Nat.count Nat.Prime 11724595200+21078 :=
  join_count_delta (a:=11724595200) (b:=11724840960) (c:=11725086720) (u:=10564) (v:=10514) (w:=21078) b776_779 b779_783 (by decide)
private theorem b770_783 : Nat.count Nat.Prime 11725086720≤Nat.count Nat.Prime 11724103680+42246 :=
  join_count_delta (a:=11724103680) (b:=11724595200) (c:=11725086720) (u:=21168) (v:=21078) (w:=42246) b770_776 b776_783 (by decide)
private theorem b784_786 : Nat.count Nat.Prime 11725295097≤Nat.count Nat.Prime 11725102624+8266 :=
  join_count_delta (a:=11725102624) (b:=11725209600) (c:=11725295097) (u:=4603) (v:=3663) (w:=8266) CensusBounds32768At390828032.bound11725102624_11725209600 CensusBounds32768At390828032.bound11725209600_11725295097 (by decide)
private theorem b783_786 : Nat.count Nat.Prime 11725295097≤Nat.count Nat.Prime 11725086720+8966 :=
  join_count_delta (a:=11725086720) (b:=11725102624) (c:=11725295097) (u:=700) (v:=8266) (w:=8966) CensusBounds32768At390828032.bound11725086720_11725102624 b784_786 (by decide)
private theorem b786_788 : Nat.count Nat.Prime 11725377587≤Nat.count Nat.Prime 11725295097+3477 :=
  join_count_delta (a:=11725295097) (b:=11725332480) (c:=11725377587) (u:=1600) (v:=1877) (w:=3477) CensusBounds32768At390828032.bound11725295097_11725332480 CensusBounds32768At390828032.bound11725332480_11725377587 (by decide)
private theorem b788_790 : Nat.count Nat.Prime 11725455360≤Nat.count Nat.Prime 11725377587+3387 :=
  join_count_delta (a:=11725377587) (b:=11725432581) (c:=11725455360) (u:=2390) (v:=997) (w:=3387) CensusBounds32768At390828032.bound11725377587_11725432581 CensusBounds32768At390828032.bound11725432581_11725455360 (by decide)
private theorem b786_790 : Nat.count Nat.Prime 11725455360≤Nat.count Nat.Prime 11725295097+6864 :=
  join_count_delta (a:=11725295097) (b:=11725377587) (c:=11725455360) (u:=3477) (v:=3387) (w:=6864) b786_788 b788_790 (by decide)
private theorem b783_790 : Nat.count Nat.Prime 11725455360≤Nat.count Nat.Prime 11725086720+15830 :=
  join_count_delta (a:=11725086720) (b:=11725295097) (c:=11725455360) (u:=8966) (v:=6864) (w:=15830) b783_786 b786_790 (by decide)
private theorem b791_793 : Nat.count Nat.Prime 11725680061≤Nat.count Nat.Prime 11725578240+4367 :=
  join_count_delta (a:=11725578240) (b:=11725625064) (c:=11725680061) (u:=2023) (v:=2344) (w:=4367) CensusBounds32768At390828032.bound11725578240_11725625064 CensusBounds32768At390828032.bound11725625064_11725680061 (by decide)
private theorem b790_793 : Nat.count Nat.Prime 11725680061≤Nat.count Nat.Prime 11725455360+9702 :=
  join_count_delta (a:=11725455360) (b:=11725578240) (c:=11725680061) (u:=5335) (v:=4367) (w:=9702) CensusBounds32768At390828032.bound11725455360_11725578240 b791_793 (by decide)
private theorem b793_795 : Nat.count Nat.Prime 11725707559≤Nat.count Nat.Prime 11725680061+1206 :=
  join_count_delta (a:=11725680061) (b:=11725701120) (c:=11725707559) (u:=937) (v:=269) (w:=1206) CensusBounds32768At390828032.bound11725680061_11725701120 CensusBounds32768At390828032.bound11725701120_11725707559 (by decide)
private theorem b795_797 : Nat.count Nat.Prime 11725946880≤Nat.count Nat.Prime 11725707559+10287 :=
  join_count_delta (a:=11725707559) (b:=11725824000) (c:=11725946880) (u:=4950) (v:=5337) (w:=10287) CensusBounds32768At390828032.bound11725707559_11725824000 CensusBounds32768At390860800.bound11725824000_11725946880 (by decide)
private theorem b793_797 : Nat.count Nat.Prime 11725946880≤Nat.count Nat.Prime 11725680061+11493 :=
  join_count_delta (a:=11725680061) (b:=11725707559) (c:=11725946880) (u:=1206) (v:=10287) (w:=11493) b793_795 b795_797 (by decide)
private theorem b790_797 : Nat.count Nat.Prime 11725946880≤Nat.count Nat.Prime 11725455360+21195 :=
  join_count_delta (a:=11725455360) (b:=11725680061) (c:=11725946880) (u:=9702) (v:=11493) (w:=21195) b790_793 b793_797 (by decide)
private theorem b783_797 : Nat.count Nat.Prime 11725946880≤Nat.count Nat.Prime 11725086720+37025 :=
  join_count_delta (a:=11725086720) (b:=11725455360) (c:=11725946880) (u:=15830) (v:=21195) (w:=37025) b783_790 b790_797 (by decide)
private theorem b770_797 : Nat.count Nat.Prime 11725946880≤Nat.count Nat.Prime 11724103680+79271 :=
  join_count_delta (a:=11724103680) (b:=11725086720) (c:=11725946880) (u:=42246) (v:=37025) (w:=79271) b770_783 b783_797 (by decide)
private theorem b744_797 : Nat.count Nat.Prime 11725946880≤Nat.count Nat.Prime 11722137600+164122 :=
  join_count_delta (a:=11722137600) (b:=11724103680) (c:=11725946880) (u:=84851) (v:=79271) (w:=164122) b744_770 b770_797 (by decide)
private theorem b798_800 : Nat.count Nat.Prime 11726092550≤Nat.count Nat.Prime 11725955050+5966 :=
  join_count_delta (a:=11725955050) (b:=11726069760) (c:=11726092550) (u:=4962) (v:=1004) (w:=5966) CensusBounds32768At390860800.bound11725955050_11726069760 CensusBounds32768At390860800.bound11726069760_11726092550 (by decide)
private theorem b797_800 : Nat.count Nat.Prime 11726092550≤Nat.count Nat.Prime 11725946880+6304 :=
  join_count_delta (a:=11725946880) (b:=11725955050) (c:=11726092550) (u:=338) (v:=5966) (w:=6304) CensusBounds32768At390860800.bound11725946880_11725955050 b798_800 (by decide)
private theorem b801_803 : Nat.count Nat.Prime 11726315520≤Nat.count Nat.Prime 11726175051+6070 :=
  join_count_delta (a:=11726175051) (b:=11726192640) (c:=11726315520) (u:=793) (v:=5277) (w:=6070) CensusBounds32768At390860800.bound11726175051_11726192640 CensusBounds32768At390860800.bound11726192640_11726315520 (by decide)
private theorem b800_803 : Nat.count Nat.Prime 11726315520≤Nat.count Nat.Prime 11726092550+9584 :=
  join_count_delta (a:=11726092550) (b:=11726175051) (c:=11726315520) (u:=3514) (v:=6070) (w:=9584) CensusBounds32768At390860800.bound11726092550_11726175051 b801_803 (by decide)
private theorem b797_803 : Nat.count Nat.Prime 11726315520≤Nat.count Nat.Prime 11725946880+15888 :=
  join_count_delta (a:=11725946880) (b:=11726092550) (c:=11726315520) (u:=6304) (v:=9584) (w:=15888) b797_800 b800_803 (by decide)
private theorem b804_806 : Nat.count Nat.Prime 11726561280≤Nat.count Nat.Prime 11726438400+5393 :=
  join_count_delta (a:=11726438400) (b:=11726505068) (c:=11726561280) (u:=2904) (v:=2489) (w:=5393) CensusBounds32768At390860800.bound11726438400_11726505068 CensusBounds32768At390860800.bound11726505068_11726561280 (by decide)
private theorem b803_806 : Nat.count Nat.Prime 11726561280≤Nat.count Nat.Prime 11726315520+10767 :=
  join_count_delta (a:=11726315520) (b:=11726438400) (c:=11726561280) (u:=5374) (v:=5393) (w:=10767) CensusBounds32768At390860800.bound11726315520_11726438400 b804_806 (by decide)
private theorem b806_808 : Nat.count Nat.Prime 11726670084≤Nat.count Nat.Prime 11726561280+4670 :=
  join_count_delta (a:=11726561280) (b:=11726587575) (c:=11726670084) (u:=1121) (v:=3549) (w:=4670) CensusBounds32768At390860800.bound11726561280_11726587575 CensusBounds32768At390860800.bound11726587575_11726670084 (by decide)
private theorem b808_810 : Nat.count Nat.Prime 11726752593≤Nat.count Nat.Prime 11726670084+3466 :=
  join_count_delta (a:=11726670084) (b:=11726684160) (c:=11726752593) (u:=584) (v:=2882) (w:=3466) CensusBounds32768At390860800.bound11726670084_11726684160 CensusBounds32768At390860800.bound11726684160_11726752593 (by decide)
private theorem b806_810 : Nat.count Nat.Prime 11726752593≤Nat.count Nat.Prime 11726561280+8136 :=
  join_count_delta (a:=11726561280) (b:=11726670084) (c:=11726752593) (u:=4670) (v:=3466) (w:=8136) b806_808 b808_810 (by decide)
private theorem b803_810 : Nat.count Nat.Prime 11726752593≤Nat.count Nat.Prime 11726315520+18903 :=
  join_count_delta (a:=11726315520) (b:=11726561280) (c:=11726752593) (u:=10767) (v:=8136) (w:=18903) b803_806 b806_810 (by decide)
private theorem b797_810 : Nat.count Nat.Prime 11726752593≤Nat.count Nat.Prime 11725946880+34791 :=
  join_count_delta (a:=11725946880) (b:=11726315520) (c:=11726752593) (u:=15888) (v:=18903) (w:=34791) b797_803 b803_810 (by decide)
private theorem b811_813 : Nat.count Nat.Prime 11726929920≤Nat.count Nat.Prime 11726780096+6435 :=
  join_count_delta (a:=11726780096) (b:=11726807040) (c:=11726929920) (u:=1156) (v:=5279) (w:=6435) CensusBounds32768At390860800.bound11726780096_11726807040 CensusBounds32768At390893568.bound11726807040_11726929920 (by decide)
private theorem b810_813 : Nat.count Nat.Prime 11726929920≤Nat.count Nat.Prime 11726752593+7615 :=
  join_count_delta (a:=11726752593) (b:=11726780096) (c:=11726929920) (u:=1180) (v:=6435) (w:=7615) CensusBounds32768At390860800.bound11726752593_11726780096 b811_813 (by decide)
private theorem b813_815 : Nat.count Nat.Prime 11727175680≤Nat.count Nat.Prime 11726929920+10552 :=
  join_count_delta (a:=11726929920) (b:=11727052800) (c:=11727175680) (u:=5324) (v:=5228) (w:=10552) CensusBounds32768At390893568.bound11726929920_11727052800 CensusBounds32768At390893568.bound11727052800_11727175680 (by decide)
private theorem b815_817 : Nat.count Nat.Prime 11727421440≤Nat.count Nat.Prime 11727175680+10496 :=
  join_count_delta (a:=11727175680) (b:=11727298560) (c:=11727421440) (u:=5197) (v:=5299) (w:=10496) CensusBounds32768At390893568.bound11727175680_11727298560 CensusBounds32768At390893568.bound11727298560_11727421440 (by decide)
private theorem b813_817 : Nat.count Nat.Prime 11727421440≤Nat.count Nat.Prime 11726929920+21048 :=
  join_count_delta (a:=11726929920) (b:=11727175680) (c:=11727421440) (u:=10552) (v:=10496) (w:=21048) b813_815 b815_817 (by decide)
private theorem b810_817 : Nat.count Nat.Prime 11727421440≤Nat.count Nat.Prime 11726752593+28663 :=
  join_count_delta (a:=11726752593) (b:=11726929920) (c:=11727421440) (u:=7615) (v:=21048) (w:=28663) b810_813 b813_817 (by decide)
private theorem b818_820 : Nat.count Nat.Prime 11727667200≤Nat.count Nat.Prime 11727544320+5335 :=
  join_count_delta (a:=11727544320) (b:=11727605259) (c:=11727667200) (u:=2618) (v:=2717) (w:=5335) CensusBounds32768At390893568.bound11727544320_11727605259 CensusBounds32768At390893568.bound11727605259_11727667200 (by decide)
private theorem b817_820 : Nat.count Nat.Prime 11727667200≤Nat.count Nat.Prime 11727421440+10632 :=
  join_count_delta (a:=11727421440) (b:=11727544320) (c:=11727667200) (u:=5297) (v:=5335) (w:=10632) CensusBounds32768At390893568.bound11727421440_11727544320 b818_820 (by decide)
private theorem b820_822 : Nat.count Nat.Prime 11727825322≤Nat.count Nat.Prime 11727667200+6851 :=
  join_count_delta (a:=11727667200) (b:=11727790080) (c:=11727825322) (u:=5314) (v:=1537) (w:=6851) CensusBounds32768At390893568.bound11727667200_11727790080 CensusBounds32768At390926336.bound11727790080_11727825322 (by decide)
private theorem b822_824 : Nat.count Nat.Prime 11727912960≤Nat.count Nat.Prime 11727825322+3802 :=
  join_count_delta (a:=11727825322) (b:=11727852830) (c:=11727912960) (u:=1185) (v:=2617) (w:=3802) CensusBounds32768At390926336.bound11727825322_11727852830 CensusBounds32768At390926336.bound11727852830_11727912960 (by decide)
private theorem b820_824 : Nat.count Nat.Prime 11727912960≤Nat.count Nat.Prime 11727667200+10653 :=
  join_count_delta (a:=11727667200) (b:=11727825322) (c:=11727912960) (u:=6851) (v:=3802) (w:=10653) b820_822 b822_824 (by decide)
private theorem b817_824 : Nat.count Nat.Prime 11727912960≤Nat.count Nat.Prime 11727421440+21285 :=
  join_count_delta (a:=11727421440) (b:=11727667200) (c:=11727912960) (u:=10632) (v:=10653) (w:=21285) b817_820 b820_824 (by decide)
private theorem b810_824 : Nat.count Nat.Prime 11727912960≤Nat.count Nat.Prime 11726752593+49948 :=
  join_count_delta (a:=11726752593) (b:=11727421440) (c:=11727912960) (u:=28663) (v:=21285) (w:=49948) b810_817 b817_824 (by decide)
private theorem b797_824 : Nat.count Nat.Prime 11727912960≤Nat.count Nat.Prime 11725946880+84739 :=
  join_count_delta (a:=11725946880) (b:=11726752593) (c:=11727912960) (u:=34791) (v:=49948) (w:=84739) b797_810 b810_824 (by decide)
private theorem b825_827 : Nat.count Nat.Prime 11728158720≤Nat.count Nat.Prime 11727990374+7328 :=
  join_count_delta (a:=11727990374) (b:=11728035840) (c:=11728158720) (u:=2017) (v:=5311) (w:=7328) CensusBounds32768At390926336.bound11727990374_11728035840 CensusBounds32768At390926336.bound11728035840_11728158720 (by decide)
private theorem b824_827 : Nat.count Nat.Prime 11728158720≤Nat.count Nat.Prime 11727912960+10643 :=
  join_count_delta (a:=11727912960) (b:=11727990374) (c:=11728158720) (u:=3315) (v:=7328) (w:=10643) CensusBounds32768At390926336.bound11727912960_11727990374 b825_827 (by decide)
private theorem b828_830 : Nat.count Nat.Prime 11728404480≤Nat.count Nat.Prime 11728265472+6066 :=
  join_count_delta (a:=11728265472) (b:=11728281600) (c:=11728404480) (u:=754) (v:=5312) (w:=6066) CensusBounds32768At390926336.bound11728265472_11728281600 CensusBounds32768At390926336.bound11728281600_11728404480 (by decide)
private theorem b827_830 : Nat.count Nat.Prime 11728404480≤Nat.count Nat.Prime 11728158720+10634 :=
  join_count_delta (a:=11728158720) (b:=11728265472) (c:=11728404480) (u:=4568) (v:=6066) (w:=10634) CensusBounds32768At390926336.bound11728158720_11728265472 b828_830 (by decide)
private theorem b824_830 : Nat.count Nat.Prime 11728404480≤Nat.count Nat.Prime 11727912960+21277 :=
  join_count_delta (a:=11727912960) (b:=11728158720) (c:=11728404480) (u:=10643) (v:=10634) (w:=21277) b824_827 b827_830 (by decide)
private theorem b831_833 : Nat.count Nat.Prime 11728595607≤Nat.count Nat.Prime 11728513071+3554 :=
  join_count_delta (a:=11728513071) (b:=11728527360) (c:=11728595607) (u:=614) (v:=2940) (w:=3554) CensusBounds32768At390926336.bound11728513071_11728527360 CensusBounds32768At390926336.bound11728527360_11728595607 (by decide)
private theorem b830_833 : Nat.count Nat.Prime 11728595607≤Nat.count Nat.Prime 11728404480+8199 :=
  join_count_delta (a:=11728404480) (b:=11728513071) (c:=11728595607) (u:=4645) (v:=3554) (w:=8199) CensusBounds32768At390926336.bound11728404480_11728513071 b831_833 (by decide)
private theorem b833_835 : Nat.count Nat.Prime 11728650631≤Nat.count Nat.Prime 11728595607+2415 :=
  join_count_delta (a:=11728595607) (b:=11728650240) (c:=11728650631) (u:=2397) (v:=18) (w:=2415) CensusBounds32768At390926336.bound11728595607_11728650240 CensusBounds32768At390926336.bound11728650240_11728650631 (by decide)
private theorem b835_837 : Nat.count Nat.Prime 11728896000≤Nat.count Nat.Prime 11728650631+10678 :=
  join_count_delta (a:=11728650631) (b:=11728773120) (c:=11728896000) (u:=5324) (v:=5354) (w:=10678) CensusBounds32768At390926336.bound11728650631_11728773120 CensusBounds32768At390959104.bound11728773120_11728896000 (by decide)
private theorem b833_837 : Nat.count Nat.Prime 11728896000≤Nat.count Nat.Prime 11728595607+13093 :=
  join_count_delta (a:=11728595607) (b:=11728650631) (c:=11728896000) (u:=2415) (v:=10678) (w:=13093) b833_835 b835_837 (by decide)
private theorem b830_837 : Nat.count Nat.Prime 11728896000≤Nat.count Nat.Prime 11728404480+21292 :=
  join_count_delta (a:=11728404480) (b:=11728595607) (c:=11728896000) (u:=8199) (v:=13093) (w:=21292) b830_833 b833_837 (by decide)
private theorem b824_837 : Nat.count Nat.Prime 11728896000≤Nat.count Nat.Prime 11727912960+42569 :=
  join_count_delta (a:=11727912960) (b:=11728404480) (c:=11728896000) (u:=21277) (v:=21292) (w:=42569) b824_830 b830_837 (by decide)
private theorem b838_840 : Nat.count Nat.Prime 11729063329≤Nat.count Nat.Prime 11728980787+3584 :=
  join_count_delta (a:=11728980787) (b:=11729018880) (c:=11729063329) (u:=1622) (v:=1962) (w:=3584) CensusBounds32768At390959104.bound11728980787_11729018880 CensusBounds32768At390959104.bound11729018880_11729063329 (by decide)
private theorem b837_840 : Nat.count Nat.Prime 11729063329≤Nat.count Nat.Prime 11728896000+7262 :=
  join_count_delta (a:=11728896000) (b:=11728980787) (c:=11729063329) (u:=3678) (v:=3584) (w:=7262) CensusBounds32768At390959104.bound11728896000_11728980787 b838_840 (by decide)
private theorem b840_842 : Nat.count Nat.Prime 11729141760≤Nat.count Nat.Prime 11729063329+3348 :=
  join_count_delta (a:=11729063329) (b:=11729090843) (c:=11729141760) (u:=1179) (v:=2169) (w:=3348) CensusBounds32768At390959104.bound11729063329_11729090843 CensusBounds32768At390959104.bound11729090843_11729141760 (by decide)
private theorem b842_844 : Nat.count Nat.Prime 11729264640≤Nat.count Nat.Prime 11729141760+5268 :=
  join_count_delta (a:=11729141760) (b:=11729255932) (c:=11729264640) (u:=4894) (v:=374) (w:=5268) CensusBounds32768At390959104.bound11729141760_11729255932 CensusBounds32768At390959104.bound11729255932_11729264640 (by decide)
private theorem b840_844 : Nat.count Nat.Prime 11729264640≤Nat.count Nat.Prime 11729063329+8616 :=
  join_count_delta (a:=11729063329) (b:=11729141760) (c:=11729264640) (u:=3348) (v:=5268) (w:=8616) b840_842 b842_844 (by decide)
private theorem b837_844 : Nat.count Nat.Prime 11729264640≤Nat.count Nat.Prime 11728896000+15878 :=
  join_count_delta (a:=11728896000) (b:=11729063329) (c:=11729264640) (u:=7262) (v:=8616) (w:=15878) b837_840 b840_844 (by decide)
private theorem b845_847 : Nat.count Nat.Prime 11729393509≤Nat.count Nat.Prime 11729338478+2403 :=
  join_count_delta (a:=11729338478) (b:=11729387520) (c:=11729393509) (u:=2148) (v:=255) (w:=2403) CensusBounds32768At390959104.bound11729338478_11729387520 CensusBounds32768At390959104.bound11729387520_11729393509 (by decide)
private theorem b844_847 : Nat.count Nat.Prime 11729393509≤Nat.count Nat.Prime 11729264640+5683 :=
  join_count_delta (a:=11729264640) (b:=11729338478) (c:=11729393509) (u:=3280) (v:=2403) (w:=5683) CensusBounds32768At390959104.bound11729264640_11729338478 b845_847 (by decide)
private theorem b847_849 : Nat.count Nat.Prime 11729510400≤Nat.count Nat.Prime 11729393509+5012 :=
  join_count_delta (a:=11729393509) (b:=11729421025) (c:=11729510400) (u:=1128) (v:=3884) (w:=5012) CensusBounds32768At390959104.bound11729393509_11729421025 CensusBounds32768At390959104.bound11729421025_11729510400 (by decide)
private theorem b849_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11729510400+10618 :=
  join_count_delta (a:=11729510400) (b:=11729633280) (c:=11729756160) (u:=5266) (v:=5352) (w:=10618) CensusBounds32768At390959104.bound11729510400_11729633280 CensusBounds32768At390959104.bound11729633280_11729756160 (by decide)
private theorem b847_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11729393509+15630 :=
  join_count_delta (a:=11729393509) (b:=11729510400) (c:=11729756160) (u:=5012) (v:=10618) (w:=15630) b847_849 b849_851 (by decide)
private theorem b844_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11729264640+21313 :=
  join_count_delta (a:=11729264640) (b:=11729393509) (c:=11729756160) (u:=5683) (v:=15630) (w:=21313) b844_847 b847_851 (by decide)
private theorem b837_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11728896000+37191 :=
  join_count_delta (a:=11728896000) (b:=11729264640) (c:=11729756160) (u:=15878) (v:=21313) (w:=37191) b837_844 b844_851 (by decide)
private theorem b824_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11727912960+79760 :=
  join_count_delta (a:=11727912960) (b:=11728896000) (c:=11729756160) (u:=42569) (v:=37191) (w:=79760) b824_837 b837_851 (by decide)
private theorem b797_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11725946880+164499 :=
  join_count_delta (a:=11725946880) (b:=11727912960) (c:=11729756160) (u:=84739) (v:=79760) (w:=164499) b797_824 b824_851 (by decide)
private theorem b744_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11722137600+328621 :=
  join_count_delta (a:=11722137600) (b:=11725946880) (c:=11729756160) (u:=164122) (v:=164499) (w:=328621) b744_797 b797_851 (by decide)
private theorem b638_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11713658880+694084 :=
  join_count_delta (a:=11713658880) (b:=11722137600) (c:=11729756160) (u:=365463) (v:=328621) (w:=694084) b638_744 b744_851 (by decide)
private theorem b425_851 : Nat.count Nat.Prime 11729756160≤Nat.count Nat.Prime 11697561600+1388079 :=
  join_count_delta (a:=11697561600) (b:=11713658880) (c:=11729756160) (u:=693995) (v:=694084) (w:=1388079) b425_638 b638_851 (by decide)
private theorem c425 : Nat.count Nat.Prime 11697561600=528519079 :=
  midpoint_count (a:=11666841600) (b:=11697561600) (c:=11729756160) (lo:=527192998) (mid:=528519079) (hi:=529907158) (u:=1326081) (v:=1388079) b0_425 b425_851 c0 c851 (by decide) (by decide)
private theorem c212 : Nat.count Nat.Prime 11681955840=527845103 :=
  midpoint_count (a:=11666841600) (b:=11681955840) (c:=11697561600) (lo:=527192998) (mid:=527845103) (hi:=528519079) (u:=652105) (v:=673976) b0_212 b212_425 c0 c425 (by decide) (by decide)
private theorem c106 : Nat.count Nat.Prime 11674460160=527521973 :=
  midpoint_count (a:=11666841600) (b:=11674460160) (c:=11681955840) (lo:=527192998) (mid:=527521973) (hi:=527845103) (u:=328975) (v:=323130) b0_106 b106_212 c0 c212 (by decide) (by decide)
private theorem c53 : Nat.count Nat.Prime 11670613280=527355862 :=
  midpoint_count (a:=11666841600) (b:=11670613280) (c:=11674460160) (lo:=527192998) (mid:=527355862) (hi:=527521973) (u:=162864) (v:=166111) b0_53 b53_106 c0 c106 (by decide) (by decide)
private theorem c26 : Nat.count Nat.Prime 11668561920=527267446 :=
  midpoint_count (a:=11666841600) (b:=11668561920) (c:=11670613280) (lo:=527192998) (mid:=527267446) (hi:=527355862) (u:=74448) (v:=88416) b0_26 b26_53 c0 c53 (by decide) (by decide)
private theorem c13 : Nat.count Nat.Prime 11667824640=527235466 :=
  midpoint_count (a:=11666841600) (b:=11667824640) (c:=11668561920) (lo:=527192998) (mid:=527235466) (hi:=527267446) (u:=42468) (v:=31980) b0_13 b13_26 c0 c26 (by decide) (by decide)
private theorem c6 : Nat.count Nat.Prime 11667333120=527214262 :=
  midpoint_count (a:=11666841600) (b:=11667333120) (c:=11667824640) (lo:=527192998) (mid:=527214262) (hi:=527235466) (u:=21264) (v:=21204) b0_6 b6_13 c0 c13 (by decide) (by decide)
private theorem c3 : Nat.count Nat.Prime 11667154743=527206549 :=
  midpoint_count (a:=11666841600) (b:=11667154743) (c:=11667333120) (lo:=527192998) (mid:=527206549) (hi:=527214262) (u:=13551) (v:=7713) b0_3 b3_6 c0 c6 (by decide) (by decide)
private theorem c4 : Nat.count Nat.Prime 11667210240=527208962 :=
  midpoint_count (a:=11667154743) (b:=11667210240) (c:=11667333120) (lo:=527206549) (mid:=527208962) (hi:=527214262) (u:=2413) (v:=5300) CensusBounds32768At388894720.bound11667154743_11667210240 b4_6 c3 c6 (by decide) (by decide)
private theorem c5 : Nat.count Nat.Prime 11667263642=527211259 :=
  midpoint_count (a:=11667210240) (b:=11667263642) (c:=11667333120) (lo:=527208962) (mid:=527211259) (hi:=527214262) (u:=2297) (v:=3003) CensusBounds32768At388894720.bound11667210240_11667263642 CensusBounds32768At388894720.bound11667263642_11667333120 c4 c6 (by decide) (by decide)
private theorem c9 : Nat.count Nat.Prime 11667508672=527221794 :=
  midpoint_count (a:=11667333120) (b:=11667508672) (c:=11667824640) (lo:=527214262) (mid:=527221794) (hi:=527235466) (u:=7532) (v:=13672) b6_9 b9_13 c6 c13 (by decide) (by decide)
private theorem c7 : Nat.count Nat.Prime 11667456000=527219540 :=
  midpoint_count (a:=11667333120) (b:=11667456000) (c:=11667508672) (lo:=527214262) (mid:=527219540) (hi:=527221794) (u:=5278) (v:=2254) CensusBounds32768At388894720.bound11667333120_11667456000 b7_9 c6 c9 (by decide) (by decide)
private theorem c8 : Nat.count Nat.Prime 11667481446=527220654 :=
  midpoint_count (a:=11667456000) (b:=11667481446) (c:=11667508672) (lo:=527219540) (mid:=527220654) (hi:=527221794) (u:=1114) (v:=1140) CensusBounds32768At388894720.bound11667456000_11667481446 CensusBounds32768At388894720.bound11667481446_11667508672 c7 c9 (by decide) (by decide)
private theorem c11 : Nat.count Nat.Prime 11667672032=527228828 :=
  midpoint_count (a:=11667508672) (b:=11667672032) (c:=11667824640) (lo:=527221794) (mid:=527228828) (hi:=527235466) (u:=7034) (v:=6638) b9_11 b11_13 c9 c13 (by decide) (by decide)
private theorem c19 : Nat.count Nat.Prime 11668193280=527251503 :=
  midpoint_count (a:=11667824640) (b:=11668193280) (c:=11668561920) (lo:=527235466) (mid:=527251503) (hi:=527267446) (u:=16037) (v:=15943) b13_19 b19_26 c13 c26 (by decide) (by decide)
private theorem c16 : Nat.count Nat.Prime 11667971535=527241813 :=
  midpoint_count (a:=11667824640) (b:=11667971535) (c:=11668193280) (lo:=527235466) (mid:=527241813) (hi:=527251503) (u:=6347) (v:=9690) b13_16 b16_19 c13 c19 (by decide) (by decide)
private theorem c14 : Nat.count Nat.Prime 11667889851=527238277 :=
  midpoint_count (a:=11667824640) (b:=11667889851) (c:=11667971535) (lo:=527235466) (mid:=527238277) (hi:=527241813) (u:=2811) (v:=3536) CensusBounds32768At388927488.bound11667824640_11667889851 b14_16 c13 c16 (by decide) (by decide)
private theorem c17 : Nat.count Nat.Prime 11668070400=527246162 :=
  midpoint_count (a:=11667971535) (b:=11668070400) (c:=11668193280) (lo:=527241813) (mid:=527246162) (hi:=527251503) (u:=4349) (v:=5341) CensusBounds32768At388927488.bound11667971535_11668070400 b17_19 c16 c19 (by decide) (by decide)
private theorem c18 : Nat.count Nat.Prime 11668080450=527246586 :=
  midpoint_count (a:=11668070400) (b:=11668080450) (c:=11668193280) (lo:=527246162) (mid:=527246586) (hi:=527251503) (u:=424) (v:=4917) CensusBounds32768At388927488.bound11668070400_11668080450 CensusBounds32768At388927488.bound11668080450_11668193280 c17 c19 (by decide) (by decide)
private theorem c22 : Nat.count Nat.Prime 11668316160=527256783 :=
  midpoint_count (a:=11668193280) (b:=11668316160) (c:=11668561920) (lo:=527251503) (mid:=527256783) (hi:=527267446) (u:=5280) (v:=10663) b19_22 b22_26 c19 c26 (by decide) (by decide)
private theorem c20 : Nat.count Nat.Prime 11668216595=527252538 :=
  midpoint_count (a:=11668193280) (b:=11668216595) (c:=11668316160) (lo:=527251503) (mid:=527252538) (hi:=527256783) (u:=1035) (v:=4245) CensusBounds32768At388927488.bound11668193280_11668216595 b20_22 c19 c22 (by decide) (by decide)
private theorem c21 : Nat.count Nat.Prime 11668243825=527253707 :=
  midpoint_count (a:=11668216595) (b:=11668243825) (c:=11668316160) (lo:=527252538) (mid:=527253707) (hi:=527256783) (u:=1169) (v:=3076) CensusBounds32768At388927488.bound11668216595_11668243825 CensusBounds32768At388927488.bound11668243825_11668316160 c20 c22 (by decide) (by decide)
private theorem c24 : Nat.count Nat.Prime 11668461666=527263058 :=
  midpoint_count (a:=11668316160) (b:=11668461666) (c:=11668561920) (lo:=527256783) (mid:=527263058) (hi:=527267446) (u:=6275) (v:=4388) b22_24 b24_26 c22 c26 (by decide) (by decide)
private theorem c25 : Nat.count Nat.Prime 11668488896=527264281 :=
  midpoint_count (a:=11668461666) (b:=11668488896) (c:=11668561920) (lo:=527263058) (mid:=527264281) (hi:=527267446) (u:=1223) (v:=3165) CensusBounds32768At388927488.bound11668461666_11668488896 CensusBounds32768At388927488.bound11668488896_11668561920 c24 c26 (by decide) (by decide)
private theorem c39 : Nat.count Nat.Prime 11669544960=527309753 :=
  midpoint_count (a:=11668561920) (b:=11669544960) (c:=11670613280) (lo:=527267446) (mid:=527309753) (hi:=527355862) (u:=42307) (v:=46109) b26_39 b39_53 c26 c53 (by decide) (by decide)
private theorem c32 : Nat.count Nat.Prime 11669053440=527288522 :=
  midpoint_count (a:=11668561920) (b:=11669053440) (c:=11669544960) (lo:=527267446) (mid:=527288522) (hi:=527309753) (u:=21076) (v:=21231) b26_32 b32_39 c26 c39 (by decide) (by decide)
private theorem c29 : Nat.count Nat.Prime 11668807680=527278049 :=
  midpoint_count (a:=11668561920) (b:=11668807680) (c:=11669053440) (lo:=527267446) (mid:=527278049) (hi:=527288522) (u:=10603) (v:=10473) b26_29 b29_32 c26 c32 (by decide) (by decide)
private theorem c27 : Nat.count Nat.Prime 11668684800=527272761 :=
  midpoint_count (a:=11668561920) (b:=11668684800) (c:=11668807680) (lo:=527267446) (mid:=527272761) (hi:=527278049) (u:=5315) (v:=5288) CensusBounds32768At388927488.bound11668561920_11668684800 b27_29 c26 c29 (by decide) (by decide)
private theorem c28 : Nat.count Nat.Prime 11668706746=527273693 :=
  midpoint_count (a:=11668684800) (b:=11668706746) (c:=11668807680) (lo:=527272761) (mid:=527273693) (hi:=527278049) (u:=932) (v:=4356) CensusBounds32768At388927488.bound11668684800_11668706746 CensusBounds32768At388927488.bound11668706746_11668807680 c27 c29 (by decide) (by decide)
private theorem c30 : Nat.count Nat.Prime 11668930560=527283290 :=
  midpoint_count (a:=11668807680) (b:=11668930560) (c:=11669053440) (lo:=527278049) (mid:=527283290) (hi:=527288522) (u:=5241) (v:=5232) CensusBounds32768At388960256.bound11668807680_11668930560 b30_32 c29 c32 (by decide) (by decide)
private theorem c31 : Nat.count Nat.Prime 11669033536=527287703 :=
  midpoint_count (a:=11668930560) (b:=11669033536) (c:=11669053440) (lo:=527283290) (mid:=527287703) (hi:=527288522) (u:=4413) (v:=819) CensusBounds32768At388960256.bound11668930560_11669033536 CensusBounds32768At388960256.bound11669033536_11669053440 c30 c32 (by decide) (by decide)
private theorem c35 : Nat.count Nat.Prime 11669305875=527299444 :=
  midpoint_count (a:=11669053440) (b:=11669305875) (c:=11669544960) (lo:=527288522) (mid:=527299444) (hi:=527309753) (u:=10922) (v:=10309) b32_35 b35_39 c32 c39 (by decide) (by decide)
private theorem c37 : Nat.count Nat.Prime 11669422080=527304477 :=
  midpoint_count (a:=11669305875) (b:=11669422080) (c:=11669544960) (lo:=527299444) (mid:=527304477) (hi:=527309753) (u:=5033) (v:=5276) b35_37 b37_39 c35 c39 (by decide) (by decide)
private theorem c36 : Nat.count Nat.Prime 11669387579=527302966 :=
  midpoint_count (a:=11669305875) (b:=11669387579) (c:=11669422080) (lo:=527299444) (mid:=527302966) (hi:=527304477) (u:=3522) (v:=1511) CensusBounds32768At388960256.bound11669305875_11669387579 CensusBounds32768At388960256.bound11669387579_11669422080 c35 c37 (by decide) (by decide)
private theorem c38 : Nat.count Nat.Prime 11669442049=527305320 :=
  midpoint_count (a:=11669422080) (b:=11669442049) (c:=11669544960) (lo:=527304477) (mid:=527305320) (hi:=527309753) (u:=843) (v:=4433) CensusBounds32768At388960256.bound11669422080_11669442049 CensusBounds32768At388960256.bound11669442049_11669544960 c37 c39 (by decide) (by decide)
private theorem c46 : Nat.count Nat.Prime 11669959541=527327567 :=
  midpoint_count (a:=11669544960) (b:=11669959541) (c:=11670613280) (lo:=527309753) (mid:=527327567) (hi:=527355862) (u:=17814) (v:=28295) b39_46 b46_53 c39 c53 (by decide) (by decide)
private theorem c42 : Nat.count Nat.Prime 11669790720=527320259 :=
  midpoint_count (a:=11669544960) (b:=11669790720) (c:=11669959541) (lo:=527309753) (mid:=527320259) (hi:=527327567) (u:=10506) (v:=7308) b39_42 b42_46 c39 c46 (by decide) (by decide)
private theorem c40 : Nat.count Nat.Prime 11669605463=527312352 :=
  midpoint_count (a:=11669544960) (b:=11669605463) (c:=11669790720) (lo:=527309753) (mid:=527312352) (hi:=527320259) (u:=2599) (v:=7907) CensusBounds32768At388960256.bound11669544960_11669605463 b40_42 c39 c42 (by decide) (by decide)
private theorem c44 : Nat.count Nat.Prime 11669913600=527325579 :=
  midpoint_count (a:=11669790720) (b:=11669913600) (c:=11669959541) (lo:=527320259) (mid:=527325579) (hi:=527327567) (u:=5320) (v:=1988) b42_44 b44_46 c42 c46 (by decide) (by decide)
private theorem c43 : Nat.count Nat.Prime 11669850591=527322861 :=
  midpoint_count (a:=11669790720) (b:=11669850591) (c:=11669913600) (lo:=527320259) (mid:=527322861) (hi:=527325579) (u:=2602) (v:=2718) CensusBounds32768At388993024.bound11669790720_11669850591 CensusBounds32768At388993024.bound11669850591_11669913600 c42 c44 (by decide) (by decide)
private theorem c45 : Nat.count Nat.Prime 11669932303=527326389 :=
  midpoint_count (a:=11669913600) (b:=11669932303) (c:=11669959541) (lo:=527325579) (mid:=527326389) (hi:=527327567) (u:=810) (v:=1178) CensusBounds32768At388993024.bound11669913600_11669932303 CensusBounds32768At388993024.bound11669932303_11669959541 c44 c46 (by decide) (by decide)
private theorem c49 : Nat.count Nat.Prime 11670159360=527336243 :=
  midpoint_count (a:=11669959541) (b:=11670159360) (c:=11670613280) (lo:=527327567) (mid:=527336243) (hi:=527355862) (u:=8676) (v:=19619) b46_49 b49_53 c46 c53 (by decide) (by decide)
private theorem c47 : Nat.count Nat.Prime 11670014016=527329952 :=
  midpoint_count (a:=11669959541) (b:=11670014016) (c:=11670159360) (lo:=527327567) (mid:=527329952) (hi:=527336243) (u:=2385) (v:=6291) CensusBounds32768At388993024.bound11669959541_11670014016 b47_49 c46 c49 (by decide) (by decide)
private theorem c79 : Nat.count Nat.Prime 11672411439=527433494 :=
  midpoint_count (a:=11670613280) (b:=11672411439) (c:=11674460160) (lo:=527355862) (mid:=527433494) (hi:=527521973) (u:=77632) (v:=88479) b53_79 b79_106 c53 c106 (by decide) (by decide)
private theorem c66 : Nat.count Nat.Prime 11671388160=527389228 :=
  midpoint_count (a:=11670613280) (b:=11671388160) (c:=11672411439) (lo:=527355862) (mid:=527389228) (hi:=527433494) (u:=33366) (v:=44266) b53_66 b66_79 c53 c79 (by decide) (by decide)
private theorem c59 : Nat.count Nat.Prime 11670912934=527368740 :=
  midpoint_count (a:=11670613280) (b:=11670912934) (c:=11671388160) (lo:=527355862) (mid:=527368740) (hi:=527389228) (u:=12878) (v:=20488) b53_59 b59_66 c53 c66 (by decide) (by decide)
private theorem c56 : Nat.count Nat.Prime 11670773760=527362738 :=
  midpoint_count (a:=11670613280) (b:=11670773760) (c:=11670912934) (lo:=527355862) (mid:=527362738) (hi:=527368740) (u:=6876) (v:=6002) b53_56 b56_59 c53 c59 (by decide) (by decide)
private theorem c54 : Nat.count Nat.Prime 11670650880=527357493 :=
  midpoint_count (a:=11670613280) (b:=11670650880) (c:=11670773760) (lo:=527355862) (mid:=527357493) (hi:=527362738) (u:=1631) (v:=5245) CensusBounds32768At388993024.bound11670613280_11670650880 b54_56 c53 c56 (by decide) (by decide)
private theorem c55 : Nat.count Nat.Prime 11670695002=527359398 :=
  midpoint_count (a:=11670650880) (b:=11670695002) (c:=11670773760) (lo:=527357493) (mid:=527359398) (hi:=527362738) (u:=1905) (v:=3340) CensusBounds32768At388993024.bound11670650880_11670695002 CensusBounds32768At388993024.bound11670695002_11670773760 c54 c56 (by decide) (by decide)
private theorem c57 : Nat.count Nat.Prime 11670776726=527362865 :=
  midpoint_count (a:=11670773760) (b:=11670776726) (c:=11670912934) (lo:=527362738) (mid:=527362865) (hi:=527368740) (u:=127) (v:=5875) CensusBounds32768At389025792.bound11670773760_11670776726 b57_59 c56 c59 (by decide) (by decide)
private theorem c62 : Nat.count Nat.Prime 11671158118=527379332 :=
  midpoint_count (a:=11670912934) (b:=11671158118) (c:=11671388160) (lo:=527368740) (mid:=527379332) (hi:=527389228) (u:=10592) (v:=9896) b59_62 b62_66 c59 c66 (by decide) (by decide)
private theorem c64 : Nat.count Nat.Prime 11671265280=527383978 :=
  midpoint_count (a:=11671158118) (b:=11671265280) (c:=11671388160) (lo:=527379332) (mid:=527383978) (hi:=527389228) (u:=4646) (v:=5250) b62_64 b64_66 c62 c66 (by decide) (by decide)
private theorem c63 : Nat.count Nat.Prime 11671185361=527380544 :=
  midpoint_count (a:=11671158118) (b:=11671185361) (c:=11671265280) (lo:=527379332) (mid:=527380544) (hi:=527383978) (u:=1212) (v:=3434) CensusBounds32768At389025792.bound11671158118_11671185361 CensusBounds32768At389025792.bound11671185361_11671265280 c62 c64 (by decide) (by decide)
private theorem c65 : Nat.count Nat.Prime 11671348823=527387555 :=
  midpoint_count (a:=11671265280) (b:=11671348823) (c:=11671388160) (lo:=527383978) (mid:=527387555) (hi:=527389228) (u:=3577) (v:=1673) CensusBounds32768At389025792.bound11671265280_11671348823 CensusBounds32768At389025792.bound11671348823_11671388160 c64 c66 (by decide) (by decide)
private theorem c72 : Nat.count Nat.Prime 11671879680=527410454 :=
  midpoint_count (a:=11671388160) (b:=11671879680) (c:=11672411439) (lo:=527389228) (mid:=527410454) (hi:=527433494) (u:=21226) (v:=23040) b66_72 b72_79 c66 c79 (by decide) (by decide)
private theorem c69 : Nat.count Nat.Prime 11671512290=527394542 :=
  midpoint_count (a:=11671388160) (b:=11671512290) (c:=11671879680) (lo:=527389228) (mid:=527394542) (hi:=527410454) (u:=5314) (v:=15912) b66_69 b69_72 c66 c72 (by decide) (by decide)
private theorem c67 : Nat.count Nat.Prime 11671485045=527393367 :=
  midpoint_count (a:=11671388160) (b:=11671485045) (c:=11671512290) (lo:=527389228) (mid:=527393367) (hi:=527394542) (u:=4139) (v:=1175) CensusBounds32768At389025792.bound11671388160_11671485045 b67_69 c66 c69 (by decide) (by decide)
private theorem c75 : Nat.count Nat.Prime 11672125440=527421113 :=
  midpoint_count (a:=11671879680) (b:=11672125440) (c:=11672411439) (lo:=527410454) (mid:=527421113) (hi:=527433494) (u:=10659) (v:=12381) b72_75 b75_79 c72 c79 (by decide) (by decide)
private theorem c73 : Nat.count Nat.Prime 11671893730=527411066 :=
  midpoint_count (a:=11671879680) (b:=11671893730) (c:=11672125440) (lo:=527410454) (mid:=527411066) (hi:=527421113) (u:=612) (v:=10047) CensusBounds32768At389058560.bound11671879680_11671893730 b73_75 c72 c75 (by decide) (by decide)
private theorem c77 : Nat.count Nat.Prime 11672248320=527426388 :=
  midpoint_count (a:=11672125440) (b:=11672248320) (c:=11672411439) (lo:=527421113) (mid:=527426388) (hi:=527433494) (u:=5275) (v:=7106) b75_77 b77_79 c75 c79 (by decide) (by decide)
private theorem c76 : Nat.count Nat.Prime 11672247947=527426372 :=
  midpoint_count (a:=11672125440) (b:=11672247947) (c:=11672248320) (lo:=527421113) (mid:=527426372) (hi:=527426388) (u:=5259) (v:=16) CensusBounds32768At389058560.bound11672125440_11672247947 CensusBounds32768At389058560.bound11672247947_11672248320 c75 c77 (by decide) (by decide)
private theorem c92 : Nat.count Nat.Prime 11673231360=527468845 :=
  midpoint_count (a:=11672411439) (b:=11673231360) (c:=11674460160) (lo:=527433494) (mid:=527468845) (hi:=527521973) (u:=35351) (v:=53128) b79_92 b92_106 c79 c106 (by decide) (by decide)
private theorem c85 : Nat.count Nat.Prime 11672711186=527446373 :=
  midpoint_count (a:=11672411439) (b:=11672711186) (c:=11673231360) (lo:=527433494) (mid:=527446373) (hi:=527468845) (u:=12879) (v:=22472) b79_85 b85_92 c79 c92 (by decide) (by decide)
private theorem c82 : Nat.count Nat.Prime 11672547686=527439337 :=
  midpoint_count (a:=11672411439) (b:=11672547686) (c:=11672711186) (lo:=527433494) (mid:=527439337) (hi:=527446373) (u:=5843) (v:=7036) b79_82 b82_85 c79 c85 (by decide) (by decide)
private theorem c80 : Nat.count Nat.Prime 11672465937=527435853 :=
  midpoint_count (a:=11672411439) (b:=11672465937) (c:=11672547686) (lo:=527433494) (mid:=527435853) (hi:=527439337) (u:=2359) (v:=3484) CensusBounds32768At389058560.bound11672411439_11672465937 b80_82 c79 c82 (by decide) (by decide)
private theorem c83 : Nat.count Nat.Prime 11672616960=527442317 :=
  midpoint_count (a:=11672547686) (b:=11672616960) (c:=11672711186) (lo:=527439337) (mid:=527442317) (hi:=527446373) (u:=2980) (v:=4056) CensusBounds32768At389058560.bound11672547686_11672616960 b83_85 c82 c85 (by decide) (by decide)
private theorem c84 : Nat.count Nat.Prime 11672656685=527444032 :=
  midpoint_count (a:=11672616960) (b:=11672656685) (c:=11672711186) (lo:=527442317) (mid:=527444032) (hi:=527446373) (u:=1715) (v:=2341) CensusBounds32768At389058560.bound11672616960_11672656685 CensusBounds32768At389058560.bound11672656685_11672711186 c83 c85 (by decide) (by decide)
private theorem c88 : Nat.count Nat.Prime 11672792938=527449942 :=
  midpoint_count (a:=11672711186) (b:=11672792938) (c:=11673231360) (lo:=527446373) (mid:=527449942) (hi:=527468845) (u:=3569) (v:=18903) b85_88 b88_92 c85 c92 (by decide) (by decide)
private theorem c86 : Nat.count Nat.Prime 11672738437=527447561 :=
  midpoint_count (a:=11672711186) (b:=11672738437) (c:=11672792938) (lo:=527446373) (mid:=527447561) (hi:=527449942) (u:=1188) (v:=2381) CensusBounds32768At389058560.bound11672711186_11672738437 b86_88 c85 c88 (by decide) (by decide)
private theorem c99 : Nat.count Nat.Prime 11673722880=527490172 :=
  midpoint_count (a:=11673231360) (b:=11673722880) (c:=11674460160) (lo:=527468845) (mid:=527490172) (hi:=527521973) (u:=21327) (v:=31801) b92_99 b99_106 c92 c106 (by decide) (by decide)
private theorem c95 : Nat.count Nat.Prime 11673477120=527479545 :=
  midpoint_count (a:=11673231360) (b:=11673477120) (c:=11673722880) (lo:=527468845) (mid:=527479545) (hi:=527490172) (u:=10700) (v:=10627) b92_95 b95_99 c92 c99 (by decide) (by decide)
private theorem c93 : Nat.count Nat.Prime 11673354240=527474249 :=
  midpoint_count (a:=11673231360) (b:=11673354240) (c:=11673477120) (lo:=527468845) (mid:=527474249) (hi:=527479545) (u:=5404) (v:=5296) CensusBounds32768At389091328.bound11673231360_11673354240 b93_95 c92 c95 (by decide) (by decide)
private theorem c94 : Nat.count Nat.Prime 11673392487=527475906 :=
  midpoint_count (a:=11673354240) (b:=11673392487) (c:=11673477120) (lo:=527474249) (mid:=527475906) (hi:=527479545) (u:=1657) (v:=3639) CensusBounds32768At389091328.bound11673354240_11673392487 CensusBounds32768At389091328.bound11673392487_11673477120 c93 c95 (by decide) (by decide)
private theorem c97 : Nat.count Nat.Prime 11673600000=527484850 :=
  midpoint_count (a:=11673477120) (b:=11673600000) (c:=11673722880) (lo:=527479545) (mid:=527484850) (hi:=527490172) (u:=5305) (v:=5322) b95_97 b97_99 c95 c99 (by decide) (by decide)
private theorem c96 : Nat.count Nat.Prime 11673556011=527482964 :=
  midpoint_count (a:=11673477120) (b:=11673556011) (c:=11673600000) (lo:=527479545) (mid:=527482964) (hi:=527484850) (u:=3419) (v:=1886) CensusBounds32768At389091328.bound11673477120_11673556011 CensusBounds32768At389091328.bound11673556011_11673600000 c95 c97 (by decide) (by decide)
private theorem c98 : Nat.count Nat.Prime 11673692284=527488814 :=
  midpoint_count (a:=11673600000) (b:=11673692284) (c:=11673722880) (lo:=527484850) (mid:=527488814) (hi:=527490172) (u:=3964) (v:=1358) CensusBounds32768At389091328.bound11673600000_11673692284 CensusBounds32768At389091328.bound11673692284_11673722880 c97 c99 (by decide) (by decide)
private theorem c102 : Nat.count Nat.Prime 11674091520=527506100 :=
  midpoint_count (a:=11673722880) (b:=11674091520) (c:=11674460160) (lo:=527490172) (mid:=527506100) (hi:=527521973) (u:=15928) (v:=15873) b99_102 b102_106 c99 c106 (by decide) (by decide)
private theorem c104 : Nat.count Nat.Prime 11674337280=527516660 :=
  midpoint_count (a:=11674091520) (b:=11674337280) (c:=11674460160) (lo:=527506100) (mid:=527516660) (hi:=527521973) (u:=10560) (v:=5313) b102_104 b104_106 c102 c106 (by decide) (by decide)
private theorem c105 : Nat.count Nat.Prime 11674455475=527521791 :=
  midpoint_count (a:=11674337280) (b:=11674455475) (c:=11674460160) (lo:=527516660) (mid:=527521791) (hi:=527521973) (u:=5131) (v:=182) CensusBounds32768At389124096.bound11674337280_11674455475 CensusBounds32768At389124096.bound11674455475_11674460160 c104 c106 (by decide) (by decide)
private theorem c159 : Nat.count Nat.Prime 11678136544=527680411 :=
  midpoint_count (a:=11674460160) (b:=11678136544) (c:=11681955840) (lo:=527521973) (mid:=527680411) (hi:=527845103) (u:=158438) (v:=164692) b106_159 b159_212 c106 c212 (by decide) (by decide)
private theorem c132 : Nat.count Nat.Prime 11676227551=527598101 :=
  midpoint_count (a:=11674460160) (b:=11676227551) (c:=11678136544) (lo:=527521973) (mid:=527598101) (hi:=527680411) (u:=76128) (v:=82310) b106_132 b132_159 c106 c159 (by decide) (by decide)
private theorem c119 : Nat.count Nat.Prime 11675320320=527558931 :=
  midpoint_count (a:=11674460160) (b:=11675320320) (c:=11676227551) (lo:=527521973) (mid:=527558931) (hi:=527598101) (u:=36958) (v:=39170) b106_119 b119_132 c106 c132 (by decide) (by decide)
private theorem c112 : Nat.count Nat.Prime 11674782587=527535830 :=
  midpoint_count (a:=11674460160) (b:=11674782587) (c:=11675320320) (lo:=527521973) (mid:=527535830) (hi:=527558931) (u:=13857) (v:=23101) b106_112 b112_119 c106 c119 (by decide) (by decide)
private theorem c109 : Nat.count Nat.Prime 11674700807=527532406 :=
  midpoint_count (a:=11674460160) (b:=11674700807) (c:=11674782587) (lo:=527521973) (mid:=527532406) (hi:=527535830) (u:=10433) (v:=3424) b106_109 b109_112 c106 c112 (by decide) (by decide)
private theorem c107 : Nat.count Nat.Prime 11674509992=527524146 :=
  midpoint_count (a:=11674460160) (b:=11674509992) (c:=11674700807) (lo:=527521973) (mid:=527524146) (hi:=527532406) (u:=2173) (v:=8260) CensusBounds32768At389124096.bound11674460160_11674509992 b107_109 c106 c109 (by decide) (by decide)
private theorem c110 : Nat.count Nat.Prime 11674705920=527532619 :=
  midpoint_count (a:=11674700807) (b:=11674705920) (c:=11674782587) (lo:=527532406) (mid:=527532619) (hi:=527535830) (u:=213) (v:=3211) CensusBounds32768At389124096.bound11674700807_11674705920 b110_112 c109 c112 (by decide) (by decide)
private theorem c111 : Nat.count Nat.Prime 11674755327=527534668 :=
  midpoint_count (a:=11674705920) (b:=11674755327) (c:=11674782587) (lo:=527532619) (mid:=527534668) (hi:=527535830) (u:=2049) (v:=1162) CensusBounds32768At389156864.bound11674705920_11674755327 CensusBounds32768At389156864.bound11674755327_11674782587 c110 c112 (by decide) (by decide)
private theorem c115 : Nat.count Nat.Prime 11675027933=527546264 :=
  midpoint_count (a:=11674782587) (b:=11675027933) (c:=11675320320) (lo:=527535830) (mid:=527546264) (hi:=527558931) (u:=10434) (v:=12667) b112_115 b115_119 c112 c119 (by decide) (by decide)
private theorem c117 : Nat.count Nat.Prime 11675164241=527552101 :=
  midpoint_count (a:=11675027933) (b:=11675164241) (c:=11675320320) (lo:=527546264) (mid:=527552101) (hi:=527558931) (u:=5837) (v:=6830) b115_117 b117_119 c115 c119 (by decide) (by decide)
private theorem c125 : Nat.count Nat.Prime 11675688960=527574858 :=
  midpoint_count (a:=11675320320) (b:=11675688960) (c:=11676227551) (lo:=527558931) (mid:=527574858) (hi:=527598101) (u:=15927) (v:=23243) b119_125 b125_132 c119 c132 (by decide) (by decide)
private theorem c122 : Nat.count Nat.Prime 11675566080=527569599 :=
  midpoint_count (a:=11675320320) (b:=11675566080) (c:=11675688960) (lo:=527558931) (mid:=527569599) (hi:=527574858) (u:=10668) (v:=5259) b119_122 b122_125 c119 c125 (by decide) (by decide)
private theorem c120 : Nat.count Nat.Prime 11675327815=527559237 :=
  midpoint_count (a:=11675320320) (b:=11675327815) (c:=11675566080) (lo:=527558931) (mid:=527559237) (hi:=527569599) (u:=306) (v:=10362) CensusBounds32768At389156864.bound11675320320_11675327815 b120_122 c119 c122 (by decide) (by decide)
private theorem c123 : Nat.count Nat.Prime 11675600447=527571013 :=
  midpoint_count (a:=11675566080) (b:=11675600447) (c:=11675688960) (lo:=527569599) (mid:=527571013) (hi:=527574858) (u:=1414) (v:=3845) CensusBounds32768At389156864.bound11675566080_11675600447 b123_125 c122 c125 (by decide) (by decide)
private theorem c124 : Nat.count Nat.Prime 11675654976=527573390 :=
  midpoint_count (a:=11675600447) (b:=11675654976) (c:=11675688960) (lo:=527571013) (mid:=527573390) (hi:=527574858) (u:=2377) (v:=1468) CensusBounds32768At389156864.bound11675600447_11675654976 CensusBounds32768At389156864.bound11675654976_11675688960 c123 c125 (by decide) (by decide)
private theorem c128 : Nat.count Nat.Prime 11675934720=527585428 :=
  midpoint_count (a:=11675688960) (b:=11675934720) (c:=11676227551) (lo:=527574858) (mid:=527585428) (hi:=527598101) (u:=10570) (v:=12673) b125_128 b128_132 c125 c132 (by decide) (by decide)
private theorem c126 : Nat.count Nat.Prime 11675811840=527580063 :=
  midpoint_count (a:=11675688960) (b:=11675811840) (c:=11675934720) (lo:=527574858) (mid:=527580063) (hi:=527585428) (u:=5205) (v:=5365) CensusBounds32768At389189632.bound11675688960_11675811840 b126_128 c125 c128 (by decide) (by decide)
private theorem c127 : Nat.count Nat.Prime 11675845828=527581544 :=
  midpoint_count (a:=11675811840) (b:=11675845828) (c:=11675934720) (lo:=527580063) (mid:=527581544) (hi:=527585428) (u:=1481) (v:=3884) CensusBounds32768At389189632.bound11675811840_11675845828 CensusBounds32768At389189632.bound11675845828_11675934720 c126 c128 (by decide) (by decide)
private theorem c130 : Nat.count Nat.Prime 11676057600=527590814 :=
  midpoint_count (a:=11675934720) (b:=11676057600) (c:=11676227551) (lo:=527585428) (mid:=527590814) (hi:=527598101) (u:=5386) (v:=7287) b128_130 b130_132 c128 c132 (by decide) (by decide)
private theorem c129 : Nat.count Nat.Prime 11675982155=527587490 :=
  midpoint_count (a:=11675934720) (b:=11675982155) (c:=11676057600) (lo:=527585428) (mid:=527587490) (hi:=527590814) (u:=2062) (v:=3324) CensusBounds32768At389189632.bound11675934720_11675982155 CensusBounds32768At389189632.bound11675982155_11676057600 c128 c130 (by decide) (by decide)
private theorem c145 : Nat.count Nat.Prime 11677045615=527633225 :=
  midpoint_count (a:=11676227551) (b:=11677045615) (c:=11678136544) (lo:=527598101) (mid:=527633225) (hi:=527680411) (u:=35124) (v:=47186) b132_145 b145_159 c132 c159 (by decide) (by decide)
private theorem c138 : Nat.count Nat.Prime 11676636569=527615596 :=
  midpoint_count (a:=11676227551) (b:=11676636569) (c:=11677045615) (lo:=527598101) (mid:=527615596) (hi:=527633225) (u:=17495) (v:=17629) b132_138 b138_145 c132 c145 (by decide) (by decide)
private theorem c135 : Nat.count Nat.Prime 11676500226=527609734 :=
  midpoint_count (a:=11676227551) (b:=11676500226) (c:=11676636569) (lo:=527598101) (mid:=527609734) (hi:=527615596) (u:=11633) (v:=5862) b132_135 b135_138 c132 c138 (by decide) (by decide)
private theorem c136 : Nat.count Nat.Prime 11676549120=527611864 :=
  midpoint_count (a:=11676500226) (b:=11676549120) (c:=11676636569) (lo:=527609734) (mid:=527611864) (hi:=527615596) (u:=2130) (v:=3732) CensusBounds32768At389189632.bound11676500226_11676549120 b136_138 c135 c138 (by decide) (by decide)
private theorem c137 : Nat.count Nat.Prime 11676554763=527612107 :=
  midpoint_count (a:=11676549120) (b:=11676554763) (c:=11676636569) (lo:=527611864) (mid:=527612107) (hi:=527615596) (u:=243) (v:=3489) CensusBounds32768At389189632.bound11676549120_11676554763 CensusBounds32768At389189632.bound11676554763_11676636569 c136 c138 (by decide) (by decide)
private theorem c141 : Nat.count Nat.Prime 11676881993=527626175 :=
  midpoint_count (a:=11676636569) (b:=11676881993) (c:=11677045615) (lo:=527615596) (mid:=527626175) (hi:=527633225) (u:=10579) (v:=7050) b138_141 b141_145 c138 c145 (by decide) (by decide)
private theorem c143 : Nat.count Nat.Prime 11676917760=527627716 :=
  midpoint_count (a:=11676881993) (b:=11676917760) (c:=11677045615) (lo:=527626175) (mid:=527627716) (hi:=527633225) (u:=1541) (v:=5509) b141_143 b143_145 c141 c145 (by decide) (by decide)
private theorem c142 : Nat.count Nat.Prime 11676909263=527627376 :=
  midpoint_count (a:=11676881993) (b:=11676909263) (c:=11676917760) (lo:=527626175) (mid:=527627376) (hi:=527627716) (u:=1201) (v:=340) CensusBounds32768At389222400.bound11676881993_11676909263 CensusBounds32768At389222400.bound11676909263_11676917760 c141 c143 (by decide) (by decide)
private theorem c152 : Nat.count Nat.Prime 11677563780=527655540 :=
  midpoint_count (a:=11677045615) (b:=11677563780) (c:=11678136544) (lo:=527633225) (mid:=527655540) (hi:=527680411) (u:=22315) (v:=24871) b145_152 b152_159 c145 c159 (by decide) (by decide)
private theorem c148 : Nat.count Nat.Prime 11677286400=527643508 :=
  midpoint_count (a:=11677045615) (b:=11677286400) (c:=11677563780) (lo:=527633225) (mid:=527643508) (hi:=527655540) (u:=10283) (v:=12032) b145_148 b148_152 c145 c152 (by decide) (by decide)
private theorem c146 : Nat.count Nat.Prime 11677163520=527638256 :=
  midpoint_count (a:=11677045615) (b:=11677163520) (c:=11677286400) (lo:=527633225) (mid:=527638256) (hi:=527643508) (u:=5031) (v:=5252) CensusBounds32768At389222400.bound11677045615_11677163520 b146_148 c145 c148 (by decide) (by decide)
private theorem c147 : Nat.count Nat.Prime 11677209241=527640192 :=
  midpoint_count (a:=11677163520) (b:=11677209241) (c:=11677286400) (lo:=527638256) (mid:=527640192) (hi:=527643508) (u:=1936) (v:=3316) CensusBounds32768At389222400.bound11677163520_11677209241 CensusBounds32768At389222400.bound11677209241_11677286400 c146 c148 (by decide) (by decide)
private theorem c150 : Nat.count Nat.Prime 11677454689=527650825 :=
  midpoint_count (a:=11677286400) (b:=11677454689) (c:=11677563780) (lo:=527643508) (mid:=527650825) (hi:=527655540) (u:=7317) (v:=4715) b148_150 b150_152 c148 c152 (by decide) (by decide)
private theorem c155 : Nat.count Nat.Prime 11677777920=527664851 :=
  midpoint_count (a:=11677563780) (b:=11677777920) (c:=11678136544) (lo:=527655540) (mid:=527664851) (hi:=527680411) (u:=9311) (v:=15560) b152_155 b155_159 c152 c159 (by decide) (by decide)
private theorem c153 : Nat.count Nat.Prime 11677655040=527659535 :=
  midpoint_count (a:=11677563780) (b:=11677655040) (c:=11677777920) (lo:=527655540) (mid:=527659535) (hi:=527664851) (u:=3995) (v:=5316) CensusBounds32768At389222400.bound11677563780_11677655040 b153_155 c152 c155 (by decide) (by decide)
private theorem c154 : Nat.count Nat.Prime 11677700148=527661443 :=
  midpoint_count (a:=11677655040) (b:=11677700148) (c:=11677777920) (lo:=527659535) (mid:=527661443) (hi:=527664851) (u:=1908) (v:=3408) CensusBounds32768At389255168.bound11677655040_11677700148 CensusBounds32768At389255168.bound11677700148_11677777920 c153 c155 (by decide) (by decide)
private theorem c157 : Nat.count Nat.Prime 11678023680=527675495 :=
  midpoint_count (a:=11677777920) (b:=11678023680) (c:=11678136544) (lo:=527664851) (mid:=527675495) (hi:=527680411) (u:=10644) (v:=4916) b155_157 b157_159 c155 c159 (by decide) (by decide)
private theorem c158 : Nat.count Nat.Prime 11678027442=527675654 :=
  midpoint_count (a:=11678023680) (b:=11678027442) (c:=11678136544) (lo:=527675495) (mid:=527675654) (hi:=527680411) (u:=159) (v:=4757) CensusBounds32768At389255168.bound11678023680_11678027442 CensusBounds32768At389255168.bound11678027442_11678136544 c157 c159 (by decide) (by decide)
private theorem c185 : Nat.count Nat.Prime 11680112640=527765505 :=
  midpoint_count (a:=11678136544) (b:=11680112640) (c:=11681955840) (lo:=527680411) (mid:=527765505) (hi:=527845103) (u:=85094) (v:=79598) b159_185 b185_212 c159 c212 (by decide) (by decide)
private theorem c172 : Nat.count Nat.Prime 11679009434=527717976 :=
  midpoint_count (a:=11678136544) (b:=11679009434) (c:=11680112640) (lo:=527680411) (mid:=527717976) (hi:=527765505) (u:=37565) (v:=47529) b159_172 b172_185 c159 c185 (by decide) (by decide)
private theorem c165 : Nat.count Nat.Prime 11678515200=527696867 :=
  midpoint_count (a:=11678136544) (b:=11678515200) (c:=11679009434) (lo:=527680411) (mid:=527696867) (hi:=527717976) (u:=16456) (v:=21109) b159_165 b165_172 c159 c172 (by decide) (by decide)
private theorem c162 : Nat.count Nat.Prime 11678392320=527691466 :=
  midpoint_count (a:=11678136544) (b:=11678392320) (c:=11678515200) (lo:=527680411) (mid:=527691466) (hi:=527696867) (u:=11055) (v:=5401) b159_162 b162_165 c159 c165 (by decide) (by decide)
private theorem c163 : Nat.count Nat.Prime 11678436585=527693382 :=
  midpoint_count (a:=11678392320) (b:=11678436585) (c:=11678515200) (lo:=527691466) (mid:=527693382) (hi:=527696867) (u:=1916) (v:=3485) CensusBounds32768At389255168.bound11678392320_11678436585 b163_165 c162 c165 (by decide) (by decide)
private theorem c164 : Nat.count Nat.Prime 11678463862=527694568 :=
  midpoint_count (a:=11678436585) (b:=11678463862) (c:=11678515200) (lo:=527693382) (mid:=527694568) (hi:=527696867) (u:=1186) (v:=2299) CensusBounds32768At389255168.bound11678436585_11678463862 CensusBounds32768At389255168.bound11678463862_11678515200 c163 c165 (by decide) (by decide)
private theorem c168 : Nat.count Nat.Prime 11678845757=527710981 :=
  midpoint_count (a:=11678515200) (b:=11678845757) (c:=11679009434) (lo:=527696867) (mid:=527710981) (hi:=527717976) (u:=14114) (v:=6995) b165_168 b168_172 c165 c172 (by decide) (by decide)
private theorem c170 : Nat.count Nat.Prime 11678954874=527715648 :=
  midpoint_count (a:=11678845757) (b:=11678954874) (c:=11679009434) (lo:=527710981) (mid:=527715648) (hi:=527717976) (u:=4667) (v:=2328) b168_170 b170_172 c168 c172 (by decide) (by decide)
private theorem c178 : Nat.count Nat.Prime 11679621120=527744406 :=
  midpoint_count (a:=11679009434) (b:=11679621120) (c:=11680112640) (lo:=527717976) (mid:=527744406) (hi:=527765505) (u:=26430) (v:=21099) b172_178 b178_185 c172 c185 (by decide) (by decide)
private theorem c175 : Nat.count Nat.Prime 11679336801=527732221 :=
  midpoint_count (a:=11679009434) (b:=11679336801) (c:=11679621120) (lo:=527717976) (mid:=527732221) (hi:=527744406) (u:=14245) (v:=12185) b172_175 b175_178 c172 c178 (by decide) (by decide)
private theorem c181 : Nat.count Nat.Prime 11679773319=527750956 :=
  midpoint_count (a:=11679621120) (b:=11679773319) (c:=11680112640) (lo:=527744406) (mid:=527750956) (hi:=527765505) (u:=6550) (v:=14549) b178_181 b181_185 c178 c185 (by decide) (by decide)
private theorem c179 : Nat.count Nat.Prime 11679691470=527747409 :=
  midpoint_count (a:=11679621120) (b:=11679691470) (c:=11679773319) (lo:=527744406) (mid:=527747409) (hi:=527750956) (u:=3003) (v:=3547) CensusBounds32768At389320704.bound11679621120_11679691470 b179_181 c178 c181 (by decide) (by decide)
private theorem c183 : Nat.count Nat.Prime 11679937022=527758024 :=
  midpoint_count (a:=11679773319) (b:=11679937022) (c:=11680112640) (lo:=527750956) (mid:=527758024) (hi:=527765505) (u:=7068) (v:=7481) b181_183 b183_185 c181 c185 (by decide) (by decide)
private theorem c198 : Nat.count Nat.Prime 11680892047=527799033 :=
  midpoint_count (a:=11680112640) (b:=11680892047) (c:=11681955840) (lo:=527765505) (mid:=527799033) (hi:=527845103) (u:=33528) (v:=46070) b185_198 b198_212 c185 c212 (by decide) (by decide)
private theorem c191 : Nat.count Nat.Prime 11680428158=527779066 :=
  midpoint_count (a:=11680112640) (b:=11680428158) (c:=11680892047) (lo:=527765505) (mid:=527779066) (hi:=527799033) (u:=13561) (v:=19967) b185_191 b191_198 c185 c198 (by decide) (by decide)
private theorem c188 : Nat.count Nat.Prime 11680237156=527770875 :=
  midpoint_count (a:=11680112640) (b:=11680237156) (c:=11680428158) (lo:=527765505) (mid:=527770875) (hi:=527779066) (u:=5370) (v:=8191) b185_188 b188_191 c185 c191 (by decide) (by decide)
private theorem c186 : Nat.count Nat.Prime 11680155300=527767376 :=
  midpoint_count (a:=11680112640) (b:=11680155300) (c:=11680237156) (lo:=527765505) (mid:=527767376) (hi:=527770875) (u:=1871) (v:=3499) CensusBounds32768At389320704.bound11680112640_11680155300 b186_188 c185 c188 (by decide) (by decide)
private theorem c189 : Nat.count Nat.Prime 11680346299=527775636 :=
  midpoint_count (a:=11680237156) (b:=11680346299) (c:=11680428158) (lo:=527770875) (mid:=527775636) (hi:=527779066) (u:=4761) (v:=3430) CensusBounds32768At389320704.bound11680237156_11680346299 b189_191 c188 c191 (by decide) (by decide)
private theorem c194 : Nat.count Nat.Prime 11680646454=527788424 :=
  midpoint_count (a:=11680428158) (b:=11680646454) (c:=11680892047) (lo:=527779066) (mid:=527788424) (hi:=527799033) (u:=9358) (v:=10609) b191_194 b194_198 c191 c198 (by decide) (by decide)
private theorem c196 : Nat.count Nat.Prime 11680728317=527791913 :=
  midpoint_count (a:=11680646454) (b:=11680728317) (c:=11680892047) (lo:=527788424) (mid:=527791913) (hi:=527799033) (u:=3489) (v:=7120) b194_196 b196_198 c194 c198 (by decide) (by decide)
private theorem c205 : Nat.count Nat.Prime 11681410554=527821546 :=
  midpoint_count (a:=11680892047) (b:=11681410554) (c:=11681955840) (lo:=527799033) (mid:=527821546) (hi:=527845103) (u:=22513) (v:=23557) b198_205 b205_212 c198 c212 (by decide) (by decide)
private theorem c201 : Nat.count Nat.Prime 11681137650=527809655 :=
  midpoint_count (a:=11680892047) (b:=11681137650) (c:=11681410554) (lo:=527799033) (mid:=527809655) (hi:=527821546) (u:=10622) (v:=11891) b198_201 b201_205 c198 c205 (by decide) (by decide)
private theorem c203 : Nat.count Nat.Prime 11681246810=527814421 :=
  midpoint_count (a:=11681137650) (b:=11681246810) (c:=11681410554) (lo:=527809655) (mid:=527814421) (hi:=527821546) (u:=4766) (v:=7125) b201_203 b203_205 c201 c205 (by decide) (by decide)
private theorem c208 : Nat.count Nat.Prime 11681587200=527829177 :=
  midpoint_count (a:=11681410554) (b:=11681587200) (c:=11681955840) (lo:=527821546) (mid:=527829177) (hi:=527845103) (u:=7631) (v:=15926) b205_208 b208_212 c205 c212 (by decide) (by decide)
private theorem c206 : Nat.count Nat.Prime 11681464320=527823883 :=
  midpoint_count (a:=11681410554) (b:=11681464320) (c:=11681587200) (lo:=527821546) (mid:=527823883) (hi:=527829177) (u:=2337) (v:=5294) CensusBounds32768At389353472.bound11681410554_11681464320 b206_208 c205 c208 (by decide) (by decide)
private theorem c207 : Nat.count Nat.Prime 11681465137=527823921 :=
  midpoint_count (a:=11681464320) (b:=11681465137) (c:=11681587200) (lo:=527823883) (mid:=527823921) (hi:=527829177) (u:=38) (v:=5256) CensusBounds32768At389353472.bound11681464320_11681465137 CensusBounds32768At389353472.bound11681465137_11681587200 c206 c208 (by decide) (by decide)
private theorem c210 : Nat.count Nat.Prime 11681710080=527834453 :=
  midpoint_count (a:=11681587200) (b:=11681710080) (c:=11681955840) (lo:=527829177) (mid:=527834453) (hi:=527845103) (u:=5276) (v:=10650) b208_210 b210_212 c208 c212 (by decide) (by decide)
private theorem c209 : Nat.count Nat.Prime 11681656179=527832098 :=
  midpoint_count (a:=11681587200) (b:=11681656179) (c:=11681710080) (lo:=527829177) (mid:=527832098) (hi:=527834453) (u:=2921) (v:=2355) CensusBounds32768At389386240.bound11681587200_11681656179 CensusBounds32768At389386240.bound11681656179_11681710080 c208 c210 (by decide) (by decide)
private theorem c318 : Nat.count Nat.Prime 11689943040=528189793 :=
  midpoint_count (a:=11681955840) (b:=11689943040) (c:=11697561600) (lo:=527845103) (mid:=528189793) (hi:=528519079) (u:=344690) (v:=329286) b212_318 b318_425 c212 c425 (by decide) (by decide)
private theorem c265 : Nat.count Nat.Prime 11685915317=528016209 :=
  midpoint_count (a:=11681955840) (b:=11685915317) (c:=11689943040) (lo:=527845103) (mid:=528016209) (hi:=528189793) (u:=171106) (v:=173584) b212_265 b265_318 c212 c318 (by decide) (by decide)
private theorem c238 : Nat.count Nat.Prime 11683799040=527924722 :=
  midpoint_count (a:=11681955840) (b:=11683799040) (c:=11685915317) (lo:=527845103) (mid:=527924722) (hi:=528016209) (u:=79619) (v:=91487) b212_238 b238_265 c212 c265 (by decide) (by decide)
private theorem c225 : Nat.count Nat.Prime 11682966352=527888726 :=
  midpoint_count (a:=11681955840) (b:=11682966352) (c:=11683799040) (lo:=527845103) (mid:=527888726) (hi:=527924722) (u:=43623) (v:=35996) b212_225 b225_238 c212 c238 (by decide) (by decide)
private theorem c218 : Nat.count Nat.Prime 11682393115=527864053 :=
  midpoint_count (a:=11681955840) (b:=11682393115) (c:=11682966352) (lo:=527845103) (mid:=527864053) (hi:=527888726) (u:=18950) (v:=24673) b212_218 b218_225 c212 c225 (by decide) (by decide)
private theorem c215 : Nat.count Nat.Prime 11682201600=527855651 :=
  midpoint_count (a:=11681955840) (b:=11682201600) (c:=11682393115) (lo:=527845103) (mid:=527855651) (hi:=527864053) (u:=10548) (v:=8402) b212_215 b215_218 c212 c218 (by decide) (by decide)
private theorem c213 : Nat.count Nat.Prime 11681956401=527845126 :=
  midpoint_count (a:=11681955840) (b:=11681956401) (c:=11682201600) (lo:=527845103) (mid:=527845126) (hi:=527855651) (u:=23) (v:=10525) CensusBounds32768At389386240.bound11681955840_11681956401 b213_215 c212 c215 (by decide) (by decide)
private theorem c216 : Nat.count Nat.Prime 11682283934=527859273 :=
  midpoint_count (a:=11682201600) (b:=11682283934) (c:=11682393115) (lo:=527855651) (mid:=527859273) (hi:=527864053) (u:=3622) (v:=4780) CensusBounds32768At389386240.bound11682201600_11682283934 b216_218 c215 c218 (by decide) (by decide)
private theorem c221 : Nat.count Nat.Prime 11682570240=527871712 :=
  midpoint_count (a:=11682393115) (b:=11682570240) (c:=11682966352) (lo:=527864053) (mid:=527871712) (hi:=527888726) (u:=7659) (v:=17014) b218_221 b221_225 c218 c225 (by decide) (by decide)
private theorem c219 : Nat.count Nat.Prime 11682447360=527866356 :=
  midpoint_count (a:=11682393115) (b:=11682447360) (c:=11682570240) (lo:=527864053) (mid:=527866356) (hi:=527871712) (u:=2303) (v:=5356) CensusBounds32768At389386240.bound11682393115_11682447360 b219_221 c218 c221 (by decide) (by decide)
private theorem c220 : Nat.count Nat.Prime 11682475003=527867603 :=
  midpoint_count (a:=11682447360) (b:=11682475003) (c:=11682570240) (lo:=527866356) (mid:=527867603) (hi:=527871712) (u:=1247) (v:=4109) CensusBounds32768At389386240.bound11682447360_11682475003 CensusBounds32768At389386240.bound11682475003_11682570240 c219 c221 (by decide) (by decide)
private theorem c231 : Nat.count Nat.Prime 11683348542=527905164 :=
  midpoint_count (a:=11682966352) (b:=11683348542) (c:=11683799040) (lo:=527888726) (mid:=527905164) (hi:=527924722) (u:=16438) (v:=19558) b225_231 b231_238 c225 c238 (by decide) (by decide)
private theorem c228 : Nat.count Nat.Prime 11683184640=527898088 :=
  midpoint_count (a:=11682966352) (b:=11683184640) (c:=11683348542) (lo:=527888726) (mid:=527898088) (hi:=527905164) (u:=9362) (v:=7076) b225_228 b228_231 c225 c231 (by decide) (by decide)
private theorem c226 : Nat.count Nat.Prime 11683061760=527892795 :=
  midpoint_count (a:=11682966352) (b:=11683061760) (c:=11683184640) (lo:=527888726) (mid:=527892795) (hi:=527898088) (u:=4069) (v:=5293) CensusBounds32768At389419008.bound11682966352_11683061760 b226_228 c225 c228 (by decide) (by decide)
private theorem c227 : Nat.count Nat.Prime 11683102846=527894554 :=
  midpoint_count (a:=11683061760) (b:=11683102846) (c:=11683184640) (lo:=527892795) (mid:=527894554) (hi:=527898088) (u:=1759) (v:=3534) CensusBounds32768At389419008.bound11683061760_11683102846 CensusBounds32768At389419008.bound11683102846_11683184640 c226 c228 (by decide) (by decide)
private theorem c229 : Nat.count Nat.Prime 11683293942=527902841 :=
  midpoint_count (a:=11683184640) (b:=11683293942) (c:=11683348542) (lo:=527898088) (mid:=527902841) (hi:=527905164) (u:=4753) (v:=2323) CensusBounds32768At389419008.bound11683184640_11683293942 b229_231 c228 c231 (by decide) (by decide)
private theorem c234 : Nat.count Nat.Prime 11683594248=527915808 :=
  midpoint_count (a:=11683348542) (b:=11683594248) (c:=11683799040) (lo:=527905164) (mid:=527915808) (hi:=527924722) (u:=10644) (v:=8914) b231_234 b234_238 c231 c238 (by decide) (by decide)
private theorem c236 : Nat.count Nat.Prime 11683758058=527922957 :=
  midpoint_count (a:=11683594248) (b:=11683758058) (c:=11683799040) (lo:=527915808) (mid:=527922957) (hi:=527924722) (u:=7149) (v:=1765) b234_236 b236_238 c234 c238 (by decide) (by decide)
private theorem c237 : Nat.count Nat.Prime 11683785360=527924117 :=
  midpoint_count (a:=11683758058) (b:=11683785360) (c:=11683799040) (lo:=527922957) (mid:=527924117) (hi:=527924722) (u:=1160) (v:=605) CensusBounds32768At389451776.bound11683758058_11683785360 CensusBounds32768At389451776.bound11683785360_11683799040 c236 c238 (by decide) (by decide)
private theorem c251 : Nat.count Nat.Prime 11684904960=527972542 :=
  midpoint_count (a:=11683799040) (b:=11684904960) (c:=11685915317) (lo:=527924722) (mid:=527972542) (hi:=528016209) (u:=47820) (v:=43667) b238_251 b251_265 c238 c265 (by decide) (by decide)
private theorem c244 : Nat.count Nat.Prime 11684276820=527945462 :=
  midpoint_count (a:=11683799040) (b:=11684276820) (c:=11684904960) (lo:=527924722) (mid:=527945462) (hi:=527972542) (u:=20740) (v:=27080) b238_244 b244_251 c238 c251 (by decide) (by decide)
private theorem c241 : Nat.count Nat.Prime 11684112995=527938289 :=
  midpoint_count (a:=11683799040) (b:=11684112995) (c:=11684276820) (lo:=527924722) (mid:=527938289) (hi:=527945462) (u:=13567) (v:=7173) b238_241 b241_244 c238 c244 (by decide) (by decide)
private theorem c242 : Nat.count Nat.Prime 11684167680=527940659 :=
  midpoint_count (a:=11684112995) (b:=11684167680) (c:=11684276820) (lo:=527938289) (mid:=527940659) (hi:=527945462) (u:=2370) (v:=4803) CensusBounds32768At389451776.bound11684112995_11684167680 b242_244 c241 c244 (by decide) (by decide)
private theorem c243 : Nat.count Nat.Prime 11684194907=527941854 :=
  midpoint_count (a:=11684167680) (b:=11684194907) (c:=11684276820) (lo:=527940659) (mid:=527941854) (hi:=527945462) (u:=1195) (v:=3608) CensusBounds32768At389451776.bound11684167680_11684194907 CensusBounds32768At389451776.bound11684194907_11684276820 c242 c244 (by decide) (by decide)
private theorem c247 : Nat.count Nat.Prime 11684536320=527956673 :=
  midpoint_count (a:=11684276820) (b:=11684536320) (c:=11684904960) (lo:=527945462) (mid:=527956673) (hi:=527972542) (u:=11211) (v:=15869) b244_247 b247_251 c244 c251 (by decide) (by decide)
private theorem c249 : Nat.count Nat.Prime 11684686401=527963109 :=
  midpoint_count (a:=11684536320) (b:=11684686401) (c:=11684904960) (lo:=527956673) (mid:=527963109) (hi:=527972542) (u:=6436) (v:=9433) b247_249 b249_251 c247 c251 (by decide) (by decide)
private theorem c258 : Nat.count Nat.Prime 11685519360=527999060 :=
  midpoint_count (a:=11684904960) (b:=11685519360) (c:=11685915317) (lo:=527972542) (mid:=527999060) (hi:=528016209) (u:=26518) (v:=17149) b251_258 b258_265 c251 c265 (by decide) (by decide)
private theorem c254 : Nat.count Nat.Prime 11685150720=527983184 :=
  midpoint_count (a:=11684904960) (b:=11685150720) (c:=11685519360) (lo:=527972542) (mid:=527983184) (hi:=527999060) (u:=10642) (v:=15876) b251_254 b254_258 c251 c258 (by decide) (by decide)
private theorem c252 : Nat.count Nat.Prime 11685027840=527977881 :=
  midpoint_count (a:=11684904960) (b:=11685027840) (c:=11685150720) (lo:=527972542) (mid:=527977881) (hi:=527983184) (u:=5339) (v:=5303) CensusBounds32768At389484544.bound11684904960_11685027840 b252_254 c251 c254 (by decide) (by decide)
private theorem c253 : Nat.count Nat.Prime 11685150628=527983180 :=
  midpoint_count (a:=11685027840) (b:=11685150628) (c:=11685150720) (lo:=527977881) (mid:=527983180) (hi:=527983184) (u:=5299) (v:=4) CensusBounds32768At389484544.bound11685027840_11685150628 CensusBounds32768At389484544.bound11685150628_11685150720 c252 c254 (by decide) (by decide)
private theorem c256 : Nat.count Nat.Prime 11685273600=527988481 :=
  midpoint_count (a:=11685150720) (b:=11685273600) (c:=11685519360) (lo:=527983184) (mid:=527988481) (hi:=527999060) (u:=5297) (v:=10579) b254_256 b256_258 c254 c258 (by decide) (by decide)
private theorem c255 : Nat.count Nat.Prime 11685232554=527986753 :=
  midpoint_count (a:=11685150720) (b:=11685232554) (c:=11685273600) (lo:=527983184) (mid:=527986753) (hi:=527988481) (u:=3569) (v:=1728) CensusBounds32768At389484544.bound11685150720_11685232554 CensusBounds32768At389484544.bound11685232554_11685273600 c254 c256 (by decide) (by decide)
private theorem c261 : Nat.count Nat.Prime 11685806070=528011510 :=
  midpoint_count (a:=11685519360) (b:=11685806070) (c:=11685915317) (lo:=527999060) (mid:=528011510) (hi:=528016209) (u:=12450) (v:=4699) b258_261 b261_265 c258 c265 (by decide) (by decide)
private theorem c263 : Nat.count Nat.Prime 11685888000=528015021 :=
  midpoint_count (a:=11685806070) (b:=11685888000) (c:=11685915317) (lo:=528011510) (mid:=528015021) (hi:=528016209) (u:=3511) (v:=1188) b261_263 b263_265 c261 c265 (by decide) (by decide)
private theorem c262 : Nat.count Nat.Prime 11685833382=528012680 :=
  midpoint_count (a:=11685806070) (b:=11685833382) (c:=11685888000) (lo:=528011510) (mid:=528012680) (hi:=528015021) (u:=1170) (v:=2341) CensusBounds32768At389517312.bound11685806070_11685833382 CensusBounds32768At389517312.bound11685833382_11685888000 c261 c263 (by decide) (by decide)
private theorem c264 : Nat.count Nat.Prime 11685888005=528015021 :=
  midpoint_count (a:=11685888000) (b:=11685888005) (c:=11685915317) (lo:=528015021) (mid:=528015021) (hi:=528016209) (u:=0) (v:=1188) CensusBounds32768At389517312.bound11685888000_11685888005 CensusBounds32768At389517312.bound11685888005_11685915317 c263 c265 (by decide) (by decide)
private theorem c291 : Nat.count Nat.Prime 11687608914=528089332 :=
  midpoint_count (a:=11685915317) (b:=11687608914) (c:=11689943040) (lo:=528016209) (mid:=528089332) (hi:=528189793) (u:=73123) (v:=100461) b265_291 b291_318 c265 c318 (by decide) (by decide)
private theorem c278 : Nat.count Nat.Prime 11686625280=528046697 :=
  midpoint_count (a:=11685915317) (b:=11686625280) (c:=11687608914) (lo:=528016209) (mid:=528046697) (hi:=528089332) (u:=30488) (v:=42635) b265_278 b278_291 c265 c291 (by decide) (by decide)
private theorem c271 : Nat.count Nat.Prime 11686161132=528026793 :=
  midpoint_count (a:=11685915317) (b:=11686161132) (c:=11686625280) (lo:=528016209) (mid:=528026793) (hi:=528046697) (u:=10584) (v:=19904) b265_271 b271_278 c265 c278 (by decide) (by decide)
private theorem c268 : Nat.count Nat.Prime 11686051880=528022059 :=
  midpoint_count (a:=11685915317) (b:=11686051880) (c:=11686161132) (lo:=528016209) (mid:=528022059) (hi:=528026793) (u:=5850) (v:=4734) b265_268 b268_271 c265 c271 (by decide) (by decide)
private theorem c266 : Nat.count Nat.Prime 11685969942=528018560 :=
  midpoint_count (a:=11685915317) (b:=11685969942) (c:=11686051880) (lo:=528016209) (mid:=528018560) (hi:=528022059) (u:=2351) (v:=3499) CensusBounds32768At389517312.bound11685915317_11685969942 b266_268 c265 c268 (by decide) (by decide)
private theorem c269 : Nat.count Nat.Prime 11686079192=528023232 :=
  midpoint_count (a:=11686051880) (b:=11686079192) (c:=11686161132) (lo:=528022059) (mid:=528023232) (hi:=528026793) (u:=1173) (v:=3561) CensusBounds32768At389517312.bound11686051880_11686079192 b269_271 c268 c271 (by decide) (by decide)
private theorem c274 : Nat.count Nat.Prime 11686379520=528036173 :=
  midpoint_count (a:=11686161132) (b:=11686379520) (c:=11686625280) (lo:=528026793) (mid:=528036173) (hi:=528046697) (u:=9380) (v:=10524) b271_274 b274_278 c271 c278 (by decide) (by decide)
private theorem c272 : Nat.count Nat.Prime 11686215758=528029137 :=
  midpoint_count (a:=11686161132) (b:=11686215758) (c:=11686379520) (lo:=528026793) (mid:=528029137) (hi:=528036173) (u:=2344) (v:=7036) CensusBounds32768At389517312.bound11686161132_11686215758 b272_274 c271 c274 (by decide) (by decide)
private theorem c276 : Nat.count Nat.Prime 11686502400=528041503 :=
  midpoint_count (a:=11686379520) (b:=11686502400) (c:=11686625280) (lo:=528036173) (mid:=528041503) (hi:=528046697) (u:=5330) (v:=5194) b274_276 b276_278 c274 c278 (by decide) (by decide)
private theorem c275 : Nat.count Nat.Prime 11686379642=528036178 :=
  midpoint_count (a:=11686379520) (b:=11686379642) (c:=11686502400) (lo:=528036173) (mid:=528036178) (hi:=528041503) (u:=5) (v:=5325) CensusBounds32768At389517312.bound11686379520_11686379642 CensusBounds32768At389517312.bound11686379642_11686502400 c274 c276 (by decide) (by decide)
private theorem c277 : Nat.count Nat.Prime 11686570845=528044363 :=
  midpoint_count (a:=11686502400) (b:=11686570845) (c:=11686625280) (lo:=528041503) (mid:=528044363) (hi:=528046697) (u:=2860) (v:=2334) CensusBounds32768At389550080.bound11686502400_11686570845 CensusBounds32768At389550080.bound11686570845_11686625280 c276 c278 (by decide) (by decide)
private theorem c284 : Nat.count Nat.Prime 11687116800=528068024 :=
  midpoint_count (a:=11686625280) (b:=11687116800) (c:=11687608914) (lo:=528046697) (mid:=528068024) (hi:=528089332) (u:=21327) (v:=21308) b278_284 b284_291 c278 c291 (by decide) (by decide)
private theorem c281 : Nat.count Nat.Prime 11686789371=528053834 :=
  midpoint_count (a:=11686625280) (b:=11686789371) (c:=11687116800) (lo:=528046697) (mid:=528053834) (hi:=528068024) (u:=7137) (v:=14190) b278_281 b281_284 c278 c284 (by decide) (by decide)
private theorem c279 : Nat.count Nat.Prime 11686734739=528051438 :=
  midpoint_count (a:=11686625280) (b:=11686734739) (c:=11686789371) (lo:=528046697) (mid:=528051438) (hi:=528053834) (u:=4741) (v:=2396) CensusBounds32768At389550080.bound11686625280_11686734739 b279_281 c278 c281 (by decide) (by decide)
private theorem c287 : Nat.count Nat.Prime 11687362560=528078602 :=
  midpoint_count (a:=11687116800) (b:=11687362560) (c:=11687608914) (lo:=528068024) (mid:=528078602) (hi:=528089332) (u:=10578) (v:=10730) b284_287 b287_291 c284 c291 (by decide) (by decide)
private theorem c285 : Nat.count Nat.Prime 11687144492=528069201 :=
  midpoint_count (a:=11687116800) (b:=11687144492) (c:=11687362560) (lo:=528068024) (mid:=528069201) (hi:=528078602) (u:=1177) (v:=9401) CensusBounds32768At389550080.bound11687116800_11687144492 b285_287 c284 c287 (by decide) (by decide)
private theorem c289 : Nat.count Nat.Prime 11687485440=528083935 :=
  midpoint_count (a:=11687362560) (b:=11687485440) (c:=11687608914) (lo:=528078602) (mid:=528083935) (hi:=528089332) (u:=5333) (v:=5397) b287_289 b289_291 c287 c291 (by decide) (by decide)
private theorem c288 : Nat.count Nat.Prime 11687444996=528082238 :=
  midpoint_count (a:=11687362560) (b:=11687444996) (c:=11687485440) (lo:=528078602) (mid:=528082238) (hi:=528083935) (u:=3636) (v:=1697) CensusBounds32768At389550080.bound11687362560_11687444996 CensusBounds32768At389550080.bound11687444996_11687485440 c287 c289 (by decide) (by decide)
private theorem c304 : Nat.count Nat.Prime 11688783794=528139989 :=
  midpoint_count (a:=11687608914) (b:=11688783794) (c:=11689943040) (lo:=528089332) (mid:=528139989) (hi:=528189793) (u:=50657) (v:=49804) b291_304 b304_318 c291 c318 (by decide) (by decide)
private theorem c297 : Nat.count Nat.Prime 11688099840=528110438 :=
  midpoint_count (a:=11687608914) (b:=11688099840) (c:=11688783794) (lo:=528089332) (mid:=528110438) (hi:=528139989) (u:=21106) (v:=29551) b291_297 b297_304 c291 c304 (by decide) (by decide)
private theorem c294 : Nat.count Nat.Prime 11687854080=528099835 :=
  midpoint_count (a:=11687608914) (b:=11687854080) (c:=11688099840) (lo:=528089332) (mid:=528099835) (hi:=528110438) (u:=10503) (v:=10603) b291_294 b294_297 c291 c297 (by decide) (by decide)
private theorem c292 : Nat.count Nat.Prime 11687690875=528092852 :=
  midpoint_count (a:=11687608914) (b:=11687690875) (c:=11687854080) (lo:=528089332) (mid:=528092852) (hi:=528099835) (u:=3520) (v:=6983) CensusBounds32768At389582848.bound11687608914_11687690875 b292_294 c291 c294 (by decide) (by decide)
private theorem c295 : Nat.count Nat.Prime 11687964086=528104543 :=
  midpoint_count (a:=11687854080) (b:=11687964086) (c:=11688099840) (lo:=528099835) (mid:=528104543) (hi:=528110438) (u:=4708) (v:=5895) CensusBounds32768At389582848.bound11687854080_11687964086 b295_297 c294 c297 (by decide) (by decide)
private theorem c300 : Nat.count Nat.Prime 11688468480=528126454 :=
  midpoint_count (a:=11688099840) (b:=11688468480) (c:=11688783794) (lo:=528110438) (mid:=528126454) (hi:=528139989) (u:=16016) (v:=13535) b297_300 b300_304 c297 c304 (by decide) (by decide)
private theorem c302 : Nat.count Nat.Prime 11688701818=528136376 :=
  midpoint_count (a:=11688468480) (b:=11688701818) (c:=11688783794) (lo:=528126454) (mid:=528136376) (hi:=528139989) (u:=9922) (v:=3613) b300_302 b302_304 c300 c304 (by decide) (by decide)
private theorem c311 : Nat.count Nat.Prime 11689328640=528163354 :=
  midpoint_count (a:=11688783794) (b:=11689328640) (c:=11689943040) (lo:=528139989) (mid:=528163354) (hi:=528189793) (u:=23365) (v:=26439) b304_311 b311_318 c304 c318 (by decide) (by decide)
private theorem c307 : Nat.count Nat.Prime 11688960000=528147550 :=
  midpoint_count (a:=11688783794) (b:=11688960000) (c:=11689328640) (lo:=528139989) (mid:=528147550) (hi:=528163354) (u:=7561) (v:=15804) b304_307 b307_311 c304 c311 (by decide) (by decide)
private theorem c305 : Nat.count Nat.Prime 11688837120=528142260 :=
  midpoint_count (a:=11688783794) (b:=11688837120) (c:=11688960000) (lo:=528139989) (mid:=528142260) (hi:=528147550) (u:=2271) (v:=5290) CensusBounds32768At389615616.bound11688783794_11688837120 b305_307 c304 c307 (by decide) (by decide)
private theorem c306 : Nat.count Nat.Prime 11688920423=528145865 :=
  midpoint_count (a:=11688837120) (b:=11688920423) (c:=11688960000) (lo:=528142260) (mid:=528145865) (hi:=528147550) (u:=3605) (v:=1685) CensusBounds32768At389615616.bound11688837120_11688920423 CensusBounds32768At389615616.bound11688920423_11688960000 c305 c307 (by decide) (by decide)
private theorem c309 : Nat.count Nat.Prime 11689084383=528152827 :=
  midpoint_count (a:=11688960000) (b:=11689084383) (c:=11689328640) (lo:=528147550) (mid:=528152827) (hi:=528163354) (u:=5277) (v:=10527) b307_309 b309_311 c307 c311 (by decide) (by decide)
private theorem c314 : Nat.count Nat.Prime 11689574400=528173905 :=
  midpoint_count (a:=11689328640) (b:=11689574400) (c:=11689943040) (lo:=528163354) (mid:=528173905) (hi:=528189793) (u:=10551) (v:=15888) b311_314 b314_318 c311 c318 (by decide) (by decide)
private theorem c312 : Nat.count Nat.Prime 11689451520=528168678 :=
  midpoint_count (a:=11689328640) (b:=11689451520) (c:=11689574400) (lo:=528163354) (mid:=528168678) (hi:=528173905) (u:=5324) (v:=5227) CensusBounds32768At389615616.bound11689328640_11689451520 b312_314 c311 c314 (by decide) (by decide)
private theorem c313 : Nat.count Nat.Prime 11689521630=528171646 :=
  midpoint_count (a:=11689451520) (b:=11689521630) (c:=11689574400) (lo:=528168678) (mid:=528171646) (hi:=528173905) (u:=2968) (v:=2259) CensusBounds32768At389648384.bound11689451520_11689521630 CensusBounds32768At389648384.bound11689521630_11689574400 c312 c314 (by decide) (by decide)
private theorem c316 : Nat.count Nat.Prime 11689697280=528179232 :=
  midpoint_count (a:=11689574400) (b:=11689697280) (c:=11689943040) (lo:=528173905) (mid:=528179232) (hi:=528189793) (u:=5327) (v:=10561) b314_316 b316_318 c314 c318 (by decide) (by decide)
private theorem c315 : Nat.count Nat.Prime 11689603618=528175192 :=
  midpoint_count (a:=11689574400) (b:=11689603618) (c:=11689697280) (lo:=528173905) (mid:=528175192) (hi:=528179232) (u:=1287) (v:=4040) CensusBounds32768At389648384.bound11689574400_11689603618 CensusBounds32768At389648384.bound11689603618_11689697280 c314 c316 (by decide) (by decide)
private theorem c371 : Nat.count Nat.Prime 11693506560=528343700 :=
  midpoint_count (a:=11689943040) (b:=11693506560) (c:=11697561600) (lo:=528189793) (mid:=528343700) (hi:=528519079) (u:=153907) (v:=175379) b318_371 b371_425 c318 c425 (by decide) (by decide)
private theorem c344 : Nat.count Nat.Prime 11691663360=528264243 :=
  midpoint_count (a:=11689943040) (b:=11691663360) (c:=11693506560) (lo:=528189793) (mid:=528264243) (hi:=528343700) (u:=74450) (v:=79457) b318_344 b344_371 c318 c371 (by decide) (by decide)
private theorem c331 : Nat.count Nat.Prime 11690751564=528224765 :=
  midpoint_count (a:=11689943040) (b:=11690751564) (c:=11691663360) (lo:=528189793) (mid:=528224765) (hi:=528264243) (u:=34972) (v:=39478) b318_331 b331_344 c318 c344 (by decide) (by decide)
private theorem c324 : Nat.count Nat.Prime 11690311680=528205671 :=
  midpoint_count (a:=11689943040) (b:=11690311680) (c:=11690751564) (lo:=528189793) (mid:=528205671) (hi:=528224765) (u:=15878) (v:=19094) b318_324 b324_331 c318 c331 (by decide) (by decide)
private theorem c321 : Nat.count Nat.Prime 11690068235=528195223 :=
  midpoint_count (a:=11689943040) (b:=11690068235) (c:=11690311680) (lo:=528189793) (mid:=528195223) (hi:=528205671) (u:=5430) (v:=10448) b318_321 b321_324 c318 c324 (by decide) (by decide)
private theorem c319 : Nat.count Nat.Prime 11690013573=528192818 :=
  midpoint_count (a:=11689943040) (b:=11690013573) (c:=11690068235) (lo:=528189793) (mid:=528192818) (hi:=528195223) (u:=3025) (v:=2405) CensusBounds32768At389648384.bound11689943040_11690013573 b319_321 c318 c321 (by decide) (by decide)
private theorem c322 : Nat.count Nat.Prime 11690177563=528199868 :=
  midpoint_count (a:=11690068235) (b:=11690177563) (c:=11690311680) (lo:=528195223) (mid:=528199868) (hi:=528205671) (u:=4645) (v:=5803) CensusBounds32768At389648384.bound11690068235_11690177563 b322_324 c321 c324 (by decide) (by decide)
private theorem c327 : Nat.count Nat.Prime 11690478223=528212822 :=
  midpoint_count (a:=11690311680) (b:=11690478223) (c:=11690751564) (lo:=528205671) (mid:=528212822) (hi:=528224765) (u:=7151) (v:=11943) b324_327 b327_331 c324 c331 (by decide) (by decide)
private theorem c325 : Nat.count Nat.Prime 11690423556=528210452 :=
  midpoint_count (a:=11690311680) (b:=11690423556) (c:=11690478223) (lo:=528205671) (mid:=528210452) (hi:=528212822) (u:=4781) (v:=2370) CensusBounds32768At389648384.bound11690311680_11690423556 b325_327 c324 c327 (by decide) (by decide)
private theorem c329 : Nat.count Nat.Prime 11690560224=528216411 :=
  midpoint_count (a:=11690478223) (b:=11690560224) (c:=11690751564) (lo:=528212822) (mid:=528216411) (hi:=528224765) (u:=3589) (v:=8354) b327_329 b329_331 c327 c331 (by decide) (by decide)
private theorem c337 : Nat.count Nat.Prime 11691171840=528242838 :=
  midpoint_count (a:=11690751564) (b:=11691171840) (c:=11691663360) (lo:=528224765) (mid:=528242838) (hi:=528264243) (u:=18073) (v:=21405) b331_337 b337_344 c331 c344 (by decide) (by decide)
private theorem c334 : Nat.count Nat.Prime 11690926080=528232267 :=
  midpoint_count (a:=11690751564) (b:=11690926080) (c:=11691171840) (lo:=528224765) (mid:=528232267) (hi:=528242838) (u:=7502) (v:=10571) b331_334 b334_337 c331 c337 (by decide) (by decide)
private theorem c332 : Nat.count Nat.Prime 11690803200=528226964 :=
  midpoint_count (a:=11690751564) (b:=11690803200) (c:=11690926080) (lo:=528224765) (mid:=528226964) (hi:=528232267) (u:=2199) (v:=5303) CensusBounds32768At389681152.bound11690751564_11690803200 b332_334 c331 c334 (by decide) (by decide)
private theorem c333 : Nat.count Nat.Prime 11690806234=528227090 :=
  midpoint_count (a:=11690803200) (b:=11690806234) (c:=11690926080) (lo:=528226964) (mid:=528227090) (hi:=528232267) (u:=126) (v:=5177) CensusBounds32768At389681152.bound11690803200_11690806234 CensusBounds32768At389681152.bound11690806234_11690926080 c332 c334 (by decide) (by decide)
private theorem c335 : Nat.count Nat.Prime 11690997582=528235289 :=
  midpoint_count (a:=11690926080) (b:=11690997582) (c:=11691171840) (lo:=528232267) (mid:=528235289) (hi:=528242838) (u:=3022) (v:=7549) CensusBounds32768At389681152.bound11690926080_11690997582 b335_337 c334 c337 (by decide) (by decide)
private theorem c340 : Nat.count Nat.Prime 11691417600=528253606 :=
  midpoint_count (a:=11691171840) (b:=11691417600) (c:=11691663360) (lo:=528242838) (mid:=528253606) (hi:=528264243) (u:=10768) (v:=10637) b337_340 b340_344 c337 c344 (by decide) (by decide)
private theorem c338 : Nat.count Nat.Prime 11691294720=528248286 :=
  midpoint_count (a:=11691171840) (b:=11691294720) (c:=11691417600) (lo:=528242838) (mid:=528248286) (hi:=528253606) (u:=5448) (v:=5320) CensusBounds32768At389681152.bound11691171840_11691294720 b338_340 c337 c340 (by decide) (by decide)
private theorem c339 : Nat.count Nat.Prime 11691380297=528251992 :=
  midpoint_count (a:=11691294720) (b:=11691380297) (c:=11691417600) (lo:=528248286) (mid:=528251992) (hi:=528253606) (u:=3706) (v:=1614) CensusBounds32768At389681152.bound11691294720_11691380297 CensusBounds32768At389681152.bound11691380297_11691417600 c338 c340 (by decide) (by decide)
private theorem c342 : Nat.count Nat.Prime 11691571663=528260302 :=
  midpoint_count (a:=11691417600) (b:=11691571663) (c:=11691663360) (lo:=528253606) (mid:=528260302) (hi:=528264243) (u:=6696) (v:=3941) b340_342 b342_344 c340 c344 (by decide) (by decide)
private theorem c343 : Nat.count Nat.Prime 11691653680=528263833 :=
  midpoint_count (a:=11691571663) (b:=11691653680) (c:=11691663360) (lo:=528260302) (mid:=528263833) (hi:=528264243) (u:=3531) (v:=410) CensusBounds32768At389713920.bound11691571663_11691653680 CensusBounds32768At389713920.bound11691653680_11691663360 c342 c344 (by decide) (by decide)
private theorem c357 : Nat.count Nat.Prime 11692610621=528305096 :=
  midpoint_count (a:=11691663360) (b:=11692610621) (c:=11693506560) (lo:=528264243) (mid:=528305096) (hi:=528343700) (u:=40853) (v:=38604) b344_357 b357_371 c344 c371 (by decide) (by decide)
private theorem c350 : Nat.count Nat.Prime 11692118460=528283904 :=
  midpoint_count (a:=11691663360) (b:=11692118460) (c:=11692610621) (lo:=528264243) (mid:=528283904) (hi:=528305096) (u:=19661) (v:=21192) b344_350 b350_357 c344 c357 (by decide) (by decide)
private theorem c347 : Nat.count Nat.Prime 11691899735=528274524 :=
  midpoint_count (a:=11691663360) (b:=11691899735) (c:=11692118460) (lo:=528264243) (mid:=528274524) (hi:=528283904) (u:=10281) (v:=9380) b344_347 b347_350 c344 c350 (by decide) (by decide)
private theorem c345 : Nat.count Nat.Prime 11691708358=528266219 :=
  midpoint_count (a:=11691663360) (b:=11691708358) (c:=11691899735) (lo:=528264243) (mid:=528266219) (hi:=528274524) (u:=1976) (v:=8305) CensusBounds32768At389713920.bound11691663360_11691708358 b345_347 c344 c347 (by decide) (by decide)
private theorem c353 : Nat.count Nat.Prime 11692227826=528288623 :=
  midpoint_count (a:=11692118460) (b:=11692227826) (c:=11692610621) (lo:=528283904) (mid:=528288623) (hi:=528305096) (u:=4719) (v:=16473) b350_353 b353_357 c350 c357 (by decide) (by decide)
private theorem c351 : Nat.count Nat.Prime 11692154880=528285465 :=
  midpoint_count (a:=11692118460) (b:=11692154880) (c:=11692227826) (lo:=528283904) (mid:=528285465) (hi:=528288623) (u:=1561) (v:=3158) CensusBounds32768At389713920.bound11692118460_11692154880 b351_353 c350 c353 (by decide) (by decide)
private theorem c352 : Nat.count Nat.Prime 11692200484=528287451 :=
  midpoint_count (a:=11692154880) (b:=11692200484) (c:=11692227826) (lo:=528285465) (mid:=528287451) (hi:=528288623) (u:=1986) (v:=1172) CensusBounds32768At389713920.bound11692154880_11692200484 CensusBounds32768At389713920.bound11692200484_11692227826 c351 c353 (by decide) (by decide)
private theorem c364 : Nat.count Nat.Prime 11693130170=528327493 :=
  midpoint_count (a:=11692610621) (b:=11693130170) (c:=11693506560) (lo:=528305096) (mid:=528327493) (hi:=528343700) (u:=22397) (v:=16207) b357_364 b364_371 c357 c371 (by decide) (by decide)
private theorem c360 : Nat.count Nat.Prime 11692774684=528312173 :=
  midpoint_count (a:=11692610621) (b:=11692774684) (c:=11693130170) (lo:=528305096) (mid:=528312173) (hi:=528327493) (u:=7077) (v:=15320) b357_360 b360_364 c357 c364 (by decide) (by decide)
private theorem c362 : Nat.count Nat.Prime 11692892160=528317186 :=
  midpoint_count (a:=11692774684) (b:=11692892160) (c:=11693130170) (lo:=528312173) (mid:=528317186) (hi:=528327493) (u:=5013) (v:=10307) b360_362 b362_364 c360 c364 (by decide) (by decide)
private theorem c361 : Nat.count Nat.Prime 11692884062=528316849 :=
  midpoint_count (a:=11692774684) (b:=11692884062) (c:=11692892160) (lo:=528312173) (mid:=528316849) (hi:=528317186) (u:=4676) (v:=337) CensusBounds32768At389746688.bound11692774684_11692884062 CensusBounds32768At389746688.bound11692884062_11692892160 c360 c362 (by decide) (by decide)
private theorem c367 : Nat.count Nat.Prime 11693260800=528333147 :=
  midpoint_count (a:=11693130170) (b:=11693260800) (c:=11693506560) (lo:=528327493) (mid:=528333147) (hi:=528343700) (u:=5654) (v:=10553) b364_367 b367_371 c364 c371 (by decide) (by decide)
private theorem c365 : Nat.count Nat.Prime 11693137920=528327827 :=
  midpoint_count (a:=11693130170) (b:=11693137920) (c:=11693260800) (lo:=528327493) (mid:=528327827) (hi:=528333147) (u:=334) (v:=5320) CensusBounds32768At389746688.bound11693130170_11693137920 b365_367 c364 c367 (by decide) (by decide)
private theorem c366 : Nat.count Nat.Prime 11693184862=528329892 :=
  midpoint_count (a:=11693137920) (b:=11693184862) (c:=11693260800) (lo:=528327827) (mid:=528329892) (hi:=528333147) (u:=2065) (v:=3255) CensusBounds32768At389746688.bound11693137920_11693184862 CensusBounds32768At389746688.bound11693184862_11693260800 c365 c367 (by decide) (by decide)
private theorem c369 : Nat.count Nat.Prime 11693348941=528336936 :=
  midpoint_count (a:=11693260800) (b:=11693348941) (c:=11693506560) (lo:=528333147) (mid:=528336936) (hi:=528343700) (u:=3789) (v:=6764) b367_369 b369_371 c367 c371 (by decide) (by decide)
private theorem c368 : Nat.count Nat.Prime 11693294247=528334601 :=
  midpoint_count (a:=11693260800) (b:=11693294247) (c:=11693348941) (lo:=528333147) (mid:=528334601) (hi:=528336936) (u:=1454) (v:=2335) CensusBounds32768At389746688.bound11693260800_11693294247 CensusBounds32768At389746688.bound11693294247_11693348941 c367 c369 (by decide) (by decide)
private theorem c398 : Nat.count Nat.Prime 11695718400=528439583 :=
  midpoint_count (a:=11693506560) (b:=11695718400) (c:=11697561600) (lo:=528343700) (mid:=528439583) (hi:=528519079) (u:=95883) (v:=79496) b371_398 b398_425 c371 c425 (by decide) (by decide)
private theorem c384 : Nat.count Nat.Prime 11694689091=528395018 :=
  midpoint_count (a:=11693506560) (b:=11694689091) (c:=11695718400) (lo:=528343700) (mid:=528395018) (hi:=528439583) (u:=51318) (v:=44565) b371_384 b384_398 c371 c398 (by decide) (by decide)
private theorem c377 : Nat.count Nat.Prime 11694114703=528370124 :=
  midpoint_count (a:=11693506560) (b:=11694114703) (c:=11694689091) (lo:=528343700) (mid:=528370124) (hi:=528395018) (u:=26424) (v:=24894) b371_377 b377_384 c371 c384 (by decide) (by decide)
private theorem c374 : Nat.count Nat.Prime 11693875200=528359730 :=
  midpoint_count (a:=11693506560) (b:=11693875200) (c:=11694114703) (lo:=528343700) (mid:=528359730) (hi:=528370124) (u:=16030) (v:=10394) b371_374 b374_377 c371 c377 (by decide) (by decide)
private theorem c375 : Nat.count Nat.Prime 11693950603=528363037 :=
  midpoint_count (a:=11693875200) (b:=11693950603) (c:=11694114703) (lo:=528359730) (mid:=528363037) (hi:=528370124) (u:=3307) (v:=7087) CensusBounds32768At389779456.bound11693875200_11693950603 b375_377 c374 c377 (by decide) (by decide)
private theorem c380 : Nat.count Nat.Prime 11694278808=528377243 :=
  midpoint_count (a:=11694114703) (b:=11694278808) (c:=11694689091) (lo:=528370124) (mid:=528377243) (hi:=528395018) (u:=7119) (v:=17775) b377_380 b380_384 c377 c384 (by decide) (by decide)
private theorem c391 : Nat.count Nat.Prime 11695099403=528412709 :=
  midpoint_count (a:=11694689091) (b:=11695099403) (c:=11695718400) (lo:=528395018) (mid:=528412709) (hi:=528439583) (u:=17691) (v:=26874) b384_391 b391_398 c384 c398 (by decide) (by decide)
private theorem c387 : Nat.count Nat.Prime 11694858240=528402305 :=
  midpoint_count (a:=11694689091) (b:=11694858240) (c:=11695099403) (lo:=528395018) (mid:=528402305) (hi:=528412709) (u:=7287) (v:=10404) b384_387 b387_391 c384 c391 (by decide) (by decide)
private theorem c385 : Nat.count Nat.Prime 11694735360=528397031 :=
  midpoint_count (a:=11694689091) (b:=11694735360) (c:=11694858240) (lo:=528395018) (mid:=528397031) (hi:=528402305) (u:=2013) (v:=5274) CensusBounds32768At389812224.bound11694689091_11694735360 b385_387 c384 c387 (by decide) (by decide)
private theorem c386 : Nat.count Nat.Prime 11694825859=528400903 :=
  midpoint_count (a:=11694735360) (b:=11694825859) (c:=11694858240) (lo:=528397031) (mid:=528400903) (hi:=528402305) (u:=3872) (v:=1402) CensusBounds32768At389812224.bound11694735360_11694825859 CensusBounds32768At389812224.bound11694825859_11694858240 c385 c387 (by decide) (by decide)
private theorem c389 : Nat.count Nat.Prime 11694989984=528407968 :=
  midpoint_count (a:=11694858240) (b:=11694989984) (c:=11695099403) (lo:=528402305) (mid:=528407968) (hi:=528412709) (u:=5663) (v:=4741) b387_389 b389_391 c387 c391 (by decide) (by decide)
private theorem c390 : Nat.count Nat.Prime 11695072048=528411548 :=
  midpoint_count (a:=11694989984) (b:=11695072048) (c:=11695099403) (lo:=528407968) (mid:=528411548) (hi:=528412709) (u:=3580) (v:=1161) CensusBounds32768At389812224.bound11694989984_11695072048 CensusBounds32768At389812224.bound11695072048_11695099403 c389 c391 (by decide) (by decide)
private theorem c394 : Nat.count Nat.Prime 11695349760=528423544 :=
  midpoint_count (a:=11695099403) (b:=11695349760) (c:=11695718400) (lo:=528412709) (mid:=528423544) (hi:=528439583) (u:=10835) (v:=16039) b391_394 b394_398 c391 c398 (by decide) (by decide)
private theorem c396 : Nat.count Nat.Prime 11695482387=528429306 :=
  midpoint_count (a:=11695349760) (b:=11695482387) (c:=11695718400) (lo:=528423544) (mid:=528429306) (hi:=528439583) (u:=5762) (v:=10277) b394_396 b396_398 c394 c398 (by decide) (by decide)
private theorem c411 : Nat.count Nat.Prime 11696701440=528482110 :=
  midpoint_count (a:=11695718400) (b:=11696701440) (c:=11697561600) (lo:=528439583) (mid:=528482110) (hi:=528519079) (u:=42527) (v:=36969) b398_411 b411_425 c398 c425 (by decide) (by decide)
private theorem c404 : Nat.count Nat.Prime 11696209920=528460741 :=
  midpoint_count (a:=11695718400) (b:=11696209920) (c:=11696701440) (lo:=528439583) (mid:=528460741) (hi:=528482110) (u:=21158) (v:=21369) b398_404 b404_411 c398 c411 (by decide) (by decide)
private theorem c401 : Nat.count Nat.Prime 11695964160=528450151 :=
  midpoint_count (a:=11695718400) (b:=11695964160) (c:=11696209920) (lo:=528439583) (mid:=528450151) (hi:=528460741) (u:=10568) (v:=10590) b398_401 b401_404 c398 c404 (by decide) (by decide)
private theorem c399 : Nat.count Nat.Prime 11695841280=528444839 :=
  midpoint_count (a:=11695718400) (b:=11695841280) (c:=11695964160) (lo:=528439583) (mid:=528444839) (hi:=528450151) (u:=5256) (v:=5312) CensusBounds32768At389844992.bound11695718400_11695841280 b399_401 c398 c401 (by decide) (by decide)
private theorem c400 : Nat.count Nat.Prime 11695920113=528448245 :=
  midpoint_count (a:=11695841280) (b:=11695920113) (c:=11695964160) (lo:=528444839) (mid:=528448245) (hi:=528450151) (u:=3406) (v:=1906) CensusBounds32768At389844992.bound11695841280_11695920113 CensusBounds32768At389844992.bound11695920113_11695964160 c399 c401 (by decide) (by decide)
private theorem c402 : Nat.count Nat.Prime 11696002190=528451843 :=
  midpoint_count (a:=11695964160) (b:=11696002190) (c:=11696209920) (lo:=528450151) (mid:=528451843) (hi:=528460741) (u:=1692) (v:=8898) CensusBounds32768At389844992.bound11695964160_11696002190 b402_404 c401 c404 (by decide) (by decide)
private theorem c407 : Nat.count Nat.Prime 11696455680=528471427 :=
  midpoint_count (a:=11696209920) (b:=11696455680) (c:=11696701440) (lo:=528460741) (mid:=528471427) (hi:=528482110) (u:=10686) (v:=10683) b404_407 b407_411 c404 c411 (by decide) (by decide)
private theorem c405 : Nat.count Nat.Prime 11696332800=528466083 :=
  midpoint_count (a:=11696209920) (b:=11696332800) (c:=11696455680) (lo:=528460741) (mid:=528466083) (hi:=528471427) (u:=5342) (v:=5344) CensusBounds32768At389844992.bound11696209920_11696332800 b405_407 c404 c407 (by decide) (by decide)
private theorem c406 : Nat.count Nat.Prime 11696412594=528469503 :=
  midpoint_count (a:=11696332800) (b:=11696412594) (c:=11696455680) (lo:=528466083) (mid:=528469503) (hi:=528471427) (u:=3420) (v:=1924) CensusBounds32768At389877760.bound11696332800_11696412594 CensusBounds32768At389877760.bound11696412594_11696455680 c405 c407 (by decide) (by decide)
private theorem c409 : Nat.count Nat.Prime 11696576763=528476686 :=
  midpoint_count (a:=11696455680) (b:=11696576763) (c:=11696701440) (lo:=528471427) (mid:=528476686) (hi:=528482110) (u:=5259) (v:=5424) b407_409 b409_411 c407 c411 (by decide) (by decide)
private theorem c408 : Nat.count Nat.Prime 11696494678=528473132 :=
  midpoint_count (a:=11696455680) (b:=11696494678) (c:=11696576763) (lo:=528471427) (mid:=528473132) (hi:=528476686) (u:=1705) (v:=3554) CensusBounds32768At389877760.bound11696455680_11696494678 CensusBounds32768At389877760.bound11696494678_11696576763 c407 c409 (by decide) (by decide)
private theorem c418 : Nat.count Nat.Prime 11697070080=528497874 :=
  midpoint_count (a:=11696701440) (b:=11697070080) (c:=11697561600) (lo:=528482110) (mid:=528497874) (hi:=528519079) (u:=15764) (v:=21205) b411_418 b418_425 c411 c425 (by decide) (by decide)
private theorem c414 : Nat.count Nat.Prime 11696905116=528490821 :=
  midpoint_count (a:=11696701440) (b:=11696905116) (c:=11697070080) (lo:=528482110) (mid:=528490821) (hi:=528497874) (u:=8711) (v:=7053) b411_414 b414_418 c411 c418 (by decide) (by decide)
private theorem c412 : Nat.count Nat.Prime 11696824320=528487332 :=
  midpoint_count (a:=11696701440) (b:=11696824320) (c:=11696905116) (lo:=528482110) (mid:=528487332) (hi:=528490821) (u:=5222) (v:=3489) CensusBounds32768At389877760.bound11696701440_11696824320 b412_414 c411 c414 (by decide) (by decide)
private theorem c413 : Nat.count Nat.Prime 11696877753=528489659 :=
  midpoint_count (a:=11696824320) (b:=11696877753) (c:=11696905116) (lo:=528487332) (mid:=528489659) (hi:=528490821) (u:=2327) (v:=1162) CensusBounds32768At389877760.bound11696824320_11696877753 CensusBounds32768At389877760.bound11696877753_11696905116 c412 c414 (by decide) (by decide)
private theorem c416 : Nat.count Nat.Prime 11696959844=528493137 :=
  midpoint_count (a:=11696905116) (b:=11696959844) (c:=11697070080) (lo:=528490821) (mid:=528493137) (hi:=528497874) (u:=2316) (v:=4737) b414_416 b416_418 c414 c418 (by decide) (by decide)
private theorem c417 : Nat.count Nat.Prime 11696987208=528494313 :=
  midpoint_count (a:=11696959844) (b:=11696987208) (c:=11697070080) (lo:=528493137) (mid:=528494313) (hi:=528497874) (u:=1176) (v:=3561) CensusBounds32768At389877760.bound11696959844_11696987208 CensusBounds32768At389877760.bound11696987208_11697070080 c416 c418 (by decide) (by decide)
private theorem c421 : Nat.count Nat.Prime 11697315584=528508448 :=
  midpoint_count (a:=11697070080) (b:=11697315584) (c:=11697561600) (lo:=528497874) (mid:=528508448) (hi:=528519079) (u:=10574) (v:=10631) b418_421 b421_425 c418 c425 (by decide) (by decide)
private theorem c419 : Nat.count Nat.Prime 11697192960=528503142 :=
  midpoint_count (a:=11697070080) (b:=11697192960) (c:=11697315584) (lo:=528497874) (mid:=528503142) (hi:=528508448) (u:=5268) (v:=5306) CensusBounds32768At389877760.bound11697070080_11697192960 b419_421 c418 c421 (by decide) (by decide)
private theorem c420 : Nat.count Nat.Prime 11697288218=528507259 :=
  midpoint_count (a:=11697192960) (b:=11697288218) (c:=11697315584) (lo:=528503142) (mid:=528507259) (hi:=528508448) (u:=4117) (v:=1189) CensusBounds32768At389877760.bound11697192960_11697288218 CensusBounds32768At389877760.bound11697288218_11697315584 c419 c421 (by decide) (by decide)
private theorem c423 : Nat.count Nat.Prime 11697438720=528513823 :=
  midpoint_count (a:=11697315584) (b:=11697438720) (c:=11697561600) (lo:=528508448) (mid:=528513823) (hi:=528519079) (u:=5375) (v:=5256) b421_423 b423_425 c421 c425 (by decide) (by decide)
private theorem c424 : Nat.count Nat.Prime 11697534511=528517904 :=
  midpoint_count (a:=11697438720) (b:=11697534511) (c:=11697561600) (lo:=528513823) (mid:=528517904) (hi:=528519079) (u:=4081) (v:=1175) CensusBounds32768At389910528.bound11697438720_11697534511 CensusBounds32768At389910528.bound11697534511_11697561600 c423 c425 (by decide) (by decide)
private theorem c638 : Nat.count Nat.Prime 11713658880=529213074 :=
  midpoint_count (a:=11697561600) (b:=11713658880) (c:=11729756160) (lo:=528519079) (mid:=529213074) (hi:=529907158) (u:=693995) (v:=694084) b425_638 b638_851 c425 c851 (by decide) (by decide)
private theorem c531 : Nat.count Nat.Prime 11705794560=528874788 :=
  midpoint_count (a:=11697561600) (b:=11705794560) (c:=11713658880) (lo:=528519079) (mid:=528874788) (hi:=529213074) (u:=355709) (v:=338286) b425_531 b531_638 c425 c638 (by decide) (by decide)
private theorem c478 : Nat.count Nat.Prime 11701985280=528710082 :=
  midpoint_count (a:=11697561600) (b:=11701985280) (c:=11705794560) (lo:=528519079) (mid:=528710082) (hi:=528874788) (u:=191003) (v:=164706) b425_478 b478_531 c425 c531 (by decide) (by decide)
private theorem c451 : Nat.count Nat.Prime 11699833746=528617404 :=
  midpoint_count (a:=11697561600) (b:=11699833746) (c:=11701985280) (lo:=528519079) (mid:=528617404) (hi:=528710082) (u:=98325) (v:=92678) b425_451 b451_478 c425 c478 (by decide) (by decide)
private theorem c438 : Nat.count Nat.Prime 11698667520=528567011 :=
  midpoint_count (a:=11697561600) (b:=11698667520) (c:=11699833746) (lo:=528519079) (mid:=528567011) (hi:=528617404) (u:=47932) (v:=50393) b425_438 b438_451 c425 c451 (by decide) (by decide)
private theorem c431 : Nat.count Nat.Prime 11698053120=528540489 :=
  midpoint_count (a:=11697561600) (b:=11698053120) (c:=11698667520) (lo:=528519079) (mid:=528540489) (hi:=528567011) (u:=21410) (v:=26522) b425_431 b431_438 c425 c438 (by decide) (by decide)
private theorem c428 : Nat.count Nat.Prime 11697807360=528529821 :=
  midpoint_count (a:=11697561600) (b:=11697807360) (c:=11698053120) (lo:=528519079) (mid:=528529821) (hi:=528540489) (u:=10742) (v:=10668) b425_428 b428_431 c425 c431 (by decide) (by decide)
private theorem c426 : Nat.count Nat.Prime 11697684480=528524396 :=
  midpoint_count (a:=11697561600) (b:=11697684480) (c:=11697807360) (lo:=528519079) (mid:=528524396) (hi:=528529821) (u:=5317) (v:=5425) CensusBounds32768At389910528.bound11697561600_11697684480 b426_428 c425 c428 (by decide) (by decide)
private theorem c427 : Nat.count Nat.Prime 11697698712=528525039 :=
  midpoint_count (a:=11697684480) (b:=11697698712) (c:=11697807360) (lo:=528524396) (mid:=528525039) (hi:=528529821) (u:=643) (v:=4782) CensusBounds32768At389910528.bound11697684480_11697698712 CensusBounds32768At389910528.bound11697698712_11697807360 c426 c428 (by decide) (by decide)
private theorem c429 : Nat.count Nat.Prime 11697930240=528535150 :=
  midpoint_count (a:=11697807360) (b:=11697930240) (c:=11698053120) (lo:=528529821) (mid:=528535150) (hi:=528540489) (u:=5329) (v:=5339) CensusBounds32768At389910528.bound11697807360_11697930240 b429_431 c428 c431 (by decide) (by decide)
private theorem c430 : Nat.count Nat.Prime 11697972391=528536992 :=
  midpoint_count (a:=11697930240) (b:=11697972391) (c:=11698053120) (lo:=528535150) (mid:=528536992) (hi:=528540489) (u:=1842) (v:=3497) CensusBounds32768At389910528.bound11697930240_11697972391 CensusBounds32768At389910528.bound11697972391_11698053120 c429 c431 (by decide) (by decide)
private theorem c434 : Nat.count Nat.Prime 11698421760=528556405 :=
  midpoint_count (a:=11698053120) (b:=11698421760) (c:=11698667520) (lo:=528540489) (mid:=528556405) (hi:=528567011) (u:=15916) (v:=10606) b431_434 b434_438 c431 c438 (by decide) (by decide)
private theorem c436 : Nat.count Nat.Prime 11698547158=528561795 :=
  midpoint_count (a:=11698421760) (b:=11698547158) (c:=11698667520) (lo:=528556405) (mid:=528561795) (hi:=528567011) (u:=5390) (v:=5216) b434_436 b436_438 c434 c438 (by decide) (by decide)
private theorem c437 : Nat.count Nat.Prime 11698629272=528565361 :=
  midpoint_count (a:=11698547158) (b:=11698629272) (c:=11698667520) (lo:=528561795) (mid:=528565361) (hi:=528567011) (u:=3566) (v:=1650) CensusBounds32768At389943296.bound11698547158_11698629272 CensusBounds32768At389943296.bound11698629272_11698667520 c436 c438 (by decide) (by decide)
private theorem c444 : Nat.count Nat.Prime 11699281920=528593515 :=
  midpoint_count (a:=11698667520) (b:=11699281920) (c:=11699833746) (lo:=528567011) (mid:=528593515) (hi:=528617404) (u:=26504) (v:=23889) b438_444 b444_451 c438 c451 (by decide) (by decide)
private theorem c441 : Nat.count Nat.Prime 11699036160=528582891 :=
  midpoint_count (a:=11698667520) (b:=11699036160) (c:=11699281920) (lo:=528567011) (mid:=528582891) (hi:=528593515) (u:=15880) (v:=10624) b438_441 b441_444 c438 c444 (by decide) (by decide)
private theorem c442 : Nat.count Nat.Prime 11699039860=528583052 :=
  midpoint_count (a:=11699036160) (b:=11699039860) (c:=11699281920) (lo:=528582891) (mid:=528583052) (hi:=528593515) (u:=161) (v:=10463) CensusBounds32768At389943296.bound11699036160_11699039860 b442_444 c441 c444 (by decide) (by decide)
private theorem c447 : Nat.count Nat.Prime 11699527680=528604129 :=
  midpoint_count (a:=11699281920) (b:=11699527680) (c:=11699833746) (lo:=528593515) (mid:=528604129) (hi:=528617404) (u:=10614) (v:=13275) b444_447 b447_451 c444 c451 (by decide) (by decide)
private theorem c445 : Nat.count Nat.Prime 11699368352=528597272 :=
  midpoint_count (a:=11699281920) (b:=11699368352) (c:=11699527680) (lo:=528593515) (mid:=528597272) (hi:=528604129) (u:=3757) (v:=6857) CensusBounds32768At389976064.bound11699281920_11699368352 b445_447 c444 c447 (by decide) (by decide)
private theorem c449 : Nat.count Nat.Prime 11699650560=528609425 :=
  midpoint_count (a:=11699527680) (b:=11699650560) (c:=11699833746) (lo:=528604129) (mid:=528609425) (hi:=528617404) (u:=5296) (v:=7979) b447_449 b449_451 c447 c451 (by decide) (by decide)
private theorem c448 : Nat.count Nat.Prime 11699614732=528607892 :=
  midpoint_count (a:=11699527680) (b:=11699614732) (c:=11699650560) (lo:=528604129) (mid:=528607892) (hi:=528609425) (u:=3763) (v:=1533) CensusBounds32768At389976064.bound11699527680_11699614732 CensusBounds32768At389976064.bound11699614732_11699650560 c447 c449 (by decide) (by decide)
private theorem c464 : Nat.count Nat.Prime 11701002240=528667640 :=
  midpoint_count (a:=11699833746) (b:=11701002240) (c:=11701985280) (lo:=528617404) (mid:=528667640) (hi:=528710082) (u:=50236) (v:=42442) b451_464 b464_478 c451 c478 (by decide) (by decide)
private theorem c457 : Nat.count Nat.Prime 11700387840=528641149 :=
  midpoint_count (a:=11699833746) (b:=11700387840) (c:=11701002240) (lo:=528617404) (mid:=528641149) (hi:=528667640) (u:=23745) (v:=26491) b451_457 b457_464 c451 c464 (by decide) (by decide)
private theorem c454 : Nat.count Nat.Prime 11700142080=528630594 :=
  midpoint_count (a:=11699833746) (b:=11700142080) (c:=11700387840) (lo:=528617404) (mid:=528630594) (hi:=528641149) (u:=13190) (v:=10555) b451_454 b454_457 c451 c457 (by decide) (by decide)
private theorem c455 : Nat.count Nat.Prime 11700244419=528635003 :=
  midpoint_count (a:=11700142080) (b:=11700244419) (c:=11700387840) (lo:=528630594) (mid:=528635003) (hi:=528641149) (u:=4409) (v:=6146) CensusBounds32768At389976064.bound11700142080_11700244419 b455_457 c454 c457 (by decide) (by decide)
private theorem c460 : Nat.count Nat.Prime 11700737264=528656292 :=
  midpoint_count (a:=11700387840) (b:=11700737264) (c:=11701002240) (lo:=528641149) (mid:=528656292) (hi:=528667640) (u:=15143) (v:=11348) b457_460 b460_464 c457 c464 (by decide) (by decide)
private theorem c462 : Nat.count Nat.Prime 11700879360=528662382 :=
  midpoint_count (a:=11700737264) (b:=11700879360) (c:=11701002240) (lo:=528656292) (mid:=528662382) (hi:=528667640) (u:=6090) (v:=5258) b460_462 b462_464 c460 c464 (by decide) (by decide)
private theorem c463 : Nat.count Nat.Prime 11700983702=528666827 :=
  midpoint_count (a:=11700879360) (b:=11700983702) (c:=11701002240) (lo:=528662382) (mid:=528666827) (hi:=528667640) (u:=4445) (v:=813) CensusBounds32768At390008832.bound11700879360_11700983702 CensusBounds32768At390008832.bound11700983702_11701002240 c462 c464 (by decide) (by decide)
private theorem c471 : Nat.count Nat.Prime 11701476610=528688232 :=
  midpoint_count (a:=11701002240) (b:=11701476610) (c:=11701985280) (lo:=528667640) (mid:=528688232) (hi:=528710082) (u:=20592) (v:=21850) b464_471 b471_478 c464 c478 (by decide) (by decide)
private theorem c467 : Nat.count Nat.Prime 11701148000=528673997 :=
  midpoint_count (a:=11701002240) (b:=11701148000) (c:=11701476610) (lo:=528667640) (mid:=528673997) (hi:=528688232) (u:=6357) (v:=14235) b464_467 b467_471 c464 c471 (by decide) (by decide)
private theorem c465 : Nat.count Nat.Prime 11701093234=528671571 :=
  midpoint_count (a:=11701002240) (b:=11701093234) (c:=11701148000) (lo:=528667640) (mid:=528671571) (hi:=528673997) (u:=3931) (v:=2426) CensusBounds32768At390008832.bound11701002240_11701093234 b465_467 c464 c467 (by decide) (by decide)
private theorem c469 : Nat.count Nat.Prime 11701370880=528683647 :=
  midpoint_count (a:=11701148000) (b:=11701370880) (c:=11701476610) (lo:=528673997) (mid:=528683647) (hi:=528688232) (u:=9650) (v:=4585) b467_469 b469_471 c467 c471 (by decide) (by decide)
private theorem c470 : Nat.count Nat.Prime 11701394456=528684679 :=
  midpoint_count (a:=11701370880) (b:=11701394456) (c:=11701476610) (lo:=528683647) (mid:=528684679) (hi:=528688232) (u:=1032) (v:=3553) CensusBounds32768At390041600.bound11701370880_11701394456 CensusBounds32768At390041600.bound11701394456_11701476610 c469 c471 (by decide) (by decide)
private theorem c474 : Nat.count Nat.Prime 11701616640=528694204 :=
  midpoint_count (a:=11701476610) (b:=11701616640) (c:=11701985280) (lo:=528688232) (mid:=528694204) (hi:=528710082) (u:=5972) (v:=15878) b471_474 b474_478 c471 c478 (by decide) (by decide)
private theorem c472 : Nat.count Nat.Prime 11701493760=528688978 :=
  midpoint_count (a:=11701476610) (b:=11701493760) (c:=11701616640) (lo:=528688232) (mid:=528688978) (hi:=528694204) (u:=746) (v:=5226) CensusBounds32768At390041600.bound11701476610_11701493760 b472_474 c471 c474 (by decide) (by decide)
private theorem c473 : Nat.count Nat.Prime 11701558765=528691697 :=
  midpoint_count (a:=11701493760) (b:=11701558765) (c:=11701616640) (lo:=528688978) (mid:=528691697) (hi:=528694204) (u:=2719) (v:=2507) CensusBounds32768At390041600.bound11701493760_11701558765 CensusBounds32768At390041600.bound11701558765_11701616640 c472 c474 (by decide) (by decide)
private theorem c476 : Nat.count Nat.Prime 11701805238=528702329 :=
  midpoint_count (a:=11701616640) (b:=11701805238) (c:=11701985280) (lo:=528694204) (mid:=528702329) (hi:=528710082) (u:=8125) (v:=7753) b474_476 b476_478 c474 c478 (by decide) (by decide)
private theorem c504 : Nat.count Nat.Prime 11703886978=528792243 :=
  midpoint_count (a:=11701985280) (b:=11703886978) (c:=11705794560) (lo:=528710082) (mid:=528792243) (hi:=528874788) (u:=82161) (v:=82545) b478_504 b504_531 c478 c531 (by decide) (by decide)
private theorem c491 : Nat.count Nat.Prime 11703202114=528762678 :=
  midpoint_count (a:=11701985280) (b:=11703202114) (c:=11703886978) (lo:=528710082) (mid:=528762678) (hi:=528792243) (u:=52596) (v:=29565) b478_491 b491_504 c478 c504 (by decide) (by decide)
private theorem c484 : Nat.count Nat.Prime 11702476800=528731331 :=
  midpoint_count (a:=11701985280) (b:=11702476800) (c:=11703202114) (lo:=528710082) (mid:=528731331) (hi:=528762678) (u:=21249) (v:=31347) b478_484 b484_491 c478 c491 (by decide) (by decide)
private theorem c481 : Nat.count Nat.Prime 11702298215=528723721 :=
  midpoint_count (a:=11701985280) (b:=11702298215) (c:=11702476800) (lo:=528710082) (mid:=528723721) (hi:=528731331) (u:=13639) (v:=7610) b478_481 b481_484 c478 c484 (by decide) (by decide)
private theorem c482 : Nat.count Nat.Prime 11702353920=528726139 :=
  midpoint_count (a:=11702298215) (b:=11702353920) (c:=11702476800) (lo:=528723721) (mid:=528726139) (hi:=528731331) (u:=2418) (v:=5192) CensusBounds32768At390074368.bound11702298215_11702353920 b482_484 c481 c484 (by decide) (by decide)
private theorem c483 : Nat.count Nat.Prime 11702380382=528727239 :=
  midpoint_count (a:=11702353920) (b:=11702380382) (c:=11702476800) (lo:=528726139) (mid:=528727239) (hi:=528731331) (u:=1100) (v:=4092) CensusBounds32768At390074368.bound11702353920_11702380382 CensusBounds32768At390074368.bound11702380382_11702476800 c482 c484 (by decide) (by decide)
private theorem c487 : Nat.count Nat.Prime 11702845440=528747361 :=
  midpoint_count (a:=11702476800) (b:=11702845440) (c:=11703202114) (lo:=528731331) (mid:=528747361) (hi:=528762678) (u:=16030) (v:=15317) b484_487 b487_491 c484 c491 (by decide) (by decide)
private theorem c489 : Nat.count Nat.Prime 11703037758=528755670 :=
  midpoint_count (a:=11702845440) (b:=11703037758) (c:=11703202114) (lo:=528747361) (mid:=528755670) (hi:=528762678) (u:=8309) (v:=7008) b487_489 b489_491 c487 c491 (by decide) (by decide)
private theorem c497 : Nat.count Nat.Prime 11703530839=528776861 :=
  midpoint_count (a:=11703202114) (b:=11703530839) (c:=11703886978) (lo:=528762678) (mid:=528776861) (hi:=528792243) (u:=14183) (v:=15382) b491_497 b497_504 c491 c504 (by decide) (by decide)
private theorem c494 : Nat.count Nat.Prime 11703311687=528767431 :=
  midpoint_count (a:=11703202114) (b:=11703311687) (c:=11703530839) (lo:=528762678) (mid:=528767431) (hi:=528776861) (u:=4753) (v:=9430) b491_494 b494_497 c491 c497 (by decide) (by decide)
private theorem c492 : Nat.count Nat.Prime 11703214080=528763196 :=
  midpoint_count (a:=11703202114) (b:=11703214080) (c:=11703311687) (lo:=528762678) (mid:=528763196) (hi:=528767431) (u:=518) (v:=4235) CensusBounds32768At390074368.bound11703202114_11703214080 b492_494 c491 c494 (by decide) (by decide)
private theorem c493 : Nat.count Nat.Prime 11703284293=528766224 :=
  midpoint_count (a:=11703214080) (b:=11703284293) (c:=11703311687) (lo:=528763196) (mid:=528766224) (hi:=528767431) (u:=3028) (v:=1207) CensusBounds32768At390107136.bound11703214080_11703284293 CensusBounds32768At390107136.bound11703284293_11703311687 c492 c494 (by decide) (by decide)
private theorem c500 : Nat.count Nat.Prime 11703705600=528784290 :=
  midpoint_count (a:=11703530839) (b:=11703705600) (c:=11703886978) (lo:=528776861) (mid:=528784290) (hi:=528792243) (u:=7429) (v:=7953) b497_500 b500_504 c497 c504 (by decide) (by decide)
private theorem c498 : Nat.count Nat.Prime 11703582720=528779066 :=
  midpoint_count (a:=11703530839) (b:=11703582720) (c:=11703705600) (lo:=528776861) (mid:=528779066) (hi:=528784290) (u:=2205) (v:=5224) CensusBounds32768At390107136.bound11703530839_11703582720 b498_500 c497 c500 (by decide) (by decide)
private theorem c499 : Nat.count Nat.Prime 11703695208=528783867 :=
  midpoint_count (a:=11703582720) (b:=11703695208) (c:=11703705600) (lo:=528779066) (mid:=528783867) (hi:=528784290) (u:=4801) (v:=423) CensusBounds32768At390107136.bound11703582720_11703695208 CensusBounds32768At390107136.bound11703695208_11703705600 c498 c500 (by decide) (by decide)
private theorem c502 : Nat.count Nat.Prime 11703828480=528789661 :=
  midpoint_count (a:=11703705600) (b:=11703828480) (c:=11703886978) (lo:=528784290) (mid:=528789661) (hi:=528792243) (u:=5371) (v:=2582) b500_502 b502_504 c500 c504 (by decide) (by decide)
private theorem c501 : Nat.count Nat.Prime 11703804790=528788656 :=
  midpoint_count (a:=11703705600) (b:=11703804790) (c:=11703828480) (lo:=528784290) (mid:=528788656) (hi:=528789661) (u:=4366) (v:=1005) CensusBounds32768At390107136.bound11703705600_11703804790 CensusBounds32768At390107136.bound11703804790_11703828480 c500 c502 (by decide) (by decide)
private theorem c503 : Nat.count Nat.Prime 11703859582=528791030 :=
  midpoint_count (a:=11703828480) (b:=11703859582) (c:=11703886978) (lo:=528789661) (mid:=528791030) (hi:=528792243) (u:=1369) (v:=1213) CensusBounds32768At390107136.bound11703828480_11703859582 CensusBounds32768At390107136.bound11703859582_11703886978 c502 c504 (by decide) (by decide)
private theorem c517 : Nat.count Nat.Prime 11704791123=528831454 :=
  midpoint_count (a:=11703886978) (b:=11704791123) (c:=11705794560) (lo:=528792243) (mid:=528831454) (hi:=528874788) (u:=39211) (v:=43334) b504_517 b517_531 c504 c531 (by decide) (by decide)
private theorem c510 : Nat.count Nat.Prime 11704320000=528811037 :=
  midpoint_count (a:=11703886978) (b:=11704320000) (c:=11704791123) (lo:=528792243) (mid:=528811037) (hi:=528831454) (u:=18794) (v:=20417) b504_510 b510_517 c504 c517 (by decide) (by decide)
private theorem c507 : Nat.count Nat.Prime 11704074240=528800346 :=
  midpoint_count (a:=11703886978) (b:=11704074240) (c:=11704320000) (lo:=528792243) (mid:=528800346) (hi:=528811037) (u:=8103) (v:=10691) b504_507 b507_510 c504 c510 (by decide) (by decide)
private theorem c505 : Nat.count Nat.Prime 11703951360=528794993 :=
  midpoint_count (a:=11703886978) (b:=11703951360) (c:=11704074240) (lo:=528792243) (mid:=528794993) (hi:=528800346) (u:=2750) (v:=5353) CensusBounds32768At390107136.bound11703886978_11703951360 b505_507 c504 c507 (by decide) (by decide)
private theorem c506 : Nat.count Nat.Prime 11704023961=528798184 :=
  midpoint_count (a:=11703951360) (b:=11704023961) (c:=11704074240) (lo:=528794993) (mid:=528798184) (hi:=528800346) (u:=3191) (v:=2162) CensusBounds32768At390107136.bound11703951360_11704023961 CensusBounds32768At390107136.bound11704023961_11704074240 c505 c507 (by decide) (by decide)
private theorem c508 : Nat.count Nat.Prime 11704197120=528805693 :=
  midpoint_count (a:=11704074240) (b:=11704197120) (c:=11704320000) (lo:=528800346) (mid:=528805693) (hi:=528811037) (u:=5347) (v:=5344) CensusBounds32768At390107136.bound11704074240_11704197120 b508_510 c507 c510 (by decide) (by decide)
private theorem c509 : Nat.count Nat.Prime 11704297936=528810089 :=
  midpoint_count (a:=11704197120) (b:=11704297936) (c:=11704320000) (lo:=528805693) (mid:=528810089) (hi:=528811037) (u:=4396) (v:=948) CensusBounds32768At390139904.bound11704197120_11704297936 CensusBounds32768At390139904.bound11704297936_11704320000 c508 c510 (by decide) (by decide)
private theorem c513 : Nat.count Nat.Prime 11704565760=528821660 :=
  midpoint_count (a:=11704320000) (b:=11704565760) (c:=11704791123) (lo:=528811037) (mid:=528821660) (hi:=528831454) (u:=10623) (v:=9794) b510_513 b513_517 c510 c517 (by decide) (by decide)
private theorem c511 : Nat.count Nat.Prime 11704352732=528812458 :=
  midpoint_count (a:=11704320000) (b:=11704352732) (c:=11704565760) (lo:=528811037) (mid:=528812458) (hi:=528821660) (u:=1421) (v:=9202) CensusBounds32768At390139904.bound11704320000_11704352732 b511_513 c510 c513 (by decide) (by decide)
private theorem c515 : Nat.count Nat.Prime 11704688640=528826973 :=
  midpoint_count (a:=11704565760) (b:=11704688640) (c:=11704791123) (lo:=528821660) (mid:=528826973) (hi:=528831454) (u:=5313) (v:=4481) b513_515 b515_517 c513 c517 (by decide) (by decide)
private theorem c514 : Nat.count Nat.Prime 11704626722=528824325 :=
  midpoint_count (a:=11704565760) (b:=11704626722) (c:=11704688640) (lo:=528821660) (mid:=528824325) (hi:=528826973) (u:=2665) (v:=2648) CensusBounds32768At390139904.bound11704565760_11704626722 CensusBounds32768At390139904.bound11704626722_11704688640 c513 c515 (by decide) (by decide)
private theorem c516 : Nat.count Nat.Prime 11704763722=528830266 :=
  midpoint_count (a:=11704688640) (b:=11704763722) (c:=11704791123) (lo:=528826973) (mid:=528830266) (hi:=528831454) (u:=3293) (v:=1188) CensusBounds32768At390139904.bound11704688640_11704763722 CensusBounds32768At390139904.bound11704763722_11704791123 c515 c517 (by decide) (by decide)
private theorem c524 : Nat.count Nat.Prime 11705180160=528848307 :=
  midpoint_count (a:=11704791123) (b:=11705180160) (c:=11705794560) (lo:=528831454) (mid:=528848307) (hi:=528874788) (u:=16853) (v:=26481) b517_524 b524_531 c517 c531 (by decide) (by decide)
private theorem c520 : Nat.count Nat.Prime 11705037732=528842176 :=
  midpoint_count (a:=11704791123) (b:=11705037732) (c:=11705180160) (lo:=528831454) (mid:=528842176) (hi:=528848307) (u:=10722) (v:=6131) b517_520 b520_524 c517 c524 (by decide) (by decide)
private theorem c522 : Nat.count Nat.Prime 11705119937=528845737 :=
  midpoint_count (a:=11705037732) (b:=11705119937) (c:=11705180160) (lo:=528842176) (mid:=528845737) (hi:=528848307) (u:=3561) (v:=2570) b520_522 b522_524 c520 c524 (by decide) (by decide)
private theorem c523 : Nat.count Nat.Prime 11705174741=528848095 :=
  midpoint_count (a:=11705119937) (b:=11705174741) (c:=11705180160) (lo:=528845737) (mid:=528848095) (hi:=528848307) (u:=2358) (v:=212) CensusBounds32768At390139904.bound11705119937_11705174741 CensusBounds32768At390139904.bound11705174741_11705180160 c522 c524 (by decide) (by decide)
private theorem c527 : Nat.count Nat.Prime 11705448770=528859852 :=
  midpoint_count (a:=11705180160) (b:=11705448770) (c:=11705794560) (lo:=528848307) (mid:=528859852) (hi:=528874788) (u:=11545) (v:=14936) b524_527 b527_531 c524 c531 (by decide) (by decide)
private theorem c529 : Nat.count Nat.Prime 11705548800=528864145 :=
  midpoint_count (a:=11705448770) (b:=11705548800) (c:=11705794560) (lo:=528859852) (mid:=528864145) (hi:=528874788) (u:=4293) (v:=10643) b527_529 b529_531 c527 c531 (by decide) (by decide)
private theorem c528 : Nat.count Nat.Prime 11705503577=528862225 :=
  midpoint_count (a:=11705448770) (b:=11705503577) (c:=11705548800) (lo:=528859852) (mid:=528862225) (hi:=528864145) (u:=2373) (v:=1920) CensusBounds32768At390172672.bound11705448770_11705503577 CensusBounds32768At390172672.bound11705503577_11705548800 c527 c529 (by decide) (by decide)
private theorem c584 : Nat.count Nat.Prime 11709726720=529043845 :=
  midpoint_count (a:=11705794560) (b:=11709726720) (c:=11713658880) (lo:=528874788) (mid:=529043845) (hi:=529213074) (u:=169057) (v:=169229) b531_584 b584_638 c531 c638 (by decide) (by decide)
private theorem c557 : Nat.count Nat.Prime 11707915605=528965865 :=
  midpoint_count (a:=11705794560) (b:=11707915605) (c:=11709726720) (lo:=528874788) (mid:=528965865) (hi:=529043845) (u:=91077) (v:=77980) b531_557 b557_584 c531 c584 (by decide) (by decide)
private theorem c544 : Nat.count Nat.Prime 11707023360=528927376 :=
  midpoint_count (a:=11705794560) (b:=11707023360) (c:=11707915605) (lo:=528874788) (mid:=528927376) (hi:=528965865) (u:=52588) (v:=38489) b531_544 b544_557 c531 c557 (by decide) (by decide)
private theorem c537 : Nat.count Nat.Prime 11706286080=528895837 :=
  midpoint_count (a:=11705794560) (b:=11706286080) (c:=11707023360) (lo:=528874788) (mid:=528895837) (hi:=528927376) (u:=21049) (v:=31539) b531_537 b537_544 c531 c544 (by decide) (by decide)
private theorem c534 : Nat.count Nat.Prime 11706040320=528885274 :=
  midpoint_count (a:=11705794560) (b:=11706040320) (c:=11706286080) (lo:=528874788) (mid:=528885274) (hi:=528895837) (u:=10486) (v:=10563) b531_534 b534_537 c531 c537 (by decide) (by decide)
private theorem c532 : Nat.count Nat.Prime 11705917440=528880072 :=
  midpoint_count (a:=11705794560) (b:=11705917440) (c:=11706040320) (lo:=528874788) (mid:=528880072) (hi:=528885274) (u:=5284) (v:=5202) CensusBounds32768At390172672.bound11705794560_11705917440 b532_534 c531 c534 (by decide) (by decide)
private theorem c533 : Nat.count Nat.Prime 11705996866=528883389 :=
  midpoint_count (a:=11705917440) (b:=11705996866) (c:=11706040320) (lo:=528880072) (mid:=528883389) (hi:=528885274) (u:=3317) (v:=1885) CensusBounds32768At390172672.bound11705917440_11705996866 CensusBounds32768At390172672.bound11705996866_11706040320 c532 c534 (by decide) (by decide)
private theorem c535 : Nat.count Nat.Prime 11706079084=528886925 :=
  midpoint_count (a:=11706040320) (b:=11706079084) (c:=11706286080) (lo:=528885274) (mid:=528886925) (hi:=528895837) (u:=1651) (v:=8912) CensusBounds32768At390172672.bound11706040320_11706079084 b535_537 c534 c537 (by decide) (by decide)
private theorem c540 : Nat.count Nat.Prime 11706654720=528911629 :=
  midpoint_count (a:=11706286080) (b:=11706654720) (c:=11707023360) (lo:=528895837) (mid:=528911629) (hi:=528927376) (u:=15792) (v:=15747) b537_540 b540_544 c537 c544 (by decide) (by decide)
private theorem c542 : Nat.count Nat.Prime 11706777600=528916855 :=
  midpoint_count (a:=11706654720) (b:=11706777600) (c:=11707023360) (lo:=528911629) (mid:=528916855) (hi:=528927376) (u:=5226) (v:=10521) b540_542 b542_544 c540 c544 (by decide) (by decide)
private theorem c541 : Nat.count Nat.Prime 11706682058=528912805 :=
  midpoint_count (a:=11706654720) (b:=11706682058) (c:=11706777600) (lo:=528911629) (mid:=528912805) (hi:=528916855) (u:=1176) (v:=4050) CensusBounds32768At390205440.bound11706654720_11706682058 CensusBounds32768At390205440.bound11706682058_11706777600 c540 c542 (by decide) (by decide)
private theorem c550 : Nat.count Nat.Prime 11707514880=528948531 :=
  midpoint_count (a:=11707023360) (b:=11707514880) (c:=11707915605) (lo:=528927376) (mid:=528948531) (hi:=528965865) (u:=21155) (v:=17334) b544_550 b550_557 c544 c557 (by decide) (by decide)
private theorem c547 : Nat.count Nat.Prime 11707269120=528938003 :=
  midpoint_count (a:=11707023360) (b:=11707269120) (c:=11707514880) (lo:=528927376) (mid:=528938003) (hi:=528948531) (u:=10627) (v:=10528) b544_547 b547_550 c544 c550 (by decide) (by decide)
private theorem c545 : Nat.count Nat.Prime 11707146240=528932660 :=
  midpoint_count (a:=11707023360) (b:=11707146240) (c:=11707269120) (lo:=528927376) (mid:=528932660) (hi:=528938003) (u:=5284) (v:=5343) CensusBounds32768At390205440.bound11707023360_11707146240 b545_547 c544 c547 (by decide) (by decide)
private theorem c546 : Nat.count Nat.Prime 11707257681=528937469 :=
  midpoint_count (a:=11707146240) (b:=11707257681) (c:=11707269120) (lo:=528932660) (mid:=528937469) (hi:=528938003) (u:=4809) (v:=534) CensusBounds32768At390238208.bound11707146240_11707257681 CensusBounds32768At390238208.bound11707257681_11707269120 c545 c547 (by decide) (by decide)
private theorem c548 : Nat.count Nat.Prime 11707392000=528943286 :=
  midpoint_count (a:=11707269120) (b:=11707392000) (c:=11707514880) (lo:=528938003) (mid:=528943286) (hi:=528948531) (u:=5283) (v:=5245) CensusBounds32768At390238208.bound11707269120_11707392000 b548_550 c547 c550 (by decide) (by decide)
private theorem c549 : Nat.count Nat.Prime 11707422155=528944585 :=
  midpoint_count (a:=11707392000) (b:=11707422155) (c:=11707514880) (lo:=528943286) (mid:=528944585) (hi:=528948531) (u:=1299) (v:=3946) CensusBounds32768At390238208.bound11707392000_11707422155 CensusBounds32768At390238208.bound11707422155_11707514880 c548 c550 (by decide) (by decide)
private theorem c553 : Nat.count Nat.Prime 11707668875=528955243 :=
  midpoint_count (a:=11707514880) (b:=11707668875) (c:=11707915605) (lo:=528948531) (mid:=528955243) (hi:=528965865) (u:=6712) (v:=10622) b550_553 b553_557 c550 c557 (by decide) (by decide)
private theorem c551 : Nat.count Nat.Prime 11707559220=528950426 :=
  midpoint_count (a:=11707514880) (b:=11707559220) (c:=11707668875) (lo:=528948531) (mid:=528950426) (hi:=528955243) (u:=1895) (v:=4817) CensusBounds32768At390238208.bound11707514880_11707559220 b551_553 c550 c553 (by decide) (by decide)
private theorem c555 : Nat.count Nat.Prime 11707833361=528962350 :=
  midpoint_count (a:=11707668875) (b:=11707833361) (c:=11707915605) (lo:=528955243) (mid:=528962350) (hi:=528965865) (u:=7107) (v:=3515) b553_555 b555_557 c553 c557 (by decide) (by decide)
private theorem c570 : Nat.count Nat.Prime 11708866560=529006816 :=
  midpoint_count (a:=11707915605) (b:=11708866560) (c:=11709726720) (lo:=528965865) (mid:=529006816) (hi:=529043845) (u:=40951) (v:=37029) b557_570 b570_584 c557 c584 (by decide) (by decide)
private theorem c563 : Nat.count Nat.Prime 11708326845=528983642 :=
  midpoint_count (a:=11707915605) (b:=11708326845) (c:=11708866560) (lo:=528965865) (mid:=528983642) (hi:=529006816) (u:=17777) (v:=23174) b557_563 b563_570 c557 c570 (by decide) (by decide)
private theorem c560 : Nat.count Nat.Prime 11708129280=528975115 :=
  midpoint_count (a:=11707915605) (b:=11708129280) (c:=11708326845) (lo:=528965865) (mid:=528975115) (hi:=528983642) (u:=9250) (v:=8527) b557_560 b560_563 c557 c563 (by decide) (by decide)
private theorem c558 : Nat.count Nat.Prime 11708006400=528969799 :=
  midpoint_count (a:=11707915605) (b:=11708006400) (c:=11708129280) (lo:=528965865) (mid:=528969799) (hi:=528975115) (u:=3934) (v:=5316) CensusBounds32768At390238208.bound11707915605_11708006400 b558_560 c557 c560 (by decide) (by decide)
private theorem c559 : Nat.count Nat.Prime 11708080098=528972974 :=
  midpoint_count (a:=11708006400) (b:=11708080098) (c:=11708129280) (lo:=528969799) (mid:=528972974) (hi:=528975115) (u:=3175) (v:=2141) CensusBounds32768At390238208.bound11708006400_11708080098 CensusBounds32768At390238208.bound11708080098_11708129280 c558 c560 (by decide) (by decide)
private theorem c561 : Nat.count Nat.Prime 11708244595=528980076 :=
  midpoint_count (a:=11708129280) (b:=11708244595) (c:=11708326845) (lo:=528975115) (mid:=528980076) (hi:=528983642) (u:=4961) (v:=3566) CensusBounds32768At390270976.bound11708129280_11708244595 b561_563 c560 c563 (by decide) (by decide)
private theorem c566 : Nat.count Nat.Prime 11708463932=528989568 :=
  midpoint_count (a:=11708326845) (b:=11708463932) (c:=11708866560) (lo:=528983642) (mid:=528989568) (hi:=529006816) (u:=5926) (v:=17248) b563_566 b566_570 c563 c570 (by decide) (by decide)
private theorem c564 : Nat.count Nat.Prime 11708375040=528985717 :=
  midpoint_count (a:=11708326845) (b:=11708375040) (c:=11708463932) (lo:=528983642) (mid:=528985717) (hi:=528989568) (u:=2075) (v:=3851) CensusBounds32768At390270976.bound11708326845_11708375040 b564_566 c563 c566 (by decide) (by decide)
private theorem c565 : Nat.count Nat.Prime 11708381680=528985989 :=
  midpoint_count (a:=11708375040) (b:=11708381680) (c:=11708463932) (lo:=528985717) (mid:=528985989) (hi:=528989568) (u:=272) (v:=3579) CensusBounds32768At390270976.bound11708375040_11708381680 CensusBounds32768At390270976.bound11708381680_11708463932 c564 c566 (by decide) (by decide)
private theorem c577 : Nat.count Nat.Prime 11709149413=529019048 :=
  midpoint_count (a:=11708866560) (b:=11709149413) (c:=11709726720) (lo:=529006816) (mid:=529019048) (hi:=529043845) (u:=12232) (v:=24797) b570_577 b577_584 c570 c584 (by decide) (by decide)
private theorem c573 : Nat.count Nat.Prime 11708989440=529012129 :=
  midpoint_count (a:=11708866560) (b:=11708989440) (c:=11709149413) (lo:=529006816) (mid:=529012129) (hi:=529019048) (u:=5313) (v:=6919) b570_573 b573_577 c570 c577 (by decide) (by decide)
private theorem c571 : Nat.count Nat.Prime 11708875211=529007191 :=
  midpoint_count (a:=11708866560) (b:=11708875211) (c:=11708989440) (lo:=529006816) (mid:=529007191) (hi:=529012129) (u:=375) (v:=4938) CensusBounds32768At390270976.bound11708866560_11708875211 b571_573 c570 c573 (by decide) (by decide)
private theorem c572 : Nat.count Nat.Prime 11708957470=529010764 :=
  midpoint_count (a:=11708875211) (b:=11708957470) (c:=11708989440) (lo:=529007191) (mid:=529010764) (hi:=529012129) (u:=3573) (v:=1365) CensusBounds32768At390270976.bound11708875211_11708957470 CensusBounds32768At390270976.bound11708957470_11708989440 c571 c573 (by decide) (by decide)
private theorem c575 : Nat.count Nat.Prime 11709067151=529015496 :=
  midpoint_count (a:=11708989440) (b:=11709067151) (c:=11709149413) (lo:=529012129) (mid:=529015496) (hi:=529019048) (u:=3367) (v:=3552) b573_575 b575_577 c573 c577 (by decide) (by decide)
private theorem c574 : Nat.count Nat.Prime 11709039730=529014336 :=
  midpoint_count (a:=11708989440) (b:=11709039730) (c:=11709067151) (lo:=529012129) (mid:=529014336) (hi:=529015496) (u:=2207) (v:=1160) CensusBounds32768At390270976.bound11708989440_11709039730 CensusBounds32768At390270976.bound11709039730_11709067151 c573 c575 (by decide) (by decide)
private theorem c580 : Nat.count Nat.Prime 11709368784=529028437 :=
  midpoint_count (a:=11709149413) (b:=11709368784) (c:=11709726720) (lo:=529019048) (mid:=529028437) (hi:=529043845) (u:=9389) (v:=15408) b577_580 b580_584 c577 c584 (by decide) (by decide)
private theorem c582 : Nat.count Nat.Prime 11709603840=529038584 :=
  midpoint_count (a:=11709368784) (b:=11709603840) (c:=11709726720) (lo:=529028437) (mid:=529038584) (hi:=529043845) (u:=10147) (v:=5261) b580_582 b582_584 c580 c584 (by decide) (by decide)
private theorem c583 : Nat.count Nat.Prime 11709615586=529039084 :=
  midpoint_count (a:=11709603840) (b:=11709615586) (c:=11709726720) (lo:=529038584) (mid:=529039084) (hi:=529043845) (u:=500) (v:=4761) CensusBounds32768At390303744.bound11709603840_11709615586 CensusBounds32768At390303744.bound11709615586_11709726720 c582 c584 (by decide) (by decide)
private theorem c611 : Nat.count Nat.Prime 11711815680=529134112 :=
  midpoint_count (a:=11709726720) (b:=11711815680) (c:=11713658880) (lo:=529043845) (mid:=529134112) (hi:=529213074) (u:=90267) (v:=78962) b584_611 b611_638 c584 c638 (by decide) (by decide)
private theorem c597 : Nat.count Nat.Prime 11710794894=529090042 :=
  midpoint_count (a:=11709726720) (b:=11710794894) (c:=11711815680) (lo:=529043845) (mid:=529090042) (hi:=529134112) (u:=46197) (v:=44070) b584_597 b597_611 c584 c611 (by decide) (by decide)
private theorem c590 : Nat.count Nat.Prime 11710218240=529065184 :=
  midpoint_count (a:=11709726720) (b:=11710218240) (c:=11710794894) (lo:=529043845) (mid:=529065184) (hi:=529090042) (u:=21339) (v:=24858) b584_590 b590_597 c584 c597 (by decide) (by decide)
private theorem c587 : Nat.count Nat.Prime 11709972480=529054505 :=
  midpoint_count (a:=11709726720) (b:=11709972480) (c:=11710218240) (lo:=529043845) (mid:=529054505) (hi:=529065184) (u:=10660) (v:=10679) b584_587 b587_590 c584 c590 (by decide) (by decide)
private theorem c585 : Nat.count Nat.Prime 11709849600=529049193 :=
  midpoint_count (a:=11709726720) (b:=11709849600) (c:=11709972480) (lo:=529043845) (mid:=529049193) (hi:=529054505) (u:=5348) (v:=5312) CensusBounds32768At390303744.bound11709726720_11709849600 b585_587 c584 c587 (by decide) (by decide)
private theorem c586 : Nat.count Nat.Prime 11709862398=529049738 :=
  midpoint_count (a:=11709849600) (b:=11709862398) (c:=11709972480) (lo:=529049193) (mid:=529049738) (hi:=529054505) (u:=545) (v:=4767) CensusBounds32768At390303744.bound11709849600_11709862398 CensusBounds32768At390303744.bound11709862398_11709972480 c585 c587 (by decide) (by decide)
private theorem c588 : Nat.count Nat.Prime 11710026945=529056843 :=
  midpoint_count (a:=11709972480) (b:=11710026945) (c:=11710218240) (lo:=529054505) (mid:=529056843) (hi:=529065184) (u:=2338) (v:=8341) CensusBounds32768At390303744.bound11709972480_11710026945 b588_590 c587 c590 (by decide) (by decide)
private theorem c593 : Nat.count Nat.Prime 11710464000=529075698 :=
  midpoint_count (a:=11710218240) (b:=11710464000) (c:=11710794894) (lo:=529065184) (mid:=529075698) (hi:=529090042) (u:=10514) (v:=14344) b590_593 b593_597 c590 c597 (by decide) (by decide)
private theorem c591 : Nat.count Nat.Prime 11710301201=529068726 :=
  midpoint_count (a:=11710218240) (b:=11710301201) (c:=11710464000) (lo:=529065184) (mid:=529068726) (hi:=529075698) (u:=3542) (v:=6972) CensusBounds32768At390336512.bound11710218240_11710301201 b591_593 c590 c593 (by decide) (by decide)
private theorem c595 : Nat.count Nat.Prime 11710586880=529081078 :=
  midpoint_count (a:=11710464000) (b:=11710586880) (c:=11710794894) (lo:=529075698) (mid:=529081078) (hi:=529090042) (u:=5380) (v:=8964) b593_595 b595_597 c593 c597 (by decide) (by decide)
private theorem c594 : Nat.count Nat.Prime 11710520615=529078148 :=
  midpoint_count (a:=11710464000) (b:=11710520615) (c:=11710586880) (lo:=529075698) (mid:=529078148) (hi:=529081078) (u:=2450) (v:=2930) CensusBounds32768At390336512.bound11710464000_11710520615 CensusBounds32768At390336512.bound11710520615_11710586880 c593 c595 (by decide) (by decide)
private theorem c604 : Nat.count Nat.Prime 11711201280=529107617 :=
  midpoint_count (a:=11710794894) (b:=11711201280) (c:=11711815680) (lo:=529090042) (mid:=529107617) (hi:=529134112) (u:=17575) (v:=26495) b597_604 b604_611 c597 c611 (by decide) (by decide)
private theorem c600 : Nat.count Nat.Prime 11710955520=529096983 :=
  midpoint_count (a:=11710794894) (b:=11710955520) (c:=11711201280) (lo:=529090042) (mid:=529096983) (hi:=529107617) (u:=6941) (v:=10634) b597_600 b600_604 c597 c604 (by decide) (by decide)
private theorem c598 : Nat.count Nat.Prime 11710832640=529091644 :=
  midpoint_count (a:=11710794894) (b:=11710832640) (c:=11710955520) (lo:=529090042) (mid:=529091644) (hi:=529096983) (u:=1602) (v:=5339) CensusBounds32768At390336512.bound11710794894_11710832640 b598_600 c597 c600 (by decide) (by decide)
private theorem c599 : Nat.count Nat.Prime 11710932038=529095965 :=
  midpoint_count (a:=11710832640) (b:=11710932038) (c:=11710955520) (lo:=529091644) (mid:=529095965) (hi:=529096983) (u:=4321) (v:=1018) CensusBounds32768At390336512.bound11710832640_11710932038 CensusBounds32768At390336512.bound11710932038_11710955520 c598 c600 (by decide) (by decide)
private theorem c602 : Nat.count Nat.Prime 11711078400=529102309 :=
  midpoint_count (a:=11710955520) (b:=11711078400) (c:=11711201280) (lo:=529096983) (mid:=529102309) (hi:=529107617) (u:=5326) (v:=5308) b600_602 b602_604 c600 c604 (by decide) (by decide)
private theorem c601 : Nat.count Nat.Prime 11710959468=529097152 :=
  midpoint_count (a:=11710955520) (b:=11710959468) (c:=11711078400) (lo:=529096983) (mid:=529097152) (hi:=529102309) (u:=169) (v:=5157) CensusBounds32768At390336512.bound11710955520_11710959468 CensusBounds32768At390336512.bound11710959468_11711078400 c600 c602 (by decide) (by decide)
private theorem c603 : Nat.count Nat.Prime 11711124046=529104260 :=
  midpoint_count (a:=11711078400) (b:=11711124046) (c:=11711201280) (lo:=529102309) (mid:=529104260) (hi:=529107617) (u:=1951) (v:=3357) CensusBounds32768At390369280.bound11711078400_11711124046 CensusBounds32768At390369280.bound11711124046_11711201280 c602 c604 (by decide) (by decide)
private theorem c607 : Nat.count Nat.Prime 11711447040=529118258 :=
  midpoint_count (a:=11711201280) (b:=11711447040) (c:=11711815680) (lo:=529107617) (mid:=529118258) (hi:=529134112) (u:=10641) (v:=15854) b604_607 b607_611 c604 c611 (by decide) (by decide)
private theorem c605 : Nat.count Nat.Prime 11711324160=529112897 :=
  midpoint_count (a:=11711201280) (b:=11711324160) (c:=11711447040) (lo:=529107617) (mid:=529112897) (hi:=529118258) (u:=5280) (v:=5361) CensusBounds32768At390369280.bound11711201280_11711324160 b605_607 c604 c607 (by decide) (by decide)
private theorem c606 : Nat.count Nat.Prime 11711343491=529113749 :=
  midpoint_count (a:=11711324160) (b:=11711343491) (c:=11711447040) (lo:=529112897) (mid:=529113749) (hi:=529118258) (u:=852) (v:=4509) CensusBounds32768At390369280.bound11711324160_11711343491 CensusBounds32768At390369280.bound11711343491_11711447040 c605 c607 (by decide) (by decide)
private theorem c609 : Nat.count Nat.Prime 11711692800=529128809 :=
  midpoint_count (a:=11711447040) (b:=11711692800) (c:=11711815680) (lo:=529118258) (mid:=529128809) (hi:=529134112) (u:=10551) (v:=5303) b607_609 b609_611 c607 c611 (by decide) (by decide)
private theorem c610 : Nat.count Nat.Prime 11711754972=529131512 :=
  midpoint_count (a:=11711692800) (b:=11711754972) (c:=11711815680) (lo:=529128809) (mid:=529131512) (hi:=529134112) (u:=2703) (v:=2600) CensusBounds32768At390369280.bound11711692800_11711754972 CensusBounds32768At390369280.bound11711754972_11711815680 c609 c611 (by decide) (by decide)
private theorem c624 : Nat.count Nat.Prime 11712552960=529165843 :=
  midpoint_count (a:=11711815680) (b:=11712552960) (c:=11713658880) (lo:=529134112) (mid:=529165843) (hi:=529213074) (u:=31731) (v:=47231) b611_624 b624_638 c611 c638 (by decide) (by decide)
private theorem c617 : Nat.count Nat.Prime 11712166482=529149166 :=
  midpoint_count (a:=11711815680) (b:=11712166482) (c:=11712552960) (lo:=529134112) (mid:=529149166) (hi:=529165843) (u:=15054) (v:=16677) b611_617 b617_624 c611 c624 (by decide) (by decide)
private theorem c614 : Nat.count Nat.Prime 11712029309=529143288 :=
  midpoint_count (a:=11711815680) (b:=11712029309) (c:=11712166482) (lo:=529134112) (mid:=529143288) (hi:=529149166) (u:=9176) (v:=5878) b611_614 b614_617 c611 c617 (by decide) (by decide)
private theorem c612 : Nat.count Nat.Prime 11711837272=529135044 :=
  midpoint_count (a:=11711815680) (b:=11711837272) (c:=11712029309) (lo:=529134112) (mid:=529135044) (hi:=529143288) (u:=932) (v:=8244) CensusBounds32768At390369280.bound11711815680_11711837272 b612_614 c611 c614 (by decide) (by decide)
private theorem c615 : Nat.count Nat.Prime 11712061440=529144681 :=
  midpoint_count (a:=11712029309) (b:=11712061440) (c:=11712166482) (lo:=529143288) (mid:=529144681) (hi:=529149166) (u:=1393) (v:=4485) CensusBounds32768At390369280.bound11712029309_11712061440 b615_617 c614 c617 (by decide) (by decide)
private theorem c616 : Nat.count Nat.Prime 11712084178=529145636 :=
  midpoint_count (a:=11712061440) (b:=11712084178) (c:=11712166482) (lo:=529144681) (mid:=529145636) (hi:=529149166) (u:=955) (v:=3530) CensusBounds32768At390402048.bound11712061440_11712084178 CensusBounds32768At390402048.bound11712084178_11712166482 c615 c617 (by decide) (by decide)
private theorem c620 : Nat.count Nat.Prime 11712307200=529155230 :=
  midpoint_count (a:=11712166482) (b:=11712307200) (c:=11712552960) (lo:=529149166) (mid:=529155230) (hi:=529165843) (u:=6064) (v:=10613) b617_620 b620_624 c617 c624 (by decide) (by decide)
private theorem c618 : Nat.count Nat.Prime 11712184320=529149926 :=
  midpoint_count (a:=11712166482) (b:=11712184320) (c:=11712307200) (lo:=529149166) (mid:=529149926) (hi:=529155230) (u:=760) (v:=5304) CensusBounds32768At390402048.bound11712166482_11712184320 b618_620 c617 c620 (by decide) (by decide)
private theorem c619 : Nat.count Nat.Prime 11712248787=529152749 :=
  midpoint_count (a:=11712184320) (b:=11712248787) (c:=11712307200) (lo:=529149926) (mid:=529152749) (hi:=529155230) (u:=2823) (v:=2481) CensusBounds32768At390402048.bound11712184320_11712248787 CensusBounds32768At390402048.bound11712248787_11712307200 c618 c620 (by decide) (by decide)
private theorem c622 : Nat.count Nat.Prime 11712430080=529160591 :=
  midpoint_count (a:=11712307200) (b:=11712430080) (c:=11712552960) (lo:=529155230) (mid:=529160591) (hi:=529165843) (u:=5361) (v:=5252) b620_622 b622_624 c620 c624 (by decide) (by decide)
private theorem c621 : Nat.count Nat.Prime 11712358530=529157491 :=
  midpoint_count (a:=11712307200) (b:=11712358530) (c:=11712430080) (lo:=529155230) (mid:=529157491) (hi:=529160591) (u:=2261) (v:=3100) CensusBounds32768At390402048.bound11712307200_11712358530 CensusBounds32768At390402048.bound11712358530_11712430080 c620 c622 (by decide) (by decide)
private theorem c623 : Nat.count Nat.Prime 11712440838=529161044 :=
  midpoint_count (a:=11712430080) (b:=11712440838) (c:=11712552960) (lo:=529160591) (mid:=529161044) (hi:=529165843) (u:=453) (v:=4799) CensusBounds32768At390402048.bound11712430080_11712440838 CensusBounds32768At390402048.bound11712440838_11712552960 c622 c624 (by decide) (by decide)
private theorem c631 : Nat.count Nat.Prime 11713167360=529191965 :=
  midpoint_count (a:=11712552960) (b:=11713167360) (c:=11713658880) (lo:=529165843) (mid:=529191965) (hi:=529213074) (u:=26122) (v:=21109) b624_631 b631_638 c624 c638 (by decide) (by decide)
private theorem c627 : Nat.count Nat.Prime 11712852396=529178575 :=
  midpoint_count (a:=11712552960) (b:=11712852396) (c:=11713167360) (lo:=529165843) (mid:=529178575) (hi:=529191965) (u:=12732) (v:=13390) b624_627 b627_631 c624 c631 (by decide) (by decide)
private theorem c629 : Nat.count Nat.Prime 11712921600=529181547 :=
  midpoint_count (a:=11712852396) (b:=11712921600) (c:=11713167360) (lo:=529178575) (mid:=529181547) (hi:=529191965) (u:=2972) (v:=10418) b627_629 b629_631 c627 c631 (by decide) (by decide)
private theorem c628 : Nat.count Nat.Prime 11712907273=529180915 :=
  midpoint_count (a:=11712852396) (b:=11712907273) (c:=11712921600) (lo:=529178575) (mid:=529180915) (hi:=529181547) (u:=2340) (v:=632) CensusBounds32768At390402048.bound11712852396_11712907273 CensusBounds32768At390402048.bound11712907273_11712921600 c627 c629 (by decide) (by decide)
private theorem c634 : Nat.count Nat.Prime 11713290240=529197225 :=
  midpoint_count (a:=11713167360) (b:=11713290240) (c:=11713658880) (lo:=529191965) (mid:=529197225) (hi:=529213074) (u:=5260) (v:=15849) b631_634 b634_638 c631 c638 (by decide) (by decide)
private theorem c632 : Nat.count Nat.Prime 11713181664=529192583 :=
  midpoint_count (a:=11713167360) (b:=11713181664) (c:=11713290240) (lo:=529191965) (mid:=529192583) (hi:=529197225) (u:=618) (v:=4642) CensusBounds32768At390434816.bound11713167360_11713181664 b632_634 c631 c634 (by decide) (by decide)
private theorem c633 : Nat.count Nat.Prime 11713263984=529196085 :=
  midpoint_count (a:=11713181664) (b:=11713263984) (c:=11713290240) (lo:=529192583) (mid:=529196085) (hi:=529197225) (u:=3502) (v:=1140) CensusBounds32768At390434816.bound11713181664_11713263984 CensusBounds32768At390434816.bound11713263984_11713290240 c632 c634 (by decide) (by decide)
private theorem c636 : Nat.count Nat.Prime 11713483509=529205511 :=
  midpoint_count (a:=11713290240) (b:=11713483509) (c:=11713658880) (lo:=529197225) (mid:=529205511) (hi:=529213074) (u:=8286) (v:=7563) b634_636 b636_638 c634 c638 (by decide) (by decide)
private theorem c744 : Nat.count Nat.Prime 11722137600=529578537 :=
  midpoint_count (a:=11713658880) (b:=11722137600) (c:=11729756160) (lo:=529213074) (mid:=529578537) (hi:=529907158) (u:=365463) (v:=328621) b638_744 b744_851 c638 c851 (by decide) (by decide)
private theorem c691 : Nat.count Nat.Prime 11717793353=529391148 :=
  midpoint_count (a:=11713658880) (b:=11717793353) (c:=11722137600) (lo:=529213074) (mid:=529391148) (hi:=529578537) (u:=178074) (v:=187389) b638_691 b691_744 c638 c744 (by decide) (by decide)
private theorem c664 : Nat.count Nat.Prime 11715624960=529297913 :=
  midpoint_count (a:=11713658880) (b:=11715624960) (c:=11717793353) (lo:=529213074) (mid:=529297913) (hi:=529391148) (u:=84839) (v:=93235) b638_664 b664_691 c638 c691 (by decide) (by decide)
private theorem c651 : Nat.count Nat.Prime 11714519040=529250368 :=
  midpoint_count (a:=11713658880) (b:=11714519040) (c:=11715624960) (lo:=529213074) (mid:=529250368) (hi:=529297913) (u:=37294) (v:=47545) b638_651 b651_664 c638 c664 (by decide) (by decide)
private theorem c644 : Nat.count Nat.Prime 11714027520=529229040 :=
  midpoint_count (a:=11713658880) (b:=11714027520) (c:=11714519040) (lo:=529213074) (mid:=529229040) (hi:=529250368) (u:=15966) (v:=21328) b638_644 b644_651 c638 c651 (by decide) (by decide)
private theorem c641 : Nat.count Nat.Prime 11713812811=529219787 :=
  midpoint_count (a:=11713658880) (b:=11713812811) (c:=11714027520) (lo:=529213074) (mid:=529219787) (hi:=529229040) (u:=6713) (v:=9253) b638_641 b641_644 c638 c644 (by decide) (by decide)
private theorem c639 : Nat.count Nat.Prime 11713675600=529213806 :=
  midpoint_count (a:=11713658880) (b:=11713675600) (c:=11713812811) (lo:=529213074) (mid:=529213806) (hi:=529219787) (u:=732) (v:=5981) CensusBounds32768At390434816.bound11713658880_11713675600 b639_641 c638 c641 (by decide) (by decide)
private theorem c642 : Nat.count Nat.Prime 11713895140=529223409 :=
  midpoint_count (a:=11713812811) (b:=11713895140) (c:=11714027520) (lo:=529219787) (mid:=529223409) (hi:=529229040) (u:=3622) (v:=5631) CensusBounds32768At390434816.bound11713812811_11713895140 b642_644 c641 c644 (by decide) (by decide)
private theorem c647 : Nat.count Nat.Prime 11714169577=529235195 :=
  midpoint_count (a:=11714027520) (b:=11714169577) (c:=11714519040) (lo:=529229040) (mid:=529235195) (hi:=529250368) (u:=6155) (v:=15173) b644_647 b647_651 c644 c651 (by decide) (by decide)
private theorem c645 : Nat.count Nat.Prime 11714142133=529233998 :=
  midpoint_count (a:=11714027520) (b:=11714142133) (c:=11714169577) (lo:=529229040) (mid:=529233998) (hi:=529235195) (u:=4958) (v:=1197) CensusBounds32768At390467584.bound11714027520_11714142133 b645_647 c644 c647 (by decide) (by decide)
private theorem c649 : Nat.count Nat.Prime 11714273280=529239657 :=
  midpoint_count (a:=11714169577) (b:=11714273280) (c:=11714519040) (lo:=529235195) (mid:=529239657) (hi:=529250368) (u:=4462) (v:=10711) b647_649 b649_651 c647 c651 (by decide) (by decide)
private theorem c648 : Nat.count Nat.Prime 11714224466=529237550 :=
  midpoint_count (a:=11714169577) (b:=11714224466) (c:=11714273280) (lo:=529235195) (mid:=529237550) (hi:=529239657) (u:=2355) (v:=2107) CensusBounds32768At390467584.bound11714169577_11714224466 CensusBounds32768At390467584.bound11714224466_11714273280 c647 c649 (by decide) (by decide)
private theorem c657 : Nat.count Nat.Prime 11715130208=529276712 :=
  midpoint_count (a:=11714519040) (b:=11715130208) (c:=11715624960) (lo:=529250368) (mid:=529276712) (hi:=529297913) (u:=26344) (v:=21201) b651_657 b657_664 c651 c664 (by decide) (by decide)
private theorem c654 : Nat.count Nat.Prime 11714764800=529260916 :=
  midpoint_count (a:=11714519040) (b:=11714764800) (c:=11715130208) (lo:=529250368) (mid:=529260916) (hi:=529276712) (u:=10548) (v:=15796) b651_654 b654_657 c651 c657 (by decide) (by decide)
private theorem c652 : Nat.count Nat.Prime 11714581257=529253062 :=
  midpoint_count (a:=11714519040) (b:=11714581257) (c:=11714764800) (lo:=529250368) (mid:=529253062) (hi:=529260916) (u:=2694) (v:=7854) CensusBounds32768At390467584.bound11714519040_11714581257 b652_654 c651 c654 (by decide) (by decide)
private theorem c660 : Nat.count Nat.Prime 11715379200=529287329 :=
  midpoint_count (a:=11715130208) (b:=11715379200) (c:=11715624960) (lo:=529276712) (mid:=529287329) (hi:=529297913) (u:=10617) (v:=10584) b657_660 b660_664 c657 c664 (by decide) (by decide)
private theorem c662 : Nat.count Nat.Prime 11715487054=529291941 :=
  midpoint_count (a:=11715379200) (b:=11715487054) (c:=11715624960) (lo:=529287329) (mid:=529291941) (hi:=529297913) (u:=4612) (v:=5972) b660_662 b662_664 c660 c664 (by decide) (by decide)
private theorem c661 : Nat.count Nat.Prime 11715404703=529288421 :=
  midpoint_count (a:=11715379200) (b:=11715404703) (c:=11715487054) (lo:=529287329) (mid:=529288421) (hi:=529291941) (u:=1092) (v:=3520) CensusBounds32768At390500352.bound11715379200_11715404703 CensusBounds32768At390500352.bound11715404703_11715487054 c660 c662 (by decide) (by decide)
private theorem c677 : Nat.count Nat.Prime 11716722458=529344927 :=
  midpoint_count (a:=11715624960) (b:=11716722458) (c:=11717793353) (lo:=529297913) (mid:=529344927) (hi:=529391148) (u:=47014) (v:=46221) b664_677 b677_691 c664 c691 (by decide) (by decide)
private theorem c670 : Nat.count Nat.Prime 11716063544=529316641 :=
  midpoint_count (a:=11715624960) (b:=11716063544) (c:=11716722458) (lo:=529297913) (mid:=529316641) (hi:=529344927) (u:=18728) (v:=28286) b664_670 b670_677 c664 c677 (by decide) (by decide)
private theorem c667 : Nat.count Nat.Prime 11715870720=529308438 :=
  midpoint_count (a:=11715624960) (b:=11715870720) (c:=11716063544) (lo:=529297913) (mid:=529308438) (hi:=529316641) (u:=10525) (v:=8203) b664_667 b667_670 c664 c670 (by decide) (by decide)
private theorem c665 : Nat.count Nat.Prime 11715747840=529303183 :=
  midpoint_count (a:=11715624960) (b:=11715747840) (c:=11715870720) (lo:=529297913) (mid:=529303183) (hi:=529308438) (u:=5270) (v:=5255) CensusBounds32768At390500352.bound11715624960_11715747840 b665_667 c664 c667 (by decide) (by decide)
private theorem c666 : Nat.count Nat.Prime 11715816470=529306064 :=
  midpoint_count (a:=11715747840) (b:=11715816470) (c:=11715870720) (lo:=529303183) (mid:=529306064) (hi:=529308438) (u:=2881) (v:=2374) CensusBounds32768At390500352.bound11715747840_11715816470 CensusBounds32768At390500352.bound11715816470_11715870720 c665 c667 (by decide) (by decide)
private theorem c668 : Nat.count Nat.Prime 11715871374=529308458 :=
  midpoint_count (a:=11715870720) (b:=11715871374) (c:=11716063544) (lo:=529308438) (mid:=529308458) (hi:=529316641) (u:=20) (v:=8183) CensusBounds32768At390500352.bound11715870720_11715871374 b668_670 c667 c670 (by decide) (by decide)
private theorem c673 : Nat.count Nat.Prime 11716362240=529329492 :=
  midpoint_count (a:=11716063544) (b:=11716362240) (c:=11716722458) (lo:=529316641) (mid:=529329492) (hi:=529344927) (u:=12851) (v:=15435) b670_673 b673_677 c670 c677 (by decide) (by decide)
private theorem c675 : Nat.count Nat.Prime 11716557723=529337901 :=
  midpoint_count (a:=11716362240) (b:=11716557723) (c:=11716722458) (lo:=529329492) (mid:=529337901) (hi:=529344927) (u:=8409) (v:=7026) b673_675 b675_677 c673 c677 (by decide) (by decide)
private theorem c684 : Nat.count Nat.Prime 11717299069=529369798 :=
  midpoint_count (a:=11716722458) (b:=11717299069) (c:=11717793353) (lo:=529344927) (mid:=529369798) (hi:=529391148) (u:=24871) (v:=21350) b677_684 b684_691 c677 c691 (by decide) (by decide)
private theorem c680 : Nat.count Nat.Prime 11716853760=529350532 :=
  midpoint_count (a:=11716722458) (b:=11716853760) (c:=11717299069) (lo:=529344927) (mid:=529350532) (hi:=529369798) (u:=5605) (v:=19266) b677_680 b680_684 c677 c684 (by decide) (by decide)
private theorem c678 : Nat.count Nat.Prime 11716730880=529345295 :=
  midpoint_count (a:=11716722458) (b:=11716730880) (c:=11716853760) (lo:=529344927) (mid:=529345295) (hi:=529350532) (u:=368) (v:=5237) CensusBounds32768At390533120.bound11716722458_11716730880 b678_680 c677 c680 (by decide) (by decide)
private theorem c679 : Nat.count Nat.Prime 11716777371=529347235 :=
  midpoint_count (a:=11716730880) (b:=11716777371) (c:=11716853760) (lo:=529345295) (mid:=529347235) (hi:=529350532) (u:=1940) (v:=3297) CensusBounds32768At390533120.bound11716730880_11716777371 CensusBounds32768At390533120.bound11716777371_11716853760 c678 c680 (by decide) (by decide)
private theorem c687 : Nat.count Nat.Prime 11717463826=529376885 :=
  midpoint_count (a:=11717299069) (b:=11717463826) (c:=11717793353) (lo:=529369798) (mid:=529376885) (hi:=529391148) (u:=7087) (v:=14263) b684_687 b687_691 c684 c691 (by decide) (by decide)
private theorem c685 : Nat.count Nat.Prime 11717345280=529371786 :=
  midpoint_count (a:=11717299069) (b:=11717345280) (c:=11717463826) (lo:=529369798) (mid:=529371786) (hi:=529376885) (u:=1988) (v:=5099) CensusBounds32768At390565888.bound11717299069_11717345280 b685_687 c684 c687 (by decide) (by decide)
private theorem c686 : Nat.count Nat.Prime 11717436366=529375686 :=
  midpoint_count (a:=11717345280) (b:=11717436366) (c:=11717463826) (lo:=529371786) (mid:=529375686) (hi:=529376885) (u:=3900) (v:=1199) CensusBounds32768At390565888.bound11717345280_11717436366 CensusBounds32768At390565888.bound11717436366_11717463826 c685 c687 (by decide) (by decide)
private theorem c717 : Nat.count Nat.Prime 11720018143=529487291 :=
  midpoint_count (a:=11717793353) (b:=11720018143) (c:=11722137600) (lo:=529391148) (mid:=529487291) (hi:=529578537) (u:=96143) (v:=91246) b691_717 b717_744 c691 c744 (by decide) (by decide)
private theorem c704 : Nat.count Nat.Prime 11718942720=529440710 :=
  midpoint_count (a:=11717793353) (b:=11718942720) (c:=11720018143) (lo:=529391148) (mid:=529440710) (hi:=529487291) (u:=49562) (v:=46581) b691_704 b704_717 c691 c717 (by decide) (by decide)
private theorem c697 : Nat.count Nat.Prime 11718328320=529414165 :=
  midpoint_count (a:=11717793353) (b:=11718328320) (c:=11718942720) (lo:=529391148) (mid:=529414165) (hi:=529440710) (u:=23017) (v:=26545) b691_697 b697_704 c691 c704 (by decide) (by decide)
private theorem c694 : Nat.count Nat.Prime 11718013047=529400674 :=
  midpoint_count (a:=11717793353) (b:=11718013047) (c:=11718328320) (lo:=529391148) (mid:=529400674) (hi:=529414165) (u:=9526) (v:=13491) b691_694 b694_697 c691 c697 (by decide) (by decide)
private theorem c700 : Nat.count Nat.Prime 11718574080=529424796 :=
  midpoint_count (a:=11718328320) (b:=11718574080) (c:=11718942720) (lo:=529414165) (mid:=529424796) (hi:=529440710) (u:=10631) (v:=15914) b697_700 b700_704 c697 c704 (by decide) (by decide)
private theorem c698 : Nat.count Nat.Prime 11718424997=529418319 :=
  midpoint_count (a:=11718328320) (b:=11718424997) (c:=11718574080) (lo:=529414165) (mid:=529418319) (hi:=529424796) (u:=4154) (v:=6477) CensusBounds32768At390598656.bound11718328320_11718424997 b698_700 c697 c700 (by decide) (by decide)
private theorem c702 : Nat.count Nat.Prime 11718696960=529430035 :=
  midpoint_count (a:=11718574080) (b:=11718696960) (c:=11718942720) (lo:=529424796) (mid:=529430035) (hi:=529440710) (u:=5239) (v:=10675) b700_702 b702_704 c700 c704 (by decide) (by decide)
private theorem c701 : Nat.count Nat.Prime 11718672181=529428982 :=
  midpoint_count (a:=11718574080) (b:=11718672181) (c:=11718696960) (lo:=529424796) (mid:=529428982) (hi:=529430035) (u:=4186) (v:=1053) CensusBounds32768At390598656.bound11718574080_11718672181 CensusBounds32768At390598656.bound11718672181_11718696960 c700 c702 (by decide) (by decide)
private theorem c710 : Nat.count Nat.Prime 11719358858=529458701 :=
  midpoint_count (a:=11718942720) (b:=11719358858) (c:=11720018143) (lo:=529440710) (mid:=529458701) (hi:=529487291) (u:=17991) (v:=28590) b704_710 b710_717 c704 c717 (by decide) (by decide)
private theorem c707 : Nat.count Nat.Prime 11719188480=529451405 :=
  midpoint_count (a:=11718942720) (b:=11719188480) (c:=11719358858) (lo:=529440710) (mid:=529451405) (hi:=529458701) (u:=10695) (v:=7296) b704_707 b707_710 c704 c710 (by decide) (by decide)
private theorem c705 : Nat.count Nat.Prime 11718946842=529440895 :=
  midpoint_count (a:=11718942720) (b:=11718946842) (c:=11719188480) (lo:=529440710) (mid:=529440895) (hi:=529451405) (u:=185) (v:=10510) CensusBounds32768At390631424.bound11718942720_11718946842 b705_707 c704 c707 (by decide) (by decide)
private theorem c708 : Nat.count Nat.Prime 11719311360=529456655 :=
  midpoint_count (a:=11719188480) (b:=11719311360) (c:=11719358858) (lo:=529451405) (mid:=529456655) (hi:=529458701) (u:=5250) (v:=2046) CensusBounds32768At390631424.bound11719188480_11719311360 b708_710 c707 c710 (by decide) (by decide)
private theorem c709 : Nat.count Nat.Prime 11719331389=529457526 :=
  midpoint_count (a:=11719311360) (b:=11719331389) (c:=11719358858) (lo:=529456655) (mid:=529457526) (hi:=529458701) (u:=871) (v:=1175) CensusBounds32768At390631424.bound11719311360_11719331389 CensusBounds32768At390631424.bound11719331389_11719358858 c708 c710 (by decide) (by decide)
private theorem c713 : Nat.count Nat.Prime 11719557120=529467285 :=
  midpoint_count (a:=11719358858) (b:=11719557120) (c:=11720018143) (lo:=529458701) (mid:=529467285) (hi:=529487291) (u:=8584) (v:=20006) b710_713 b713_717 c710 c717 (by decide) (by decide)
private theorem c711 : Nat.count Nat.Prime 11719434240=529461955 :=
  midpoint_count (a:=11719358858) (b:=11719434240) (c:=11719557120) (lo:=529458701) (mid:=529461955) (hi:=529467285) (u:=3254) (v:=5330) CensusBounds32768At390631424.bound11719358858_11719434240 b711_713 c710 c713 (by decide) (by decide)
private theorem c712 : Nat.count Nat.Prime 11719441264=529462263 :=
  midpoint_count (a:=11719434240) (b:=11719441264) (c:=11719557120) (lo:=529461955) (mid:=529462263) (hi:=529467285) (u:=308) (v:=5022) CensusBounds32768At390631424.bound11719434240_11719441264 CensusBounds32768At390631424.bound11719441264_11719557120 c711 c713 (by decide) (by decide)
private theorem c730 : Nat.count Nat.Prime 11721031680=529530869 :=
  midpoint_count (a:=11720018143) (b:=11721031680) (c:=11722137600) (lo:=529487291) (mid:=529530869) (hi:=529578537) (u:=43578) (v:=47668) b717_730 b730_744 c717 c744 (by decide) (by decide)
private theorem c723 : Nat.count Nat.Prime 11720430234=529505088 :=
  midpoint_count (a:=11720018143) (b:=11720430234) (c:=11721031680) (lo:=529487291) (mid:=529505088) (hi:=529530869) (u:=17797) (v:=25781) b717_723 b723_730 c717 c730 (by decide) (by decide)
private theorem c720 : Nat.count Nat.Prime 11720294400=529499191 :=
  midpoint_count (a:=11720018143) (b:=11720294400) (c:=11720430234) (lo:=529487291) (mid:=529499191) (hi:=529505088) (u:=11900) (v:=5897) b717_720 b720_723 c717 c723 (by decide) (by decide)
private theorem c721 : Nat.count Nat.Prime 11720347814=529501521 :=
  midpoint_count (a:=11720294400) (b:=11720347814) (c:=11720430234) (lo:=529499191) (mid:=529501521) (hi:=529505088) (u:=2330) (v:=3567) CensusBounds32768At390664192.bound11720294400_11720347814 b721_723 c720 c723 (by decide) (by decide)
private theorem c726 : Nat.count Nat.Prime 11720732453=529518094 :=
  midpoint_count (a:=11720430234) (b:=11720732453) (c:=11721031680) (lo:=529505088) (mid:=529518094) (hi:=529530869) (u:=13006) (v:=12775) b723_726 b726_730 c723 c730 (by decide) (by decide)
private theorem c728 : Nat.count Nat.Prime 11720785920=529520327 :=
  midpoint_count (a:=11720732453) (b:=11720785920) (c:=11721031680) (lo:=529518094) (mid:=529520327) (hi:=529530869) (u:=2233) (v:=10542) b726_728 b728_730 c726 c730 (by decide) (by decide)
private theorem c727 : Nat.count Nat.Prime 11720759928=529519245 :=
  midpoint_count (a:=11720732453) (b:=11720759928) (c:=11720785920) (lo:=529518094) (mid:=529519245) (hi:=529520327) (u:=1151) (v:=1082) CensusBounds32768At390664192.bound11720732453_11720759928 CensusBounds32768At390664192.bound11720759928_11720785920 c726 c728 (by decide) (by decide)
private theorem c737 : Nat.count Nat.Prime 11721639201=529557075 :=
  midpoint_count (a:=11721031680) (b:=11721639201) (c:=11722137600) (lo:=529530869) (mid:=529557075) (hi:=529578537) (u:=26206) (v:=21462) b730_737 b737_744 c730 c744 (by decide) (by decide)
private theorem c733 : Nat.count Nat.Prime 11721277440=529541486 :=
  midpoint_count (a:=11721031680) (b:=11721277440) (c:=11721639201) (lo:=529530869) (mid:=529541486) (hi:=529557075) (u:=10617) (v:=15589) b730_733 b733_737 c730 c737 (by decide) (by decide)
private theorem c731 : Nat.count Nat.Prime 11721144594=529535771 :=
  midpoint_count (a:=11721031680) (b:=11721144594) (c:=11721277440) (lo:=529530869) (mid:=529535771) (hi:=529541486) (u:=4902) (v:=5715) CensusBounds32768At390696960.bound11721031680_11721144594 b731_733 c730 c733 (by decide) (by decide)
private theorem c735 : Nat.count Nat.Prime 11721501806=529551184 :=
  midpoint_count (a:=11721277440) (b:=11721501806) (c:=11721639201) (lo:=529541486) (mid:=529551184) (hi:=529557075) (u:=9698) (v:=5891) b733_735 b735_737 c733 c737 (by decide) (by decide)
private theorem c740 : Nat.count Nat.Prime 11721891840=529567914 :=
  midpoint_count (a:=11721639201) (b:=11721891840) (c:=11722137600) (lo:=529557075) (mid:=529567914) (hi:=529578537) (u:=10839) (v:=10623) b737_740 b740_744 c737 c744 (by decide) (by decide)
private theorem c742 : Nat.count Nat.Prime 11722014720=529573255 :=
  midpoint_count (a:=11721891840) (b:=11722014720) (c:=11722137600) (lo:=529567914) (mid:=529573255) (hi:=529578537) (u:=5341) (v:=5282) b740_742 b742_744 c740 c744 (by decide) (by decide)
private theorem c741 : Nat.count Nat.Prime 11721914002=529568880 :=
  midpoint_count (a:=11721891840) (b:=11721914002) (c:=11722014720) (lo:=529567914) (mid:=529568880) (hi:=529573255) (u:=966) (v:=4375) CensusBounds32768At390729728.bound11721891840_11721914002 CensusBounds32768At390729728.bound11721914002_11722014720 c740 c742 (by decide) (by decide)
private theorem c743 : Nat.count Nat.Prime 11722078888=529576032 :=
  midpoint_count (a:=11722014720) (b:=11722078888) (c:=11722137600) (lo:=529573255) (mid:=529576032) (hi:=529578537) (u:=2777) (v:=2505) CensusBounds32768At390729728.bound11722014720_11722078888 CensusBounds32768At390729728.bound11722078888_11722137600 c742 c744 (by decide) (by decide)
private theorem c797 : Nat.count Nat.Prime 11725946880=529742659 :=
  midpoint_count (a:=11722137600) (b:=11725946880) (c:=11729756160) (lo:=529578537) (mid:=529742659) (hi:=529907158) (u:=164122) (v:=164499) b744_797 b797_851 c744 c851 (by decide) (by decide)
private theorem c770 : Nat.count Nat.Prime 11724103680=529663388 :=
  midpoint_count (a:=11722137600) (b:=11724103680) (c:=11725946880) (lo:=529578537) (mid:=529663388) (hi:=529742659) (u:=84851) (v:=79271) b744_770 b770_797 c744 c797 (by decide) (by decide)
private theorem c757 : Nat.count Nat.Prime 11723120640=529620989 :=
  midpoint_count (a:=11722137600) (b:=11723120640) (c:=11724103680) (lo:=529578537) (mid:=529620989) (hi:=529663388) (u:=42452) (v:=42399) b744_757 b757_770 c744 c770 (by decide) (by decide)
private theorem c750 : Nat.count Nat.Prime 11722629120=529599757 :=
  midpoint_count (a:=11722137600) (b:=11722629120) (c:=11723120640) (lo:=529578537) (mid:=529599757) (hi:=529620989) (u:=21220) (v:=21232) b744_750 b750_757 c744 c757 (by decide) (by decide)
private theorem c747 : Nat.count Nat.Prime 11722383360=529589150 :=
  midpoint_count (a:=11722137600) (b:=11722383360) (c:=11722629120) (lo:=529578537) (mid:=529589150) (hi:=529599757) (u:=10613) (v:=10607) b744_747 b747_750 c744 c750 (by decide) (by decide)
private theorem c745 : Nat.count Nat.Prime 11722243779=529583124 :=
  midpoint_count (a:=11722137600) (b:=11722243779) (c:=11722383360) (lo:=529578537) (mid:=529583124) (hi:=529589150) (u:=4587) (v:=6026) CensusBounds32768At390729728.bound11722137600_11722243779 b745_747 c744 c747 (by decide) (by decide)
private theorem c748 : Nat.count Nat.Prime 11722506240=529594426 :=
  midpoint_count (a:=11722383360) (b:=11722506240) (c:=11722629120) (lo:=529589150) (mid:=529594426) (hi:=529599757) (u:=5276) (v:=5331) CensusBounds32768At390729728.bound11722383360_11722506240 b748_750 c747 c750 (by decide) (by decide)
private theorem c749 : Nat.count Nat.Prime 11722546091=529596142 :=
  midpoint_count (a:=11722506240) (b:=11722546091) (c:=11722629120) (lo:=529594426) (mid:=529596142) (hi:=529599757) (u:=1716) (v:=3615) CensusBounds32768At390729728.bound11722506240_11722546091 CensusBounds32768At390729728.bound11722546091_11722629120 c748 c750 (by decide) (by decide)
private theorem c753 : Nat.count Nat.Prime 11722874880=529610446 :=
  midpoint_count (a:=11722629120) (b:=11722874880) (c:=11723120640) (lo:=529599757) (mid:=529610446) (hi:=529620989) (u:=10689) (v:=10543) b750_753 b753_757 c750 c757 (by decide) (by decide)
private theorem c751 : Nat.count Nat.Prime 11722656026=529600899 :=
  midpoint_count (a:=11722629120) (b:=11722656026) (c:=11722874880) (lo:=529599757) (mid:=529600899) (hi:=529610446) (u:=1142) (v:=9547) CensusBounds32768At390729728.bound11722629120_11722656026 b751_753 c750 c753 (by decide) (by decide)
private theorem c755 : Nat.count Nat.Prime 11722903389=529611692 :=
  midpoint_count (a:=11722874880) (b:=11722903389) (c:=11723120640) (lo:=529610446) (mid:=529611692) (hi:=529620989) (u:=1246) (v:=9297) b753_755 b755_757 c753 c757 (by decide) (by decide)
private theorem c754 : Nat.count Nat.Prime 11722875903=529610479 :=
  midpoint_count (a:=11722874880) (b:=11722875903) (c:=11722903389) (lo:=529610446) (mid:=529610479) (hi:=529611692) (u:=33) (v:=1213) CensusBounds32768At390762496.bound11722874880_11722875903 CensusBounds32768At390762496.bound11722875903_11722903389 c753 c755 (by decide) (by decide)
private theorem c763 : Nat.count Nat.Prime 11723489280=529636908 :=
  midpoint_count (a:=11723120640) (b:=11723489280) (c:=11724103680) (lo:=529620989) (mid:=529636908) (hi:=529663388) (u:=15919) (v:=26480) b757_763 b763_770 c757 c770 (by decide) (by decide)
private theorem c760 : Nat.count Nat.Prime 11723366400=529631593 :=
  midpoint_count (a:=11723120640) (b:=11723366400) (c:=11723489280) (lo:=529620989) (mid:=529631593) (hi:=529636908) (u:=10604) (v:=5315) b757_760 b760_763 c757 c763 (by decide) (by decide)
private theorem c758 : Nat.count Nat.Prime 11723233221=529625872 :=
  midpoint_count (a:=11723120640) (b:=11723233221) (c:=11723366400) (lo:=529620989) (mid:=529625872) (hi:=529631593) (u:=4883) (v:=5721) CensusBounds32768At390762496.bound11723120640_11723233221 b758_760 c757 c760 (by decide) (by decide)
private theorem c761 : Nat.count Nat.Prime 11723370657=529631760 :=
  midpoint_count (a:=11723366400) (b:=11723370657) (c:=11723489280) (lo:=529631593) (mid:=529631760) (hi:=529636908) (u:=167) (v:=5148) CensusBounds32768At390762496.bound11723366400_11723370657 b761_763 c760 c763 (by decide) (by decide)
private theorem c762 : Nat.count Nat.Prime 11723480608=529636535 :=
  midpoint_count (a:=11723370657) (b:=11723480608) (c:=11723489280) (lo:=529631760) (mid:=529636535) (hi:=529636908) (u:=4775) (v:=373) CensusBounds32768At390762496.bound11723370657_11723480608 CensusBounds32768At390762496.bound11723480608_11723489280 c761 c763 (by decide) (by decide)
private theorem c766 : Nat.count Nat.Prime 11723857920=529652838 :=
  midpoint_count (a:=11723489280) (b:=11723857920) (c:=11724103680) (lo:=529636908) (mid:=529652838) (hi:=529663388) (u:=15930) (v:=10550) b763_766 b766_770 c763 c770 (by decide) (by decide)
private theorem c768 : Nat.count Nat.Prime 11723975413=529657822 :=
  midpoint_count (a:=11723857920) (b:=11723975413) (c:=11724103680) (lo:=529652838) (mid:=529657822) (hi:=529663388) (u:=4984) (v:=5566) b766_768 b768_770 c766 c770 (by decide) (by decide)
private theorem c767 : Nat.count Nat.Prime 11723892943=529654293 :=
  midpoint_count (a:=11723857920) (b:=11723892943) (c:=11723975413) (lo:=529652838) (mid:=529654293) (hi:=529657822) (u:=1455) (v:=3529) CensusBounds32768At390795264.bound11723857920_11723892943 CensusBounds32768At390795264.bound11723892943_11723975413 c766 c768 (by decide) (by decide)
private theorem c783 : Nat.count Nat.Prime 11725086720=529705634 :=
  midpoint_count (a:=11724103680) (b:=11725086720) (c:=11725946880) (lo:=529663388) (mid:=529705634) (hi:=529742659) (u:=42246) (v:=37025) b770_783 b783_797 c770 c797 (by decide) (by decide)
private theorem c776 : Nat.count Nat.Prime 11724595200=529684556 :=
  midpoint_count (a:=11724103680) (b:=11724595200) (c:=11725086720) (lo:=529663388) (mid:=529684556) (hi:=529705634) (u:=21168) (v:=21078) b770_776 b776_783 c770 c783 (by decide) (by decide)
private theorem c773 : Nat.count Nat.Prime 11724349440=529673991 :=
  midpoint_count (a:=11724103680) (b:=11724349440) (c:=11724595200) (lo:=529663388) (mid:=529673991) (hi:=529684556) (u:=10603) (v:=10565) b770_773 b773_776 c770 c776 (by decide) (by decide)
private theorem c771 : Nat.count Nat.Prime 11724195340=529667313 :=
  midpoint_count (a:=11724103680) (b:=11724195340) (c:=11724349440) (lo:=529663388) (mid:=529667313) (hi:=529673991) (u:=3925) (v:=6678) CensusBounds32768At390795264.bound11724103680_11724195340 b771_773 c770 c773 (by decide) (by decide)
private theorem c774 : Nat.count Nat.Prime 11724472320=529679300 :=
  midpoint_count (a:=11724349440) (b:=11724472320) (c:=11724595200) (lo:=529673991) (mid:=529679300) (hi:=529684556) (u:=5309) (v:=5256) CensusBounds32768At390795264.bound11724349440_11724472320 b774_776 c773 c776 (by decide) (by decide)
private theorem c775 : Nat.count Nat.Prime 11724525245=529681597 :=
  midpoint_count (a:=11724472320) (b:=11724525245) (c:=11724595200) (lo:=529679300) (mid:=529681597) (hi:=529684556) (u:=2297) (v:=2959) CensusBounds32768At390795264.bound11724472320_11724525245 CensusBounds32768At390795264.bound11724525245_11724595200 c774 c776 (by decide) (by decide)
private theorem c779 : Nat.count Nat.Prime 11724840960=529695120 :=
  midpoint_count (a:=11724595200) (b:=11724840960) (c:=11725086720) (lo:=529684556) (mid:=529695120) (hi:=529705634) (u:=10564) (v:=10514) b776_779 b779_783 c776 c783 (by decide) (by decide)
private theorem c777 : Nat.count Nat.Prime 11724718080=529689882 :=
  midpoint_count (a:=11724595200) (b:=11724718080) (c:=11724840960) (lo:=529684556) (mid:=529689882) (hi:=529695120) (u:=5326) (v:=5238) CensusBounds32768At390795264.bound11724595200_11724718080 b777_779 c776 c779 (by decide) (by decide)
private theorem c778 : Nat.count Nat.Prime 11724800181=529693373 :=
  midpoint_count (a:=11724718080) (b:=11724800181) (c:=11724840960) (lo:=529689882) (mid:=529693373) (hi:=529695120) (u:=3491) (v:=1747) CensusBounds32768At390795264.bound11724718080_11724800181 CensusBounds32768At390795264.bound11724800181_11724840960 c777 c779 (by decide) (by decide)
private theorem c781 : Nat.count Nat.Prime 11724963840=529700377 :=
  midpoint_count (a:=11724840960) (b:=11724963840) (c:=11725086720) (lo:=529695120) (mid:=529700377) (hi:=529705634) (u:=5257) (v:=5257) b779_781 b781_783 c779 c783 (by decide) (by decide)
private theorem c780 : Nat.count Nat.Prime 11724855169=529695714 :=
  midpoint_count (a:=11724840960) (b:=11724855169) (c:=11724963840) (lo:=529695120) (mid:=529695714) (hi:=529700377) (u:=594) (v:=4663) CensusBounds32768At390828032.bound11724840960_11724855169 CensusBounds32768At390828032.bound11724855169_11724963840 c779 c781 (by decide) (by decide)
private theorem c782 : Nat.count Nat.Prime 11724965148=529700432 :=
  midpoint_count (a:=11724963840) (b:=11724965148) (c:=11725086720) (lo:=529700377) (mid:=529700432) (hi:=529705634) (u:=55) (v:=5202) CensusBounds32768At390828032.bound11724963840_11724965148 CensusBounds32768At390828032.bound11724965148_11725086720 c781 c783 (by decide) (by decide)
private theorem c790 : Nat.count Nat.Prime 11725455360=529721464 :=
  midpoint_count (a:=11725086720) (b:=11725455360) (c:=11725946880) (lo:=529705634) (mid:=529721464) (hi:=529742659) (u:=15830) (v:=21195) b783_790 b790_797 c783 c797 (by decide) (by decide)
private theorem c786 : Nat.count Nat.Prime 11725295097=529714600 :=
  midpoint_count (a:=11725086720) (b:=11725295097) (c:=11725455360) (lo:=529705634) (mid:=529714600) (hi:=529721464) (u:=8966) (v:=6864) b783_786 b786_790 c783 c790 (by decide) (by decide)
private theorem c784 : Nat.count Nat.Prime 11725102624=529706334 :=
  midpoint_count (a:=11725086720) (b:=11725102624) (c:=11725295097) (lo:=529705634) (mid:=529706334) (hi:=529714600) (u:=700) (v:=8266) CensusBounds32768At390828032.bound11725086720_11725102624 b784_786 c783 c786 (by decide) (by decide)
private theorem c788 : Nat.count Nat.Prime 11725377587=529718077 :=
  midpoint_count (a:=11725295097) (b:=11725377587) (c:=11725455360) (lo:=529714600) (mid:=529718077) (hi:=529721464) (u:=3477) (v:=3387) b786_788 b788_790 c786 c790 (by decide) (by decide)
private theorem c789 : Nat.count Nat.Prime 11725432581=529720467 :=
  midpoint_count (a:=11725377587) (b:=11725432581) (c:=11725455360) (lo:=529718077) (mid:=529720467) (hi:=529721464) (u:=2390) (v:=997) CensusBounds32768At390828032.bound11725377587_11725432581 CensusBounds32768At390828032.bound11725432581_11725455360 c788 c790 (by decide) (by decide)
private theorem c793 : Nat.count Nat.Prime 11725680061=529731166 :=
  midpoint_count (a:=11725455360) (b:=11725680061) (c:=11725946880) (lo:=529721464) (mid:=529731166) (hi:=529742659) (u:=9702) (v:=11493) b790_793 b793_797 c790 c797 (by decide) (by decide)
private theorem c791 : Nat.count Nat.Prime 11725578240=529726799 :=
  midpoint_count (a:=11725455360) (b:=11725578240) (c:=11725680061) (lo:=529721464) (mid:=529726799) (hi:=529731166) (u:=5335) (v:=4367) CensusBounds32768At390828032.bound11725455360_11725578240 b791_793 c790 c793 (by decide) (by decide)
private theorem c792 : Nat.count Nat.Prime 11725625064=529728822 :=
  midpoint_count (a:=11725578240) (b:=11725625064) (c:=11725680061) (lo:=529726799) (mid:=529728822) (hi:=529731166) (u:=2023) (v:=2344) CensusBounds32768At390828032.bound11725578240_11725625064 CensusBounds32768At390828032.bound11725625064_11725680061 c791 c793 (by decide) (by decide)
private theorem c795 : Nat.count Nat.Prime 11725707559=529732372 :=
  midpoint_count (a:=11725680061) (b:=11725707559) (c:=11725946880) (lo:=529731166) (mid:=529732372) (hi:=529742659) (u:=1206) (v:=10287) b793_795 b795_797 c793 c797 (by decide) (by decide)
private theorem c824 : Nat.count Nat.Prime 11727912960=529827398 :=
  midpoint_count (a:=11725946880) (b:=11727912960) (c:=11729756160) (lo:=529742659) (mid:=529827398) (hi:=529907158) (u:=84739) (v:=79760) b797_824 b824_851 c797 c851 (by decide) (by decide)
private theorem c810 : Nat.count Nat.Prime 11726752593=529777450 :=
  midpoint_count (a:=11725946880) (b:=11726752593) (c:=11727912960) (lo:=529742659) (mid:=529777450) (hi:=529827398) (u:=34791) (v:=49948) b797_810 b810_824 c797 c824 (by decide) (by decide)
private theorem c803 : Nat.count Nat.Prime 11726315520=529758547 :=
  midpoint_count (a:=11725946880) (b:=11726315520) (c:=11726752593) (lo:=529742659) (mid:=529758547) (hi:=529777450) (u:=15888) (v:=18903) b797_803 b803_810 c797 c810 (by decide) (by decide)
private theorem c800 : Nat.count Nat.Prime 11726092550=529748963 :=
  midpoint_count (a:=11725946880) (b:=11726092550) (c:=11726315520) (lo:=529742659) (mid:=529748963) (hi:=529758547) (u:=6304) (v:=9584) b797_800 b800_803 c797 c803 (by decide) (by decide)
private theorem c798 : Nat.count Nat.Prime 11725955050=529742997 :=
  midpoint_count (a:=11725946880) (b:=11725955050) (c:=11726092550) (lo:=529742659) (mid:=529742997) (hi:=529748963) (u:=338) (v:=5966) CensusBounds32768At390860800.bound11725946880_11725955050 b798_800 c797 c800 (by decide) (by decide)
private theorem c801 : Nat.count Nat.Prime 11726175051=529752477 :=
  midpoint_count (a:=11726092550) (b:=11726175051) (c:=11726315520) (lo:=529748963) (mid:=529752477) (hi:=529758547) (u:=3514) (v:=6070) CensusBounds32768At390860800.bound11726092550_11726175051 b801_803 c800 c803 (by decide) (by decide)
private theorem c806 : Nat.count Nat.Prime 11726561280=529769314 :=
  midpoint_count (a:=11726315520) (b:=11726561280) (c:=11726752593) (lo:=529758547) (mid:=529769314) (hi:=529777450) (u:=10767) (v:=8136) b803_806 b806_810 c803 c810 (by decide) (by decide)
private theorem c804 : Nat.count Nat.Prime 11726438400=529763921 :=
  midpoint_count (a:=11726315520) (b:=11726438400) (c:=11726561280) (lo:=529758547) (mid:=529763921) (hi:=529769314) (u:=5374) (v:=5393) CensusBounds32768At390860800.bound11726315520_11726438400 b804_806 c803 c806 (by decide) (by decide)
private theorem c805 : Nat.count Nat.Prime 11726505068=529766825 :=
  midpoint_count (a:=11726438400) (b:=11726505068) (c:=11726561280) (lo:=529763921) (mid:=529766825) (hi:=529769314) (u:=2904) (v:=2489) CensusBounds32768At390860800.bound11726438400_11726505068 CensusBounds32768At390860800.bound11726505068_11726561280 c804 c806 (by decide) (by decide)
private theorem c808 : Nat.count Nat.Prime 11726670084=529773984 :=
  midpoint_count (a:=11726561280) (b:=11726670084) (c:=11726752593) (lo:=529769314) (mid:=529773984) (hi:=529777450) (u:=4670) (v:=3466) b806_808 b808_810 c806 c810 (by decide) (by decide)
private theorem c807 : Nat.count Nat.Prime 11726587575=529770435 :=
  midpoint_count (a:=11726561280) (b:=11726587575) (c:=11726670084) (lo:=529769314) (mid:=529770435) (hi:=529773984) (u:=1121) (v:=3549) CensusBounds32768At390860800.bound11726561280_11726587575 CensusBounds32768At390860800.bound11726587575_11726670084 c806 c808 (by decide) (by decide)
private theorem c817 : Nat.count Nat.Prime 11727421440=529806113 :=
  midpoint_count (a:=11726752593) (b:=11727421440) (c:=11727912960) (lo:=529777450) (mid:=529806113) (hi:=529827398) (u:=28663) (v:=21285) b810_817 b817_824 c810 c824 (by decide) (by decide)
private theorem c813 : Nat.count Nat.Prime 11726929920=529785065 :=
  midpoint_count (a:=11726752593) (b:=11726929920) (c:=11727421440) (lo:=529777450) (mid:=529785065) (hi:=529806113) (u:=7615) (v:=21048) b810_813 b813_817 c810 c817 (by decide) (by decide)
private theorem c811 : Nat.count Nat.Prime 11726780096=529778630 :=
  midpoint_count (a:=11726752593) (b:=11726780096) (c:=11726929920) (lo:=529777450) (mid:=529778630) (hi:=529785065) (u:=1180) (v:=6435) CensusBounds32768At390860800.bound11726752593_11726780096 b811_813 c810 c813 (by decide) (by decide)
private theorem c820 : Nat.count Nat.Prime 11727667200=529816745 :=
  midpoint_count (a:=11727421440) (b:=11727667200) (c:=11727912960) (lo:=529806113) (mid:=529816745) (hi:=529827398) (u:=10632) (v:=10653) b817_820 b820_824 c817 c824 (by decide) (by decide)
private theorem c818 : Nat.count Nat.Prime 11727544320=529811410 :=
  midpoint_count (a:=11727421440) (b:=11727544320) (c:=11727667200) (lo:=529806113) (mid:=529811410) (hi:=529816745) (u:=5297) (v:=5335) CensusBounds32768At390893568.bound11727421440_11727544320 b818_820 c817 c820 (by decide) (by decide)
private theorem c819 : Nat.count Nat.Prime 11727605259=529814028 :=
  midpoint_count (a:=11727544320) (b:=11727605259) (c:=11727667200) (lo:=529811410) (mid:=529814028) (hi:=529816745) (u:=2618) (v:=2717) CensusBounds32768At390893568.bound11727544320_11727605259 CensusBounds32768At390893568.bound11727605259_11727667200 c818 c820 (by decide) (by decide)
private theorem c822 : Nat.count Nat.Prime 11727825322=529823596 :=
  midpoint_count (a:=11727667200) (b:=11727825322) (c:=11727912960) (lo:=529816745) (mid:=529823596) (hi:=529827398) (u:=6851) (v:=3802) b820_822 b822_824 c820 c824 (by decide) (by decide)
private theorem c823 : Nat.count Nat.Prime 11727852830=529824781 :=
  midpoint_count (a:=11727825322) (b:=11727852830) (c:=11727912960) (lo:=529823596) (mid:=529824781) (hi:=529827398) (u:=1185) (v:=2617) CensusBounds32768At390926336.bound11727825322_11727852830 CensusBounds32768At390926336.bound11727852830_11727912960 c822 c824 (by decide) (by decide)
private theorem c837 : Nat.count Nat.Prime 11728896000=529869967 :=
  midpoint_count (a:=11727912960) (b:=11728896000) (c:=11729756160) (lo:=529827398) (mid:=529869967) (hi:=529907158) (u:=42569) (v:=37191) b824_837 b837_851 c824 c851 (by decide) (by decide)
private theorem c830 : Nat.count Nat.Prime 11728404480=529848675 :=
  midpoint_count (a:=11727912960) (b:=11728404480) (c:=11728896000) (lo:=529827398) (mid:=529848675) (hi:=529869967) (u:=21277) (v:=21292) b824_830 b830_837 c824 c837 (by decide) (by decide)
private theorem c827 : Nat.count Nat.Prime 11728158720=529838041 :=
  midpoint_count (a:=11727912960) (b:=11728158720) (c:=11728404480) (lo:=529827398) (mid:=529838041) (hi:=529848675) (u:=10643) (v:=10634) b824_827 b827_830 c824 c830 (by decide) (by decide)
private theorem c825 : Nat.count Nat.Prime 11727990374=529830713 :=
  midpoint_count (a:=11727912960) (b:=11727990374) (c:=11728158720) (lo:=529827398) (mid:=529830713) (hi:=529838041) (u:=3315) (v:=7328) CensusBounds32768At390926336.bound11727912960_11727990374 b825_827 c824 c827 (by decide) (by decide)
private theorem c828 : Nat.count Nat.Prime 11728265472=529842609 :=
  midpoint_count (a:=11728158720) (b:=11728265472) (c:=11728404480) (lo:=529838041) (mid:=529842609) (hi:=529848675) (u:=4568) (v:=6066) CensusBounds32768At390926336.bound11728158720_11728265472 b828_830 c827 c830 (by decide) (by decide)
private theorem c833 : Nat.count Nat.Prime 11728595607=529856874 :=
  midpoint_count (a:=11728404480) (b:=11728595607) (c:=11728896000) (lo:=529848675) (mid:=529856874) (hi:=529869967) (u:=8199) (v:=13093) b830_833 b833_837 c830 c837 (by decide) (by decide)
private theorem c831 : Nat.count Nat.Prime 11728513071=529853320 :=
  midpoint_count (a:=11728404480) (b:=11728513071) (c:=11728595607) (lo:=529848675) (mid:=529853320) (hi:=529856874) (u:=4645) (v:=3554) CensusBounds32768At390926336.bound11728404480_11728513071 b831_833 c830 c833 (by decide) (by decide)
private theorem c835 : Nat.count Nat.Prime 11728650631=529859289 :=
  midpoint_count (a:=11728595607) (b:=11728650631) (c:=11728896000) (lo:=529856874) (mid:=529859289) (hi:=529869967) (u:=2415) (v:=10678) b833_835 b835_837 c833 c837 (by decide) (by decide)
private theorem c844 : Nat.count Nat.Prime 11729264640=529885845 :=
  midpoint_count (a:=11728896000) (b:=11729264640) (c:=11729756160) (lo:=529869967) (mid:=529885845) (hi:=529907158) (u:=15878) (v:=21313) b837_844 b844_851 c837 c851 (by decide) (by decide)
private theorem c840 : Nat.count Nat.Prime 11729063329=529877229 :=
  midpoint_count (a:=11728896000) (b:=11729063329) (c:=11729264640) (lo:=529869967) (mid:=529877229) (hi:=529885845) (u:=7262) (v:=8616) b837_840 b840_844 c837 c844 (by decide) (by decide)
private theorem c838 : Nat.count Nat.Prime 11728980787=529873645 :=
  midpoint_count (a:=11728896000) (b:=11728980787) (c:=11729063329) (lo:=529869967) (mid:=529873645) (hi:=529877229) (u:=3678) (v:=3584) CensusBounds32768At390959104.bound11728896000_11728980787 b838_840 c837 c840 (by decide) (by decide)
private theorem c842 : Nat.count Nat.Prime 11729141760=529880577 :=
  midpoint_count (a:=11729063329) (b:=11729141760) (c:=11729264640) (lo:=529877229) (mid:=529880577) (hi:=529885845) (u:=3348) (v:=5268) b840_842 b842_844 c840 c844 (by decide) (by decide)
private theorem c841 : Nat.count Nat.Prime 11729090843=529878408 :=
  midpoint_count (a:=11729063329) (b:=11729090843) (c:=11729141760) (lo:=529877229) (mid:=529878408) (hi:=529880577) (u:=1179) (v:=2169) CensusBounds32768At390959104.bound11729063329_11729090843 CensusBounds32768At390959104.bound11729090843_11729141760 c840 c842 (by decide) (by decide)
private theorem c843 : Nat.count Nat.Prime 11729255932=529885471 :=
  midpoint_count (a:=11729141760) (b:=11729255932) (c:=11729264640) (lo:=529880577) (mid:=529885471) (hi:=529885845) (u:=4894) (v:=374) CensusBounds32768At390959104.bound11729141760_11729255932 CensusBounds32768At390959104.bound11729255932_11729264640 c842 c844 (by decide) (by decide)
private theorem c847 : Nat.count Nat.Prime 11729393509=529891528 :=
  midpoint_count (a:=11729264640) (b:=11729393509) (c:=11729756160) (lo:=529885845) (mid:=529891528) (hi:=529907158) (u:=5683) (v:=15630) b844_847 b847_851 c844 c851 (by decide) (by decide)
private theorem c845 : Nat.count Nat.Prime 11729338478=529889125 :=
  midpoint_count (a:=11729264640) (b:=11729338478) (c:=11729393509) (lo:=529885845) (mid:=529889125) (hi:=529891528) (u:=3280) (v:=2403) CensusBounds32768At390959104.bound11729264640_11729338478 b845_847 c844 c847 (by decide) (by decide)
private theorem c849 : Nat.count Nat.Prime 11729510400=529896540 :=
  midpoint_count (a:=11729393509) (b:=11729510400) (c:=11729756160) (lo:=529891528) (mid:=529896540) (hi:=529907158) (u:=5012) (v:=10618) b847_849 b849_851 c847 c851 (by decide) (by decide)
private theorem c848 : Nat.count Nat.Prime 11729421025=529892656 :=
  midpoint_count (a:=11729393509) (b:=11729421025) (c:=11729510400) (lo:=529891528) (mid:=529892656) (hi:=529896540) (u:=1128) (v:=3884) CensusBounds32768At390959104.bound11729393509_11729421025 CensusBounds32768At390959104.bound11729421025_11729510400 c847 c849 (by decide) (by decide)
theorem rank857107 : (11667154742:ℕ).primeCounting=527206549 := c3
theorem rank857099 : (11667263641:ℕ).primeCounting=527211259 := c5
theorem rank857083 : (11667481445:ℕ).primeCounting=527220654 := c8
theorem rank857081 : (11667508671:ℕ).primeCounting=527221794 := c9
theorem rank857069 : (11667672031:ℕ).primeCounting=527228828 := c11
theorem rank857053 : (11667889850:ℕ).primeCounting=527238277 := c14
theorem rank857047 : (11667971534:ℕ).primeCounting=527241813 := c16
theorem rank857039 : (11668080449:ℕ).primeCounting=527246586 := c18
theorem rank857029 : (11668216594:ℕ).primeCounting=527252538 := c20
theorem rank857027 : (11668243824:ℕ).primeCounting=527253707 := c21
theorem rank857011 : (11668461665:ℕ).primeCounting=527263058 := c24
theorem rank857009 : (11668488895:ℕ).primeCounting=527264281 := c25
theorem rank856993 : (11668706745:ℕ).primeCounting=527273693 := c28
theorem rank856969 : (11669033535:ℕ).primeCounting=527287703 := c31
theorem rank856949 : (11669305874:ℕ).primeCounting=527299444 := c35
theorem rank856943 : (11669387578:ℕ).primeCounting=527302966 := c36
theorem rank856939 : (11669442048:ℕ).primeCounting=527305320 := c38
theorem rank856927 : (11669605462:ℕ).primeCounting=527312352 := c40
theorem rank856909 : (11669850590:ℕ).primeCounting=527322861 := c43
theorem rank856903 : (11669932302:ℕ).primeCounting=527326389 := c45
theorem rank856901 : (11669959540:ℕ).primeCounting=527327567 := c46
theorem rank856897 : (11670014015:ℕ).primeCounting=527329952 := c47
theorem rank856853 : (11670613279:ℕ).primeCounting=527355862 := c53
theorem rank856847 : (11670695001:ℕ).primeCounting=527359398 := c55
theorem rank856841 : (11670776725:ℕ).primeCounting=527362865 := c57
theorem rank856831 : (11670912933:ℕ).primeCounting=527368740 := c59
theorem rank856813 : (11671158117:ℕ).primeCounting=527379332 := c62
theorem rank856811 : (11671185360:ℕ).primeCounting=527380544 := c63
theorem rank856799 : (11671348822:ℕ).primeCounting=527387555 := c65
theorem rank856789 : (11671485044:ℕ).primeCounting=527393367 := c67
theorem rank856787 : (11671512289:ℕ).primeCounting=527394542 := c69
theorem rank856759 : (11671893729:ℕ).primeCounting=527411066 := c73
theorem rank856733 : (11672247946:ℕ).primeCounting=527426372 := c76
theorem rank856721 : (11672411438:ℕ).primeCounting=527433494 := c79
theorem rank856717 : (11672465936:ℕ).primeCounting=527435853 := c80
theorem rank856711 : (11672547685:ℕ).primeCounting=527439337 := c82
theorem rank856703 : (11672656684:ℕ).primeCounting=527444032 := c84
theorem rank856699 : (11672711185:ℕ).primeCounting=527446373 := c85
theorem rank856697 : (11672738436:ℕ).primeCounting=527447561 := c86
theorem rank856693 : (11672792937:ℕ).primeCounting=527449942 := c88
theorem rank856649 : (11673392486:ℕ).primeCounting=527475906 := c94
theorem rank856637 : (11673556010:ℕ).primeCounting=527482964 := c96
theorem rank856627 : (11673692283:ℕ).primeCounting=527488814 := c98
theorem rank856571 : (11674455474:ℕ).primeCounting=527521791 := c105
theorem rank856567 : (11674509991:ℕ).primeCounting=527524146 := c107
theorem rank856553 : (11674700806:ℕ).primeCounting=527532406 := c109
theorem rank856549 : (11674755326:ℕ).primeCounting=527534668 := c111
theorem rank856547 : (11674782586:ℕ).primeCounting=527535830 := c112
theorem rank856529 : (11675027932:ℕ).primeCounting=527546264 := c115
theorem rank856519 : (11675164240:ℕ).primeCounting=527552101 := c117
theorem rank856507 : (11675327814:ℕ).primeCounting=527559237 := c120
theorem rank856487 : (11675600446:ℕ).primeCounting=527571013 := c123
theorem rank856483 : (11675654975:ℕ).primeCounting=527573390 := c124
theorem rank856469 : (11675845827:ℕ).primeCounting=527581544 := c127
theorem rank856459 : (11675982154:ℕ).primeCounting=527587490 := c129
theorem rank856441 : (11676227550:ℕ).primeCounting=527598101 := c132
theorem rank856421 : (11676500225:ℕ).primeCounting=527609734 := c135
theorem rank856417 : (11676554762:ℕ).primeCounting=527612107 := c137
theorem rank856411 : (11676636568:ℕ).primeCounting=527615596 := c138
theorem rank856393 : (11676881992:ℕ).primeCounting=527626175 := c141
theorem rank856391 : (11676909262:ℕ).primeCounting=527627376 := c142
theorem rank856381 : (11677045614:ℕ).primeCounting=527633225 := c145
theorem rank856369 : (11677209240:ℕ).primeCounting=527640192 := c147
theorem rank856351 : (11677454688:ℕ).primeCounting=527650825 := c150
theorem rank856343 : (11677563779:ℕ).primeCounting=527655540 := c152
theorem rank856333 : (11677700147:ℕ).primeCounting=527661443 := c154
theorem rank856309 : (11678027441:ℕ).primeCounting=527675654 := c158
theorem rank856301 : (11678136543:ℕ).primeCounting=527680411 := c159
theorem rank856279 : (11678436584:ℕ).primeCounting=527693382 := c163
theorem rank856277 : (11678463861:ℕ).primeCounting=527694568 := c164
theorem rank856249 : (11678845756:ℕ).primeCounting=527710981 := c168
theorem rank856241 : (11678954873:ℕ).primeCounting=527715648 := c170
theorem rank856237 : (11679009433:ℕ).primeCounting=527717976 := c172
theorem rank856213 : (11679336800:ℕ).primeCounting=527732221 := c175
theorem rank856187 : (11679691469:ℕ).primeCounting=527747409 := c179
theorem rank856181 : (11679773318:ℕ).primeCounting=527750956 := c181
theorem rank856169 : (11679937021:ℕ).primeCounting=527758024 := c183
theorem rank856153 : (11680155299:ℕ).primeCounting=527767376 := c186
theorem rank856147 : (11680237155:ℕ).primeCounting=527770875 := c188
theorem rank856139 : (11680346298:ℕ).primeCounting=527775636 := c189
theorem rank856133 : (11680428157:ℕ).primeCounting=527779066 := c191
theorem rank856117 : (11680646453:ℕ).primeCounting=527788424 := c194
theorem rank856111 : (11680728316:ℕ).primeCounting=527791913 := c196
theorem rank856099 : (11680892046:ℕ).primeCounting=527799033 := c198
theorem rank856081 : (11681137649:ℕ).primeCounting=527809655 := c201
theorem rank856073 : (11681246809:ℕ).primeCounting=527814421 := c203
theorem rank856061 : (11681410553:ℕ).primeCounting=527821546 := c205
theorem rank856057 : (11681465136:ℕ).primeCounting=527823921 := c207
theorem rank856043 : (11681656178:ℕ).primeCounting=527832098 := c209
theorem rank856021 : (11681956400:ℕ).primeCounting=527845126 := c213
theorem rank855997 : (11682283933:ℕ).primeCounting=527859273 := c216
theorem rank855989 : (11682393114:ℕ).primeCounting=527864053 := c218
theorem rank855983 : (11682475002:ℕ).primeCounting=527867603 := c220
theorem rank855947 : (11682966351:ℕ).primeCounting=527888726 := c225
theorem rank855937 : (11683102845:ℕ).primeCounting=527894554 := c227
theorem rank855923 : (11683293941:ℕ).primeCounting=527902841 := c229
theorem rank855919 : (11683348541:ℕ).primeCounting=527905164 := c231
theorem rank855901 : (11683594247:ℕ).primeCounting=527915808 := c234
theorem rank855889 : (11683758057:ℕ).primeCounting=527922957 := c236
theorem rank855887 : (11683785359:ℕ).primeCounting=527924117 := c237
theorem rank855863 : (11684112994:ℕ).primeCounting=527938289 := c241
theorem rank855857 : (11684194906:ℕ).primeCounting=527941854 := c243
theorem rank855851 : (11684276819:ℕ).primeCounting=527945462 := c244
theorem rank855821 : (11684686400:ℕ).primeCounting=527963109 := c249
theorem rank855787 : (11685150627:ℕ).primeCounting=527983180 := c253
theorem rank855781 : (11685232553:ℕ).primeCounting=527986753 := c255
theorem rank855739 : (11685806069:ℕ).primeCounting=528011510 := c261
theorem rank855737 : (11685833381:ℕ).primeCounting=528012680 := c262
theorem rank855733 : (11685888004:ℕ).primeCounting=528015021 := c264
theorem rank855731 : (11685915316:ℕ).primeCounting=528016209 := c265
theorem rank855727 : (11685969941:ℕ).primeCounting=528018560 := c266
theorem rank855721 : (11686051879:ℕ).primeCounting=528022059 := c268
theorem rank855719 : (11686079191:ℕ).primeCounting=528023232 := c269
theorem rank855713 : (11686161131:ℕ).primeCounting=528026793 := c271
theorem rank855709 : (11686215757:ℕ).primeCounting=528029137 := c272
theorem rank855697 : (11686379641:ℕ).primeCounting=528036178 := c275
theorem rank855683 : (11686570844:ℕ).primeCounting=528044363 := c277
theorem rank855671 : (11686734738:ℕ).primeCounting=528051438 := c279
theorem rank855667 : (11686789370:ℕ).primeCounting=528053834 := c281
theorem rank855641 : (11687144491:ℕ).primeCounting=528069201 := c285
theorem rank855619 : (11687444995:ℕ).primeCounting=528082238 := c288
theorem rank855607 : (11687608913:ℕ).primeCounting=528089332 := c291
theorem rank855601 : (11687690874:ℕ).primeCounting=528092852 := c292
theorem rank855581 : (11687964085:ℕ).primeCounting=528104543 := c295
theorem rank855527 : (11688701817:ℕ).primeCounting=528136376 := c302
theorem rank855521 : (11688783793:ℕ).primeCounting=528139989 := c304
theorem rank855511 : (11688920422:ℕ).primeCounting=528145865 := c306
theorem rank855499 : (11689084382:ℕ).primeCounting=528152827 := c309
theorem rank855467 : (11689521629:ℕ).primeCounting=528171646 := c313
theorem rank855461 : (11689603617:ℕ).primeCounting=528175192 := c315
theorem rank855431 : (11690013572:ℕ).primeCounting=528192818 := c319
theorem rank855427 : (11690068234:ℕ).primeCounting=528195223 := c321
theorem rank855419 : (11690177562:ℕ).primeCounting=528199868 := c322
theorem rank855401 : (11690423555:ℕ).primeCounting=528210452 := c325
theorem rank855397 : (11690478222:ℕ).primeCounting=528212822 := c327
theorem rank855391 : (11690560223:ℕ).primeCounting=528216411 := c329
theorem rank855377 : (11690751563:ℕ).primeCounting=528224765 := c331
theorem rank855373 : (11690806233:ℕ).primeCounting=528227090 := c333
theorem rank855359 : (11690997581:ℕ).primeCounting=528235289 := c335
theorem rank855331 : (11691380296:ℕ).primeCounting=528251992 := c339
theorem rank855317 : (11691571662:ℕ).primeCounting=528260302 := c342
theorem rank855311 : (11691653679:ℕ).primeCounting=528263833 := c343
theorem rank855307 : (11691708357:ℕ).primeCounting=528266219 := c345
theorem rank855293 : (11691899734:ℕ).primeCounting=528274524 := c347
theorem rank855277 : (11692118459:ℕ).primeCounting=528283904 := c350
theorem rank855271 : (11692200483:ℕ).primeCounting=528287451 := c352
theorem rank855269 : (11692227825:ℕ).primeCounting=528288623 := c353
theorem rank855241 : (11692610620:ℕ).primeCounting=528305096 := c357
theorem rank855229 : (11692774683:ℕ).primeCounting=528312173 := c360
theorem rank855221 : (11692884061:ℕ).primeCounting=528316849 := c361
theorem rank855203 : (11693130169:ℕ).primeCounting=528327493 := c364
theorem rank855199 : (11693184861:ℕ).primeCounting=528329892 := c366
theorem rank855191 : (11693294246:ℕ).primeCounting=528334601 := c368
theorem rank855187 : (11693348940:ℕ).primeCounting=528336936 := c369
theorem rank855143 : (11693950602:ℕ).primeCounting=528363037 := c375
theorem rank855131 : (11694114702:ℕ).primeCounting=528370124 := c377
theorem rank855119 : (11694278807:ℕ).primeCounting=528377243 := c380
theorem rank855089 : (11694689090:ℕ).primeCounting=528395018 := c384
theorem rank855079 : (11694825858:ℕ).primeCounting=528400903 := c386
theorem rank855067 : (11694989983:ℕ).primeCounting=528407968 := c389
theorem rank855061 : (11695072047:ℕ).primeCounting=528411548 := c390
theorem rank855059 : (11695099402:ℕ).primeCounting=528412709 := c391
theorem rank855031 : (11695482386:ℕ).primeCounting=528429306 := c396
theorem rank854999 : (11695920112:ℕ).primeCounting=528448245 := c400
theorem rank854993 : (11696002189:ℕ).primeCounting=528451843 := c402
theorem rank854963 : (11696412593:ℕ).primeCounting=528469503 := c406
theorem rank854957 : (11696494677:ℕ).primeCounting=528473132 := c408
theorem rank854951 : (11696576762:ℕ).primeCounting=528476686 := c409
theorem rank854929 : (11696877752:ℕ).primeCounting=528489659 := c413
theorem rank854927 : (11696905115:ℕ).primeCounting=528490821 := c414
theorem rank854923 : (11696959843:ℕ).primeCounting=528493137 := c416
theorem rank854921 : (11696987207:ℕ).primeCounting=528494313 := c417
theorem rank854899 : (11697288217:ℕ).primeCounting=528507259 := c420
theorem rank854897 : (11697315583:ℕ).primeCounting=528508448 := c421
theorem rank854881 : (11697534510:ℕ).primeCounting=528517904 := c424
theorem rank854869 : (11697698711:ℕ).primeCounting=528525039 := c427
theorem rank854849 : (11697972390:ℕ).primeCounting=528536992 := c430
theorem rank854807 : (11698547157:ℕ).primeCounting=528561795 := c436
theorem rank854801 : (11698629271:ℕ).primeCounting=528565361 := c437
theorem rank854771 : (11699039859:ℕ).primeCounting=528583052 := c442
theorem rank854747 : (11699368351:ℕ).primeCounting=528597272 := c445
theorem rank854729 : (11699614731:ℕ).primeCounting=528607892 := c448
theorem rank854713 : (11699833745:ℕ).primeCounting=528617404 := c451
theorem rank854683 : (11700244418:ℕ).primeCounting=528635003 := c455
theorem rank854647 : (11700737263:ℕ).primeCounting=528656292 := c460
theorem rank854629 : (11700983701:ℕ).primeCounting=528666827 := c463
theorem rank854621 : (11701093233:ℕ).primeCounting=528671571 := c465
theorem rank854617 : (11701147999:ℕ).primeCounting=528673997 := c467
theorem rank854599 : (11701394455:ℕ).primeCounting=528684679 := c470
theorem rank854593 : (11701476609:ℕ).primeCounting=528688232 := c471
theorem rank854587 : (11701558764:ℕ).primeCounting=528691697 := c473
theorem rank854569 : (11701805237:ℕ).primeCounting=528702329 := c476
theorem rank854533 : (11702298214:ℕ).primeCounting=528723721 := c481
theorem rank854527 : (11702380381:ℕ).primeCounting=528727239 := c483
theorem rank854479 : (11703037757:ℕ).primeCounting=528755670 := c489
theorem rank854467 : (11703202113:ℕ).primeCounting=528762678 := c491
theorem rank854461 : (11703284292:ℕ).primeCounting=528766224 := c493
theorem rank854459 : (11703311686:ℕ).primeCounting=528767431 := c494
theorem rank854443 : (11703530838:ℕ).primeCounting=528776861 := c497
theorem rank854431 : (11703695207:ℕ).primeCounting=528783867 := c499
theorem rank854423 : (11703804789:ℕ).primeCounting=528788656 := c501
theorem rank854419 : (11703859581:ℕ).primeCounting=528791030 := c503
theorem rank854417 : (11703886977:ℕ).primeCounting=528792243 := c504
theorem rank854407 : (11704023960:ℕ).primeCounting=528798184 := c506
theorem rank854387 : (11704297935:ℕ).primeCounting=528810089 := c509
theorem rank854383 : (11704352731:ℕ).primeCounting=528812458 := c511
theorem rank854363 : (11704626721:ℕ).primeCounting=528824325 := c514
theorem rank854353 : (11704763721:ℕ).primeCounting=528830266 := c516
theorem rank854351 : (11704791122:ℕ).primeCounting=528831454 := c517
theorem rank854333 : (11705037731:ℕ).primeCounting=528842176 := c520
theorem rank854327 : (11705119936:ℕ).primeCounting=528845737 := c522
theorem rank854323 : (11705174740:ℕ).primeCounting=528848095 := c523
theorem rank854303 : (11705448769:ℕ).primeCounting=528859852 := c527
theorem rank854299 : (11705503576:ℕ).primeCounting=528862225 := c528
theorem rank854263 : (11705996865:ℕ).primeCounting=528883389 := c533
theorem rank854257 : (11706079083:ℕ).primeCounting=528886925 := c535
theorem rank854213 : (11706682057:ℕ).primeCounting=528912805 := c541
theorem rank854171 : (11707257680:ℕ).primeCounting=528937469 := c546
theorem rank854159 : (11707422154:ℕ).primeCounting=528944585 := c549
theorem rank854149 : (11707559219:ℕ).primeCounting=528950426 := c551
theorem rank854141 : (11707668874:ℕ).primeCounting=528955243 := c553
theorem rank854129 : (11707833360:ℕ).primeCounting=528962350 := c555
theorem rank854123 : (11707915604:ℕ).primeCounting=528965865 := c557
theorem rank854111 : (11708080097:ℕ).primeCounting=528972974 := c559
theorem rank854099 : (11708244594:ℕ).primeCounting=528980076 := c561
theorem rank854093 : (11708326844:ℕ).primeCounting=528983642 := c563
theorem rank854089 : (11708381679:ℕ).primeCounting=528985989 := c565
theorem rank854083 : (11708463931:ℕ).primeCounting=528989568 := c566
theorem rank854053 : (11708875210:ℕ).primeCounting=529007191 := c571
theorem rank854047 : (11708957469:ℕ).primeCounting=529010764 := c572
theorem rank854041 : (11709039729:ℕ).primeCounting=529014336 := c574
theorem rank854039 : (11709067150:ℕ).primeCounting=529015496 := c575
theorem rank854033 : (11709149412:ℕ).primeCounting=529019048 := c577
theorem rank854017 : (11709368783:ℕ).primeCounting=529028437 := c580
theorem rank853999 : (11709615585:ℕ).primeCounting=529039084 := c583
theorem rank853981 : (11709862397:ℕ).primeCounting=529049738 := c586
theorem rank853969 : (11710026944:ℕ).primeCounting=529056843 := c588
theorem rank853949 : (11710301200:ℕ).primeCounting=529068726 := c591
theorem rank853933 : (11710520614:ℕ).primeCounting=529078148 := c594
theorem rank853913 : (11710794893:ℕ).primeCounting=529090042 := c597
theorem rank853903 : (11710932037:ℕ).primeCounting=529095965 := c599
theorem rank853901 : (11710959467:ℕ).primeCounting=529097152 := c601
theorem rank853889 : (11711124045:ℕ).primeCounting=529104260 := c603
theorem rank853873 : (11711343490:ℕ).primeCounting=529113749 := c606
theorem rank853843 : (11711754971:ℕ).primeCounting=529131512 := c610
theorem rank853837 : (11711837271:ℕ).primeCounting=529135044 := c612
theorem rank853823 : (11712029308:ℕ).primeCounting=529143288 := c614
theorem rank853819 : (11712084177:ℕ).primeCounting=529145636 := c616
theorem rank853813 : (11712166481:ℕ).primeCounting=529149166 := c617
theorem rank853807 : (11712248786:ℕ).primeCounting=529152749 := c619
theorem rank853799 : (11712358529:ℕ).primeCounting=529157491 := c621
theorem rank853793 : (11712440837:ℕ).primeCounting=529161044 := c623
theorem rank853763 : (11712852395:ℕ).primeCounting=529178575 := c627
theorem rank853759 : (11712907272:ℕ).primeCounting=529180915 := c628
theorem rank853739 : (11713181663:ℕ).primeCounting=529192583 := c632
theorem rank853733 : (11713263983:ℕ).primeCounting=529196085 := c633
theorem rank853717 : (11713483508:ℕ).primeCounting=529205511 := c636
theorem rank853703 : (11713675599:ℕ).primeCounting=529213806 := c639
theorem rank853693 : (11713812810:ℕ).primeCounting=529219787 := c641
theorem rank853687 : (11713895139:ℕ).primeCounting=529223409 := c642
theorem rank853669 : (11714142132:ℕ).primeCounting=529233998 := c645
theorem rank853667 : (11714169576:ℕ).primeCounting=529235195 := c647
theorem rank853663 : (11714224465:ℕ).primeCounting=529237550 := c648
theorem rank853637 : (11714581256:ℕ).primeCounting=529253062 := c652
theorem rank853597 : (11715130207:ℕ).primeCounting=529276712 := c657
theorem rank853577 : (11715404702:ℕ).primeCounting=529288421 := c661
theorem rank853571 : (11715487053:ℕ).primeCounting=529291941 := c662
theorem rank853547 : (11715816469:ℕ).primeCounting=529306064 := c666
theorem rank853543 : (11715871373:ℕ).primeCounting=529308458 := c668
theorem rank853529 : (11716063543:ℕ).primeCounting=529316641 := c670
theorem rank853493 : (11716557722:ℕ).primeCounting=529337901 := c675
theorem rank853481 : (11716722457:ℕ).primeCounting=529344927 := c677
theorem rank853477 : (11716777370:ℕ).primeCounting=529347235 := c679
theorem rank853439 : (11717299068:ℕ).primeCounting=529369798 := c684
theorem rank853429 : (11717436365:ℕ).primeCounting=529375686 := c686
theorem rank853427 : (11717463825:ℕ).primeCounting=529376885 := c687
theorem rank853403 : (11717793352:ℕ).primeCounting=529391148 := c691
theorem rank853387 : (11718013046:ℕ).primeCounting=529400674 := c694
theorem rank853357 : (11718424996:ℕ).primeCounting=529418319 := c698
theorem rank853339 : (11718672180:ℕ).primeCounting=529428982 := c701
theorem rank853319 : (11718946841:ℕ).primeCounting=529440895 := c705
theorem rank853291 : (11719331388:ℕ).primeCounting=529457526 := c709
theorem rank853289 : (11719358857:ℕ).primeCounting=529458701 := c710
theorem rank853283 : (11719441263:ℕ).primeCounting=529462263 := c712
theorem rank853241 : (11720018142:ℕ).primeCounting=529487291 := c717
theorem rank853217 : (11720347813:ℕ).primeCounting=529501521 := c721
theorem rank853211 : (11720430233:ℕ).primeCounting=529505088 := c723
theorem rank853189 : (11720732452:ℕ).primeCounting=529518094 := c726
theorem rank853187 : (11720759927:ℕ).primeCounting=529519245 := c727
theorem rank853159 : (11721144593:ℕ).primeCounting=529535771 := c731
theorem rank853133 : (11721501805:ℕ).primeCounting=529551184 := c735
theorem rank853123 : (11721639200:ℕ).primeCounting=529557075 := c737
theorem rank853103 : (11721914001:ℕ).primeCounting=529568880 := c741
theorem rank853091 : (11722078887:ℕ).primeCounting=529576032 := c743
theorem rank853079 : (11722243778:ℕ).primeCounting=529583124 := c745
theorem rank853057 : (11722546090:ℕ).primeCounting=529596142 := c749
theorem rank853049 : (11722656025:ℕ).primeCounting=529600899 := c751
theorem rank853033 : (11722875902:ℕ).primeCounting=529610479 := c754
theorem rank853031 : (11722903388:ℕ).primeCounting=529611692 := c755
theorem rank853007 : (11723233220:ℕ).primeCounting=529625872 := c758
theorem rank852997 : (11723370656:ℕ).primeCounting=529631760 := c761
theorem rank852989 : (11723480607:ℕ).primeCounting=529636535 := c762
theorem rank852959 : (11723892942:ℕ).primeCounting=529654293 := c767
theorem rank852953 : (11723975412:ℕ).primeCounting=529657822 := c768
theorem rank852937 : (11724195339:ℕ).primeCounting=529667313 := c771
theorem rank852913 : (11724525244:ℕ).primeCounting=529681597 := c775
theorem rank852893 : (11724800180:ℕ).primeCounting=529693373 := c778
theorem rank852889 : (11724855168:ℕ).primeCounting=529695714 := c780
theorem rank852881 : (11724965147:ℕ).primeCounting=529700432 := c782
theorem rank852871 : (11725102623:ℕ).primeCounting=529706334 := c784
theorem rank852857 : (11725295096:ℕ).primeCounting=529714600 := c786
theorem rank852851 : (11725377586:ℕ).primeCounting=529718077 := c788
theorem rank852847 : (11725432580:ℕ).primeCounting=529720467 := c789
theorem rank852833 : (11725625063:ℕ).primeCounting=529728822 := c792
theorem rank852829 : (11725680060:ℕ).primeCounting=529731166 := c793
theorem rank852827 : (11725707558:ℕ).primeCounting=529732372 := c795
theorem rank852809 : (11725955049:ℕ).primeCounting=529742997 := c798
theorem rank852799 : (11726092549:ℕ).primeCounting=529748963 := c800
theorem rank852793 : (11726175050:ℕ).primeCounting=529752477 := c801
theorem rank852769 : (11726505067:ℕ).primeCounting=529766825 := c805
theorem rank852763 : (11726587574:ℕ).primeCounting=529770435 := c807
theorem rank852757 : (11726670083:ℕ).primeCounting=529773984 := c808
theorem rank852751 : (11726752592:ℕ).primeCounting=529777450 := c810
theorem rank852749 : (11726780095:ℕ).primeCounting=529778630 := c811
theorem rank852689 : (11727605258:ℕ).primeCounting=529814028 := c819
theorem rank852673 : (11727825321:ℕ).primeCounting=529823596 := c822
theorem rank852671 : (11727852829:ℕ).primeCounting=529824781 := c823
theorem rank852661 : (11727990373:ℕ).primeCounting=529830713 := c825
theorem rank852641 : (11728265471:ℕ).primeCounting=529842609 := c828
theorem rank852623 : (11728513070:ℕ).primeCounting=529853320 := c831
theorem rank852617 : (11728595606:ℕ).primeCounting=529856874 := c833
theorem rank852613 : (11728650630:ℕ).primeCounting=529859289 := c835
theorem rank852589 : (11728980786:ℕ).primeCounting=529873645 := c838
theorem rank852583 : (11729063328:ℕ).primeCounting=529877229 := c840
theorem rank852581 : (11729090842:ℕ).primeCounting=529878408 := c841
theorem rank852569 : (11729255931:ℕ).primeCounting=529885471 := c843
theorem rank852563 : (11729338477:ℕ).primeCounting=529889125 := c845
theorem rank852559 : (11729393508:ℕ).primeCounting=529891528 := c847
theorem rank852557 : (11729421024:ℕ).primeCounting=529892656 := c848
end ConfirmedCensus11666841600To11729756160
#print axioms ConfirmedCensus11666841600To11729756160.rank852557
