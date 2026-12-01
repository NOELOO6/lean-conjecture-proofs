import CapsuleBounds
import CensusBounds32768At386797568
import CensusBounds32768At386830336
import CensusBounds32768At386863104
import CensusBounds32768At386895872
import CensusBounds32768At386928640
import CensusBounds32768At386961408
import CensusBounds32768At386994176
import CensusBounds32768At387026944
import CensusBounds32768At387059712
import CensusBounds32768At387092480
import CensusBounds32768At387125248
import CensusBounds32768At387158016
import CensusBounds32768At387190784
import CensusBounds32768At387223552
import CensusBounds32768At387256320
import CensusBounds32768At387289088
import PrimeCensusAnchors15End
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.Wheel30
namespace ConfirmedCensus11603927040To11619655680
private theorem c0 : Nat.count Nat.Prime 11603927040=524478884 := FiroozCount.PrimeCensusAnchors15.tile0
private theorem c211 : Nat.count Nat.Prime 11619655680=525156730 := FiroozCount.PrimeCensusAnchors15.tile128
private theorem b1_3 : Nat.count Nat.Prime 11604172800≤Nat.count Nat.Prime 11604049920+5243 :=
  join_count_delta (a:=11604049920) (b:=11604145465) (c:=11604172800) (u:=4064) (v:=1179) (w:=5243) CensusBounds32768At386797568.bound11604049920_11604145465 CensusBounds32768At386797568.bound11604145465_11604172800 (by decide)
private theorem b0_3 : Nat.count Nat.Prime 11604172800≤Nat.count Nat.Prime 11603927040+10543 :=
  join_count_delta (a:=11603927040) (b:=11604049920) (c:=11604172800) (u:=5300) (v:=5243) (w:=10543) CensusBounds32768At386797568.bound11603927040_11604049920 b1_3 (by decide)
private theorem b4_6 : Nat.count Nat.Prime 11604418560≤Nat.count Nat.Prime 11604295680+5306 :=
  join_count_delta (a:=11604295680) (b:=11604387852) (c:=11604418560) (u:=4018) (v:=1288) (w:=5306) CensusBounds32768At386797568.bound11604295680_11604387852 CensusBounds32768At386797568.bound11604387852_11604418560 (by decide)
private theorem b3_6 : Nat.count Nat.Prime 11604418560≤Nat.count Nat.Prime 11604172800+10637 :=
  join_count_delta (a:=11604172800) (b:=11604295680) (c:=11604418560) (u:=5331) (v:=5306) (w:=10637) CensusBounds32768At386797568.bound11604172800_11604295680 b4_6 (by decide)
private theorem b0_6 : Nat.count Nat.Prime 11604418560≤Nat.count Nat.Prime 11603927040+21180 :=
  join_count_delta (a:=11603927040) (b:=11604172800) (c:=11604418560) (u:=10543) (v:=10637) (w:=21180) b0_3 b3_6 (by decide)
private theorem b7_9 : Nat.count Nat.Prime 11604541440≤Nat.count Nat.Prime 11604441717+4353 :=
  join_count_delta (a:=11604441717) (b:=11604522515) (c:=11604541440) (u:=3509) (v:=844) (w:=4353) CensusBounds32768At386797568.bound11604441717_11604522515 CensusBounds32768At386797568.bound11604522515_11604541440 (by decide)
private theorem b6_9 : Nat.count Nat.Prime 11604541440≤Nat.count Nat.Prime 11604418560+5346 :=
  join_count_delta (a:=11604418560) (b:=11604441717) (c:=11604541440) (u:=993) (v:=4353) (w:=5346) CensusBounds32768At386797568.bound11604418560_11604441717 b7_9 (by decide)
private theorem b9_11 : Nat.count Nat.Prime 11604711049≤Nat.count Nat.Prime 11604541440+7360 :=
  join_count_delta (a:=11604541440) (b:=11604664320) (c:=11604711049) (u:=5303) (v:=2057) (w:=7360) CensusBounds32768At386797568.bound11604541440_11604664320 CensusBounds32768At386797568.bound11604664320_11604711049 (by decide)
private theorem b11_13 : Nat.count Nat.Prime 11604910080≤Nat.count Nat.Prime 11604711049+8613 :=
  join_count_delta (a:=11604711049) (b:=11604787200) (c:=11604910080) (u:=3321) (v:=5292) (w:=8613) CensusBounds32768At386797568.bound11604711049_11604787200 CensusBounds32768At386797568.bound11604787200_11604910080 (by decide)
private theorem b9_13 : Nat.count Nat.Prime 11604910080≤Nat.count Nat.Prime 11604541440+15973 :=
  join_count_delta (a:=11604541440) (b:=11604711049) (c:=11604910080) (u:=7360) (v:=8613) (w:=15973) b9_11 b11_13 (by decide)
private theorem b6_13 : Nat.count Nat.Prime 11604910080≤Nat.count Nat.Prime 11604418560+21319 :=
  join_count_delta (a:=11604418560) (b:=11604541440) (c:=11604910080) (u:=5346) (v:=15973) (w:=21319) b6_9 b9_13 (by decide)
private theorem b0_13 : Nat.count Nat.Prime 11604910080≤Nat.count Nat.Prime 11603927040+42499 :=
  join_count_delta (a:=11603927040) (b:=11604418560) (c:=11604910080) (u:=21180) (v:=21319) (w:=42499) b0_6 b6_13 (by decide)
private theorem b14_16 : Nat.count Nat.Prime 11605032960≤Nat.count Nat.Prime 11604926524+4692 :=
  join_count_delta (a:=11604926524) (b:=11604953459) (c:=11605032960) (u:=1211) (v:=3481) (w:=4692) CensusBounds32768At386830336.bound11604926524_11604953459 CensusBounds32768At386830336.bound11604953459_11605032960 (by decide)
private theorem b13_16 : Nat.count Nat.Prime 11605032960≤Nat.count Nat.Prime 11604910080+5409 :=
  join_count_delta (a:=11604910080) (b:=11604926524) (c:=11605032960) (u:=717) (v:=4692) (w:=5409) CensusBounds32768At386830336.bound11604910080_11604926524 b14_16 (by decide)
private theorem b17_19 : Nat.count Nat.Prime 11605278720≤Nat.count Nat.Prime 11605088135+8133 :=
  join_count_delta (a:=11605088135) (b:=11605155840) (c:=11605278720) (u:=2874) (v:=5259) (w:=8133) CensusBounds32768At386830336.bound11605088135_11605155840 CensusBounds32768At386830336.bound11605155840_11605278720 (by decide)
private theorem b16_19 : Nat.count Nat.Prime 11605278720≤Nat.count Nat.Prime 11605032960+10474 :=
  join_count_delta (a:=11605032960) (b:=11605088135) (c:=11605278720) (u:=2341) (v:=8133) (w:=10474) CensusBounds32768At386830336.bound11605032960_11605088135 b17_19 (by decide)
private theorem b13_19 : Nat.count Nat.Prime 11605278720≤Nat.count Nat.Prime 11604910080+15883 :=
  join_count_delta (a:=11604910080) (b:=11605032960) (c:=11605278720) (u:=5409) (v:=10474) (w:=15883) b13_16 b16_19 (by decide)
private theorem b20_22 : Nat.count Nat.Prime 11605524480≤Nat.count Nat.Prime 11605401600+5378 :=
  join_count_delta (a:=11605401600) (b:=11605519121) (c:=11605524480) (u:=5124) (v:=254) (w:=5378) CensusBounds32768At386830336.bound11605401600_11605519121 CensusBounds32768At386830336.bound11605519121_11605524480 (by decide)
private theorem b19_22 : Nat.count Nat.Prime 11605524480≤Nat.count Nat.Prime 11605278720+10626 :=
  join_count_delta (a:=11605278720) (b:=11605401600) (c:=11605524480) (u:=5248) (v:=5378) (w:=10626) CensusBounds32768At386830336.bound11605278720_11605401600 b20_22 (by decide)
private theorem b22_24 : Nat.count Nat.Prime 11605680749≤Nat.count Nat.Prime 11605524480+6711 :=
  join_count_delta (a:=11605524480) (b:=11605647360) (c:=11605680749) (u:=5279) (v:=1432) (w:=6711) CensusBounds32768At386830336.bound11605524480_11605647360 CensusBounds32768At386830336.bound11605647360_11605680749 (by decide)
private theorem b24_26 : Nat.count Nat.Prime 11605893120≤Nat.count Nat.Prime 11605680749+9053 :=
  join_count_delta (a:=11605680749) (b:=11605770240) (c:=11605893120) (u:=3828) (v:=5225) (w:=9053) CensusBounds32768At386830336.bound11605680749_11605770240 CensusBounds32768At386830336.bound11605770240_11605893120 (by decide)
private theorem b22_26 : Nat.count Nat.Prime 11605893120≤Nat.count Nat.Prime 11605524480+15764 :=
  join_count_delta (a:=11605524480) (b:=11605680749) (c:=11605893120) (u:=6711) (v:=9053) (w:=15764) b22_24 b24_26 (by decide)
private theorem b19_26 : Nat.count Nat.Prime 11605893120≤Nat.count Nat.Prime 11605278720+26390 :=
  join_count_delta (a:=11605278720) (b:=11605524480) (c:=11605893120) (u:=10626) (v:=15764) (w:=26390) b19_22 b22_26 (by decide)
private theorem b13_26 : Nat.count Nat.Prime 11605893120≤Nat.count Nat.Prime 11604910080+42273 :=
  join_count_delta (a:=11604910080) (b:=11605278720) (c:=11605893120) (u:=15883) (v:=26390) (w:=42273) b13_19 b19_26 (by decide)
private theorem b0_26 : Nat.count Nat.Prime 11605893120≤Nat.count Nat.Prime 11603927040+84772 :=
  join_count_delta (a:=11603927040) (b:=11604910080) (c:=11605893120) (u:=42499) (v:=42273) (w:=84772) b0_13 b13_26 (by decide)
private theorem b27_29 : Nat.count Nat.Prime 11606138719≤Nat.count Nat.Prime 11606016000+5294 :=
  join_count_delta (a:=11606016000) (b:=11606084839) (c:=11606138719) (u:=2958) (v:=2336) (w:=5294) CensusBounds32768At386863104.bound11606016000_11606084839 CensusBounds32768At386863104.bound11606084839_11606138719 (by decide)
private theorem b26_29 : Nat.count Nat.Prime 11606138719≤Nat.count Nat.Prime 11605893120+10612 :=
  join_count_delta (a:=11605893120) (b:=11606016000) (c:=11606138719) (u:=5318) (v:=5294) (w:=10612) CensusBounds32768At386863104.bound11605893120_11606016000 b27_29 (by decide)
private theorem b30_32 : Nat.count Nat.Prime 11606327306≤Nat.count Nat.Prime 11606138880+8048 :=
  join_count_delta (a:=11606138880) (b:=11606261760) (c:=11606327306) (u:=5244) (v:=2804) (w:=8048) CensusBounds32768At386863104.bound11606138880_11606261760 CensusBounds32768At386863104.bound11606261760_11606327306 (by decide)
private theorem b29_32 : Nat.count Nat.Prime 11606327306≤Nat.count Nat.Prime 11606138719+8051 :=
  join_count_delta (a:=11606138719) (b:=11606138880) (c:=11606327306) (u:=3) (v:=8048) (w:=8051) CensusBounds32768At386863104.bound11606138719_11606138880 b30_32 (by decide)
private theorem b26_32 : Nat.count Nat.Prime 11606327306≤Nat.count Nat.Prime 11605893120+18663 :=
  join_count_delta (a:=11605893120) (b:=11606138719) (c:=11606327306) (u:=10612) (v:=8051) (w:=18663) b26_29 b29_32 (by decide)
private theorem b33_35 : Nat.count Nat.Prime 11606507520≤Nat.count Nat.Prime 11606384640+5314 :=
  join_count_delta (a:=11606384640) (b:=11606462014) (c:=11606507520) (u:=3385) (v:=1929) (w:=5314) CensusBounds32768At386863104.bound11606384640_11606462014 CensusBounds32768At386863104.bound11606462014_11606507520 (by decide)
private theorem b32_35 : Nat.count Nat.Prime 11606507520≤Nat.count Nat.Prime 11606327306+7772 :=
  join_count_delta (a:=11606327306) (b:=11606384640) (c:=11606507520) (u:=2458) (v:=5314) (w:=7772) CensusBounds32768At386863104.bound11606327306_11606384640 b33_35 (by decide)
private theorem b35_37 : Nat.count Nat.Prime 11606704497≤Nat.count Nat.Prime 11606507520+8542 :=
  join_count_delta (a:=11606507520) (b:=11606630400) (c:=11606704497) (u:=5294) (v:=3248) (w:=8542) CensusBounds32768At386863104.bound11606507520_11606630400 CensusBounds32768At386863104.bound11606630400_11606704497 (by decide)
private theorem b37_39 : Nat.count Nat.Prime 11606812271≤Nat.count Nat.Prime 11606704497+4653 :=
  join_count_delta (a:=11606704497) (b:=11606753280) (c:=11606812271) (u:=2118) (v:=2535) (w:=4653) CensusBounds32768At386863104.bound11606704497_11606753280 CensusBounds32768At386863104.bound11606753280_11606812271 (by decide)
private theorem b35_39 : Nat.count Nat.Prime 11606812271≤Nat.count Nat.Prime 11606507520+13195 :=
  join_count_delta (a:=11606507520) (b:=11606704497) (c:=11606812271) (u:=8542) (v:=4653) (w:=13195) b35_37 b37_39 (by decide)
private theorem b32_39 : Nat.count Nat.Prime 11606812271≤Nat.count Nat.Prime 11606327306+20967 :=
  join_count_delta (a:=11606327306) (b:=11606507520) (c:=11606812271) (u:=7772) (v:=13195) (w:=20967) b32_35 b35_39 (by decide)
private theorem b26_39 : Nat.count Nat.Prime 11606812271≤Nat.count Nat.Prime 11605893120+39630 :=
  join_count_delta (a:=11605893120) (b:=11606327306) (c:=11606812271) (u:=18663) (v:=20967) (w:=39630) b26_32 b32_39 (by decide)
private theorem b40_42 : Nat.count Nat.Prime 11606973935≤Nat.count Nat.Prime 11606866158+4612 :=
  join_count_delta (a:=11606866158) (b:=11606876160) (c:=11606973935) (u:=445) (v:=4167) (w:=4612) CensusBounds32768At386863104.bound11606866158_11606876160 CensusBounds32768At386895872.bound11606876160_11606973935 (by decide)
private theorem b39_42 : Nat.count Nat.Prime 11606973935≤Nat.count Nat.Prime 11606812271+6955 :=
  join_count_delta (a:=11606812271) (b:=11606866158) (c:=11606973935) (u:=2343) (v:=4612) (w:=6955) CensusBounds32768At386863104.bound11606812271_11606866158 b40_42 (by decide)
private theorem b43_45 : Nat.count Nat.Prime 11607108658≤Nat.count Nat.Prime 11606999040+4654 :=
  join_count_delta (a:=11606999040) (b:=11607027824) (c:=11607108658) (u:=1198) (v:=3456) (w:=4654) CensusBounds32768At386895872.bound11606999040_11607027824 CensusBounds32768At386895872.bound11607027824_11607108658 (by decide)
private theorem b42_45 : Nat.count Nat.Prime 11607108658≤Nat.count Nat.Prime 11606973935+5769 :=
  join_count_delta (a:=11606973935) (b:=11606999040) (c:=11607108658) (u:=1115) (v:=4654) (w:=5769) CensusBounds32768At386895872.bound11606973935_11606999040 b43_45 (by decide)
private theorem b39_45 : Nat.count Nat.Prime 11607108658≤Nat.count Nat.Prime 11606812271+12724 :=
  join_count_delta (a:=11606812271) (b:=11606973935) (c:=11607108658) (u:=6955) (v:=5769) (w:=12724) b39_42 b42_45 (by decide)
private theorem b46_48 : Nat.count Nat.Prime 11607367680≤Nat.count Nat.Prime 11607121920+10469 :=
  join_count_delta (a:=11607121920) (b:=11607244800) (c:=11607367680) (u:=5237) (v:=5232) (w:=10469) CensusBounds32768At386895872.bound11607121920_11607244800 CensusBounds32768At386895872.bound11607244800_11607367680 (by decide)
private theorem b45_48 : Nat.count Nat.Prime 11607367680≤Nat.count Nat.Prime 11607108658+11027 :=
  join_count_delta (a:=11607108658) (b:=11607121920) (c:=11607367680) (u:=558) (v:=10469) (w:=11027) CensusBounds32768At386895872.bound11607108658_11607121920 b46_48 (by decide)
private theorem b48_50 : Nat.count Nat.Prime 11607613440≤Nat.count Nat.Prime 11607367680+10539 :=
  join_count_delta (a:=11607367680) (b:=11607490560) (c:=11607613440) (u:=5297) (v:=5242) (w:=10539) CensusBounds32768At386895872.bound11607367680_11607490560 CensusBounds32768At386895872.bound11607490560_11607613440 (by decide)
