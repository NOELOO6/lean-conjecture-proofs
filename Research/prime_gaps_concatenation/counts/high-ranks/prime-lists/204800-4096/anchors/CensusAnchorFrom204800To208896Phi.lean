import CensusAnchorFrom204800To208896Check0
import CensusAnchorFrom204800To208896Check1
import CensusAnchorFrom204800To208896Check2
import CensusAnchorFrom204800To208896Check3
import CensusAnchorFrom204800To208896Check4
import CensusAnchorFrom204800To208896Check5
import CensusAnchorFrom204800To208896Check6
import CensusAnchorFrom204800To208896Check7
import CensusAnchorFrom204800To208896Check8
import CensusAnchorFrom204800To208896Check9
import CensusAnchorFrom204800To208896Check10
import CensusAnchorFrom204800To208896Check11
import CensusAnchorFrom204800To208896Check12
import CensusAnchorFrom204800To208896Check13
import CensusAnchorFrom204800To208896Check14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom204800To208896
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
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b800_928 : (i : ℕ) → (800 ≤ i) → (i < 928) → test i=true := check_join b800_864 b864_928
theorem b672_928 : (i : ℕ) → (672 ≤ i) → (i < 928) → test i=true := check_join b672_800 b800_928
theorem b448_928 : (i : ℕ) → (448 ≤ i) → (i < 928) → test i=true := check_join b448_672 b672_928
theorem b0_928 : (i : ℕ) → (0 ≤ i) → (i < 928) → test i=true := check_join b0_448 b448_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1024_1152 : (i : ℕ) → (1024 ≤ i) → (i < 1152) → test i=true := check_join b1024_1088 b1088_1152
theorem b928_1152 : (i : ℕ) → (928 ≤ i) → (i < 1152) → test i=true := check_join b928_1024 b1024_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1280_1408 : (i : ℕ) → (1280 ≤ i) → (i < 1408) → test i=true := check_join b1280_1344 b1344_1408
theorem b1152_1408 : (i : ℕ) → (1152 ≤ i) → (i < 1408) → test i=true := check_join b1152_1280 b1280_1408
theorem b928_1408 : (i : ℕ) → (928 ≤ i) → (i < 1408) → test i=true := check_join b928_1152 b1152_1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1504_1632 : (i : ℕ) → (1504 ≤ i) → (i < 1632) → test i=true := check_join b1504_1568 b1568_1632
theorem b1408_1632 : (i : ℕ) → (1408 ≤ i) → (i < 1632) → test i=true := check_join b1408_1504 b1504_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1632_1760 : (i : ℕ) → (1632 ≤ i) → (i < 1760) → test i=true := check_join b1632_1696 b1696_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1760_1888 : (i : ℕ) → (1760 ≤ i) → (i < 1888) → test i=true := check_join b1760_1824 b1824_1888
theorem b1632_1888 : (i : ℕ) → (1632 ≤ i) → (i < 1888) → test i=true := check_join b1632_1760 b1760_1888
theorem b1408_1888 : (i : ℕ) → (1408 ≤ i) → (i < 1888) → test i=true := check_join b1408_1632 b1632_1888
theorem b928_1888 : (i : ℕ) → (928 ≤ i) → (i < 1888) → test i=true := check_join b928_1408 b1408_1888
theorem b0_1888 : (i : ℕ) → (0 ≤ i) → (i < 1888) → test i=true := check_join b0_928 b928_1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b1984_2112 : (i : ℕ) → (1984 ≤ i) → (i < 2112) → test i=true := check_join b1984_2048 b2048_2112
theorem b1888_2112 : (i : ℕ) → (1888 ≤ i) → (i < 2112) → test i=true := check_join b1888_1984 b1984_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2112_2240 : (i : ℕ) → (2112 ≤ i) → (i < 2240) → test i=true := check_join b2112_2176 b2176_2240
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2240_2368 : (i : ℕ) → (2240 ≤ i) → (i < 2368) → test i=true := check_join b2240_2304 b2304_2368
theorem b2112_2368 : (i : ℕ) → (2112 ≤ i) → (i < 2368) → test i=true := check_join b2112_2240 b2240_2368
theorem b1888_2368 : (i : ℕ) → (1888 ≤ i) → (i < 2368) → test i=true := check_join b1888_2112 b2112_2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2368_2464 : (i : ℕ) → (2368 ≤ i) → (i < 2464) → test i=true := check_join b2368 b2400_2464
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2464_2592 : (i : ℕ) → (2464 ≤ i) → (i < 2592) → test i=true := check_join b2464_2528 b2528_2592
theorem b2368_2592 : (i : ℕ) → (2368 ≤ i) → (i < 2592) → test i=true := check_join b2368_2464 b2464_2592
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2592_2720 : (i : ℕ) → (2592 ≤ i) → (i < 2720) → test i=true := check_join b2592_2656 b2656_2720
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2720_2848 : (i : ℕ) → (2720 ≤ i) → (i < 2848) → test i=true := check_join b2720_2784 b2784_2848
theorem b2592_2848 : (i : ℕ) → (2592 ≤ i) → (i < 2848) → test i=true := check_join b2592_2720 b2720_2848
theorem b2368_2848 : (i : ℕ) → (2368 ≤ i) → (i < 2848) → test i=true := check_join b2368_2592 b2592_2848
theorem b1888_2848 : (i : ℕ) → (1888 ≤ i) → (i < 2848) → test i=true := check_join b1888_2368 b2368_2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b2944_3072 : (i : ℕ) → (2944 ≤ i) → (i < 3072) → test i=true := check_join b2944_3008 b3008_3072
theorem b2848_3072 : (i : ℕ) → (2848 ≤ i) → (i < 3072) → test i=true := check_join b2848_2944 b2944_3072
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3072_3200 : (i : ℕ) → (3072 ≤ i) → (i < 3200) → test i=true := check_join b3072_3136 b3136_3200
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3200_3328 : (i : ℕ) → (3200 ≤ i) → (i < 3328) → test i=true := check_join b3200_3264 b3264_3328
theorem b3072_3328 : (i : ℕ) → (3072 ≤ i) → (i < 3328) → test i=true := check_join b3072_3200 b3200_3328
theorem b2848_3328 : (i : ℕ) → (2848 ≤ i) → (i < 3328) → test i=true := check_join b2848_3072 b3072_3328
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3328_3424 : (i : ℕ) → (3328 ≤ i) → (i < 3424) → test i=true := check_join b3328 b3360_3424
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3424_3552 : (i : ℕ) → (3424 ≤ i) → (i < 3552) → test i=true := check_join b3424_3488 b3488_3552
theorem b3328_3552 : (i : ℕ) → (3328 ≤ i) → (i < 3552) → test i=true := check_join b3328_3424 b3424_3552
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3552_3680 : (i : ℕ) → (3552 ≤ i) → (i < 3680) → test i=true := check_join b3552_3616 b3616_3680
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3744_3807 : (i : ℕ) → (3744 ≤ i) → (i < 3807) → test i=true := check_join b3744 b3776
theorem b3680_3807 : (i : ℕ) → (3680 ≤ i) → (i < 3807) → test i=true := check_join b3680_3744 b3744_3807
theorem b3552_3807 : (i : ℕ) → (3552 ≤ i) → (i < 3807) → test i=true := check_join b3552_3680 b3680_3807
theorem b3328_3807 : (i : ℕ) → (3328 ≤ i) → (i < 3807) → test i=true := check_join b3328_3552 b3552_3807
theorem b2848_3807 : (i : ℕ) → (2848 ≤ i) → (i < 3807) → test i=true := check_join b2848_3328 b3328_3807
theorem b1888_3807 : (i : ℕ) → (1888 ≤ i) → (i < 3807) → test i=true := check_join b1888_2848 b2848_3807
theorem b0_3807 : (i : ℕ) → (0 ≤ i) → (i < 3807) → test i=true := check_join b0_1888 b1888_3807
theorem sound (i : ℕ) (h : i<3807) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3807 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom204800To208896
#print axioms FiroozCount.CensusAnchorFrom204800To208896.sound
