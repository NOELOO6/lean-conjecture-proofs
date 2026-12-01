import CoveredRanks15Check0
import CoveredRanks15Check1
import CoveredRanks15Check2
import CoveredRanks15Check3
import CoveredRanks15Check4
import CoveredRanks15Check5
import CoveredRanks15Check6
import CoveredRanks15Check7
import CoveredRanks15Check8
import CoveredRanks15Check9
import CoveredRanks15Check10
import CoveredRanks15Check11
import CoveredRanks15Check12
import CoveredRanks15Check13
import CoveredRanks15Check14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CoveredRanks15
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
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1568_1696 : (i : ℕ) → (1568 ≤ i) → (i < 1696) → test i=true := check_join b1568_1632 b1632_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1696_1824 : (i : ℕ) → (1696 ≤ i) → (i < 1824) → test i=true := check_join b1696_1760 b1760_1824
theorem b1568_1824 : (i : ℕ) → (1568 ≤ i) → (i < 1824) → test i=true := check_join b1568_1696 b1696_1824
theorem b1344_1824 : (i : ℕ) → (1344 ≤ i) → (i < 1824) → test i=true := check_join b1344_1568 b1568_1824
theorem b896_1824 : (i : ℕ) → (896 ≤ i) → (i < 1824) → test i=true := check_join b896_1344 b1344_1824
theorem b0_1824 : (i : ℕ) → (0 ≤ i) → (i < 1824) → test i=true := check_join b0_896 b896_1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1920_2048 : (i : ℕ) → (1920 ≤ i) → (i < 2048) → test i=true := check_join b1920_1984 b1984_2048
theorem b1824_2048 : (i : ℕ) → (1824 ≤ i) → (i < 2048) → test i=true := check_join b1824_1920 b1920_2048
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2048_2144 : (i : ℕ) → (2048 ≤ i) → (i < 2144) → test i=true := check_join b2048 b2080_2144
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2144_2272 : (i : ℕ) → (2144 ≤ i) → (i < 2272) → test i=true := check_join b2144_2208 b2208_2272
theorem b2048_2272 : (i : ℕ) → (2048 ≤ i) → (i < 2272) → test i=true := check_join b2048_2144 b2144_2272
theorem b1824_2272 : (i : ℕ) → (1824 ≤ i) → (i < 2272) → test i=true := check_join b1824_2048 b2048_2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2368_2496 : (i : ℕ) → (2368 ≤ i) → (i < 2496) → test i=true := check_join b2368_2432 b2432_2496
theorem b2272_2496 : (i : ℕ) → (2272 ≤ i) → (i < 2496) → test i=true := check_join b2272_2368 b2368_2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2592_2720 : (i : ℕ) → (2592 ≤ i) → (i < 2720) → test i=true := check_join b2592_2656 b2656_2720
theorem b2496_2720 : (i : ℕ) → (2496 ≤ i) → (i < 2720) → test i=true := check_join b2496_2592 b2592_2720
theorem b2272_2720 : (i : ℕ) → (2272 ≤ i) → (i < 2720) → test i=true := check_join b2272_2496 b2496_2720
theorem b1824_2720 : (i : ℕ) → (1824 ≤ i) → (i < 2720) → test i=true := check_join b1824_2272 b2272_2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2720_2816 : (i : ℕ) → (2720 ≤ i) → (i < 2816) → test i=true := check_join b2720 b2752_2816
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2816_2944 : (i : ℕ) → (2816 ≤ i) → (i < 2944) → test i=true := check_join b2816_2880 b2880_2944
theorem b2720_2944 : (i : ℕ) → (2720 ≤ i) → (i < 2944) → test i=true := check_join b2720_2816 b2816_2944
theorem b2976_3040 : (i : ℕ) → (2976 ≤ i) → (i < 3040) → test i=true := check_join b2976 b3008
theorem b2944_3040 : (i : ℕ) → (2944 ≤ i) → (i < 3040) → test i=true := check_join b2944 b2976_3040
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3040_3168 : (i : ℕ) → (3040 ≤ i) → (i < 3168) → test i=true := check_join b3040_3104 b3104_3168
theorem b2944_3168 : (i : ℕ) → (2944 ≤ i) → (i < 3168) → test i=true := check_join b2944_3040 b3040_3168
theorem b2720_3168 : (i : ℕ) → (2720 ≤ i) → (i < 3168) → test i=true := check_join b2720_2944 b2944_3168
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3168_3264 : (i : ℕ) → (3168 ≤ i) → (i < 3264) → test i=true := check_join b3168 b3200_3264
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3264_3392 : (i : ℕ) → (3264 ≤ i) → (i < 3392) → test i=true := check_join b3264_3328 b3328_3392
theorem b3168_3392 : (i : ℕ) → (3168 ≤ i) → (i < 3392) → test i=true := check_join b3168_3264 b3264_3392
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3392_3520 : (i : ℕ) → (3392 ≤ i) → (i < 3520) → test i=true := check_join b3392_3456 b3456_3520
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3584_3645 : (i : ℕ) → (3584 ≤ i) → (i < 3645) → test i=true := check_join b3584 b3616
theorem b3520_3645 : (i : ℕ) → (3520 ≤ i) → (i < 3645) → test i=true := check_join b3520_3584 b3584_3645
theorem b3392_3645 : (i : ℕ) → (3392 ≤ i) → (i < 3645) → test i=true := check_join b3392_3520 b3520_3645
theorem b3168_3645 : (i : ℕ) → (3168 ≤ i) → (i < 3645) → test i=true := check_join b3168_3392 b3392_3645
theorem b2720_3645 : (i : ℕ) → (2720 ≤ i) → (i < 3645) → test i=true := check_join b2720_3168 b3168_3645
theorem b1824_3645 : (i : ℕ) → (1824 ≤ i) → (i < 3645) → test i=true := check_join b1824_2720 b2720_3645
theorem b0_3645 : (i : ℕ) → (0 ≤ i) → (i < 3645) → test i=true := check_join b0_1824 b1824_3645
theorem sound (i : ℕ) (h : i<3645) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3645 j (Nat.zero_le _) hj) i h
end FiroozCount.CoveredRanks15
#print axioms FiroozCount.CoveredRanks15.sound