private theorem b50_52 : Nat.count Nat.Prime 11607736320≤Nat.count Nat.Prime 11607613440+5270 :=
  join_count_delta (a:=11607613440) (b:=11607674531) (c:=11607736320) (u:=2642) (v:=2628) (w:=5270) CensusBounds32768At386895872.bound11607613440_11607674531 CensusBounds32768At386895872.bound11607674531_11607736320 (by decide)
private theorem b48_52 : Nat.count Nat.Prime 11607736320≤Nat.count Nat.Prime 11607367680+15809 :=
  join_count_delta (a:=11607367680) (b:=11607613440) (c:=11607736320) (u:=10539) (v:=5270) (w:=15809) b48_50 b50_52 (by decide)
private theorem b45_52 : Nat.count Nat.Prime 11607736320≤Nat.count Nat.Prime 11607108658+26836 :=
  join_count_delta (a:=11607108658) (b:=11607367680) (c:=11607736320) (u:=11027) (v:=15809) (w:=26836) b45_48 b48_52 (by decide)
private theorem b39_52 : Nat.count Nat.Prime 11607736320≤Nat.count Nat.Prime 11606812271+39560 :=
  join_count_delta (a:=11606812271) (b:=11607108658) (c:=11607736320) (u:=12724) (v:=26836) (w:=39560) b39_45 b45_52 (by decide)
private theorem b26_52 : Nat.count Nat.Prime 11607736320≤Nat.count Nat.Prime 11605893120+79190 :=
  join_count_delta (a:=11605893120) (b:=11606812271) (c:=11607736320) (u:=39630) (v:=39560) (w:=79190) b26_39 b39_52 (by decide)
private theorem b0_52 : Nat.count Nat.Prime 11607736320≤Nat.count Nat.Prime 11603927040+163962 :=
  join_count_delta (a:=11603927040) (b:=11605893120) (c:=11607736320) (u:=84772) (v:=79190) (w:=163962) b0_26 b26_52 (by decide)
private theorem b53_55 : Nat.count Nat.Prime 11607859200≤Nat.count Nat.Prime 11607755374+4563 :=
  join_count_delta (a:=11607755374) (b:=11607782322) (c:=11607859200) (u:=1182) (v:=3381) (w:=4563) CensusBounds32768At386895872.bound11607755374_11607782322 CensusBounds32768At386895872.bound11607782322_11607859200 (by decide)
private theorem b52_55 : Nat.count Nat.Prime 11607859200≤Nat.count Nat.Prime 11607736320+5373 :=
  join_count_delta (a:=11607736320) (b:=11607755374) (c:=11607859200) (u:=810) (v:=4563) (w:=5373) CensusBounds32768At386895872.bound11607736320_11607755374 b53_55 (by decide)
private theorem b56_58 : Nat.count Nat.Prime 11608227840≤Nat.count Nat.Prime 11607982080+10521 :=
  join_count_delta (a:=11607982080) (b:=11608104960) (c:=11608227840) (u:=5212) (v:=5309) (w:=10521) CensusBounds32768At386928640.bound11607982080_11608104960 CensusBounds32768At386928640.bound11608104960_11608227840 (by decide)
private theorem b55_58 : Nat.count Nat.Prime 11608227840≤Nat.count Nat.Prime 11607859200+15855 :=
  join_count_delta (a:=11607859200) (b:=11607982080) (c:=11608227840) (u:=5334) (v:=10521) (w:=15855) CensusBounds32768At386928640.bound11607859200_11607982080 b56_58 (by decide)
private theorem b52_58 : Nat.count Nat.Prime 11608227840≤Nat.count Nat.Prime 11607736320+21228 :=
  join_count_delta (a:=11607736320) (b:=11607859200) (c:=11608227840) (u:=5373) (v:=15855) (w:=21228) b52_55 b55_58 (by decide)
private theorem b59_61 : Nat.count Nat.Prime 11608483016≤Nat.count Nat.Prime 11608350720+5741 :=
  join_count_delta (a:=11608350720) (b:=11608473600) (c:=11608483016) (u:=5331) (v:=410) (w:=5741) CensusBounds32768At386928640.bound11608350720_11608473600 CensusBounds32768At386928640.bound11608473600_11608483016 (by decide)
private theorem b58_61 : Nat.count Nat.Prime 11608483016≤Nat.count Nat.Prime 11608227840+11098 :=
  join_count_delta (a:=11608227840) (b:=11608350720) (c:=11608483016) (u:=5357) (v:=5741) (w:=11098) CensusBounds32768At386928640.bound11608227840_11608350720 b59_61 (by decide)
private theorem b61_63 : Nat.count Nat.Prime 11608563870≤Nat.count Nat.Prime 11608483016+3491 :=
  join_count_delta (a:=11608483016) (b:=11608509967) (c:=11608563870) (u:=1170) (v:=2321) (w:=3491) CensusBounds32768At386928640.bound11608483016_11608509967 CensusBounds32768At386928640.bound11608509967_11608563870 (by decide)
private theorem b63_65 : Nat.count Nat.Prime 11608719360≤Nat.count Nat.Prime 11608563870+6693 :=
  join_count_delta (a:=11608563870) (b:=11608596480) (c:=11608719360) (u:=1380) (v:=5313) (w:=6693) CensusBounds32768At386928640.bound11608563870_11608596480 CensusBounds32768At386928640.bound11608596480_11608719360 (by decide)
private theorem b61_65 : Nat.count Nat.Prime 11608719360≤Nat.count Nat.Prime 11608483016+10184 :=
  join_count_delta (a:=11608483016) (b:=11608563870) (c:=11608719360) (u:=3491) (v:=6693) (w:=10184) b61_63 b63_65 (by decide)
private theorem b58_65 : Nat.count Nat.Prime 11608719360≤Nat.count Nat.Prime 11608227840+21282 :=
  join_count_delta (a:=11608227840) (b:=11608483016) (c:=11608719360) (u:=11098) (v:=10184) (w:=21282) b58_61 b61_65 (by decide)
private theorem b52_65 : Nat.count Nat.Prime 11608719360≤Nat.count Nat.Prime 11607736320+42510 :=
  join_count_delta (a:=11607736320) (b:=11608227840) (c:=11608719360) (u:=21228) (v:=21282) (w:=42510) b52_58 b58_65 (by decide)
private theorem b66_68 : Nat.count Nat.Prime 11609088000≤Nat.count Nat.Prime 11608842240+10620 :=
  join_count_delta (a:=11608842240) (b:=11608965120) (c:=11609088000) (u:=5310) (v:=5310) (w:=10620) CensusBounds32768At386961408.bound11608842240_11608965120 CensusBounds32768At386961408.bound11608965120_11609088000 (by decide)
private theorem b65_68 : Nat.count Nat.Prime 11609088000≤Nat.count Nat.Prime 11608719360+15877 :=
  join_count_delta (a:=11608719360) (b:=11608842240) (c:=11609088000) (u:=5257) (v:=10620) (w:=15877) CensusBounds32768At386928640.bound11608719360_11608842240 b66_68 (by decide)
private theorem b69_71 : Nat.count Nat.Prime 11609333760≤Nat.count Nat.Prime 11609129885+8877 :=
  join_count_delta (a:=11609129885) (b:=11609210880) (c:=11609333760) (u:=3518) (v:=5359) (w:=8877) CensusBounds32768At386961408.bound11609129885_11609210880 CensusBounds32768At386961408.bound11609210880_11609333760 (by decide)
private theorem b68_71 : Nat.count Nat.Prime 11609333760≤Nat.count Nat.Prime 11609088000+10682 :=
  join_count_delta (a:=11609088000) (b:=11609129885) (c:=11609333760) (u:=1805) (v:=8877) (w:=10682) CensusBounds32768At386961408.bound11609088000_11609129885 b69_71 (by decide)
private theorem b65_71 : Nat.count Nat.Prime 11609333760≤Nat.count Nat.Prime 11608719360+26559 :=
  join_count_delta (a:=11608719360) (b:=11609088000) (c:=11609333760) (u:=15877) (v:=10682) (w:=26559) b65_68 b68_71 (by decide)
private theorem b72_74 : Nat.count Nat.Prime 11609579520≤Nat.count Nat.Prime 11609456640+5221 :=
  join_count_delta (a:=11609456640) (b:=11609534214) (c:=11609579520) (u:=3272) (v:=1949) (w:=5221) CensusBounds32768At386961408.bound11609456640_11609534214 CensusBounds32768At386961408.bound11609534214_11609579520 (by decide)
private theorem b71_74 : Nat.count Nat.Prime 11609579520≤Nat.count Nat.Prime 11609333760+10516 :=
  join_count_delta (a:=11609333760) (b:=11609456640) (c:=11609579520) (u:=5295) (v:=5221) (w:=10516) CensusBounds32768At386961408.bound11609333760_11609456640 b72_74 (by decide)
private theorem b74_76 : Nat.count Nat.Prime 11609702400≤Nat.count Nat.Prime 11609579520+5350 :=
  join_count_delta (a:=11609579520) (b:=11609642040) (c:=11609702400) (u:=2758) (v:=2592) (w:=5350) CensusBounds32768At386961408.bound11609579520_11609642040 CensusBounds32768At386961408.bound11609642040_11609702400 (by decide)
private theorem b76_78 : Nat.count Nat.Prime 11609825280≤Nat.count Nat.Prime 11609702400+5169 :=
  join_count_delta (a:=11609702400) (b:=11609722911) (c:=11609825280) (u:=871) (v:=4298) (w:=5169) CensusBounds32768At386961408.bound11609702400_11609722911 CensusBounds32768At386961408.bound11609722911_11609825280 (by decide)
private theorem b74_78 : Nat.count Nat.Prime 11609825280≤Nat.count Nat.Prime 11609579520+10519 :=
  join_count_delta (a:=11609579520) (b:=11609702400) (c:=11609825280) (u:=5350) (v:=5169) (w:=10519) b74_76 b76_78 (by decide)
private theorem b71_78 : Nat.count Nat.Prime 11609825280≤Nat.count Nat.Prime 11609333760+21035 :=
  join_count_delta (a:=11609333760) (b:=11609579520) (c:=11609825280) (u:=10516) (v:=10519) (w:=21035) b71_74 b74_78 (by decide)
private theorem b65_78 : Nat.count Nat.Prime 11609825280≤Nat.count Nat.Prime 11608719360+47594 :=
  join_count_delta (a:=11608719360) (b:=11609333760) (c:=11609825280) (u:=26559) (v:=21035) (w:=47594) b65_71 b71_78 (by decide)
private theorem b52_78 : Nat.count Nat.Prime 11609825280≤Nat.count Nat.Prime 11607736320+90104 :=
  join_count_delta (a:=11607736320) (b:=11608719360) (c:=11609825280) (u:=42510) (v:=47594) (w:=90104) b52_65 b65_78 (by decide)
private theorem b79_81 : Nat.count Nat.Prime 11610127282≤Nat.count Nat.Prime 11609948160+7803 :=
  join_count_delta (a:=11609948160) (b:=11610071040) (c:=11610127282) (u:=5352) (v:=2451) (w:=7803) CensusBounds32768At386994176.bound11609948160_11610071040 CensusBounds32768At386994176.bound11610071040_11610127282 (by decide)
private theorem b78_81 : Nat.count Nat.Prime 11610127282≤Nat.count Nat.Prime 11609825280+13098 :=
  join_count_delta (a:=11609825280) (b:=11609948160) (c:=11610127282) (u:=5295) (v:=7803) (w:=13098) CensusBounds32768At386994176.bound11609825280_11609948160 b79_81 (by decide)
private theorem b82_84 : Nat.count Nat.Prime 11610369918≤Nat.count Nat.Prime 11610193920+7511 :=
  join_count_delta (a:=11610193920) (b:=11610316800) (c:=11610369918) (u:=5269) (v:=2242) (w:=7511) CensusBounds32768At386994176.bound11610193920_11610316800 CensusBounds32768At386994176.bound11610316800_11610369918 (by decide)
private theorem b81_84 : Nat.count Nat.Prime 11610369918≤Nat.count Nat.Prime 11610127282+10405 :=
  join_count_delta (a:=11610127282) (b:=11610193920) (c:=11610369918) (u:=2894) (v:=7511) (w:=10405) CensusBounds32768At386994176.bound11610127282_11610193920 b82_84 (by decide)
private theorem b78_84 : Nat.count Nat.Prime 11610369918≤Nat.count Nat.Prime 11609825280+23503 :=
  join_count_delta (a:=11609825280) (b:=11610127282) (c:=11610369918) (u:=13098) (v:=10405) (w:=23503) b78_81 b81_84 (by decide)
private theorem b85_87 : Nat.count Nat.Prime 11610562560≤Nat.count Nat.Prime 11610439680+5397 :=
  join_count_delta (a:=11610439680) (b:=11610450799) (c:=11610562560) (u:=469) (v:=4928) (w:=5397) CensusBounds32768At386994176.bound11610439680_11610450799 CensusBounds32768At386994176.bound11610450799_11610562560 (by decide)
private theorem b84_87 : Nat.count Nat.Prime 11610562560≤Nat.count Nat.Prime 11610369918+8442 :=
  join_count_delta (a:=11610369918) (b:=11610439680) (c:=11610562560) (u:=3045) (v:=5397) (w:=8442) CensusBounds32768At386994176.bound11610369918_11610439680 b85_87 (by decide)
private theorem b87_89 : Nat.count Nat.Prime 11610808320≤Nat.count Nat.Prime 11610562560+10430 :=
  join_count_delta (a:=11610562560) (b:=11610685440) (c:=11610808320) (u:=5223) (v:=5207) (w:=10430) CensusBounds32768At386994176.bound11610562560_11610685440 CensusBounds32768At386994176.bound11610685440_11610808320 (by decide)
private theorem b89_91 : Nat.count Nat.Prime 11611054080≤Nat.count Nat.Prime 11610808320+10513 :=
  join_count_delta (a:=11610808320) (b:=11610931200) (c:=11611054080) (u:=5241) (v:=5272) (w:=10513) CensusBounds32768At387026944.bound11610808320_11610931200 CensusBounds32768At387026944.bound11610931200_11611054080 (by decide)
private theorem b87_91 : Nat.count Nat.Prime 11611054080≤Nat.count Nat.Prime 11610562560+20943 :=
  join_count_delta (a:=11610562560) (b:=11610808320) (c:=11611054080) (u:=10430) (v:=10513) (w:=20943) b87_89 b89_91 (by decide)
private theorem b84_91 : Nat.count Nat.Prime 11611054080≤Nat.count Nat.Prime 11610369918+29385 :=
  join_count_delta (a:=11610369918) (b:=11610562560) (c:=11611054080) (u:=8442) (v:=20943) (w:=29385) b84_87 b87_91 (by decide)
private theorem b78_91 : Nat.count Nat.Prime 11611054080≤Nat.count Nat.Prime 11609825280+52888 :=
  join_count_delta (a:=11609825280) (b:=11610369918) (c:=11611054080) (u:=23503) (v:=29385) (w:=52888) b78_84 b84_91 (by decide)
private theorem b92_94 : Nat.count Nat.Prime 11611299840≤Nat.count Nat.Prime 11611176960+5310 :=
  join_count_delta (a:=11611176960) (b:=11611178779) (c:=11611299840) (u:=67) (v:=5243) (w:=5310) CensusBounds32768At387026944.bound11611176960_11611178779 CensusBounds32768At387026944.bound11611178779_11611299840 (by decide)
private theorem b91_94 : Nat.count Nat.Prime 11611299840≤Nat.count Nat.Prime 11611054080+10677 :=
  join_count_delta (a:=11611054080) (b:=11611176960) (c:=11611299840) (u:=5367) (v:=5310) (w:=10677) CensusBounds32768At387026944.bound11611054080_11611176960 b92_94 (by decide)
private theorem b94_96 : Nat.count Nat.Prime 11611422720≤Nat.count Nat.Prime 11611299840+5264 :=
  join_count_delta (a:=11611299840) (b:=11611421459) (c:=11611422720) (u:=5204) (v:=60) (w:=5264) CensusBounds32768At387026944.bound11611299840_11611421459 CensusBounds32768At387026944.bound11611421459_11611422720 (by decide)
private theorem b96_98 : Nat.count Nat.Prime 11611668480≤Nat.count Nat.Prime 11611422720+10537 :=
  join_count_delta (a:=11611422720) (b:=11611545600) (c:=11611668480) (u:=5274) (v:=5263) (w:=10537) CensusBounds32768At387026944.bound11611422720_11611545600 CensusBounds32768At387026944.bound11611545600_11611668480 (by decide)
private theorem b94_98 : Nat.count Nat.Prime 11611668480≤Nat.count Nat.Prime 11611299840+15801 :=
  join_count_delta (a:=11611299840) (b:=11611422720) (c:=11611668480) (u:=5264) (v:=10537) (w:=15801) b94_96 b96_98 (by decide)
