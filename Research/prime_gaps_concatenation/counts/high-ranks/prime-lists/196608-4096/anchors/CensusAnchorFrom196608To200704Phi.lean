import CensusAnchorFrom196608To200704Check0
import CensusAnchorFrom196608To200704Check1
import CensusAnchorFrom196608To200704Check2
import CensusAnchorFrom196608To200704Check3
import CensusAnchorFrom196608To200704Check4
import CensusAnchorFrom196608To200704Check5
import CensusAnchorFrom196608To200704Check6
import CensusAnchorFrom196608To200704Check7
import CensusAnchorFrom196608To200704Check8
import CensusAnchorFrom196608To200704Check9
import CensusAnchorFrom196608To200704Check10
import CensusAnchorFrom196608To200704Check11
import CensusAnchorFrom196608To200704Check12
import CensusAnchorFrom196608To200704Check13
import CensusAnchorFrom196608To200704Check14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom196608To200704
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b96_224 : (i : ℕ) → (96 ≤ i) → (i < 224) → test i=true := check_join b96_160 b160_224
theorem b0_224 : (i : ℕ) → (0 ≤ i) → (i < 224) → test i=true := check_join b0_96 b96_224
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b224_320 : (i : ℕ) → (224 ≤ i) → (i < 320) → test i=true := check_join b224 b256_320
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b320_448 : (i : ℕ) → (320 ≤ i) → (i < 448) → test i=true := check_join b320_384 b384_448
theorem b224_448 : (i : ℕ) → (224 ≤ i) → (i < 448) → test i=true := check_join b224_320 b320_448
theorem b0_448 : (i : ℕ) → (0 ≤ i) → (i < 448) → test i=true := check_join b0_224 b224_448
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b544_672 : (i : ℕ) → (544 ≤ i) → (i < 672) → test i=true := check_join b544_608 b608_672
theorem b448_672 : (i : ℕ) → (448 ≤ i) → (i < 672) → test i=true := check_join b448_544 b544_672
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b672_768 : (i : ℕ) → (672 ≤ i) → (i < 768) → test i=true := check_join b672 b704_768
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b768_896 : (i : ℕ) → (768 ≤ i) → (i < 896) → test i=true := check_join b768_832 b832_896
theorem b672_896 : (i : ℕ) → (672 ≤ i) → (i < 896) → test i=true := check_join b672_768 b768_896
theorem b448_896 : (i : ℕ) → (448 ≤ i) → (i < 896) → test i=true := check_join b448_672 b672_896
theorem b0_896 : (i : ℕ) → (0 ≤ i) → (i < 896) → test i=true := check_join b0_448 b448_896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b992_1120 : (i : ℕ) → (992 ≤ i) → (i < 1120) → test i=true := check_join b992_1056 b1056_1120
theorem b896_1120 : (i : ℕ) → (896 ≤ i) → (i < 1120) → test i=true := check_join b896_992 b992_1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1120_1344 : (i : ℕ) → (1120 ≤ i) → (i < 1344) → test i=true := check_join b1120_1216 b1216_1344
theorem b896_1344 : (i : ℕ) → (896 ≤ i) → (i < 1344) → test i=true := check_join b896_1120 b1120_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1344_1568 : (i : ℕ) → (1344 ≤ i) → (i < 1568) → test i=true := check_join b1344_1440 b1440_1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1664_1792 : (i : ℕ) → (1664 ≤ i) → (i < 1792) → test i=true := check_join b1664_1728 b1728_1792
theorem b1568_1792 : (i : ℕ) → (1568 ≤ i) → (i < 1792) → test i=true := check_join b1568_1664 b1664_1792
theorem b1344_1792 : (i : ℕ) → (1344 ≤ i) → (i < 1792) → test i=true := check_join b1344_1568 b1568_1792
theorem b896_1792 : (i : ℕ) → (896 ≤ i) → (i < 1792) → test i=true := check_join b896_1344 b1344_1792
theorem b0_1792 : (i : ℕ) → (0 ≤ i) → (i < 1792) → test i=true := check_join b0_896 b896_1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1792_1888 : (i : ℕ) → (1792 ≤ i) → (i < 1888) → test i=true := check_join b1792 b1824_1888
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1888_2016 : (i : ℕ) → (1888 ≤ i) → (i < 2016) → test i=true := check_join b1888_1952 b1952_2016
theorem b1792_2016 : (i : ℕ) → (1792 ≤ i) → (i < 2016) → test i=true := check_join b1792_1888 b1888_2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2112_2240 : (i : ℕ) → (2112 ≤ i) → (i < 2240) → test i=true := check_join b2112_2176 b2176_2240
theorem b2016_2240 : (i : ℕ) → (2016 ≤ i) → (i < 2240) → test i=true := check_join b2016_2112 b2112_2240
theorem b1792_2240 : (i : ℕ) → (1792 ≤ i) → (i < 2240) → test i=true := check_join b1792_2016 b2016_2240
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2336_2464 : (i : ℕ) → (2336 ≤ i) → (i < 2464) → test i=true := check_join b2336_2400 b2400_2464
theorem b2240_2464 : (i : ℕ) → (2240 ≤ i) → (i < 2464) → test i=true := check_join b2240_2336 b2336_2464
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2464_2560 : (i : ℕ) → (2464 ≤ i) → (i < 2560) → test i=true := check_join b2464 b2496_2560
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2560_2688 : (i : ℕ) → (2560 ≤ i) → (i < 2688) → test i=true := check_join b2560_2624 b2624_2688
theorem b2464_2688 : (i : ℕ) → (2464 ≤ i) → (i < 2688) → test i=true := check_join b2464_2560 b2560_2688
theorem b2240_2688 : (i : ℕ) → (2240 ≤ i) → (i < 2688) → test i=true := check_join b2240_2464 b2464_2688
theorem b1792_2688 : (i : ℕ) → (1792 ≤ i) → (i < 2688) → test i=true := check_join b1792_2240 b2240_2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2784_2912 : (i : ℕ) → (2784 ≤ i) → (i < 2912) → test i=true := check_join b2784_2848 b2848_2912
theorem b2688_2912 : (i : ℕ) → (2688 ≤ i) → (i < 2912) → test i=true := check_join b2688_2784 b2784_2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3008_3136 : (i : ℕ) → (3008 ≤ i) → (i < 3136) → test i=true := check_join b3008_3072 b3072_3136
theorem b2912_3136 : (i : ℕ) → (2912 ≤ i) → (i < 3136) → test i=true := check_join b2912_3008 b3008_3136
theorem b2688_3136 : (i : ℕ) → (2688 ≤ i) → (i < 3136) → test i=true := check_join b2688_2912 b2912_3136
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3136_3232 : (i : ℕ) → (3136 ≤ i) → (i < 3232) → test i=true := check_join b3136 b3168_3232
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3232_3360 : (i : ℕ) → (3232 ≤ i) → (i < 3360) → test i=true := check_join b3232_3296 b3296_3360
theorem b3136_3360 : (i : ℕ) → (3136 ≤ i) → (i < 3360) → test i=true := check_join b3136_3232 b3232_3360
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3360_3488 : (i : ℕ) → (3360 ≤ i) → (i < 3488) → test i=true := check_join b3360_3424 b3424_3488
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3488_3616 : (i : ℕ) → (3488 ≤ i) → (i < 3616) → test i=true := check_join b3488_3552 b3552_3616
theorem b3360_3616 : (i : ℕ) → (3360 ≤ i) → (i < 3616) → test i=true := check_join b3360_3488 b3488_3616
theorem b3136_3616 : (i : ℕ) → (3136 ≤ i) → (i < 3616) → test i=true := check_join b3136_3360 b3360_3616
theorem b2688_3616 : (i : ℕ) → (2688 ≤ i) → (i < 3616) → test i=true := check_join b2688_3136 b3136_3616
theorem b1792_3616 : (i : ℕ) → (1792 ≤ i) → (i < 3616) → test i=true := check_join b1792_2688 b2688_3616
theorem b0_3616 : (i : ℕ) → (0 ≤ i) → (i < 3616) → test i=true := check_join b0_1792 b1792_3616
theorem sound (i : ℕ) (h : i<3616) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3616 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom196608To200704
#print axioms FiroozCount.CensusAnchorFrom196608To200704.sound
