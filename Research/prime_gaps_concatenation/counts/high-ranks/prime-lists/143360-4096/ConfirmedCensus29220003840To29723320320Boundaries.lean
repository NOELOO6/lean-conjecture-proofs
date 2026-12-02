module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Bounds0
import ConfirmedCensus29220003840To29723320320Bounds1
import ConfirmedCensus29220003840To29723320320Bounds10
import ConfirmedCensus29220003840To29723320320Bounds11
import ConfirmedCensus29220003840To29723320320Bounds12
import ConfirmedCensus29220003840To29723320320Bounds13
import ConfirmedCensus29220003840To29723320320Bounds14
import ConfirmedCensus29220003840To29723320320Bounds15
import ConfirmedCensus29220003840To29723320320Bounds16
import ConfirmedCensus29220003840To29723320320Bounds17
import ConfirmedCensus29220003840To29723320320Bounds18
import ConfirmedCensus29220003840To29723320320Bounds19
import ConfirmedCensus29220003840To29723320320Bounds2
import ConfirmedCensus29220003840To29723320320Bounds20
import ConfirmedCensus29220003840To29723320320Bounds21
import ConfirmedCensus29220003840To29723320320Bounds22
import ConfirmedCensus29220003840To29723320320Bounds23
import ConfirmedCensus29220003840To29723320320Bounds24
import ConfirmedCensus29220003840To29723320320Bounds25
import ConfirmedCensus29220003840To29723320320Bounds26
import ConfirmedCensus29220003840To29723320320Bounds27
import ConfirmedCensus29220003840To29723320320Bounds28
import ConfirmedCensus29220003840To29723320320Bounds29
import ConfirmedCensus29220003840To29723320320Bounds3
import ConfirmedCensus29220003840To29723320320Bounds30
import ConfirmedCensus29220003840To29723320320Bounds31
import ConfirmedCensus29220003840To29723320320Bounds32
import ConfirmedCensus29220003840To29723320320Bounds33
import ConfirmedCensus29220003840To29723320320Bounds34
import ConfirmedCensus29220003840To29723320320Bounds35
import ConfirmedCensus29220003840To29723320320Bounds36
import ConfirmedCensus29220003840To29723320320Bounds37
import ConfirmedCensus29220003840To29723320320Bounds38
import ConfirmedCensus29220003840To29723320320Bounds39
import ConfirmedCensus29220003840To29723320320Bounds4
import ConfirmedCensus29220003840To29723320320Bounds40
import ConfirmedCensus29220003840To29723320320Bounds41
import ConfirmedCensus29220003840To29723320320Bounds42
import ConfirmedCensus29220003840To29723320320Bounds43
import ConfirmedCensus29220003840To29723320320Bounds44
import ConfirmedCensus29220003840To29723320320Bounds45
import ConfirmedCensus29220003840To29723320320Bounds46
import ConfirmedCensus29220003840To29723320320Bounds47
import ConfirmedCensus29220003840To29723320320Bounds48
import ConfirmedCensus29220003840To29723320320Bounds49
import ConfirmedCensus29220003840To29723320320Bounds5
import ConfirmedCensus29220003840To29723320320Bounds50
import ConfirmedCensus29220003840To29723320320Bounds51
import ConfirmedCensus29220003840To29723320320Bounds52
import ConfirmedCensus29220003840To29723320320Bounds53
import ConfirmedCensus29220003840To29723320320Bounds54
import ConfirmedCensus29220003840To29723320320Bounds55
import ConfirmedCensus29220003840To29723320320Bounds56
import ConfirmedCensus29220003840To29723320320Bounds57
import ConfirmedCensus29220003840To29723320320Bounds58
import ConfirmedCensus29220003840To29723320320Bounds59
import ConfirmedCensus29220003840To29723320320Bounds6
import ConfirmedCensus29220003840To29723320320Bounds60
import ConfirmedCensus29220003840To29723320320Bounds61
import ConfirmedCensus29220003840To29723320320Bounds62
import ConfirmedCensus29220003840To29723320320Bounds63
import ConfirmedCensus29220003840To29723320320Bounds64
import ConfirmedCensus29220003840To29723320320Bounds65
import ConfirmedCensus29220003840To29723320320Bounds66
import ConfirmedCensus29220003840To29723320320Bounds67
import ConfirmedCensus29220003840To29723320320Bounds68
import ConfirmedCensus29220003840To29723320320Bounds69
import ConfirmedCensus29220003840To29723320320Bounds7
import ConfirmedCensus29220003840To29723320320Bounds70
import ConfirmedCensus29220003840To29723320320Bounds71
import ConfirmedCensus29220003840To29723320320Bounds8
import ConfirmedCensus29220003840To29723320320Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem b0_128 : Nat.count Nat.Prime 29220003840+586175 ≤ Nat.count Nat.Prime 29234135040 :=
  join_positive_delta (a:=29220003840) (b:=29227130880) (c:=29234135040) (u:=295385) (v:=290790) (w:=586175) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 29220003840+880131 ≤ Nat.count Nat.Prime 29241219593 :=
  join_positive_delta (a:=29220003840) (b:=29234135040) (c:=29241219593) (u:=586175) (v:=293956) (w:=880131) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 29241219593+583087 ≤ Nat.count Nat.Prime 29255270400 :=
  join_positive_delta (a:=29241219593) (b:=29248143360) (c:=29255270400) (u:=287323) (v:=295764) (w:=583087) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 29220003840+1463218 ≤ Nat.count Nat.Prime 29255270400 :=
  join_positive_delta (a:=29220003840) (b:=29241219593) (c:=29255270400) (u:=880131) (v:=583087) (w:=1463218) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 29255270400+596935 ≤ Nat.count Nat.Prime 29269647360 :=
  join_positive_delta (a:=29255270400) (b:=29262397440) (c:=29269647360) (u:=295683) (v:=301252) (w:=596935) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 29269647360+576334 ≤ Nat.count Nat.Prime 29283532800 :=
  join_positive_delta (a:=29269647360) (b:=29276528640) (c:=29283532800) (u:=285660) (v:=290674) (w:=576334) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 29255270400+1173269 ≤ Nat.count Nat.Prime 29283532800 :=
  join_positive_delta (a:=29255270400) (b:=29269647360) (c:=29283532800) (u:=596935) (v:=576334) (w:=1173269) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 29220003840+2636487 ≤ Nat.count Nat.Prime 29283532800 :=
  join_positive_delta (a:=29220003840) (b:=29255270400) (c:=29283532800) (u:=1463218) (v:=1173269) (w:=2636487) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 29283532800+596321 ≤ Nat.count Nat.Prime 29297909760 :=
  join_positive_delta (a:=29283532800) (b:=29290659840) (c:=29297909760) (u:=295040) (v:=301281) (w:=596321) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 29283532800+881454 ≤ Nat.count Nat.Prime 29304791040 :=
  join_positive_delta (a:=29283532800) (b:=29297909760) (c:=29304791040) (u:=596321) (v:=285133) (w:=881454) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 29304791040+597003 ≤ Nat.count Nat.Prime 29319168000 :=
  join_positive_delta (a:=29304791040) (b:=29311795200) (c:=29319168000) (u:=290523) (v:=306480) (w:=597003) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 29283532800+1478457 ≤ Nat.count Nat.Prime 29319168000 :=
  join_positive_delta (a:=29283532800) (b:=29304791040) (c:=29319168000) (u:=881454) (v:=597003) (w:=1478457) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 29319168000+573167 ≤ Nat.count Nat.Prime 29332996982 :=
  join_positive_delta (a:=29319168000) (b:=29326172160) (c:=29332996982) (u:=290095) (v:=283072) (w:=573167) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 29332996982+572999 ≤ Nat.count Nat.Prime 29346816000 :=
  join_positive_delta (a:=29332996982) (b:=29339934720) (c:=29346816000) (u:=287882) (v:=285117) (w:=572999) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 29319168000+1146166 ≤ Nat.count Nat.Prime 29346816000 :=
  join_positive_delta (a:=29319168000) (b:=29332996982) (c:=29346816000) (u:=573167) (v:=572999) (w:=1146166) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 29283532800+2624623 ≤ Nat.count Nat.Prime 29346816000 :=
  join_positive_delta (a:=29283532800) (b:=29319168000) (c:=29346816000) (u:=1478457) (v:=1146166) (w:=2624623) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 29220003840+5261110 ≤ Nat.count Nat.Prime 29346816000 :=
  join_positive_delta (a:=29220003840) (b:=29283532800) (c:=29346816000) (u:=2636487) (v:=2624623) (w:=5261110) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 29346816000+592594 ≤ Nat.count Nat.Prime 29361070080 :=
  join_positive_delta (a:=29346816000) (b:=29354188800) (c:=29361070080) (u:=306476) (v:=286118) (w:=592594) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 29346816000+883204 ≤ Nat.count Nat.Prime 29368074240 :=
  join_positive_delta (a:=29346816000) (b:=29361070080) (c:=29368074240) (u:=592594) (v:=290610) (w:=883204) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 29368074240+591170 ≤ Nat.count Nat.Prime 29382328320 :=
  join_positive_delta (a:=29368074240) (b:=29375201280) (c:=29382328320) (u:=295816) (v:=295354) (w:=591170) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 29346816000+1474374 ≤ Nat.count Nat.Prime 29382328320 :=
  join_positive_delta (a:=29346816000) (b:=29368074240) (c:=29382328320) (u:=883204) (v:=591170) (w:=1474374) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 29382328320+596179 ≤ Nat.count Nat.Prime 29396705280 :=
  join_positive_delta (a:=29382328320) (b:=29389332480) (c:=29396705280) (u:=290325) (v:=305854) (w:=596179) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 29396705280+570910 ≤ Nat.count Nat.Prime 29410467840 :=
  join_positive_delta (a:=29396705280) (b:=29403709440) (c:=29410467840) (u:=290148) (v:=280762) (w:=570910) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 29382328320+1167089 ≤ Nat.count Nat.Prime 29410467840 :=
  join_positive_delta (a:=29382328320) (b:=29396705280) (c:=29410467840) (u:=596179) (v:=570910) (w:=1167089) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 29346816000+2641463 ≤ Nat.count Nat.Prime 29410467840 :=
  join_positive_delta (a:=29346816000) (b:=29382328320) (c:=29410467840) (u:=1474374) (v:=1167089) (w:=2641463) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 29410467840+616443 ≤ Nat.count Nat.Prime 29425336320 :=
  join_positive_delta (a:=29410467840) (b:=29417840640) (c:=29425336320) (u:=305541) (v:=310902) (w:=616443) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 29410467840+902001 ≤ Nat.count Nat.Prime 29432217600 :=
  join_positive_delta (a:=29410467840) (b:=29425336320) (c:=29432217600) (u:=616443) (v:=285558) (w:=902001) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 29432217600+576297 ≤ Nat.count Nat.Prime 29446103040 :=
  join_positive_delta (a:=29432217600) (b:=29439467520) (c:=29446103040) (u:=300943) (v:=275354) (w:=576297) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 29410467840+1478298 ≤ Nat.count Nat.Prime 29446103040 :=
  join_positive_delta (a:=29410467840) (b:=29432217600) (c:=29446103040) (u:=902001) (v:=576297) (w:=1478298) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 29446103040+606323 ≤ Nat.count Nat.Prime 29460725760 :=
  join_positive_delta (a:=29446103040) (b:=29453230080) (c:=29460725760) (u:=295449) (v:=310874) (w:=606323) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 29460725760+606836 ≤ Nat.count Nat.Prime 29475348480 :=
  join_positive_delta (a:=29460725760) (b:=29468098560) (c:=29475348480) (u:=306070) (v:=300766) (w:=606836) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 29446103040+1213159 ≤ Nat.count Nat.Prime 29475348480 :=
  join_positive_delta (a:=29446103040) (b:=29460725760) (c:=29475348480) (u:=606323) (v:=606836) (w:=1213159) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 29410467840+2691457 ≤ Nat.count Nat.Prime 29475348480 :=
  join_positive_delta (a:=29410467840) (b:=29446103040) (c:=29475348480) (u:=1478298) (v:=1213159) (w:=2691457) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 29346816000+5332920 ≤ Nat.count Nat.Prime 29475348480 :=
  join_positive_delta (a:=29346816000) (b:=29410467840) (c:=29475348480) (u:=2641463) (v:=2691457) (w:=5332920) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 29220003840+10594030 ≤ Nat.count Nat.Prime 29475348480 :=
  join_positive_delta (a:=29220003840) (b:=29346816000) (c:=29475348480) (u:=5261110) (v:=5332920) (w:=10594030) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 29475348480+575803 ≤ Nat.count Nat.Prime 29489233920 :=
  join_positive_delta (a:=29475348480) (b:=29482352640) (c:=29489233920) (u:=290303) (v:=285500) (w:=575803) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 29475348480+876378 ≤ Nat.count Nat.Prime 29496483840 :=
  join_positive_delta (a:=29475348480) (b:=29489233920) (c:=29496483840) (u:=575803) (v:=300575) (w:=876378) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 29496483840+606973 ≤ Nat.count Nat.Prime 29511106560 :=
  join_positive_delta (a:=29496483840) (b:=29503856640) (c:=29511106560) (u:=306094) (v:=300879) (w:=606973) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 29475348480+1483351 ≤ Nat.count Nat.Prime 29511106560 :=
  join_positive_delta (a:=29475348480) (b:=29496483840) (c:=29511106560) (u:=876378) (v:=606973) (w:=1483351) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 29511106560+591488 ≤ Nat.count Nat.Prime 29525360640 :=
  join_positive_delta (a:=29511106560) (b:=29518291010) (c:=29525360640) (u:=298164) (v:=293324) (w:=591488) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 29525360640+591371 ≤ Nat.count Nat.Prime 29539614720 :=
  join_positive_delta (a:=29525360640) (b:=29532610560) (c:=29539614720) (u:=301098) (v:=290273) (w:=591371) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 29511106560+1182859 ≤ Nat.count Nat.Prime 29539614720 :=
  join_positive_delta (a:=29511106560) (b:=29525360640) (c:=29539614720) (u:=591488) (v:=591371) (w:=1182859) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 29475348480+2666210 ≤ Nat.count Nat.Prime 29539614720 :=
  join_positive_delta (a:=29475348480) (b:=29511106560) (c:=29539614720) (u:=1483351) (v:=1182859) (w:=2666210) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 29539614720+585551 ≤ Nat.count Nat.Prime 29553745920 :=
  join_positive_delta (a:=29539614720) (b:=29546864640) (c:=29553745920) (u:=300286) (v:=285265) (w:=585551) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 29539614720+870765 ≤ Nat.count Nat.Prime 29560627200 :=
  join_positive_delta (a:=29539614720) (b:=29553745920) (c:=29560627200) (u:=585551) (v:=285214) (w:=870765) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 29560627200+550389 ≤ Nat.count Nat.Prime 29573898240 :=
  join_positive_delta (a:=29560627200) (b:=29567385600) (c:=29573898240) (u:=280289) (v:=270100) (w:=550389) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 29539614720+1421154 ≤ Nat.count Nat.Prime 29573898240 :=
  join_positive_delta (a:=29539614720) (b:=29560627200) (c:=29573898240) (u:=870765) (v:=550389) (w:=1421154) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 29573898240+616652 ≤ Nat.count Nat.Prime 29588766720 :=
  join_positive_delta (a:=29573898240) (b:=29581639680) (c:=29588766720) (u:=321210) (v:=295442) (w:=616652) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 29588766720+575905 ≤ Nat.count Nat.Prime 29602652160 :=
  join_positive_delta (a:=29588766720) (b:=29595770880) (c:=29602652160) (u:=290363) (v:=285542) (w:=575905) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 29573898240+1192557 ≤ Nat.count Nat.Prime 29602652160 :=
  join_positive_delta (a:=29573898240) (b:=29588766720) (c:=29602652160) (u:=616652) (v:=575905) (w:=1192557) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 29539614720+2613711 ≤ Nat.count Nat.Prime 29602652160 :=
  join_positive_delta (a:=29539614720) (b:=29573898240) (c:=29602652160) (u:=1421154) (v:=1192557) (w:=2613711) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 29475348480+5279921 ≤ Nat.count Nat.Prime 29602652160 :=
  join_positive_delta (a:=29475348480) (b:=29539614720) (c:=29602652160) (u:=2666210) (v:=2613711) (w:=5279921) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 29602652160+590120 ≤ Nat.count Nat.Prime 29616906240 :=
  join_positive_delta (a:=29602652160) (b:=29609902080) (c:=29616906240) (u:=300111) (v:=290009) (w:=590120) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 29602652160+885827 ≤ Nat.count Nat.Prime 29624033280 :=
  join_positive_delta (a:=29602652160) (b:=29616906240) (c:=29624033280) (u:=590120) (v:=295707) (w:=885827) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 29624033280+590872 ≤ Nat.count Nat.Prime 29638287360 :=
  join_positive_delta (a:=29624033280) (b:=29630914560) (c:=29638287360) (u:=285016) (v:=305856) (w:=590872) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 29602652160+1476699 ≤ Nat.count Nat.Prime 29638287360 :=
  join_positive_delta (a:=29602652160) (b:=29624033280) (c:=29638287360) (u:=885827) (v:=590872) (w:=1476699) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 29638287360+575908 ≤ Nat.count Nat.Prime 29652172800 :=
  join_positive_delta (a:=29638287360) (b:=29645168640) (c:=29652172800) (u:=285330) (v:=290578) (w:=575908) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 29652172800+596328 ≤ Nat.count Nat.Prime 29666549760 :=
  join_positive_delta (a:=29652172800) (b:=29659299840) (c:=29666549760) (u:=295883) (v:=300445) (w:=596328) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 29638287360+1172236 ≤ Nat.count Nat.Prime 29666549760 :=
  join_positive_delta (a:=29638287360) (b:=29652172800) (c:=29666549760) (u:=575908) (v:=596328) (w:=1172236) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 29602652160+2648935 ≤ Nat.count Nat.Prime 29666549760 :=
  join_positive_delta (a:=29602652160) (b:=29638287360) (c:=29666549760) (u:=1476699) (v:=1172236) (w:=2648935) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 29666549760+591383 ≤ Nat.count Nat.Prime 29680803840 :=
  join_positive_delta (a:=29666549760) (b:=29673676800) (c:=29680803840) (u:=295636) (v:=295747) (w:=591383) b4032_4096 b4096_4160 (by decide)