private theorem b91_98 : Nat.count Nat.Prime 11611668480≤Nat.count Nat.Prime 11611054080+26478 :=
  join_count_delta (a:=11611054080) (b:=11611299840) (c:=11611668480) (u:=10677) (v:=15801) (w:=26478) b91_94 b94_98 (by decide)
private theorem b99_101 : Nat.count Nat.Prime 11611825949≤Nat.count Nat.Prime 11611718082+4538 :=
  join_count_delta (a:=11611718082) (b:=11611791360) (c:=11611825949) (u:=3096) (v:=1442) (w:=4538) CensusBounds32768At387026944.bound11611718082_11611791360 CensusBounds32768At387059712.bound11611791360_11611825949 (by decide)
private theorem b98_101 : Nat.count Nat.Prime 11611825949≤Nat.count Nat.Prime 11611668480+6754 :=
  join_count_delta (a:=11611668480) (b:=11611718082) (c:=11611825949) (u:=2216) (v:=4538) (w:=6754) CensusBounds32768At387026944.bound11611668480_11611718082 b99_101 (by decide)
private theorem b101_103 : Nat.count Nat.Prime 11612037120≤Nat.count Nat.Prime 11611825949+9168 :=
  join_count_delta (a:=11611825949) (b:=11611914240) (c:=11612037120) (u:=3804) (v:=5364) (w:=9168) CensusBounds32768At387059712.bound11611825949_11611914240 CensusBounds32768At387059712.bound11611914240_11612037120 (by decide)
private theorem b103_105 : Nat.count Nat.Prime 11612160000≤Nat.count Nat.Prime 11612037120+5265 :=
  join_count_delta (a:=11612037120) (b:=11612149560) (c:=11612160000) (u:=4827) (v:=438) (w:=5265) CensusBounds32768At387059712.bound11612037120_11612149560 CensusBounds32768At387059712.bound11612149560_11612160000 (by decide)
private theorem b101_105 : Nat.count Nat.Prime 11612160000≤Nat.count Nat.Prime 11611825949+14433 :=
  join_count_delta (a:=11611825949) (b:=11612037120) (c:=11612160000) (u:=9168) (v:=5265) (w:=14433) b101_103 b103_105 (by decide)
private theorem b98_105 : Nat.count Nat.Prime 11612160000≤Nat.count Nat.Prime 11611668480+21187 :=
  join_count_delta (a:=11611668480) (b:=11611825949) (c:=11612160000) (u:=6754) (v:=14433) (w:=21187) b98_101 b101_105 (by decide)
private theorem b91_105 : Nat.count Nat.Prime 11612160000≤Nat.count Nat.Prime 11611054080+47665 :=
  join_count_delta (a:=11611054080) (b:=11611668480) (c:=11612160000) (u:=26478) (v:=21187) (w:=47665) b91_98 b98_105 (by decide)
private theorem b78_105 : Nat.count Nat.Prime 11612160000≤Nat.count Nat.Prime 11609825280+100553 :=
  join_count_delta (a:=11609825280) (b:=11611054080) (c:=11612160000) (u:=52888) (v:=47665) (w:=100553) b78_91 b91_105 (by decide)
private theorem b52_105 : Nat.count Nat.Prime 11612160000≤Nat.count Nat.Prime 11607736320+190657 :=
  join_count_delta (a:=11607736320) (b:=11609825280) (c:=11612160000) (u:=90104) (v:=100553) (w:=190657) b52_78 b78_105 (by decide)
private theorem b0_105 : Nat.count Nat.Prime 11612160000≤Nat.count Nat.Prime 11603927040+354619 :=
  join_count_delta (a:=11603927040) (b:=11607736320) (c:=11612160000) (u:=163962) (v:=190657) (w:=354619) b0_52 b52_105 (by decide)
private theorem b106_108 : Nat.count Nat.Prime 11612405760≤Nat.count Nat.Prime 11612203497+8851 :=
  join_count_delta (a:=11612203497) (b:=11612282880) (c:=11612405760) (u:=3471) (v:=5380) (w:=8851) CensusBounds32768At387059712.bound11612203497_11612282880 CensusBounds32768At387059712.bound11612282880_11612405760 (by decide)
private theorem b105_108 : Nat.count Nat.Prime 11612405760≤Nat.count Nat.Prime 11612160000+10740 :=
  join_count_delta (a:=11612160000) (b:=11612203497) (c:=11612405760) (u:=1889) (v:=8851) (w:=10740) CensusBounds32768At387059712.bound11612160000_11612203497 b106_108 (by decide)
private theorem b109_111 : Nat.count Nat.Prime 11612635012≤Nat.count Nat.Prime 11612527130+4542 :=
  join_count_delta (a:=11612527130) (b:=11612528640) (c:=11612635012) (u:=57) (v:=4485) (w:=4542) CensusBounds32768At387059712.bound11612527130_11612528640 CensusBounds32768At387059712.bound11612528640_11612635012 (by decide)
private theorem b108_111 : Nat.count Nat.Prime 11612635012≤Nat.count Nat.Prime 11612405760+9761 :=
  join_count_delta (a:=11612405760) (b:=11612527130) (c:=11612635012) (u:=5219) (v:=4542) (w:=9761) CensusBounds32768At387059712.bound11612405760_11612527130 b109_111 (by decide)
private theorem b105_111 : Nat.count Nat.Prime 11612635012≤Nat.count Nat.Prime 11612160000+20501 :=
  join_count_delta (a:=11612160000) (b:=11612405760) (c:=11612635012) (u:=10740) (v:=9761) (w:=20501) b105_108 b108_111 (by decide)
private theorem b112_114 : Nat.count Nat.Prime 11612774400≤Nat.count Nat.Prime 11612651520+5288 :=
  join_count_delta (a:=11612651520) (b:=11612769867) (c:=11612774400) (u:=5099) (v:=189) (w:=5288) CensusBounds32768At387059712.bound11612651520_11612769867 CensusBounds32768At387059712.bound11612769867_11612774400 (by decide)
private theorem b111_114 : Nat.count Nat.Prime 11612774400≤Nat.count Nat.Prime 11612635012+5995 :=
  join_count_delta (a:=11612635012) (b:=11612651520) (c:=11612774400) (u:=707) (v:=5288) (w:=5995) CensusBounds32768At387059712.bound11612635012_11612651520 b112_114 (by decide)
private theorem b114_116 : Nat.count Nat.Prime 11612931697≤Nat.count Nat.Prime 11612774400+6791 :=
  join_count_delta (a:=11612774400) (b:=11612897280) (c:=11612931697) (u:=5294) (v:=1497) (w:=6791) CensusBounds32768At387092480.bound11612774400_11612897280 CensusBounds32768At387092480.bound11612897280_11612931697 (by decide)
private theorem b116_118 : Nat.count Nat.Prime 11613143040≤Nat.count Nat.Prime 11612931697+9084 :=
  join_count_delta (a:=11612931697) (b:=11613020160) (c:=11613143040) (u:=3781) (v:=5303) (w:=9084) CensusBounds32768At387092480.bound11612931697_11613020160 CensusBounds32768At387092480.bound11613020160_11613143040 (by decide)
private theorem b114_118 : Nat.count Nat.Prime 11613143040≤Nat.count Nat.Prime 11612774400+15875 :=
  join_count_delta (a:=11612774400) (b:=11612931697) (c:=11613143040) (u:=6791) (v:=9084) (w:=15875) b114_116 b116_118 (by decide)
private theorem b111_118 : Nat.count Nat.Prime 11613143040≤Nat.count Nat.Prime 11612635012+21870 :=
  join_count_delta (a:=11612635012) (b:=11612774400) (c:=11613143040) (u:=5995) (v:=15875) (w:=21870) b111_114 b114_118 (by decide)
private theorem b105_118 : Nat.count Nat.Prime 11613143040≤Nat.count Nat.Prime 11612160000+42371 :=
  join_count_delta (a:=11612160000) (b:=11612635012) (c:=11613143040) (u:=20501) (v:=21870) (w:=42371) b105_111 b111_118 (by decide)
private theorem b119_121 : Nat.count Nat.Prime 11613282344≤Nat.count Nat.Prime 11613201423+3515 :=
  join_count_delta (a:=11613201423) (b:=11613265920) (c:=11613282344) (u:=2807) (v:=708) (w:=3515) CensusBounds32768At387092480.bound11613201423_11613265920 CensusBounds32768At387092480.bound11613265920_11613282344 (by decide)
private theorem b118_121 : Nat.count Nat.Prime 11613282344≤Nat.count Nat.Prime 11613143040+6067 :=
  join_count_delta (a:=11613143040) (b:=11613201423) (c:=11613282344) (u:=2552) (v:=3515) (w:=6067) CensusBounds32768At387092480.bound11613143040_11613201423 b119_121 (by decide)
private theorem b122_124 : Nat.count Nat.Prime 11613511680≤Nat.count Nat.Prime 11613336291+7565 :=
  join_count_delta (a:=11613336291) (b:=11613388800) (c:=11613511680) (u:=2257) (v:=5308) (w:=7565) CensusBounds32768At387092480.bound11613336291_11613388800 CensusBounds32768At387092480.bound11613388800_11613511680 (by decide)
private theorem b121_124 : Nat.count Nat.Prime 11613511680≤Nat.count Nat.Prime 11613282344+9916 :=
  join_count_delta (a:=11613282344) (b:=11613336291) (c:=11613511680) (u:=2351) (v:=7565) (w:=9916) CensusBounds32768At387092480.bound11613282344_11613336291 b122_124 (by decide)
private theorem b118_124 : Nat.count Nat.Prime 11613511680≤Nat.count Nat.Prime 11613143040+15983 :=
  join_count_delta (a:=11613143040) (b:=11613282344) (c:=11613511680) (u:=6067) (v:=9916) (w:=15983) b118_121 b121_124 (by decide)
private theorem b125_127 : Nat.count Nat.Prime 11613686963≤Nat.count Nat.Prime 11613606037+3529 :=
  join_count_delta (a:=11613606037) (b:=11613634560) (c:=11613686963) (u:=1263) (v:=2266) (w:=3529) CensusBounds32768At387092480.bound11613606037_11613634560 CensusBounds32768At387092480.bound11613634560_11613686963 (by decide)
private theorem b124_127 : Nat.count Nat.Prime 11613686963≤Nat.count Nat.Prime 11613511680+7559 :=
  join_count_delta (a:=11613511680) (b:=11613606037) (c:=11613686963) (u:=4030) (v:=3529) (w:=7559) CensusBounds32768At387092480.bound11613511680_11613606037 b125_127 (by decide)
private theorem b127_129 : Nat.count Nat.Prime 11613821842≤Nat.count Nat.Prime 11613686963+5786 :=
  join_count_delta (a:=11613686963) (b:=11613757440) (c:=11613821842) (u:=3032) (v:=2754) (w:=5786) CensusBounds32768At387092480.bound11613686963_11613757440 CensusBounds32768At387125248.bound11613757440_11613821842 (by decide)
private theorem b129_131 : Nat.count Nat.Prime 11613902771≤Nat.count Nat.Prime 11613821842+3501 :=
  join_count_delta (a:=11613821842) (b:=11613880320) (c:=11613902771) (u:=2495) (v:=1006) (w:=3501) CensusBounds32768At387125248.bound11613821842_11613880320 CensusBounds32768At387125248.bound11613880320_11613902771 (by decide)
private theorem b127_131 : Nat.count Nat.Prime 11613902771≤Nat.count Nat.Prime 11613686963+9287 :=
  join_count_delta (a:=11613686963) (b:=11613821842) (c:=11613902771) (u:=5786) (v:=3501) (w:=9287) b127_129 b129_131 (by decide)
private theorem b124_131 : Nat.count Nat.Prime 11613902771≤Nat.count Nat.Prime 11613511680+16846 :=
  join_count_delta (a:=11613511680) (b:=11613686963) (c:=11613902771) (u:=7559) (v:=9287) (w:=16846) b124_127 b127_131 (by decide)
private theorem b118_131 : Nat.count Nat.Prime 11613902771≤Nat.count Nat.Prime 11613143040+32829 :=
  join_count_delta (a:=11613143040) (b:=11613511680) (c:=11613902771) (u:=15983) (v:=16846) (w:=32829) b118_124 b124_131 (by decide)
private theorem b105_131 : Nat.count Nat.Prime 11613902771≤Nat.count Nat.Prime 11612160000+75200 :=
  join_count_delta (a:=11612160000) (b:=11613143040) (c:=11613902771) (u:=42371) (v:=32829) (w:=75200) b105_118 b118_131 (by decide)
private theorem b132_134 : Nat.count Nat.Prime 11614126080≤Nat.count Nat.Prime 11613983701+6103 :=
  join_count_delta (a:=11613983701) (b:=11614003200) (c:=11614126080) (u:=823) (v:=5280) (w:=6103) CensusBounds32768At387125248.bound11613983701_11614003200 CensusBounds32768At387125248.bound11614003200_11614126080 (by decide)
private theorem b131_134 : Nat.count Nat.Prime 11614126080≤Nat.count Nat.Prime 11613902771+9557 :=
  join_count_delta (a:=11613902771) (b:=11613983701) (c:=11614126080) (u:=3454) (v:=6103) (w:=9557) CensusBounds32768At387125248.bound11613902771_11613983701 b132_134 (by decide)
private theorem b135_137 : Nat.count Nat.Prime 11614248960≤Nat.count Nat.Prime 11614145565+4443 :=
  join_count_delta (a:=11614145565) (b:=11614226499) (c:=11614248960) (u:=3461) (v:=982) (w:=4443) CensusBounds32768At387125248.bound11614145565_11614226499 CensusBounds32768At387125248.bound11614226499_11614248960 (by decide)
private theorem b134_137 : Nat.count Nat.Prime 11614248960≤Nat.count Nat.Prime 11614126080+5281 :=
  join_count_delta (a:=11614126080) (b:=11614145565) (c:=11614248960) (u:=838) (v:=4443) (w:=5281) CensusBounds32768At387125248.bound11614126080_11614145565 b135_137 (by decide)
private theorem b131_137 : Nat.count Nat.Prime 11614248960≤Nat.count Nat.Prime 11613902771+14838 :=
  join_count_delta (a:=11613902771) (b:=11614126080) (c:=11614248960) (u:=9557) (v:=5281) (w:=14838) b131_134 b134_137 (by decide)
private theorem b138_140 : Nat.count Nat.Prime 11614494720≤Nat.count Nat.Prime 11614371840+5166 :=
  join_count_delta (a:=11614371840) (b:=11614388369) (c:=11614494720) (u:=718) (v:=4448) (w:=5166) CensusBounds32768At387125248.bound11614371840_11614388369 CensusBounds32768At387125248.bound11614388369_11614494720 (by decide)
private theorem b137_140 : Nat.count Nat.Prime 11614494720≤Nat.count Nat.Prime 11614248960+10511 :=
  join_count_delta (a:=11614248960) (b:=11614371840) (c:=11614494720) (u:=5345) (v:=5166) (w:=10511) CensusBounds32768At387125248.bound11614248960_11614371840 b138_140 (by decide)
private theorem b140_142 : Nat.count Nat.Prime 11614740480≤Nat.count Nat.Prime 11614494720+10596 :=
  join_count_delta (a:=11614494720) (b:=11614617600) (c:=11614740480) (u:=5212) (v:=5384) (w:=10596) CensusBounds32768At387125248.bound11614494720_11614617600 CensusBounds32768At387125248.bound11614617600_11614740480 (by decide)
private theorem b142_144 : Nat.count Nat.Prime 11614820046≤Nat.count Nat.Prime 11614740480+3433 :=
  join_count_delta (a:=11614740480) (b:=11614793066) (c:=11614820046) (u:=2224) (v:=1209) (w:=3433) CensusBounds32768At387158016.bound11614740480_11614793066 CensusBounds32768At387158016.bound11614793066_11614820046 (by decide)
private theorem b140_144 : Nat.count Nat.Prime 11614820046≤Nat.count Nat.Prime 11614494720+14029 :=
  join_count_delta (a:=11614494720) (b:=11614740480) (c:=11614820046) (u:=10596) (v:=3433) (w:=14029) b140_142 b142_144 (by decide)
private theorem b137_144 : Nat.count Nat.Prime 11614820046≤Nat.count Nat.Prime 11614248960+24540 :=
  join_count_delta (a:=11614248960) (b:=11614494720) (c:=11614820046) (u:=10511) (v:=14029) (w:=24540) b137_140 b140_144 (by decide)
private theorem b131_144 : Nat.count Nat.Prime 11614820046≤Nat.count Nat.Prime 11613902771+39378 :=
  join_count_delta (a:=11613902771) (b:=11614248960) (c:=11614820046) (u:=14838) (v:=24540) (w:=39378) b131_137 b137_144 (by decide)
