import CensusAnchorFrom180224To184320Check0
import CensusAnchorFrom180224To184320Check1
import CensusAnchorFrom180224To184320Check2
import CensusAnchorFrom180224To184320Check3
import CensusAnchorFrom180224To184320Check4
import CensusAnchorFrom180224To184320Check5
import CensusAnchorFrom180224To184320Check6
import CensusAnchorFrom180224To184320Check7
import CensusAnchorFrom180224To184320Check8
import CensusAnchorFrom180224To184320Check9
import CensusAnchorFrom180224To184320Check10
import CensusAnchorFrom180224To184320Check11
import CensusAnchorFrom180224To184320Check12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom180224To184320
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b96_192 : (i : ℕ) → (96 ≤ i) → (i < 192) → test i=true := check_join b96 b128_192
theorem b0_192 : (i : ℕ) → (0 ≤ i) → (i < 192) → test i=true := check_join b0_96 b96_192
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b288_384 : (i : ℕ) → (288 ≤ i) → (i < 384) → test i=true := check_join b288 b320_384
theorem b192_384 : (i : ℕ) → (192 ≤ i) → (i < 384) → test i=true := check_join b192_288 b288_384
theorem b0_384 : (i : ℕ) → (0 ≤ i) → (i < 384) → test i=true := check_join b0_192 b192_384
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b384_480 : (i : ℕ) → (384 ≤ i) → (i < 480) → test i=true := check_join b384 b416_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b384_576 : (i : ℕ) → (384 ≤ i) → (i < 576) → test i=true := check_join b384_480 b480_576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b576_672 : (i : ℕ) → (576 ≤ i) → (i < 672) → test i=true := check_join b576 b608_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b576_800 : (i : ℕ) → (576 ≤ i) → (i < 800) → test i=true := check_join b576_672 b672_800
theorem b384_800 : (i : ℕ) → (384 ≤ i) → (i < 800) → test i=true := check_join b384_576 b576_800
theorem b0_800 : (i : ℕ) → (0 ≤ i) → (i < 800) → test i=true := check_join b0_384 b384_800
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b800_896 : (i : ℕ) → (800 ≤ i) → (i < 896) → test i=true := check_join b800 b832_896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b800_992 : (i : ℕ) → (800 ≤ i) → (i < 992) → test i=true := check_join b800_896 b896_992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1088_1216 : (i : ℕ) → (1088 ≤ i) → (i < 1216) → test i=true := check_join b1088_1152 b1152_1216
theorem b992_1216 : (i : ℕ) → (992 ≤ i) → (i < 1216) → test i=true := check_join b992_1088 b1088_1216
theorem b800_1216 : (i : ℕ) → (800 ≤ i) → (i < 1216) → test i=true := check_join b800_992 b992_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1216_1408 : (i : ℕ) → (1216 ≤ i) → (i < 1408) → test i=true := check_join b1216_1312 b1312_1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1504_1632 : (i : ℕ) → (1504 ≤ i) → (i < 1632) → test i=true := check_join b1504_1568 b1568_1632
theorem b1408_1632 : (i : ℕ) → (1408 ≤ i) → (i < 1632) → test i=true := check_join b1408_1504 b1504_1632
theorem b1216_1632 : (i : ℕ) → (1216 ≤ i) → (i < 1632) → test i=true := check_join b1216_1408 b1408_1632
theorem b800_1632 : (i : ℕ) → (800 ≤ i) → (i < 1632) → test i=true := check_join b800_1216 b1216_1632
theorem b0_1632 : (i : ℕ) → (0 ≤ i) → (i < 1632) → test i=true := check_join b0_800 b800_1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1632_1728 : (i : ℕ) → (1632 ≤ i) → (i < 1728) → test i=true := check_join b1632 b1664_1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1632_1824 : (i : ℕ) → (1632 ≤ i) → (i < 1824) → test i=true := check_join b1632_1728 b1728_1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1824_2016 : (i : ℕ) → (1824 ≤ i) → (i < 2016) → test i=true := check_join b1824_1920 b1920_2016
theorem b1632_2016 : (i : ℕ) → (1632 ≤ i) → (i < 2016) → test i=true := check_join b1632_1824 b1824_2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2112_2208 : (i : ℕ) → (2112 ≤ i) → (i < 2208) → test i=true := check_join b2112 b2144_2208
theorem b2016_2208 : (i : ℕ) → (2016 ≤ i) → (i < 2208) → test i=true := check_join b2016_2112 b2112_2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2208_2304 : (i : ℕ) → (2208 ≤ i) → (i < 2304) → test i=true := check_join b2208 b2240_2304
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2304_2432 : (i : ℕ) → (2304 ≤ i) → (i < 2432) → test i=true := check_join b2304_2368 b2368_2432
theorem b2208_2432 : (i : ℕ) → (2208 ≤ i) → (i < 2432) → test i=true := check_join b2208_2304 b2304_2432
theorem b2016_2432 : (i : ℕ) → (2016 ≤ i) → (i < 2432) → test i=true := check_join b2016_2208 b2208_2432
theorem b1632_2432 : (i : ℕ) → (1632 ≤ i) → (i < 2432) → test i=true := check_join b1632_2016 b2016_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2528_2624 : (i : ℕ) → (2528 ≤ i) → (i < 2624) → test i=true := check_join b2528 b2560_2624
theorem b2432_2624 : (i : ℕ) → (2432 ≤ i) → (i < 2624) → test i=true := check_join b2432_2528 b2528_2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2624_2720 : (i : ℕ) → (2624 ≤ i) → (i < 2720) → test i=true := check_join b2624 b2656_2720
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2720_2848 : (i : ℕ) → (2720 ≤ i) → (i < 2848) → test i=true := check_join b2720_2784 b2784_2848
theorem b2624_2848 : (i : ℕ) → (2624 ≤ i) → (i < 2848) → test i=true := check_join b2624_2720 b2720_2848
theorem b2432_2848 : (i : ℕ) → (2432 ≤ i) → (i < 2848) → test i=true := check_join b2432_2624 b2624_2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2976_3040 : (i : ℕ) → (2976 ≤ i) → (i < 3040) → test i=true := check_join b2976 b3008
theorem b2944_3040 : (i : ℕ) → (2944 ≤ i) → (i < 3040) → test i=true := check_join b2944 b2976_3040
theorem b2848_3040 : (i : ℕ) → (2848 ≤ i) → (i < 3040) → test i=true := check_join b2848_2944 b2944_3040
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3040_3136 : (i : ℕ) → (3040 ≤ i) → (i < 3136) → test i=true := check_join b3040 b3072_3136
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3200_3255 : (i : ℕ) → (3200 ≤ i) → (i < 3255) → test i=true := check_join b3200 b3232
theorem b3136_3255 : (i : ℕ) → (3136 ≤ i) → (i < 3255) → test i=true := check_join b3136_3200 b3200_3255
theorem b3040_3255 : (i : ℕ) → (3040 ≤ i) → (i < 3255) → test i=true := check_join b3040_3136 b3136_3255
theorem b2848_3255 : (i : ℕ) → (2848 ≤ i) → (i < 3255) → test i=true := check_join b2848_3040 b3040_3255
theorem b2432_3255 : (i : ℕ) → (2432 ≤ i) → (i < 3255) → test i=true := check_join b2432_2848 b2848_3255
theorem b1632_3255 : (i : ℕ) → (1632 ≤ i) → (i < 3255) → test i=true := check_join b1632_2432 b2432_3255
theorem b0_3255 : (i : ℕ) → (0 ≤ i) → (i < 3255) → test i=true := check_join b0_1632 b1632_3255
theorem sound (i : ℕ) (h : i<3255) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3255 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom180224To184320
#print axioms FiroozCount.CensusAnchorFrom180224To184320.sound