theorem b4032_4224 : Nat.count Nat.Prime 29666549760+882134 ≤ Nat.count Nat.Prime 29687808000 :=
  join_positive_delta (a:=29666549760) (b:=29680803840) (c:=29687808000) (u:=591383) (v:=290751) (w:=882134) b4032_4160 b4160_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 29687808000+575484 ≤ Nat.count Nat.Prime 29701693440 :=
  join_positive_delta (a:=29687808000) (b:=29694566400) (c:=29701693440) (u:=280104) (v:=295380) (w:=575484) b4224_4288 b4288_4352 (by decide)
theorem b4032_4352 : Nat.count Nat.Prime 29666549760+1457618 ≤ Nat.count Nat.Prime 29701693440 :=
  join_positive_delta (a:=29666549760) (b:=29687808000) (c:=29701693440) (u:=882134) (v:=575484) (w:=1457618) b4032_4224 b4224_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 29701693440+565299 ≤ Nat.count Nat.Prime 29715333120 :=
  join_positive_delta (a:=29701693440) (b:=29708697600) (c:=29715333120) (u:=290242) (v:=275057) (w:=565299) b4352_4416 b4416_4480 (by decide)
theorem b4480_4551 : Nat.count Nat.Prime 29715333120+331306 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29715333120) (b:=29722583040) (c:=29723320320) (u:=300565) (v:=30741) (w:=331306) b4480_4544 b4544_4551 (by decide)
theorem b4352_4551 : Nat.count Nat.Prime 29701693440+896605 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29701693440) (b:=29715333120) (c:=29723320320) (u:=565299) (v:=331306) (w:=896605) b4352_4480 b4480_4551 (by decide)
theorem b4032_4551 : Nat.count Nat.Prime 29666549760+2354223 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29666549760) (b:=29701693440) (c:=29723320320) (u:=1457618) (v:=896605) (w:=2354223) b4032_4352 b4352_4551 (by decide)
theorem b3456_4551 : Nat.count Nat.Prime 29602652160+5003158 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29602652160) (b:=29666549760) (c:=29723320320) (u:=2648935) (v:=2354223) (w:=5003158) b3456_4032 b4032_4551 (by decide)
theorem b2304_4551 : Nat.count Nat.Prime 29475348480+10283079 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29475348480) (b:=29602652160) (c:=29723320320) (u:=5279921) (v:=5003158) (w:=10283079) b2304_3456 b3456_4551 (by decide)
theorem b0_4551 : Nat.count Nat.Prime 29220003840+20877109 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29220003840) (b:=29475348480) (c:=29723320320) (u:=10594030) (v:=10283079) (w:=20877109) b0_2304 b2304_4551 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220003840=1267657562 := h0
theorem c4551 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29723320320=1288534671 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29475348480=1278251592 :=
  positive_midpoint (a:=29220003840) (b:=29475348480) (c:=29723320320) (lo:=1267657562) (mid:=1278251592) (hi:=1288534671) (u:=10594030) (v:=10283079) b0_2304 b2304_4551 (c0 h0 h1) (c4551 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29346816000=1272918672 :=
  positive_midpoint (a:=29220003840) (b:=29346816000) (c:=29475348480) (lo:=1267657562) (mid:=1272918672) (hi:=1278251592) (u:=5261110) (v:=5332920) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29283532800=1270294049 :=
  positive_midpoint (a:=29220003840) (b:=29283532800) (c:=29346816000) (lo:=1267657562) (mid:=1270294049) (hi:=1272918672) (u:=2636487) (v:=2624623) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29255270400=1269120780 :=
  positive_midpoint (a:=29220003840) (b:=29255270400) (c:=29283532800) (lo:=1267657562) (mid:=1269120780) (hi:=1270294049) (u:=1463218) (v:=1173269) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241219593=1268537693 :=
  positive_midpoint (a:=29220003840) (b:=29241219593) (c:=29255270400) (lo:=1267657562) (mid:=1268537693) (hi:=1269120780) (u:=880131) (v:=583087) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234135040=1268243737 :=
  positive_midpoint (a:=29220003840) (b:=29234135040) (c:=29241219593) (lo:=1267657562) (mid:=1268243737) (hi:=1268537693) (u:=586175) (v:=293956) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227130880=1267952947 :=
  positive_midpoint (a:=29220003840) (b:=29227130880) (c:=29234135040) (lo:=1267657562) (mid:=1267952947) (hi:=1268243737) (u:=295385) (v:=290790) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248143360=1268825016 :=
  positive_midpoint (a:=29241219593) (b:=29248143360) (c:=29255270400) (lo:=1268537693) (mid:=1268825016) (hi:=1269120780) (u:=287323) (v:=295764) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29269647360=1269717715 :=
  positive_midpoint (a:=29255270400) (b:=29269647360) (c:=29283532800) (lo:=1269120780) (mid:=1269717715) (hi:=1270294049) (u:=596935) (v:=576334) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29262397440=1269416463 :=
  positive_midpoint (a:=29255270400) (b:=29262397440) (c:=29269647360) (lo:=1269120780) (mid:=1269416463) (hi:=1269717715) (u:=295683) (v:=301252) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29276528640=1270003375 :=
  positive_midpoint (a:=29269647360) (b:=29276528640) (c:=29283532800) (lo:=1269717715) (mid:=1270003375) (hi:=1270294049) (u:=285660) (v:=290674) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29319168000=1271772506 :=
  positive_midpoint (a:=29283532800) (b:=29319168000) (c:=29346816000) (lo:=1270294049) (mid:=1271772506) (hi:=1272918672) (u:=1478457) (v:=1146166) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29304791040=1271175503 :=
  positive_midpoint (a:=29283532800) (b:=29304791040) (c:=29319168000) (lo:=1270294049) (mid:=1271175503) (hi:=1271772506) (u:=881454) (v:=597003) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29297909760=1270890370 :=
  positive_midpoint (a:=29283532800) (b:=29297909760) (c:=29304791040) (lo:=1270294049) (mid:=1270890370) (hi:=1271175503) (u:=596321) (v:=285133) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29290659840=1270589089 :=
  positive_midpoint (a:=29283532800) (b:=29290659840) (c:=29297909760) (lo:=1270294049) (mid:=1270589089) (hi:=1270890370) (u:=295040) (v:=301281) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29311795200=1271466026 :=
  positive_midpoint (a:=29304791040) (b:=29311795200) (c:=29319168000) (lo:=1271175503) (mid:=1271466026) (hi:=1271772506) (u:=290523) (v:=306480) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29332996982=1272345673 :=
  positive_midpoint (a:=29319168000) (b:=29332996982) (c:=29346816000) (lo:=1271772506) (mid:=1272345673) (hi:=1272918672) (u:=573167) (v:=572999) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29326172160=1272062601 :=
  positive_midpoint (a:=29319168000) (b:=29326172160) (c:=29332996982) (lo:=1271772506) (mid:=1272062601) (hi:=1272345673) (u:=290095) (v:=283072) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29339934720=1272633555 :=
  positive_midpoint (a:=29332996982) (b:=29339934720) (c:=29346816000) (lo:=1272345673) (mid:=1272633555) (hi:=1272918672) (u:=287882) (v:=285117) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29410467840=1275560135 :=
  positive_midpoint (a:=29346816000) (b:=29410467840) (c:=29475348480) (lo:=1272918672) (mid:=1275560135) (hi:=1278251592) (u:=2641463) (v:=2691457) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29382328320=1274393046 :=
  positive_midpoint (a:=29346816000) (b:=29382328320) (c:=29410467840) (lo:=1272918672) (mid:=1274393046) (hi:=1275560135) (u:=1474374) (v:=1167089) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29368074240=1273801876 :=
  positive_midpoint (a:=29346816000) (b:=29368074240) (c:=29382328320) (lo:=1272918672) (mid:=1273801876) (hi:=1274393046) (u:=883204) (v:=591170) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29361070080=1273511266 :=
  positive_midpoint (a:=29346816000) (b:=29361070080) (c:=29368074240) (lo:=1272918672) (mid:=1273511266) (hi:=1273801876) (u:=592594) (v:=290610) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29354188800=1273225148 :=
  positive_midpoint (a:=29346816000) (b:=29354188800) (c:=29361070080) (lo:=1272918672) (mid:=1273225148) (hi:=1273511266) (u:=306476) (v:=286118) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29375201280=1274097692 :=
  positive_midpoint (a:=29368074240) (b:=29375201280) (c:=29382328320) (lo:=1273801876) (mid:=1274097692) (hi:=1274393046) (u:=295816) (v:=295354) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29396705280=1274989225 :=
  positive_midpoint (a:=29382328320) (b:=29396705280) (c:=29410467840) (lo:=1274393046) (mid:=1274989225) (hi:=1275560135) (u:=596179) (v:=570910) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29389332480=1274683371 :=
  positive_midpoint (a:=29382328320) (b:=29389332480) (c:=29396705280) (lo:=1274393046) (mid:=1274683371) (hi:=1274989225) (u:=290325) (v:=305854) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29403709440=1275279373 :=
  positive_midpoint (a:=29396705280) (b:=29403709440) (c:=29410467840) (lo:=1274989225) (mid:=1275279373) (hi:=1275560135) (u:=290148) (v:=280762) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29446103040=1277038433 :=
  positive_midpoint (a:=29410467840) (b:=29446103040) (c:=29475348480) (lo:=1275560135) (mid:=1277038433) (hi:=1278251592) (u:=1478298) (v:=1213159) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29432217600=1276462136 :=
  positive_midpoint (a:=29410467840) (b:=29432217600) (c:=29446103040) (lo:=1275560135) (mid:=1276462136) (hi:=1277038433) (u:=902001) (v:=576297) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29425336320=1276176578 :=
  positive_midpoint (a:=29410467840) (b:=29425336320) (c:=29432217600) (lo:=1275560135) (mid:=1276176578) (hi:=1276462136) (u:=616443) (v:=285558) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29417840640=1275865676 :=
  positive_midpoint (a:=29410467840) (b:=29417840640) (c:=29425336320) (lo:=1275560135) (mid:=1275865676) (hi:=1276176578) (u:=305541) (v:=310902) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29439467520=1276763079 :=
  positive_midpoint (a:=29432217600) (b:=29439467520) (c:=29446103040) (lo:=1276462136) (mid:=1276763079) (hi:=1277038433) (u:=300943) (v:=275354) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29460725760=1277644756 :=
  positive_midpoint (a:=29446103040) (b:=29460725760) (c:=29475348480) (lo:=1277038433) (mid:=1277644756) (hi:=1278251592) (u:=606323) (v:=606836) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29453230080=1277333882 :=
  positive_midpoint (a:=29446103040) (b:=29453230080) (c:=29460725760) (lo:=1277038433) (mid:=1277333882) (hi:=1277644756) (u:=295449) (v:=310874) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29468098560=1277950826 :=
  positive_midpoint (a:=29460725760) (b:=29468098560) (c:=29475348480) (lo:=1277644756) (mid:=1277950826) (hi:=1278251592) (u:=306070) (v:=300766) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29602652160=1283531513 :=
  positive_midpoint (a:=29475348480) (b:=29602652160) (c:=29723320320) (lo:=1278251592) (mid:=1283531513) (hi:=1288534671) (u:=5279921) (v:=5003158) b2304_3456 b3456_4551 (c2304 h0 h1) (c4551 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29539614720=1280917802 :=
  positive_midpoint (a:=29475348480) (b:=29539614720) (c:=29602652160) (lo:=1278251592) (mid:=1280917802) (hi:=1283531513) (u:=2666210) (v:=2613711) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29511106560=1279734943 :=
  positive_midpoint (a:=29475348480) (b:=29511106560) (c:=29539614720) (lo:=1278251592) (mid:=1279734943) (hi:=1280917802) (u:=1483351) (v:=1182859) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29496483840=1279127970 :=
  positive_midpoint (a:=29475348480) (b:=29496483840) (c:=29511106560) (lo:=1278251592) (mid:=1279127970) (hi:=1279734943) (u:=876378) (v:=606973) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29489233920=1278827395 :=
  positive_midpoint (a:=29475348480) (b:=29489233920) (c:=29496483840) (lo:=1278251592) (mid:=1278827395) (hi:=1279127970) (u:=575803) (v:=300575) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29482352640=1278541895 :=
  positive_midpoint (a:=29475348480) (b:=29482352640) (c:=29489233920) (lo:=1278251592) (mid:=1278541895) (hi:=1278827395) (u:=290303) (v:=285500) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29503856640=1279434064 :=
  positive_midpoint (a:=29496483840) (b:=29503856640) (c:=29511106560) (lo:=1279127970) (mid:=1279434064) (hi:=1279734943) (u:=306094) (v:=300879) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29525360640=1280326431 :=
  positive_midpoint (a:=29511106560) (b:=29525360640) (c:=29539614720) (lo:=1279734943) (mid:=1280326431) (hi:=1280917802) (u:=591488) (v:=591371) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29518291010=1280033107 :=
  positive_midpoint (a:=29511106560) (b:=29518291010) (c:=29525360640) (lo:=1279734943) (mid:=1280033107) (hi:=1280326431) (u:=298164) (v:=293324) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29532610560=1280627529 :=
  positive_midpoint (a:=29525360640) (b:=29532610560) (c:=29539614720) (lo:=1280326431) (mid:=1280627529) (hi:=1280917802) (u:=301098) (v:=290273) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29573898240=1282338956 :=
  positive_midpoint (a:=29539614720) (b:=29573898240) (c:=29602652160) (lo:=1280917802) (mid:=1282338956) (hi:=1283531513) (u:=1421154) (v:=1192557) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29560627200=1281788567 :=
  positive_midpoint (a:=29539614720) (b:=29560627200) (c:=29573898240) (lo:=1280917802) (mid:=1281788567) (hi:=1282338956) (u:=870765) (v:=550389) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29553745920=1281503353 :=
  positive_midpoint (a:=29539614720) (b:=29553745920) (c:=29560627200) (lo:=1280917802) (mid:=1281503353) (hi:=1281788567) (u:=585551) (v:=285214) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29546864640=1281218088 :=
  positive_midpoint (a:=29539614720) (b:=29546864640) (c:=29553745920) (lo:=1280917802) (mid:=1281218088) (hi:=1281503353) (u:=300286) (v:=285265) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29567385600=1282068856 :=
  positive_midpoint (a:=29560627200) (b:=29567385600) (c:=29573898240) (lo:=1281788567) (mid:=1282068856) (hi:=1282338956) (u:=280289) (v:=270100) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29588766720=1282955608 :=
  positive_midpoint (a:=29573898240) (b:=29588766720) (c:=29602652160) (lo:=1282338956) (mid:=1282955608) (hi:=1283531513) (u:=616652) (v:=575905) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29581639680=1282660166 :=
  positive_midpoint (a:=29573898240) (b:=29581639680) (c:=29588766720) (lo:=1282338956) (mid:=1282660166) (hi:=1282955608) (u:=321210) (v:=295442) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29595770880=1283245971 :=
  positive_midpoint (a:=29588766720) (b:=29595770880) (c:=29602652160) (lo:=1282955608) (mid:=1283245971) (hi:=1283531513) (u:=290363) (v:=285542) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29666549760=1286180448 :=
  positive_midpoint (a:=29602652160) (b:=29666549760) (c:=29723320320) (lo:=1283531513) (mid:=1286180448) (hi:=1288534671) (u:=2648935) (v:=2354223) b3456_4032 b4032_4551 (c3456 h0 h1) (c4551 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29638287360=1285008212 :=
  positive_midpoint (a:=29602652160) (b:=29638287360) (c:=29666549760) (lo:=1283531513) (mid:=1285008212) (hi:=1286180448) (u:=1476699) (v:=1172236) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29624033280=1284417340 :=
  positive_midpoint (a:=29602652160) (b:=29624033280) (c:=29638287360) (lo:=1283531513) (mid:=1284417340) (hi:=1285008212) (u:=885827) (v:=590872) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29616906240=1284121633 :=
  positive_midpoint (a:=29602652160) (b:=29616906240) (c:=29624033280) (lo:=1283531513) (mid:=1284121633) (hi:=1284417340) (u:=590120) (v:=295707) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29609902080=1283831624 :=
  positive_midpoint (a:=29602652160) (b:=29609902080) (c:=29616906240) (lo:=1283531513) (mid:=1283831624) (hi:=1284121633) (u:=300111) (v:=290009) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29630914560=1284702356 :=
  positive_midpoint (a:=29624033280) (b:=29630914560) (c:=29638287360) (lo:=1284417340) (mid:=1284702356) (hi:=1285008212) (u:=285016) (v:=305856) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29652172800=1285584120 :=
  positive_midpoint (a:=29638287360) (b:=29652172800) (c:=29666549760) (lo:=1285008212) (mid:=1285584120) (hi:=1286180448) (u:=575908) (v:=596328) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29645168640=1285293542 :=
  positive_midpoint (a:=29638287360) (b:=29645168640) (c:=29652172800) (lo:=1285008212) (mid:=1285293542) (hi:=1285584120) (u:=285330) (v:=290578) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29659299840=1285880003 :=
  positive_midpoint (a:=29652172800) (b:=29659299840) (c:=29666549760) (lo:=1285584120) (mid:=1285880003) (hi:=1286180448) (u:=295883) (v:=300445) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29701693440=1287638066 :=
  positive_midpoint (a:=29666549760) (b:=29701693440) (c:=29723320320) (lo:=1286180448) (mid:=1287638066) (hi:=1288534671) (u:=1457618) (v:=896605) b4032_4352 b4352_4551 (c4032 h0 h1) (c4551 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29687808000=1287062582 :=
  positive_midpoint (a:=29666549760) (b:=29687808000) (c:=29701693440) (lo:=1286180448) (mid:=1287062582) (hi:=1287638066) (u:=882134) (v:=575484) b4032_4224 b4224_4352 (c4032 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29680803840=1286771831 :=
  positive_midpoint (a:=29666549760) (b:=29680803840) (c:=29687808000) (lo:=1286180448) (mid:=1286771831) (hi:=1287062582) (u:=591383) (v:=290751) b4032_4160 b4160_4224 (c4032 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29673676800=1286476084 :=
  positive_midpoint (a:=29666549760) (b:=29673676800) (c:=29680803840) (lo:=1286180448) (mid:=1286476084) (hi:=1286771831) (u:=295636) (v:=295747) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29694566400=1287342686 :=
  positive_midpoint (a:=29687808000) (b:=29694566400) (c:=29701693440) (lo:=1287062582) (mid:=1287342686) (hi:=1287638066) (u:=280104) (v:=295380) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29715333120=1288203365 :=
  positive_midpoint (a:=29701693440) (b:=29715333120) (c:=29723320320) (lo:=1287638066) (mid:=1288203365) (hi:=1288534671) (u:=565299) (v:=331306) b4352_4480 b4480_4551 (c4352 h0 h1) (c4551 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29708697600=1287928308 :=
  positive_midpoint (a:=29701693440) (b:=29708697600) (c:=29715333120) (lo:=1287638066) (mid:=1287928308) (hi:=1288203365) (u:=290242) (v:=275057) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29722583040=1288503930 :=
  positive_midpoint (a:=29715333120) (b:=29722583040) (c:=29723320320) (lo:=1288203365) (mid:=1288503930) (hi:=1288534671) (u:=300565) (v:=30741) b4480_4544 b4544_4551 (c4480 h0 h1) (c4551 h0 h1) (by decide) (by decide)
end ConfirmedCensus29220003840To29723320320