private theorem b145_147 : Nat.count Nat.Prime 11614986240≤Nat.count Nat.Prime 11614863360+5279 :=
  join_count_delta (a:=11614863360) (b:=11614981933) (c:=11614986240) (u:=5093) (v:=186) (w:=5279) CensusBounds32768At387158016.bound11614863360_11614981933 CensusBounds32768At387158016.bound11614981933_11614986240 (by decide)
private theorem b144_147 : Nat.count Nat.Prime 11614986240≤Nat.count Nat.Prime 11614820046+7149 :=
  join_count_delta (a:=11614820046) (b:=11614863360) (c:=11614986240) (u:=1870) (v:=5279) (w:=7149) CensusBounds32768At387158016.bound11614820046_11614863360 b145_147 (by decide)
private theorem b147_149 : Nat.count Nat.Prime 11615197790≤Nat.count Nat.Prime 11614986240+9204 :=
  join_count_delta (a:=11614986240) (b:=11615109120) (c:=11615197790) (u:=5366) (v:=3838) (w:=9204) CensusBounds32768At387158016.bound11614986240_11615109120 CensusBounds32768At387158016.bound11615109120_11615197790 (by decide)
private theorem b149_151 : Nat.count Nat.Prime 11615232000≤Nat.count Nat.Prime 11615197790+1492 :=
  join_count_delta (a:=11615197790) (b:=11615224773) (c:=11615232000) (u:=1169) (v:=323) (w:=1492) CensusBounds32768At387158016.bound11615197790_11615224773 CensusBounds32768At387158016.bound11615224773_11615232000 (by decide)
private theorem b147_151 : Nat.count Nat.Prime 11615232000≤Nat.count Nat.Prime 11614986240+10696 :=
  join_count_delta (a:=11614986240) (b:=11615197790) (c:=11615232000) (u:=9204) (v:=1492) (w:=10696) b147_149 b149_151 (by decide)
private theorem b144_151 : Nat.count Nat.Prime 11615232000≤Nat.count Nat.Prime 11614820046+17845 :=
  join_count_delta (a:=11614820046) (b:=11614986240) (c:=11615232000) (u:=7149) (v:=10696) (w:=17845) b144_147 b147_151 (by decide)
private theorem b152_154 : Nat.count Nat.Prime 11615386671≤Nat.count Nat.Prime 11615354880+1382 :=
  join_count_delta (a:=11615354880) (b:=11615359688) (c:=11615386671) (u:=215) (v:=1167) (w:=1382) CensusBounds32768At387158016.bound11615354880_11615359688 CensusBounds32768At387158016.bound11615359688_11615386671 (by decide)
private theorem b151_154 : Nat.count Nat.Prime 11615386671≤Nat.count Nat.Prime 11615232000+6670 :=
  join_count_delta (a:=11615232000) (b:=11615354880) (c:=11615386671) (u:=5288) (v:=1382) (w:=6670) CensusBounds32768At387158016.bound11615232000_11615354880 b152_154 (by decide)
private theorem b154_156 : Nat.count Nat.Prime 11615477760≤Nat.count Nat.Prime 11615386671+3951 :=
  join_count_delta (a:=11615386671) (b:=11615467622) (c:=11615477760) (u:=3491) (v:=460) (w:=3951) CensusBounds32768At387158016.bound11615386671_11615467622 CensusBounds32768At387158016.bound11615467622_11615477760 (by decide)
private theorem b156_158 : Nat.count Nat.Prime 11615600640≤Nat.count Nat.Prime 11615477760+5251 :=
  join_count_delta (a:=11615477760) (b:=11615521590) (c:=11615600640) (u:=1830) (v:=3421) (w:=5251) CensusBounds32768At387158016.bound11615477760_11615521590 CensusBounds32768At387158016.bound11615521590_11615600640 (by decide)
private theorem b154_158 : Nat.count Nat.Prime 11615600640≤Nat.count Nat.Prime 11615386671+9202 :=
  join_count_delta (a:=11615386671) (b:=11615477760) (c:=11615600640) (u:=3951) (v:=5251) (w:=9202) b154_156 b156_158 (by decide)
private theorem b151_158 : Nat.count Nat.Prime 11615600640≤Nat.count Nat.Prime 11615232000+15872 :=
  join_count_delta (a:=11615232000) (b:=11615386671) (c:=11615600640) (u:=6670) (v:=9202) (w:=15872) b151_154 b154_158 (by decide)
private theorem b144_158 : Nat.count Nat.Prime 11615600640≤Nat.count Nat.Prime 11614820046+33717 :=
  join_count_delta (a:=11614820046) (b:=11615232000) (c:=11615600640) (u:=17845) (v:=15872) (w:=33717) b144_151 b151_158 (by decide)
private theorem b131_158 : Nat.count Nat.Prime 11615600640≤Nat.count Nat.Prime 11613902771+73095 :=
  join_count_delta (a:=11613902771) (b:=11614820046) (c:=11615600640) (u:=39378) (v:=33717) (w:=73095) b131_144 b144_158 (by decide)
private theorem b105_158 : Nat.count Nat.Prime 11615600640≤Nat.count Nat.Prime 11612160000+148295 :=
  join_count_delta (a:=11612160000) (b:=11613902771) (c:=11615600640) (u:=75200) (v:=73095) (w:=148295) b105_131 b131_158 (by decide)
private theorem b159_161 : Nat.count Nat.Prime 11615846400≤Nat.count Nat.Prime 11615602542+10544 :=
  join_count_delta (a:=11615602542) (b:=11615723520) (c:=11615846400) (u:=5223) (v:=5321) (w:=10544) CensusBounds32768At387158016.bound11615602542_11615723520 CensusBounds32768At387190784.bound11615723520_11615846400 (by decide)
private theorem b158_161 : Nat.count Nat.Prime 11615846400≤Nat.count Nat.Prime 11615600640+10629 :=
  join_count_delta (a:=11615600640) (b:=11615602542) (c:=11615846400) (u:=85) (v:=10544) (w:=10629) CensusBounds32768At387158016.bound11615600640_11615602542 b159_161 (by decide)
private theorem b162_164 : Nat.count Nat.Prime 11615969280≤Nat.count Nat.Prime 11615872393+4219 :=
  join_count_delta (a:=11615872393) (b:=11615926365) (c:=11615969280) (u:=2345) (v:=1874) (w:=4219) CensusBounds32768At387190784.bound11615872393_11615926365 CensusBounds32768At387190784.bound11615926365_11615969280 (by decide)
private theorem b161_164 : Nat.count Nat.Prime 11615969280≤Nat.count Nat.Prime 11615846400+5374 :=
  join_count_delta (a:=11615846400) (b:=11615872393) (c:=11615969280) (u:=1155) (v:=4219) (w:=5374) CensusBounds32768At387190784.bound11615846400_11615872393 b162_164 (by decide)
private theorem b158_164 : Nat.count Nat.Prime 11615969280≤Nat.count Nat.Prime 11615600640+16003 :=
  join_count_delta (a:=11615600640) (b:=11615846400) (c:=11615969280) (u:=10629) (v:=5374) (w:=16003) b158_161 b161_164 (by decide)
private theorem b165_167 : Nat.count Nat.Prime 11616277193≤Nat.count Nat.Prime 11616092160+7939 :=
  join_count_delta (a:=11616092160) (b:=11616215040) (c:=11616277193) (u:=5333) (v:=2606) (w:=7939) CensusBounds32768At387190784.bound11616092160_11616215040 CensusBounds32768At387190784.bound11616215040_11616277193 (by decide)
private theorem b164_167 : Nat.count Nat.Prime 11616277193≤Nat.count Nat.Prime 11615969280+13216 :=
  join_count_delta (a:=11615969280) (b:=11616092160) (c:=11616277193) (u:=5277) (v:=7939) (w:=13216) CensusBounds32768At387190784.bound11615969280_11616092160 b165_167 (by decide)
private theorem b167_169 : Nat.count Nat.Prime 11616460800≤Nat.count Nat.Prime 11616277193+7883 :=
  join_count_delta (a:=11616277193) (b:=11616337920) (c:=11616460800) (u:=2620) (v:=5263) (w:=7883) CensusBounds32768At387190784.bound11616277193_11616337920 CensusBounds32768At387190784.bound11616337920_11616460800 (by decide)
private theorem b169_171 : Nat.count Nat.Prime 11616583680≤Nat.count Nat.Prime 11616460800+5301 :=
  join_count_delta (a:=11616460800) (b:=11616520086) (c:=11616583680) (u:=2516) (v:=2785) (w:=5301) CensusBounds32768At387190784.bound11616460800_11616520086 CensusBounds32768At387190784.bound11616520086_11616583680 (by decide)
private theorem b167_171 : Nat.count Nat.Prime 11616583680≤Nat.count Nat.Prime 11616277193+13184 :=
  join_count_delta (a:=11616277193) (b:=11616460800) (c:=11616583680) (u:=7883) (v:=5301) (w:=13184) b167_169 b169_171 (by decide)
private theorem b164_171 : Nat.count Nat.Prime 11616583680≤Nat.count Nat.Prime 11615969280+26400 :=
  join_count_delta (a:=11615969280) (b:=11616277193) (c:=11616583680) (u:=13216) (v:=13184) (w:=26400) b164_167 b167_171 (by decide)
private theorem b158_171 : Nat.count Nat.Prime 11616583680≤Nat.count Nat.Prime 11615600640+42403 :=
  join_count_delta (a:=11615600640) (b:=11615969280) (c:=11616583680) (u:=16003) (v:=26400) (w:=42403) b158_164 b164_171 (by decide)
private theorem b172_174 : Nat.count Nat.Prime 11616843960≤Nat.count Nat.Prime 11616706560+5924 :=
  join_count_delta (a:=11616706560) (b:=11616829440) (c:=11616843960) (u:=5301) (v:=623) (w:=5924) CensusBounds32768At387223552.bound11616706560_11616829440 CensusBounds32768At387223552.bound11616829440_11616843960 (by decide)
private theorem b171_174 : Nat.count Nat.Prime 11616843960≤Nat.count Nat.Prime 11616583680+11172 :=
  join_count_delta (a:=11616583680) (b:=11616706560) (c:=11616843960) (u:=5248) (v:=5924) (w:=11172) CensusBounds32768At387190784.bound11616583680_11616706560 b172_174 (by decide)
private theorem b175_177 : Nat.count Nat.Prime 11616978912≤Nat.count Nat.Prime 11616924931+2318 :=
  join_count_delta (a:=11616924931) (b:=11616952320) (c:=11616978912) (u:=1204) (v:=1114) (w:=2318) CensusBounds32768At387223552.bound11616924931_11616952320 CensusBounds32768At387223552.bound11616952320_11616978912 (by decide)
private theorem b174_177 : Nat.count Nat.Prime 11616978912≤Nat.count Nat.Prime 11616843960+5810 :=
  join_count_delta (a:=11616843960) (b:=11616924931) (c:=11616978912) (u:=3492) (v:=2318) (w:=5810) CensusBounds32768At387223552.bound11616843960_11616924931 b175_177 (by decide)
private theorem b171_177 : Nat.count Nat.Prime 11616978912≤Nat.count Nat.Prime 11616583680+16982 :=
  join_count_delta (a:=11616583680) (b:=11616843960) (c:=11616978912) (u:=11172) (v:=5810) (w:=16982) b171_174 b174_177 (by decide)
private theorem b178_180 : Nat.count Nat.Prime 11617221835≤Nat.count Nat.Prime 11617075200+6360 :=
  join_count_delta (a:=11617075200) (b:=11617198080) (c:=11617221835) (u:=5332) (v:=1028) (w:=6360) CensusBounds32768At387223552.bound11617075200_11617198080 CensusBounds32768At387223552.bound11617198080_11617221835 (by decide)
private theorem b177_180 : Nat.count Nat.Prime 11617221835≤Nat.count Nat.Prime 11616978912+10527 :=
  join_count_delta (a:=11616978912) (b:=11617075200) (c:=11617221835) (u:=4167) (v:=6360) (w:=10527) CensusBounds32768At387223552.bound11616978912_11617075200 b178_180 (by decide)
private theorem b180_182 : Nat.count Nat.Prime 11617320960≤Nat.count Nat.Prime 11617221835+4287 :=
  join_count_delta (a:=11617221835) (b:=11617248827) (c:=11617320960) (u:=1152) (v:=3135) (w:=4287) CensusBounds32768At387223552.bound11617221835_11617248827 CensusBounds32768At387223552.bound11617248827_11617320960 (by decide)
private theorem b182_184 : Nat.count Nat.Prime 11617443840≤Nat.count Nat.Prime 11617320960+5309 :=
  join_count_delta (a:=11617320960) (b:=11617383789) (c:=11617443840) (u:=2683) (v:=2626) (w:=5309) CensusBounds32768At387223552.bound11617320960_11617383789 CensusBounds32768At387223552.bound11617383789_11617443840 (by decide)
private theorem b180_184 : Nat.count Nat.Prime 11617443840≤Nat.count Nat.Prime 11617221835+9596 :=
  join_count_delta (a:=11617221835) (b:=11617320960) (c:=11617443840) (u:=4287) (v:=5309) (w:=9596) b180_182 b182_184 (by decide)
private theorem b177_184 : Nat.count Nat.Prime 11617443840≤Nat.count Nat.Prime 11616978912+20123 :=
  join_count_delta (a:=11616978912) (b:=11617221835) (c:=11617443840) (u:=10527) (v:=9596) (w:=20123) b177_180 b180_184 (by decide)
private theorem b171_184 : Nat.count Nat.Prime 11617443840≤Nat.count Nat.Prime 11616583680+37105 :=
  join_count_delta (a:=11616583680) (b:=11616978912) (c:=11617443840) (u:=16982) (v:=20123) (w:=37105) b171_177 b177_184 (by decide)
private theorem b158_184 : Nat.count Nat.Prime 11617443840≤Nat.count Nat.Prime 11615600640+79508 :=
  join_count_delta (a:=11615600640) (b:=11616583680) (c:=11617443840) (u:=42403) (v:=37105) (w:=79508) b158_171 b171_184 (by decide)
private theorem b185_187 : Nat.count Nat.Prime 11617689600≤Nat.count Nat.Prime 11617566720+5347 :=
  join_count_delta (a:=11617566720) (b:=11617653722) (c:=11617689600) (u:=3752) (v:=1595) (w:=5347) CensusBounds32768At387223552.bound11617566720_11617653722 CensusBounds32768At387223552.bound11617653722_11617689600 (by decide)
private theorem b184_187 : Nat.count Nat.Prime 11617689600≤Nat.count Nat.Prime 11617443840+10594 :=
  join_count_delta (a:=11617443840) (b:=11617566720) (c:=11617689600) (u:=5247) (v:=5347) (w:=10594) CensusBounds32768At387223552.bound11617443840_11617566720 b185_187 (by decide)
private theorem b188_190 : Nat.count Nat.Prime 11617815689≤Nat.count Nat.Prime 11617734705+3447 :=
  join_count_delta (a:=11617734705) (b:=11617812480) (c:=11617815689) (u:=3321) (v:=126) (w:=3447) CensusBounds32768At387256320.bound11617734705_11617812480 CensusBounds32768At387256320.bound11617812480_11617815689 (by decide)
private theorem b187_190 : Nat.count Nat.Prime 11617815689≤Nat.count Nat.Prime 11617689600+5396 :=
  join_count_delta (a:=11617689600) (b:=11617734705) (c:=11617815689) (u:=1949) (v:=3447) (w:=5396) CensusBounds32768At387256320.bound11617689600_11617734705 b188_190 (by decide)
private theorem b184_190 : Nat.count Nat.Prime 11617815689≤Nat.count Nat.Prime 11617443840+15990 :=
  join_count_delta (a:=11617443840) (b:=11617689600) (c:=11617815689) (u:=10594) (v:=5396) (w:=15990) b184_187 b187_190 (by decide)
private theorem b191_193 : Nat.count Nat.Prime 11618181120≤Nat.count Nat.Prime 11617935360+10615 :=
  join_count_delta (a:=11617935360) (b:=11618058240) (c:=11618181120) (u:=5246) (v:=5369) (w:=10615) CensusBounds32768At387256320.bound11617935360_11618058240 CensusBounds32768At387256320.bound11618058240_11618181120 (by decide)
private theorem b190_193 : Nat.count Nat.Prime 11618181120≤Nat.count Nat.Prime 11617815689+15701 :=
  join_count_delta (a:=11617815689) (b:=11617935360) (c:=11618181120) (u:=5086) (v:=10615) (w:=15701) CensusBounds32768At387256320.bound11617815689_11617935360 b191_193 (by decide)
private theorem b193_195 : Nat.count Nat.Prime 11618426880≤Nat.count Nat.Prime 11618181120+10655 :=
  join_count_delta (a:=11618181120) (b:=11618304000) (c:=11618426880) (u:=5391) (v:=5264) (w:=10655) CensusBounds32768At387256320.bound11618181120_11618304000 CensusBounds32768At387256320.bound11618304000_11618426880 (by decide)
private theorem b195_197 : Nat.count Nat.Prime 11618549760≤Nat.count Nat.Prime 11618426880+5380 :=
  join_count_delta (a:=11618426880) (b:=11618436600) (c:=11618549760) (u:=417) (v:=4963) (w:=5380) CensusBounds32768At387256320.bound11618426880_11618436600 CensusBounds32768At387256320.bound11618436600_11618549760 (by decide)
private theorem b193_197 : Nat.count Nat.Prime 11618549760≤Nat.count Nat.Prime 11618181120+16035 :=
  join_count_delta (a:=11618181120) (b:=11618426880) (c:=11618549760) (u:=10655) (v:=5380) (w:=16035) b193_195 b195_197 (by decide)
private theorem b190_197 : Nat.count Nat.Prime 11618549760≤Nat.count Nat.Prime 11617815689+31736 :=
  join_count_delta (a:=11617815689) (b:=11618181120) (c:=11618549760) (u:=15701) (v:=16035) (w:=31736) b190_193 b193_197 (by decide)
private theorem b184_197 : Nat.count Nat.Prime 11618549760≤Nat.count Nat.Prime 11617443840+47726 :=
  join_count_delta (a:=11617443840) (b:=11617815689) (c:=11618549760) (u:=15990) (v:=31736) (w:=47726) b184_190 b190_197 (by decide)
private theorem b198_200 : Nat.count Nat.Prime 11618795520≤Nat.count Nat.Prime 11618598588+8452 :=
  join_count_delta (a:=11618598588) (b:=11618672640) (c:=11618795520) (u:=3203) (v:=5249) (w:=8452) CensusBounds32768At387256320.bound11618598588_11618672640 CensusBounds32768At387289088.bound11618672640_11618795520 (by decide)
private theorem b197_200 : Nat.count Nat.Prime 11618795520≤Nat.count Nat.Prime 11618549760+10498 :=
  join_count_delta (a:=11618549760) (b:=11618598588) (c:=11618795520) (u:=2046) (v:=8452) (w:=10498) CensusBounds32768At387256320.bound11618549760_11618598588 b198_200 (by decide)
private theorem b200_202 : Nat.count Nat.Prime 11618949578≤Nat.count Nat.Prime 11618795520+6708 :=
  join_count_delta (a:=11618795520) (b:=11618918400) (c:=11618949578) (u:=5366) (v:=1342) (w:=6708) CensusBounds32768At387289088.bound11618795520_11618918400 CensusBounds32768At387289088.bound11618918400_11618949578 (by decide)
private theorem b202_204 : Nat.count Nat.Prime 11619164160≤Nat.count Nat.Prime 11618949578+9303 :=
  join_count_delta (a:=11618949578) (b:=11619041280) (c:=11619164160) (u:=3954) (v:=5349) (w:=9303) CensusBounds32768At387289088.bound11618949578_11619041280 CensusBounds32768At387289088.bound11619041280_11619164160 (by decide)
private theorem b200_204 : Nat.count Nat.Prime 11619164160≤Nat.count Nat.Prime 11618795520+16011 :=
  join_count_delta (a:=11618795520) (b:=11618949578) (c:=11619164160) (u:=6708) (v:=9303) (w:=16011) b200_202 b202_204 (by decide)
private theorem b197_204 : Nat.count Nat.Prime 11619164160≤Nat.count Nat.Prime 11618549760+26509 :=
  join_count_delta (a:=11618549760) (b:=11618795520) (c:=11619164160) (u:=10498) (v:=16011) (w:=26509) b197_200 b200_204 (by decide)
private theorem b205_207 : Nat.count Nat.Prime 11619287040≤Nat.count Nat.Prime 11619165582+5215 :=
  join_count_delta (a:=11619165582) (b:=11619246585) (c:=11619287040) (u:=3454) (v:=1761) (w:=5215) CensusBounds32768At387289088.bound11619165582_11619246585 CensusBounds32768At387289088.bound11619246585_11619287040 (by decide)
private theorem b204_207 : Nat.count Nat.Prime 11619287040≤Nat.count Nat.Prime 11619164160+5272 :=
  join_count_delta (a:=11619164160) (b:=11619165582) (c:=11619287040) (u:=57) (v:=5215) (w:=5272) CensusBounds32768At387289088.bound11619164160_11619165582 b205_207 (by decide)
private theorem b207_209 : Nat.count Nat.Prime 11619489603≤Nat.count Nat.Prime 11619287040+8704 :=
  join_count_delta (a:=11619287040) (b:=11619409920) (c:=11619489603) (u:=5251) (v:=3453) (w:=8704) CensusBounds32768At387289088.bound11619287040_11619409920 CensusBounds32768At387289088.bound11619409920_11619489603 (by decide)
private theorem b209_211 : Nat.count Nat.Prime 11619655680≤Nat.count Nat.Prime 11619489603+7213 :=
  join_count_delta (a:=11619489603) (b:=11619532800) (c:=11619655680) (u:=1889) (v:=5324) (w:=7213) CensusBounds32768At387289088.bound11619489603_11619532800 CensusBounds32768At387289088.bound11619532800_11619655680 (by decide)
private theorem b207_211 : Nat.count Nat.Prime 11619655680≤Nat.count Nat.Prime 11619287040+15917 :=
  join_count_delta (a:=11619287040) (b:=11619489603) (c:=11619655680) (u:=8704) (v:=7213) (w:=15917) b207_209 b209_211 (by decide)
private theorem b204_211 : Nat.count Nat.Prime 11619655680≤Nat.count Nat.Prime 11619164160+21189 :=
  join_count_delta (a:=11619164160) (b:=11619287040) (c:=11619655680) (u:=5272) (v:=15917) (w:=21189) b204_207 b207_211 (by decide)
private theorem b197_211 : Nat.count Nat.Prime 11619655680≤Nat.count Nat.Prime 11618549760+47698 :=
  join_count_delta (a:=11618549760) (b:=11619164160) (c:=11619655680) (u:=26509) (v:=21189) (w:=47698) b197_204 b204_211 (by decide)
private theorem b184_211 : Nat.count Nat.Prime 11619655680≤Nat.count Nat.Prime 11617443840+95424 :=
  join_count_delta (a:=11617443840) (b:=11618549760) (c:=11619655680) (u:=47726) (v:=47698) (w:=95424) b184_197 b197_211 (by decide)
private theorem b158_211 : Nat.count Nat.Prime 11619655680≤Nat.count Nat.Prime 11615600640+174932 :=
  join_count_delta (a:=11615600640) (b:=11617443840) (c:=11619655680) (u:=79508) (v:=95424) (w:=174932) b158_184 b184_211 (by decide)
private theorem b105_211 : Nat.count Nat.Prime 11619655680≤Nat.count Nat.Prime 11612160000+323227 :=
  join_count_delta (a:=11612160000) (b:=11615600640) (c:=11619655680) (u:=148295) (v:=174932) (w:=323227) b105_158 b158_211 (by decide)
private theorem c105 : Nat.count Nat.Prime 11612160000=524833503 :=
  midpoint_count (a:=11603927040) (b:=11612160000) (c:=11619655680) (lo:=524478884) (mid:=524833503) (hi:=525156730) (u:=354619) (v:=323227) b0_105 b105_211 c0 c211 (by decide) (by decide)
private theorem c52 : Nat.count Nat.Prime 11607736320=524642846 :=
  midpoint_count (a:=11603927040) (b:=11607736320) (c:=11612160000) (lo:=524478884) (mid:=524642846) (hi:=524833503) (u:=163962) (v:=190657) b0_52 b52_105 c0 c105 (by decide) (by decide)
private theorem c26 : Nat.count Nat.Prime 11605893120=524563656 :=
  midpoint_count (a:=11603927040) (b:=11605893120) (c:=11607736320) (lo:=524478884) (mid:=524563656) (hi:=524642846) (u:=84772) (v:=79190) b0_26 b26_52 c0 c52 (by decide) (by decide)
private theorem c13 : Nat.count Nat.Prime 11604910080=524521383 :=
  midpoint_count (a:=11603927040) (b:=11604910080) (c:=11605893120) (lo:=524478884) (mid:=524521383) (hi:=524563656) (u:=42499) (v:=42273) b0_13 b13_26 c0 c26 (by decide) (by decide)
private theorem c6 : Nat.count Nat.Prime 11604418560=524500064 :=
  midpoint_count (a:=11603927040) (b:=11604418560) (c:=11604910080) (lo:=524478884) (mid:=524500064) (hi:=524521383) (u:=21180) (v:=21319) b0_6 b6_13 c0 c13 (by decide) (by decide)
private theorem c3 : Nat.count Nat.Prime 11604172800=524489427 :=
  midpoint_count (a:=11603927040) (b:=11604172800) (c:=11604418560) (lo:=524478884) (mid:=524489427) (hi:=524500064) (u:=10543) (v:=10637) b0_3 b3_6 c0 c6 (by decide) (by decide)
private theorem c1 : Nat.count Nat.Prime 11604049920=524484184 :=
  midpoint_count (a:=11603927040) (b:=11604049920) (c:=11604172800) (lo:=524478884) (mid:=524484184) (hi:=524489427) (u:=5300) (v:=5243) CensusBounds32768At386797568.bound11603927040_11604049920 b1_3 c0 c3 (by decide) (by decide)
private theorem c2 : Nat.count Nat.Prime 11604145465=524488248 :=
  midpoint_count (a:=11604049920) (b:=11604145465) (c:=11604172800) (lo:=524484184) (mid:=524488248) (hi:=524489427) (u:=4064) (v:=1179) CensusBounds32768At386797568.bound11604049920_11604145465 CensusBounds32768At386797568.bound11604145465_11604172800 c1 c3 (by decide) (by decide)
private theorem c4 : Nat.count Nat.Prime 11604295680=524494758 :=
  midpoint_count (a:=11604172800) (b:=11604295680) (c:=11604418560) (lo:=524489427) (mid:=524494758) (hi:=524500064) (u:=5331) (v:=5306) CensusBounds32768At386797568.bound11604172800_11604295680 b4_6 c3 c6 (by decide) (by decide)
private theorem c5 : Nat.count Nat.Prime 11604387852=524498776 :=
  midpoint_count (a:=11604295680) (b:=11604387852) (c:=11604418560) (lo:=524494758) (mid:=524498776) (hi:=524500064) (u:=4018) (v:=1288) CensusBounds32768At386797568.bound11604295680_11604387852 CensusBounds32768At386797568.bound11604387852_11604418560 c4 c6 (by decide) (by decide)
private theorem c9 : Nat.count Nat.Prime 11604541440=524505410 :=
  midpoint_count (a:=11604418560) (b:=11604541440) (c:=11604910080) (lo:=524500064) (mid:=524505410) (hi:=524521383) (u:=5346) (v:=15973) b6_9 b9_13 c6 c13 (by decide) (by decide)
private theorem c7 : Nat.count Nat.Prime 11604441717=524501057 :=
  midpoint_count (a:=11604418560) (b:=11604441717) (c:=11604541440) (lo:=524500064) (mid:=524501057) (hi:=524505410) (u:=993) (v:=4353) CensusBounds32768At386797568.bound11604418560_11604441717 b7_9 c6 c9 (by decide) (by decide)
private theorem c8 : Nat.count Nat.Prime 11604522515=524504566 :=
  midpoint_count (a:=11604441717) (b:=11604522515) (c:=11604541440) (lo:=524501057) (mid:=524504566) (hi:=524505410) (u:=3509) (v:=844) CensusBounds32768At386797568.bound11604441717_11604522515 CensusBounds32768At386797568.bound11604522515_11604541440 c7 c9 (by decide) (by decide)
private theorem c11 : Nat.count Nat.Prime 11604711049=524512770 :=
  midpoint_count (a:=11604541440) (b:=11604711049) (c:=11604910080) (lo:=524505410) (mid:=524512770) (hi:=524521383) (u:=7360) (v:=8613) b9_11 b11_13 c9 c13 (by decide) (by decide)
private theorem c19 : Nat.count Nat.Prime 11605278720=524537266 :=
  midpoint_count (a:=11604910080) (b:=11605278720) (c:=11605893120) (lo:=524521383) (mid:=524537266) (hi:=524563656) (u:=15883) (v:=26390) b13_19 b19_26 c13 c26 (by decide) (by decide)
private theorem c16 : Nat.count Nat.Prime 11605032960=524526792 :=
  midpoint_count (a:=11604910080) (b:=11605032960) (c:=11605278720) (lo:=524521383) (mid:=524526792) (hi:=524537266) (u:=5409) (v:=10474) b13_16 b16_19 c13 c19 (by decide) (by decide)
private theorem c14 : Nat.count Nat.Prime 11604926524=524522100 :=
  midpoint_count (a:=11604910080) (b:=11604926524) (c:=11605032960) (lo:=524521383) (mid:=524522100) (hi:=524526792) (u:=717) (v:=4692) CensusBounds32768At386830336.bound11604910080_11604926524 b14_16 c13 c16 (by decide) (by decide)
private theorem c15 : Nat.count Nat.Prime 11604953459=524523311 :=
  midpoint_count (a:=11604926524) (b:=11604953459) (c:=11605032960) (lo:=524522100) (mid:=524523311) (hi:=524526792) (u:=1211) (v:=3481) CensusBounds32768At386830336.bound11604926524_11604953459 CensusBounds32768At386830336.bound11604953459_11605032960 c14 c16 (by decide) (by decide)
private theorem c17 : Nat.count Nat.Prime 11605088135=524529133 :=
  midpoint_count (a:=11605032960) (b:=11605088135) (c:=11605278720) (lo:=524526792) (mid:=524529133) (hi:=524537266) (u:=2341) (v:=8133) CensusBounds32768At386830336.bound11605032960_11605088135 b17_19 c16 c19 (by decide) (by decide)
private theorem c22 : Nat.count Nat.Prime 11605524480=524547892 :=
  midpoint_count (a:=11605278720) (b:=11605524480) (c:=11605893120) (lo:=524537266) (mid:=524547892) (hi:=524563656) (u:=10626) (v:=15764) b19_22 b22_26 c19 c26 (by decide) (by decide)
private theorem c20 : Nat.count Nat.Prime 11605401600=524542514 :=
  midpoint_count (a:=11605278720) (b:=11605401600) (c:=11605524480) (lo:=524537266) (mid:=524542514) (hi:=524547892) (u:=5248) (v:=5378) CensusBounds32768At386830336.bound11605278720_11605401600 b20_22 c19 c22 (by decide) (by decide)
private theorem c21 : Nat.count Nat.Prime 11605519121=524547638 :=
  midpoint_count (a:=11605401600) (b:=11605519121) (c:=11605524480) (lo:=524542514) (mid:=524547638) (hi:=524547892) (u:=5124) (v:=254) CensusBounds32768At386830336.bound11605401600_11605519121 CensusBounds32768At386830336.bound11605519121_11605524480 c20 c22 (by decide) (by decide)
private theorem c24 : Nat.count Nat.Prime 11605680749=524554603 :=
  midpoint_count (a:=11605524480) (b:=11605680749) (c:=11605893120) (lo:=524547892) (mid:=524554603) (hi:=524563656) (u:=6711) (v:=9053) b22_24 b24_26 c22 c26 (by decide) (by decide)
private theorem c39 : Nat.count Nat.Prime 11606812271=524603286 :=
  midpoint_count (a:=11605893120) (b:=11606812271) (c:=11607736320) (lo:=524563656) (mid:=524603286) (hi:=524642846) (u:=39630) (v:=39560) b26_39 b39_52 c26 c52 (by decide) (by decide)
private theorem c32 : Nat.count Nat.Prime 11606327306=524582319 :=
  midpoint_count (a:=11605893120) (b:=11606327306) (c:=11606812271) (lo:=524563656) (mid:=524582319) (hi:=524603286) (u:=18663) (v:=20967) b26_32 b32_39 c26 c39 (by decide) (by decide)
private theorem c29 : Nat.count Nat.Prime 11606138719=524574268 :=
  midpoint_count (a:=11605893120) (b:=11606138719) (c:=11606327306) (lo:=524563656) (mid:=524574268) (hi:=524582319) (u:=10612) (v:=8051) b26_29 b29_32 c26 c32 (by decide) (by decide)
private theorem c27 : Nat.count Nat.Prime 11606016000=524568974 :=
  midpoint_count (a:=11605893120) (b:=11606016000) (c:=11606138719) (lo:=524563656) (mid:=524568974) (hi:=524574268) (u:=5318) (v:=5294) CensusBounds32768At386863104.bound11605893120_11606016000 b27_29 c26 c29 (by decide) (by decide)
private theorem c28 : Nat.count Nat.Prime 11606084839=524571932 :=
  midpoint_count (a:=11606016000) (b:=11606084839) (c:=11606138719) (lo:=524568974) (mid:=524571932) (hi:=524574268) (u:=2958) (v:=2336) CensusBounds32768At386863104.bound11606016000_11606084839 CensusBounds32768At386863104.bound11606084839_11606138719 c27 c29 (by decide) (by decide)
private theorem c35 : Nat.count Nat.Prime 11606507520=524590091 :=
  midpoint_count (a:=11606327306) (b:=11606507520) (c:=11606812271) (lo:=524582319) (mid:=524590091) (hi:=524603286) (u:=7772) (v:=13195) b32_35 b35_39 c32 c39 (by decide) (by decide)
private theorem c33 : Nat.count Nat.Prime 11606384640=524584777 :=
  midpoint_count (a:=11606327306) (b:=11606384640) (c:=11606507520) (lo:=524582319) (mid:=524584777) (hi:=524590091) (u:=2458) (v:=5314) CensusBounds32768At386863104.bound11606327306_11606384640 b33_35 c32 c35 (by decide) (by decide)
private theorem c34 : Nat.count Nat.Prime 11606462014=524588162 :=
  midpoint_count (a:=11606384640) (b:=11606462014) (c:=11606507520) (lo:=524584777) (mid:=524588162) (hi:=524590091) (u:=3385) (v:=1929) CensusBounds32768At386863104.bound11606384640_11606462014 CensusBounds32768At386863104.bound11606462014_11606507520 c33 c35 (by decide) (by decide)
private theorem c37 : Nat.count Nat.Prime 11606704497=524598633 :=
  midpoint_count (a:=11606507520) (b:=11606704497) (c:=11606812271) (lo:=524590091) (mid:=524598633) (hi:=524603286) (u:=8542) (v:=4653) b35_37 b37_39 c35 c39 (by decide) (by decide)
private theorem c45 : Nat.count Nat.Prime 11607108658=524616010 :=
  midpoint_count (a:=11606812271) (b:=11607108658) (c:=11607736320) (lo:=524603286) (mid:=524616010) (hi:=524642846) (u:=12724) (v:=26836) b39_45 b45_52 c39 c52 (by decide) (by decide)
private theorem c42 : Nat.count Nat.Prime 11606973935=524610241 :=
  midpoint_count (a:=11606812271) (b:=11606973935) (c:=11607108658) (lo:=524603286) (mid:=524610241) (hi:=524616010) (u:=6955) (v:=5769) b39_42 b42_45 c39 c45 (by decide) (by decide)
private theorem c40 : Nat.count Nat.Prime 11606866158=524605629 :=
  midpoint_count (a:=11606812271) (b:=11606866158) (c:=11606973935) (lo:=524603286) (mid:=524605629) (hi:=524610241) (u:=2343) (v:=4612) CensusBounds32768At386863104.bound11606812271_11606866158 b40_42 c39 c42 (by decide) (by decide)
private theorem c43 : Nat.count Nat.Prime 11606999040=524611356 :=
  midpoint_count (a:=11606973935) (b:=11606999040) (c:=11607108658) (lo:=524610241) (mid:=524611356) (hi:=524616010) (u:=1115) (v:=4654) CensusBounds32768At386895872.bound11606973935_11606999040 b43_45 c42 c45 (by decide) (by decide)
private theorem c44 : Nat.count Nat.Prime 11607027824=524612554 :=
  midpoint_count (a:=11606999040) (b:=11607027824) (c:=11607108658) (lo:=524611356) (mid:=524612554) (hi:=524616010) (u:=1198) (v:=3456) CensusBounds32768At386895872.bound11606999040_11607027824 CensusBounds32768At386895872.bound11607027824_11607108658 c43 c45 (by decide) (by decide)
private theorem c48 : Nat.count Nat.Prime 11607367680=524627037 :=
  midpoint_count (a:=11607108658) (b:=11607367680) (c:=11607736320) (lo:=524616010) (mid:=524627037) (hi:=524642846) (u:=11027) (v:=15809) b45_48 b48_52 c45 c52 (by decide) (by decide)
private theorem c50 : Nat.count Nat.Prime 11607613440=524637576 :=
  midpoint_count (a:=11607367680) (b:=11607613440) (c:=11607736320) (lo:=524627037) (mid:=524637576) (hi:=524642846) (u:=10539) (v:=5270) b48_50 b50_52 c48 c52 (by decide) (by decide)
private theorem c51 : Nat.count Nat.Prime 11607674531=524640218 :=
  midpoint_count (a:=11607613440) (b:=11607674531) (c:=11607736320) (lo:=524637576) (mid:=524640218) (hi:=524642846) (u:=2642) (v:=2628) CensusBounds32768At386895872.bound11607613440_11607674531 CensusBounds32768At386895872.bound11607674531_11607736320 c50 c52 (by decide) (by decide)
private theorem c78 : Nat.count Nat.Prime 11609825280=524732950 :=
  midpoint_count (a:=11607736320) (b:=11609825280) (c:=11612160000) (lo:=524642846) (mid:=524732950) (hi:=524833503) (u:=90104) (v:=100553) b52_78 b78_105 c52 c105 (by decide) (by decide)
private theorem c65 : Nat.count Nat.Prime 11608719360=524685356 :=
  midpoint_count (a:=11607736320) (b:=11608719360) (c:=11609825280) (lo:=524642846) (mid:=524685356) (hi:=524732950) (u:=42510) (v:=47594) b52_65 b65_78 c52 c78 (by decide) (by decide)
private theorem c58 : Nat.count Nat.Prime 11608227840=524664074 :=
  midpoint_count (a:=11607736320) (b:=11608227840) (c:=11608719360) (lo:=524642846) (mid:=524664074) (hi:=524685356) (u:=21228) (v:=21282) b52_58 b58_65 c52 c65 (by decide) (by decide)
private theorem c55 : Nat.count Nat.Prime 11607859200=524648219 :=
  midpoint_count (a:=11607736320) (b:=11607859200) (c:=11608227840) (lo:=524642846) (mid:=524648219) (hi:=524664074) (u:=5373) (v:=15855) b52_55 b55_58 c52 c58 (by decide) (by decide)
private theorem c53 : Nat.count Nat.Prime 11607755374=524643656 :=
  midpoint_count (a:=11607736320) (b:=11607755374) (c:=11607859200) (lo:=524642846) (mid:=524643656) (hi:=524648219) (u:=810) (v:=4563) CensusBounds32768At386895872.bound11607736320_11607755374 b53_55 c52 c55 (by decide) (by decide)
private theorem c54 : Nat.count Nat.Prime 11607782322=524644838 :=
  midpoint_count (a:=11607755374) (b:=11607782322) (c:=11607859200) (lo:=524643656) (mid:=524644838) (hi:=524648219) (u:=1182) (v:=3381) CensusBounds32768At386895872.bound11607755374_11607782322 CensusBounds32768At386895872.bound11607782322_11607859200 c53 c55 (by decide) (by decide)
private theorem c61 : Nat.count Nat.Prime 11608483016=524675172 :=
  midpoint_count (a:=11608227840) (b:=11608483016) (c:=11608719360) (lo:=524664074) (mid:=524675172) (hi:=524685356) (u:=11098) (v:=10184) b58_61 b61_65 c58 c65 (by decide) (by decide)
private theorem c63 : Nat.count Nat.Prime 11608563870=524678663 :=
  midpoint_count (a:=11608483016) (b:=11608563870) (c:=11608719360) (lo:=524675172) (mid:=524678663) (hi:=524685356) (u:=3491) (v:=6693) b61_63 b63_65 c61 c65 (by decide) (by decide)
private theorem c62 : Nat.count Nat.Prime 11608509967=524676342 :=
  midpoint_count (a:=11608483016) (b:=11608509967) (c:=11608563870) (lo:=524675172) (mid:=524676342) (hi:=524678663) (u:=1170) (v:=2321) CensusBounds32768At386928640.bound11608483016_11608509967 CensusBounds32768At386928640.bound11608509967_11608563870 c61 c63 (by decide) (by decide)
private theorem c71 : Nat.count Nat.Prime 11609333760=524711915 :=
  midpoint_count (a:=11608719360) (b:=11609333760) (c:=11609825280) (lo:=524685356) (mid:=524711915) (hi:=524732950) (u:=26559) (v:=21035) b65_71 b71_78 c65 c78 (by decide) (by decide)
private theorem c68 : Nat.count Nat.Prime 11609088000=524701233 :=
  midpoint_count (a:=11608719360) (b:=11609088000) (c:=11609333760) (lo:=524685356) (mid:=524701233) (hi:=524711915) (u:=15877) (v:=10682) b65_68 b68_71 c65 c71 (by decide) (by decide)
private theorem c69 : Nat.count Nat.Prime 11609129885=524703038 :=
  midpoint_count (a:=11609088000) (b:=11609129885) (c:=11609333760) (lo:=524701233) (mid:=524703038) (hi:=524711915) (u:=1805) (v:=8877) CensusBounds32768At386961408.bound11609088000_11609129885 b69_71 c68 c71 (by decide) (by decide)
private theorem c74 : Nat.count Nat.Prime 11609579520=524722431 :=
  midpoint_count (a:=11609333760) (b:=11609579520) (c:=11609825280) (lo:=524711915) (mid:=524722431) (hi:=524732950) (u:=10516) (v:=10519) b71_74 b74_78 c71 c78 (by decide) (by decide)
private theorem c72 : Nat.count Nat.Prime 11609456640=524717210 :=
  midpoint_count (a:=11609333760) (b:=11609456640) (c:=11609579520) (lo:=524711915) (mid:=524717210) (hi:=524722431) (u:=5295) (v:=5221) CensusBounds32768At386961408.bound11609333760_11609456640 b72_74 c71 c74 (by decide) (by decide)
private theorem c73 : Nat.count Nat.Prime 11609534214=524720482 :=
  midpoint_count (a:=11609456640) (b:=11609534214) (c:=11609579520) (lo:=524717210) (mid:=524720482) (hi:=524722431) (u:=3272) (v:=1949) CensusBounds32768At386961408.bound11609456640_11609534214 CensusBounds32768At386961408.bound11609534214_11609579520 c72 c74 (by decide) (by decide)
private theorem c76 : Nat.count Nat.Prime 11609702400=524727781 :=
  midpoint_count (a:=11609579520) (b:=11609702400) (c:=11609825280) (lo:=524722431) (mid:=524727781) (hi:=524732950) (u:=5350) (v:=5169) b74_76 b76_78 c74 c78 (by decide) (by decide)
private theorem c75 : Nat.count Nat.Prime 11609642040=524725189 :=
  midpoint_count (a:=11609579520) (b:=11609642040) (c:=11609702400) (lo:=524722431) (mid:=524725189) (hi:=524727781) (u:=2758) (v:=2592) CensusBounds32768At386961408.bound11609579520_11609642040 CensusBounds32768At386961408.bound11609642040_11609702400 c74 c76 (by decide) (by decide)
private theorem c77 : Nat.count Nat.Prime 11609722911=524728652 :=
  midpoint_count (a:=11609702400) (b:=11609722911) (c:=11609825280) (lo:=524727781) (mid:=524728652) (hi:=524732950) (u:=871) (v:=4298) CensusBounds32768At386961408.bound11609702400_11609722911 CensusBounds32768At386961408.bound11609722911_11609825280 c76 c78 (by decide) (by decide)
private theorem c91 : Nat.count Nat.Prime 11611054080=524785838 :=
  midpoint_count (a:=11609825280) (b:=11611054080) (c:=11612160000) (lo:=524732950) (mid:=524785838) (hi:=524833503) (u:=52888) (v:=47665) b78_91 b91_105 c78 c105 (by decide) (by decide)
private theorem c84 : Nat.count Nat.Prime 11610369918=524756453 :=
  midpoint_count (a:=11609825280) (b:=11610369918) (c:=11611054080) (lo:=524732950) (mid:=524756453) (hi:=524785838) (u:=23503) (v:=29385) b78_84 b84_91 c78 c91 (by decide) (by decide)
private theorem c81 : Nat.count Nat.Prime 11610127282=524746048 :=
  midpoint_count (a:=11609825280) (b:=11610127282) (c:=11610369918) (lo:=524732950) (mid:=524746048) (hi:=524756453) (u:=13098) (v:=10405) b78_81 b81_84 c78 c84 (by decide) (by decide)
private theorem c87 : Nat.count Nat.Prime 11610562560=524764895 :=
  midpoint_count (a:=11610369918) (b:=11610562560) (c:=11611054080) (lo:=524756453) (mid:=524764895) (hi:=524785838) (u:=8442) (v:=20943) b84_87 b87_91 c84 c91 (by decide) (by decide)
private theorem c85 : Nat.count Nat.Prime 11610439680=524759498 :=
  midpoint_count (a:=11610369918) (b:=11610439680) (c:=11610562560) (lo:=524756453) (mid:=524759498) (hi:=524764895) (u:=3045) (v:=5397) CensusBounds32768At386994176.bound11610369918_11610439680 b85_87 c84 c87 (by decide) (by decide)
private theorem c86 : Nat.count Nat.Prime 11610450799=524759967 :=
  midpoint_count (a:=11610439680) (b:=11610450799) (c:=11610562560) (lo:=524759498) (mid:=524759967) (hi:=524764895) (u:=469) (v:=4928) CensusBounds32768At386994176.bound11610439680_11610450799 CensusBounds32768At386994176.bound11610450799_11610562560 c85 c87 (by decide) (by decide)
private theorem c98 : Nat.count Nat.Prime 11611668480=524812316 :=
  midpoint_count (a:=11611054080) (b:=11611668480) (c:=11612160000) (lo:=524785838) (mid:=524812316) (hi:=524833503) (u:=26478) (v:=21187) b91_98 b98_105 c91 c105 (by decide) (by decide)
private theorem c94 : Nat.count Nat.Prime 11611299840=524796515 :=
  midpoint_count (a:=11611054080) (b:=11611299840) (c:=11611668480) (lo:=524785838) (mid:=524796515) (hi:=524812316) (u:=10677) (v:=15801) b91_94 b94_98 c91 c98 (by decide) (by decide)
private theorem c92 : Nat.count Nat.Prime 11611176960=524791205 :=
  midpoint_count (a:=11611054080) (b:=11611176960) (c:=11611299840) (lo:=524785838) (mid:=524791205) (hi:=524796515) (u:=5367) (v:=5310) CensusBounds32768At387026944.bound11611054080_11611176960 b92_94 c91 c94 (by decide) (by decide)
private theorem c93 : Nat.count Nat.Prime 11611178779=524791272 :=
  midpoint_count (a:=11611176960) (b:=11611178779) (c:=11611299840) (lo:=524791205) (mid:=524791272) (hi:=524796515) (u:=67) (v:=5243) CensusBounds32768At387026944.bound11611176960_11611178779 CensusBounds32768At387026944.bound11611178779_11611299840 c92 c94 (by decide) (by decide)
private theorem c96 : Nat.count Nat.Prime 11611422720=524801779 :=
  midpoint_count (a:=11611299840) (b:=11611422720) (c:=11611668480) (lo:=524796515) (mid:=524801779) (hi:=524812316) (u:=5264) (v:=10537) b94_96 b96_98 c94 c98 (by decide) (by decide)
private theorem c95 : Nat.count Nat.Prime 11611421459=524801719 :=
  midpoint_count (a:=11611299840) (b:=11611421459) (c:=11611422720) (lo:=524796515) (mid:=524801719) (hi:=524801779) (u:=5204) (v:=60) CensusBounds32768At387026944.bound11611299840_11611421459 CensusBounds32768At387026944.bound11611421459_11611422720 c94 c96 (by decide) (by decide)
private theorem c101 : Nat.count Nat.Prime 11611825949=524819070 :=
  midpoint_count (a:=11611668480) (b:=11611825949) (c:=11612160000) (lo:=524812316) (mid:=524819070) (hi:=524833503) (u:=6754) (v:=14433) b98_101 b101_105 c98 c105 (by decide) (by decide)
private theorem c99 : Nat.count Nat.Prime 11611718082=524814532 :=
  midpoint_count (a:=11611668480) (b:=11611718082) (c:=11611825949) (lo:=524812316) (mid:=524814532) (hi:=524819070) (u:=2216) (v:=4538) CensusBounds32768At387026944.bound11611668480_11611718082 b99_101 c98 c101 (by decide) (by decide)
private theorem c103 : Nat.count Nat.Prime 11612037120=524828238 :=
  midpoint_count (a:=11611825949) (b:=11612037120) (c:=11612160000) (lo:=524819070) (mid:=524828238) (hi:=524833503) (u:=9168) (v:=5265) b101_103 b103_105 c101 c105 (by decide) (by decide)
private theorem c104 : Nat.count Nat.Prime 11612149560=524833065 :=
  midpoint_count (a:=11612037120) (b:=11612149560) (c:=11612160000) (lo:=524828238) (mid:=524833065) (hi:=524833503) (u:=4827) (v:=438) CensusBounds32768At387059712.bound11612037120_11612149560 CensusBounds32768At387059712.bound11612149560_11612160000 c103 c105 (by decide) (by decide)
private theorem c158 : Nat.count Nat.Prime 11615600640=524981798 :=
  midpoint_count (a:=11612160000) (b:=11615600640) (c:=11619655680) (lo:=524833503) (mid:=524981798) (hi:=525156730) (u:=148295) (v:=174932) b105_158 b158_211 c105 c211 (by decide) (by decide)
private theorem c131 : Nat.count Nat.Prime 11613902771=524908703 :=
  midpoint_count (a:=11612160000) (b:=11613902771) (c:=11615600640) (lo:=524833503) (mid:=524908703) (hi:=524981798) (u:=75200) (v:=73095) b105_131 b131_158 c105 c158 (by decide) (by decide)
private theorem c118 : Nat.count Nat.Prime 11613143040=524875874 :=
  midpoint_count (a:=11612160000) (b:=11613143040) (c:=11613902771) (lo:=524833503) (mid:=524875874) (hi:=524908703) (u:=42371) (v:=32829) b105_118 b118_131 c105 c131 (by decide) (by decide)
private theorem c111 : Nat.count Nat.Prime 11612635012=524854004 :=
  midpoint_count (a:=11612160000) (b:=11612635012) (c:=11613143040) (lo:=524833503) (mid:=524854004) (hi:=524875874) (u:=20501) (v:=21870) b105_111 b111_118 c105 c118 (by decide) (by decide)
private theorem c108 : Nat.count Nat.Prime 11612405760=524844243 :=
  midpoint_count (a:=11612160000) (b:=11612405760) (c:=11612635012) (lo:=524833503) (mid:=524844243) (hi:=524854004) (u:=10740) (v:=9761) b105_108 b108_111 c105 c111 (by decide) (by decide)
private theorem c106 : Nat.count Nat.Prime 11612203497=524835392 :=
  midpoint_count (a:=11612160000) (b:=11612203497) (c:=11612405760) (lo:=524833503) (mid:=524835392) (hi:=524844243) (u:=1889) (v:=8851) CensusBounds32768At387059712.bound11612160000_11612203497 b106_108 c105 c108 (by decide) (by decide)
private theorem c109 : Nat.count Nat.Prime 11612527130=524849462 :=
  midpoint_count (a:=11612405760) (b:=11612527130) (c:=11612635012) (lo:=524844243) (mid:=524849462) (hi:=524854004) (u:=5219) (v:=4542) CensusBounds32768At387059712.bound11612405760_11612527130 b109_111 c108 c111 (by decide) (by decide)
private theorem c114 : Nat.count Nat.Prime 11612774400=524859999 :=
  midpoint_count (a:=11612635012) (b:=11612774400) (c:=11613143040) (lo:=524854004) (mid:=524859999) (hi:=524875874) (u:=5995) (v:=15875) b111_114 b114_118 c111 c118 (by decide) (by decide)
private theorem c112 : Nat.count Nat.Prime 11612651520=524854711 :=
  midpoint_count (a:=11612635012) (b:=11612651520) (c:=11612774400) (lo:=524854004) (mid:=524854711) (hi:=524859999) (u:=707) (v:=5288) CensusBounds32768At387059712.bound11612635012_11612651520 b112_114 c111 c114 (by decide) (by decide)
private theorem c113 : Nat.count Nat.Prime 11612769867=524859810 :=
  midpoint_count (a:=11612651520) (b:=11612769867) (c:=11612774400) (lo:=524854711) (mid:=524859810) (hi:=524859999) (u:=5099) (v:=189) CensusBounds32768At387059712.bound11612651520_11612769867 CensusBounds32768At387059712.bound11612769867_11612774400 c112 c114 (by decide) (by decide)
private theorem c116 : Nat.count Nat.Prime 11612931697=524866790 :=
  midpoint_count (a:=11612774400) (b:=11612931697) (c:=11613143040) (lo:=524859999) (mid:=524866790) (hi:=524875874) (u:=6791) (v:=9084) b114_116 b116_118 c114 c118 (by decide) (by decide)
private theorem c124 : Nat.count Nat.Prime 11613511680=524891857 :=
  midpoint_count (a:=11613143040) (b:=11613511680) (c:=11613902771) (lo:=524875874) (mid:=524891857) (hi:=524908703) (u:=15983) (v:=16846) b118_124 b124_131 c118 c131 (by decide) (by decide)
private theorem c121 : Nat.count Nat.Prime 11613282344=524881941 :=
  midpoint_count (a:=11613143040) (b:=11613282344) (c:=11613511680) (lo:=524875874) (mid:=524881941) (hi:=524891857) (u:=6067) (v:=9916) b118_121 b121_124 c118 c124 (by decide) (by decide)
private theorem c119 : Nat.count Nat.Prime 11613201423=524878426 :=
  midpoint_count (a:=11613143040) (b:=11613201423) (c:=11613282344) (lo:=524875874) (mid:=524878426) (hi:=524881941) (u:=2552) (v:=3515) CensusBounds32768At387092480.bound11613143040_11613201423 b119_121 c118 c121 (by decide) (by decide)
private theorem c122 : Nat.count Nat.Prime 11613336291=524884292 :=
  midpoint_count (a:=11613282344) (b:=11613336291) (c:=11613511680) (lo:=524881941) (mid:=524884292) (hi:=524891857) (u:=2351) (v:=7565) CensusBounds32768At387092480.bound11613282344_11613336291 b122_124 c121 c124 (by decide) (by decide)
private theorem c127 : Nat.count Nat.Prime 11613686963=524899416 :=
  midpoint_count (a:=11613511680) (b:=11613686963) (c:=11613902771) (lo:=524891857) (mid:=524899416) (hi:=524908703) (u:=7559) (v:=9287) b124_127 b127_131 c124 c131 (by decide) (by decide)
private theorem c125 : Nat.count Nat.Prime 11613606037=524895887 :=
  midpoint_count (a:=11613511680) (b:=11613606037) (c:=11613686963) (lo:=524891857) (mid:=524895887) (hi:=524899416) (u:=4030) (v:=3529) CensusBounds32768At387092480.bound11613511680_11613606037 b125_127 c124 c127 (by decide) (by decide)
private theorem c129 : Nat.count Nat.Prime 11613821842=524905202 :=
  midpoint_count (a:=11613686963) (b:=11613821842) (c:=11613902771) (lo:=524899416) (mid:=524905202) (hi:=524908703) (u:=5786) (v:=3501) b127_129 b129_131 c127 c131 (by decide) (by decide)
private theorem c144 : Nat.count Nat.Prime 11614820046=524948081 :=
  midpoint_count (a:=11613902771) (b:=11614820046) (c:=11615600640) (lo:=524908703) (mid:=524948081) (hi:=524981798) (u:=39378) (v:=33717) b131_144 b144_158 c131 c158 (by decide) (by decide)
private theorem c137 : Nat.count Nat.Prime 11614248960=524923541 :=
  midpoint_count (a:=11613902771) (b:=11614248960) (c:=11614820046) (lo:=524908703) (mid:=524923541) (hi:=524948081) (u:=14838) (v:=24540) b131_137 b137_144 c131 c144 (by decide) (by decide)
private theorem c134 : Nat.count Nat.Prime 11614126080=524918260 :=
  midpoint_count (a:=11613902771) (b:=11614126080) (c:=11614248960) (lo:=524908703) (mid:=524918260) (hi:=524923541) (u:=9557) (v:=5281) b131_134 b134_137 c131 c137 (by decide) (by decide)
private theorem c132 : Nat.count Nat.Prime 11613983701=524912157 :=
  midpoint_count (a:=11613902771) (b:=11613983701) (c:=11614126080) (lo:=524908703) (mid:=524912157) (hi:=524918260) (u:=3454) (v:=6103) CensusBounds32768At387125248.bound11613902771_11613983701 b132_134 c131 c134 (by decide) (by decide)
private theorem c135 : Nat.count Nat.Prime 11614145565=524919098 :=
  midpoint_count (a:=11614126080) (b:=11614145565) (c:=11614248960) (lo:=524918260) (mid:=524919098) (hi:=524923541) (u:=838) (v:=4443) CensusBounds32768At387125248.bound11614126080_11614145565 b135_137 c134 c137 (by decide) (by decide)
private theorem c136 : Nat.count Nat.Prime 11614226499=524922559 :=
  midpoint_count (a:=11614145565) (b:=11614226499) (c:=11614248960) (lo:=524919098) (mid:=524922559) (hi:=524923541) (u:=3461) (v:=982) CensusBounds32768At387125248.bound11614145565_11614226499 CensusBounds32768At387125248.bound11614226499_11614248960 c135 c137 (by decide) (by decide)
private theorem c140 : Nat.count Nat.Prime 11614494720=524934052 :=
  midpoint_count (a:=11614248960) (b:=11614494720) (c:=11614820046) (lo:=524923541) (mid:=524934052) (hi:=524948081) (u:=10511) (v:=14029) b137_140 b140_144 c137 c144 (by decide) (by decide)
private theorem c138 : Nat.count Nat.Prime 11614371840=524928886 :=
  midpoint_count (a:=11614248960) (b:=11614371840) (c:=11614494720) (lo:=524923541) (mid:=524928886) (hi:=524934052) (u:=5345) (v:=5166) CensusBounds32768At387125248.bound11614248960_11614371840 b138_140 c137 c140 (by decide) (by decide)
private theorem c139 : Nat.count Nat.Prime 11614388369=524929604 :=
  midpoint_count (a:=11614371840) (b:=11614388369) (c:=11614494720) (lo:=524928886) (mid:=524929604) (hi:=524934052) (u:=718) (v:=4448) CensusBounds32768At387125248.bound11614371840_11614388369 CensusBounds32768At387125248.bound11614388369_11614494720 c138 c140 (by decide) (by decide)
private theorem c142 : Nat.count Nat.Prime 11614740480=524944648 :=
  midpoint_count (a:=11614494720) (b:=11614740480) (c:=11614820046) (lo:=524934052) (mid:=524944648) (hi:=524948081) (u:=10596) (v:=3433) b140_142 b142_144 c140 c144 (by decide) (by decide)
private theorem c143 : Nat.count Nat.Prime 11614793066=524946872 :=
  midpoint_count (a:=11614740480) (b:=11614793066) (c:=11614820046) (lo:=524944648) (mid:=524946872) (hi:=524948081) (u:=2224) (v:=1209) CensusBounds32768At387158016.bound11614740480_11614793066 CensusBounds32768At387158016.bound11614793066_11614820046 c142 c144 (by decide) (by decide)
private theorem c151 : Nat.count Nat.Prime 11615232000=524965926 :=
  midpoint_count (a:=11614820046) (b:=11615232000) (c:=11615600640) (lo:=524948081) (mid:=524965926) (hi:=524981798) (u:=17845) (v:=15872) b144_151 b151_158 c144 c158 (by decide) (by decide)
private theorem c147 : Nat.count Nat.Prime 11614986240=524955230 :=
  midpoint_count (a:=11614820046) (b:=11614986240) (c:=11615232000) (lo:=524948081) (mid:=524955230) (hi:=524965926) (u:=7149) (v:=10696) b144_147 b147_151 c144 c151 (by decide) (by decide)
private theorem c145 : Nat.count Nat.Prime 11614863360=524949951 :=
  midpoint_count (a:=11614820046) (b:=11614863360) (c:=11614986240) (lo:=524948081) (mid:=524949951) (hi:=524955230) (u:=1870) (v:=5279) CensusBounds32768At387158016.bound11614820046_11614863360 b145_147 c144 c147 (by decide) (by decide)
private theorem c146 : Nat.count Nat.Prime 11614981933=524955044 :=
  midpoint_count (a:=11614863360) (b:=11614981933) (c:=11614986240) (lo:=524949951) (mid:=524955044) (hi:=524955230) (u:=5093) (v:=186) CensusBounds32768At387158016.bound11614863360_11614981933 CensusBounds32768At387158016.bound11614981933_11614986240 c145 c147 (by decide) (by decide)
private theorem c149 : Nat.count Nat.Prime 11615197790=524964434 :=
  midpoint_count (a:=11614986240) (b:=11615197790) (c:=11615232000) (lo:=524955230) (mid:=524964434) (hi:=524965926) (u:=9204) (v:=1492) b147_149 b149_151 c147 c151 (by decide) (by decide)
private theorem c150 : Nat.count Nat.Prime 11615224773=524965603 :=
  midpoint_count (a:=11615197790) (b:=11615224773) (c:=11615232000) (lo:=524964434) (mid:=524965603) (hi:=524965926) (u:=1169) (v:=323) CensusBounds32768At387158016.bound11615197790_11615224773 CensusBounds32768At387158016.bound11615224773_11615232000 c149 c151 (by decide) (by decide)
private theorem c154 : Nat.count Nat.Prime 11615386671=524972596 :=
  midpoint_count (a:=11615232000) (b:=11615386671) (c:=11615600640) (lo:=524965926) (mid:=524972596) (hi:=524981798) (u:=6670) (v:=9202) b151_154 b154_158 c151 c158 (by decide) (by decide)
private theorem c152 : Nat.count Nat.Prime 11615354880=524971214 :=
  midpoint_count (a:=11615232000) (b:=11615354880) (c:=11615386671) (lo:=524965926) (mid:=524971214) (hi:=524972596) (u:=5288) (v:=1382) CensusBounds32768At387158016.bound11615232000_11615354880 b152_154 c151 c154 (by decide) (by decide)
private theorem c153 : Nat.count Nat.Prime 11615359688=524971429 :=
  midpoint_count (a:=11615354880) (b:=11615359688) (c:=11615386671) (lo:=524971214) (mid:=524971429) (hi:=524972596) (u:=215) (v:=1167) CensusBounds32768At387158016.bound11615354880_11615359688 CensusBounds32768At387158016.bound11615359688_11615386671 c152 c154 (by decide) (by decide)
private theorem c156 : Nat.count Nat.Prime 11615477760=524976547 :=
  midpoint_count (a:=11615386671) (b:=11615477760) (c:=11615600640) (lo:=524972596) (mid:=524976547) (hi:=524981798) (u:=3951) (v:=5251) b154_156 b156_158 c154 c158 (by decide) (by decide)
private theorem c155 : Nat.count Nat.Prime 11615467622=524976087 :=
  midpoint_count (a:=11615386671) (b:=11615467622) (c:=11615477760) (lo:=524972596) (mid:=524976087) (hi:=524976547) (u:=3491) (v:=460) CensusBounds32768At387158016.bound11615386671_11615467622 CensusBounds32768At387158016.bound11615467622_11615477760 c154 c156 (by decide) (by decide)
private theorem c157 : Nat.count Nat.Prime 11615521590=524978377 :=
  midpoint_count (a:=11615477760) (b:=11615521590) (c:=11615600640) (lo:=524976547) (mid:=524978377) (hi:=524981798) (u:=1830) (v:=3421) CensusBounds32768At387158016.bound11615477760_11615521590 CensusBounds32768At387158016.bound11615521590_11615600640 c156 c158 (by decide) (by decide)
private theorem c184 : Nat.count Nat.Prime 11617443840=525061306 :=
  midpoint_count (a:=11615600640) (b:=11617443840) (c:=11619655680) (lo:=524981798) (mid:=525061306) (hi:=525156730) (u:=79508) (v:=95424) b158_184 b184_211 c158 c211 (by decide) (by decide)
private theorem c171 : Nat.count Nat.Prime 11616583680=525024201 :=
  midpoint_count (a:=11615600640) (b:=11616583680) (c:=11617443840) (lo:=524981798) (mid:=525024201) (hi:=525061306) (u:=42403) (v:=37105) b158_171 b171_184 c158 c184 (by decide) (by decide)
private theorem c164 : Nat.count Nat.Prime 11615969280=524997801 :=
  midpoint_count (a:=11615600640) (b:=11615969280) (c:=11616583680) (lo:=524981798) (mid:=524997801) (hi:=525024201) (u:=16003) (v:=26400) b158_164 b164_171 c158 c171 (by decide) (by decide)
private theorem c161 : Nat.count Nat.Prime 11615846400=524992427 :=
  midpoint_count (a:=11615600640) (b:=11615846400) (c:=11615969280) (lo:=524981798) (mid:=524992427) (hi:=524997801) (u:=10629) (v:=5374) b158_161 b161_164 c158 c164 (by decide) (by decide)
private theorem c159 : Nat.count Nat.Prime 11615602542=524981883 :=
  midpoint_count (a:=11615600640) (b:=11615602542) (c:=11615846400) (lo:=524981798) (mid:=524981883) (hi:=524992427) (u:=85) (v:=10544) CensusBounds32768At387158016.bound11615600640_11615602542 b159_161 c158 c161 (by decide) (by decide)
private theorem c162 : Nat.count Nat.Prime 11615872393=524993582 :=
  midpoint_count (a:=11615846400) (b:=11615872393) (c:=11615969280) (lo:=524992427) (mid:=524993582) (hi:=524997801) (u:=1155) (v:=4219) CensusBounds32768At387190784.bound11615846400_11615872393 b162_164 c161 c164 (by decide) (by decide)
private theorem c163 : Nat.count Nat.Prime 11615926365=524995927 :=
  midpoint_count (a:=11615872393) (b:=11615926365) (c:=11615969280) (lo:=524993582) (mid:=524995927) (hi:=524997801) (u:=2345) (v:=1874) CensusBounds32768At387190784.bound11615872393_11615926365 CensusBounds32768At387190784.bound11615926365_11615969280 c162 c164 (by decide) (by decide)
private theorem c167 : Nat.count Nat.Prime 11616277193=525011017 :=
  midpoint_count (a:=11615969280) (b:=11616277193) (c:=11616583680) (lo:=524997801) (mid:=525011017) (hi:=525024201) (u:=13216) (v:=13184) b164_167 b167_171 c164 c171 (by decide) (by decide)
private theorem c169 : Nat.count Nat.Prime 11616460800=525018900 :=
  midpoint_count (a:=11616277193) (b:=11616460800) (c:=11616583680) (lo:=525011017) (mid:=525018900) (hi:=525024201) (u:=7883) (v:=5301) b167_169 b169_171 c167 c171 (by decide) (by decide)
private theorem c170 : Nat.count Nat.Prime 11616520086=525021416 :=
  midpoint_count (a:=11616460800) (b:=11616520086) (c:=11616583680) (lo:=525018900) (mid:=525021416) (hi:=525024201) (u:=2516) (v:=2785) CensusBounds32768At387190784.bound11616460800_11616520086 CensusBounds32768At387190784.bound11616520086_11616583680 c169 c171 (by decide) (by decide)
private theorem c177 : Nat.count Nat.Prime 11616978912=525041183 :=
  midpoint_count (a:=11616583680) (b:=11616978912) (c:=11617443840) (lo:=525024201) (mid:=525041183) (hi:=525061306) (u:=16982) (v:=20123) b171_177 b177_184 c171 c184 (by decide) (by decide)
private theorem c174 : Nat.count Nat.Prime 11616843960=525035373 :=
  midpoint_count (a:=11616583680) (b:=11616843960) (c:=11616978912) (lo:=525024201) (mid:=525035373) (hi:=525041183) (u:=11172) (v:=5810) b171_174 b174_177 c171 c177 (by decide) (by decide)
private theorem c175 : Nat.count Nat.Prime 11616924931=525038865 :=
  midpoint_count (a:=11616843960) (b:=11616924931) (c:=11616978912) (lo:=525035373) (mid:=525038865) (hi:=525041183) (u:=3492) (v:=2318) CensusBounds32768At387223552.bound11616843960_11616924931 b175_177 c174 c177 (by decide) (by decide)
private theorem c180 : Nat.count Nat.Prime 11617221835=525051710 :=
  midpoint_count (a:=11616978912) (b:=11617221835) (c:=11617443840) (lo:=525041183) (mid:=525051710) (hi:=525061306) (u:=10527) (v:=9596) b177_180 b180_184 c177 c184 (by decide) (by decide)
private theorem c182 : Nat.count Nat.Prime 11617320960=525055997 :=
  midpoint_count (a:=11617221835) (b:=11617320960) (c:=11617443840) (lo:=525051710) (mid:=525055997) (hi:=525061306) (u:=4287) (v:=5309) b180_182 b182_184 c180 c184 (by decide) (by decide)
private theorem c181 : Nat.count Nat.Prime 11617248827=525052862 :=
  midpoint_count (a:=11617221835) (b:=11617248827) (c:=11617320960) (lo:=525051710) (mid:=525052862) (hi:=525055997) (u:=1152) (v:=3135) CensusBounds32768At387223552.bound11617221835_11617248827 CensusBounds32768At387223552.bound11617248827_11617320960 c180 c182 (by decide) (by decide)
private theorem c183 : Nat.count Nat.Prime 11617383789=525058680 :=
  midpoint_count (a:=11617320960) (b:=11617383789) (c:=11617443840) (lo:=525055997) (mid:=525058680) (hi:=525061306) (u:=2683) (v:=2626) CensusBounds32768At387223552.bound11617320960_11617383789 CensusBounds32768At387223552.bound11617383789_11617443840 c182 c184 (by decide) (by decide)
private theorem c197 : Nat.count Nat.Prime 11618549760=525109032 :=
  midpoint_count (a:=11617443840) (b:=11618549760) (c:=11619655680) (lo:=525061306) (mid:=525109032) (hi:=525156730) (u:=47726) (v:=47698) b184_197 b197_211 c184 c211 (by decide) (by decide)
private theorem c190 : Nat.count Nat.Prime 11617815689=525077296 :=
  midpoint_count (a:=11617443840) (b:=11617815689) (c:=11618549760) (lo:=525061306) (mid:=525077296) (hi:=525109032) (u:=15990) (v:=31736) b184_190 b190_197 c184 c197 (by decide) (by decide)
private theorem c187 : Nat.count Nat.Prime 11617689600=525071900 :=
  midpoint_count (a:=11617443840) (b:=11617689600) (c:=11617815689) (lo:=525061306) (mid:=525071900) (hi:=525077296) (u:=10594) (v:=5396) b184_187 b187_190 c184 c190 (by decide) (by decide)
private theorem c185 : Nat.count Nat.Prime 11617566720=525066553 :=
  midpoint_count (a:=11617443840) (b:=11617566720) (c:=11617689600) (lo:=525061306) (mid:=525066553) (hi:=525071900) (u:=5247) (v:=5347) CensusBounds32768At387223552.bound11617443840_11617566720 b185_187 c184 c187 (by decide) (by decide)
private theorem c186 : Nat.count Nat.Prime 11617653722=525070305 :=
  midpoint_count (a:=11617566720) (b:=11617653722) (c:=11617689600) (lo:=525066553) (mid:=525070305) (hi:=525071900) (u:=3752) (v:=1595) CensusBounds32768At387223552.bound11617566720_11617653722 CensusBounds32768At387223552.bound11617653722_11617689600 c185 c187 (by decide) (by decide)
private theorem c188 : Nat.count Nat.Prime 11617734705=525073849 :=
  midpoint_count (a:=11617689600) (b:=11617734705) (c:=11617815689) (lo:=525071900) (mid:=525073849) (hi:=525077296) (u:=1949) (v:=3447) CensusBounds32768At387256320.bound11617689600_11617734705 b188_190 c187 c190 (by decide) (by decide)
private theorem c193 : Nat.count Nat.Prime 11618181120=525092997 :=
  midpoint_count (a:=11617815689) (b:=11618181120) (c:=11618549760) (lo:=525077296) (mid:=525092997) (hi:=525109032) (u:=15701) (v:=16035) b190_193 b193_197 c190 c197 (by decide) (by decide)
private theorem c195 : Nat.count Nat.Prime 11618426880=525103652 :=
  midpoint_count (a:=11618181120) (b:=11618426880) (c:=11618549760) (lo:=525092997) (mid:=525103652) (hi:=525109032) (u:=10655) (v:=5380) b193_195 b195_197 c193 c197 (by decide) (by decide)
private theorem c196 : Nat.count Nat.Prime 11618436600=525104069 :=
  midpoint_count (a:=11618426880) (b:=11618436600) (c:=11618549760) (lo:=525103652) (mid:=525104069) (hi:=525109032) (u:=417) (v:=4963) CensusBounds32768At387256320.bound11618426880_11618436600 CensusBounds32768At387256320.bound11618436600_11618549760 c195 c197 (by decide) (by decide)
private theorem c204 : Nat.count Nat.Prime 11619164160=525135541 :=
  midpoint_count (a:=11618549760) (b:=11619164160) (c:=11619655680) (lo:=525109032) (mid:=525135541) (hi:=525156730) (u:=26509) (v:=21189) b197_204 b204_211 c197 c211 (by decide) (by decide)
private theorem c200 : Nat.count Nat.Prime 11618795520=525119530 :=
  midpoint_count (a:=11618549760) (b:=11618795520) (c:=11619164160) (lo:=525109032) (mid:=525119530) (hi:=525135541) (u:=10498) (v:=16011) b197_200 b200_204 c197 c204 (by decide) (by decide)
private theorem c198 : Nat.count Nat.Prime 11618598588=525111078 :=
  midpoint_count (a:=11618549760) (b:=11618598588) (c:=11618795520) (lo:=525109032) (mid:=525111078) (hi:=525119530) (u:=2046) (v:=8452) CensusBounds32768At387256320.bound11618549760_11618598588 b198_200 c197 c200 (by decide) (by decide)
private theorem c202 : Nat.count Nat.Prime 11618949578=525126238 :=
  midpoint_count (a:=11618795520) (b:=11618949578) (c:=11619164160) (lo:=525119530) (mid:=525126238) (hi:=525135541) (u:=6708) (v:=9303) b200_202 b202_204 c200 c204 (by decide) (by decide)
private theorem c207 : Nat.count Nat.Prime 11619287040=525140813 :=
  midpoint_count (a:=11619164160) (b:=11619287040) (c:=11619655680) (lo:=525135541) (mid:=525140813) (hi:=525156730) (u:=5272) (v:=15917) b204_207 b207_211 c204 c211 (by decide) (by decide)
private theorem c205 : Nat.count Nat.Prime 11619165582=525135598 :=
  midpoint_count (a:=11619164160) (b:=11619165582) (c:=11619287040) (lo:=525135541) (mid:=525135598) (hi:=525140813) (u:=57) (v:=5215) CensusBounds32768At387289088.bound11619164160_11619165582 b205_207 c204 c207 (by decide) (by decide)
private theorem c206 : Nat.count Nat.Prime 11619246585=525139052 :=
  midpoint_count (a:=11619165582) (b:=11619246585) (c:=11619287040) (lo:=525135598) (mid:=525139052) (hi:=525140813) (u:=3454) (v:=1761) CensusBounds32768At387289088.bound11619165582_11619246585 CensusBounds32768At387289088.bound11619246585_11619287040 c205 c207 (by decide) (by decide)
private theorem c209 : Nat.count Nat.Prime 11619489603=525149517 :=
  midpoint_count (a:=11619287040) (b:=11619489603) (c:=11619655680) (lo:=525140813) (mid:=525149517) (hi:=525156730) (u:=8704) (v:=7213) b207_209 b209_211 c207 c211 (by decide) (by decide)
theorem rank861761 : (11604145464:ℕ).primeCounting=524488248 := c2
theorem rank861743 : (11604387851:ℕ).primeCounting=524498776 := c5
theorem rank861739 : (11604441716:ℕ).primeCounting=524501057 := c7
theorem rank861733 : (11604522514:ℕ).primeCounting=524504566 := c8
theorem rank861719 : (11604711048:ℕ).primeCounting=524512770 := c11
theorem rank861703 : (11604926523:ℕ).primeCounting=524522100 := c14
theorem rank861701 : (11604953458:ℕ).primeCounting=524523311 := c15
theorem rank861691 : (11605088134:ℕ).primeCounting=524529133 := c17
theorem rank861659 : (11605519120:ℕ).primeCounting=524547638 := c21
theorem rank861647 : (11605680748:ℕ).primeCounting=524554603 := c24
theorem rank861617 : (11606084838:ℕ).primeCounting=524571932 := c28
theorem rank861613 : (11606138718:ℕ).primeCounting=524574268 := c29
theorem rank861599 : (11606327305:ℕ).primeCounting=524582319 := c32
theorem rank861589 : (11606462013:ℕ).primeCounting=524588162 := c34
theorem rank861571 : (11606704496:ℕ).primeCounting=524598633 := c37
theorem rank861563 : (11606812270:ℕ).primeCounting=524603286 := c39
theorem rank861559 : (11606866157:ℕ).primeCounting=524605629 := c40
theorem rank861551 : (11606973934:ℕ).primeCounting=524610241 := c42
theorem rank861547 : (11607027823:ℕ).primeCounting=524612554 := c44
theorem rank861541 : (11607108657:ℕ).primeCounting=524616010 := c45
theorem rank861499 : (11607674530:ℕ).primeCounting=524640218 := c51
theorem rank861493 : (11607755373:ℕ).primeCounting=524643656 := c53
theorem rank861491 : (11607782321:ℕ).primeCounting=524644838 := c54
theorem rank861439 : (11608483015:ℕ).primeCounting=524675172 := c61
theorem rank861437 : (11608509966:ℕ).primeCounting=524676342 := c62
theorem rank861433 : (11608563869:ℕ).primeCounting=524678663 := c63
theorem rank861391 : (11609129884:ℕ).primeCounting=524703038 := c69
theorem rank861361 : (11609534213:ℕ).primeCounting=524720482 := c73
theorem rank861353 : (11609642039:ℕ).primeCounting=524725189 := c75
theorem rank861347 : (11609722910:ℕ).primeCounting=524728652 := c77
theorem rank861317 : (11610127281:ℕ).primeCounting=524746048 := c81
theorem rank861299 : (11610369917:ℕ).primeCounting=524756453 := c84
theorem rank861293 : (11610450798:ℕ).primeCounting=524759967 := c86
theorem rank861239 : (11611178778:ℕ).primeCounting=524791272 := c93
theorem rank861221 : (11611421458:ℕ).primeCounting=524801719 := c95
theorem rank861199 : (11611718081:ℕ).primeCounting=524814532 := c99
theorem rank861191 : (11611825948:ℕ).primeCounting=524819070 := c101
theorem rank861167 : (11612149559:ℕ).primeCounting=524833065 := c104
theorem rank861163 : (11612203496:ℕ).primeCounting=524835392 := c106
theorem rank861139 : (11612527129:ℕ).primeCounting=524849462 := c109
theorem rank861131 : (11612635011:ℕ).primeCounting=524854004 := c111
theorem rank861121 : (11612769866:ℕ).primeCounting=524859810 := c113
theorem rank861109 : (11612931696:ℕ).primeCounting=524866790 := c116
theorem rank861089 : (11613201422:ℕ).primeCounting=524878426 := c119
theorem rank861083 : (11613282343:ℕ).primeCounting=524881941 := c121
theorem rank861079 : (11613336290:ℕ).primeCounting=524884292 := c122
theorem rank861059 : (11613606036:ℕ).primeCounting=524895887 := c125
theorem rank861053 : (11613686962:ℕ).primeCounting=524899416 := c127
theorem rank861043 : (11613821841:ℕ).primeCounting=524905202 := c129
theorem rank861037 : (11613902770:ℕ).primeCounting=524908703 := c131
theorem rank861031 : (11613983700:ℕ).primeCounting=524912157 := c132
theorem rank861019 : (11614145564:ℕ).primeCounting=524919098 := c135
theorem rank861013 : (11614226498:ℕ).primeCounting=524922559 := c136
theorem rank861001 : (11614388368:ℕ).primeCounting=524929604 := c139
theorem rank860971 : (11614793065:ℕ).primeCounting=524946872 := c143
theorem rank860969 : (11614820045:ℕ).primeCounting=524948081 := c144
theorem rank860957 : (11614981932:ℕ).primeCounting=524955044 := c146
theorem rank860941 : (11615197789:ℕ).primeCounting=524964434 := c149
theorem rank860939 : (11615224772:ℕ).primeCounting=524965603 := c150
theorem rank860929 : (11615359687:ℕ).primeCounting=524971429 := c153
theorem rank860927 : (11615386670:ℕ).primeCounting=524972596 := c154
theorem rank860921 : (11615467621:ℕ).primeCounting=524976087 := c155
theorem rank860917 : (11615521589:ℕ).primeCounting=524978377 := c157
theorem rank860911 : (11615602541:ℕ).primeCounting=524981883 := c159
theorem rank860891 : (11615872392:ℕ).primeCounting=524993582 := c162
theorem rank860887 : (11615926364:ℕ).primeCounting=524995927 := c163
theorem rank860861 : (11616277192:ℕ).primeCounting=525011017 := c167
theorem rank860843 : (11616520085:ℕ).primeCounting=525021416 := c170
theorem rank860819 : (11616843959:ℕ).primeCounting=525035373 := c174
theorem rank860813 : (11616924930:ℕ).primeCounting=525038865 := c175
theorem rank860809 : (11616978911:ℕ).primeCounting=525041183 := c177
theorem rank860791 : (11617221834:ℕ).primeCounting=525051710 := c180
theorem rank860789 : (11617248826:ℕ).primeCounting=525052862 := c181
theorem rank860779 : (11617383788:ℕ).primeCounting=525058680 := c183
theorem rank860759 : (11617653721:ℕ).primeCounting=525070305 := c186
theorem rank860753 : (11617734704:ℕ).primeCounting=525073849 := c188
theorem rank860747 : (11617815688:ℕ).primeCounting=525077296 := c190
theorem rank860701 : (11618436599:ℕ).primeCounting=525104069 := c196
theorem rank860689 : (11618598587:ℕ).primeCounting=525111078 := c198
theorem rank860663 : (11618949577:ℕ).primeCounting=525126238 := c202
theorem rank860647 : (11619165581:ℕ).primeCounting=525135598 := c205
theorem rank860641 : (11619246584:ℕ).primeCounting=525139052 := c206
theorem rank860623 : (11619489602:ℕ).primeCounting=525149517 := c209
end ConfirmedCensus11603927040To11619655680
#print axioms ConfirmedCensus11603927040To11619655680.rank860623
