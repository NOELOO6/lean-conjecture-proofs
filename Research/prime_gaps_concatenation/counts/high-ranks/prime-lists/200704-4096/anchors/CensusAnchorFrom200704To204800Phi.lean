import CensusAnchorFrom200704To204800Check0
import CensusAnchorFrom200704To204800Check1
import CensusAnchorFrom200704To204800Check2
import CensusAnchorFrom200704To204800Check3
import CensusAnchorFrom200704To204800Check4
import CensusAnchorFrom200704To204800Check5
import CensusAnchorFrom200704To204800Check6
import CensusAnchorFrom200704To204800Check7
import CensusAnchorFrom200704To204800Check8
import CensusAnchorFrom200704To204800Check9
import CensusAnchorFrom200704To204800Check10
import CensusAnchorFrom200704To204800Check11
import CensusAnchorFrom200704To204800Check12
import CensusAnchorFrom200704To204800Check13
import CensusAnchorFrom200704To204800Check14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom200704To204800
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
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1248_1376 : (i : ℕ) → (1248 ≤ i) → (i < 1376) → test i=true := check_join b1248_1312 b1312_1376
theorem b1152_1376 : (i : ℕ) → (1152 ≤ i) → (i < 1376) → test i=true := check_join b1152_1248 b1248_1376
theorem b928_1376 : (i : ℕ) → (928 ≤ i) → (i < 1376) → test i=true := check_join b928_1152 b1152_1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1472_1600 : (i : ℕ) → (1472 ≤ i) → (i < 1600) → test i=true := check_join b1472_1536 b1536_1600
theorem b1376_1600 : (i : ℕ) → (1376 ≤ i) → (i < 1600) → test i=true := check_join b1376_1472 b1472_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1600_1728 : (i : ℕ) → (1600 ≤ i) → (i < 1728) → test i=true := check_join b1600_1664 b1664_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1728_1856 : (i : ℕ) → (1728 ≤ i) → (i < 1856) → test i=true := check_join b1728_1792 b1792_1856
theorem b1600_1856 : (i : ℕ) → (1600 ≤ i) → (i < 1856) → test i=true := check_join b1600_1728 b1728_1856
theorem b1376_1856 : (i : ℕ) → (1376 ≤ i) → (i < 1856) → test i=true := check_join b1376_1600 b1600_1856
theorem b928_1856 : (i : ℕ) → (928 ≤ i) → (i < 1856) → test i=true := check_join b928_1376 b1376_1856
theorem b0_1856 : (i : ℕ) → (0 ≤ i) → (i < 1856) → test i=true := check_join b0_928 b928_1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1856_1952 : (i : ℕ) → (1856 ≤ i) → (i < 1952) → test i=true := check_join b1856 b1888_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1952_2080 : (i : ℕ) → (1952 ≤ i) → (i < 2080) → test i=true := check_join b1952_2016 b2016_2080
theorem b1856_2080 : (i : ℕ) → (1856 ≤ i) → (i < 2080) → test i=true := check_join b1856_1952 b1952_2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2176_2304 : (i : ℕ) → (2176 ≤ i) → (i < 2304) → test i=true := check_join b2176_2240 b2240_2304
theorem b2080_2304 : (i : ℕ) → (2080 ≤ i) → (i < 2304) → test i=true := check_join b2080_2176 b2176_2304
theorem b1856_2304 : (i : ℕ) → (1856 ≤ i) → (i < 2304) → test i=true := check_join b1856_2080 b2080_2304
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2304_2400 : (i : ℕ) → (2304 ≤ i) → (i < 2400) → test i=true := check_join b2304 b2336_2400
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2400_2528 : (i : ℕ) → (2400 ≤ i) → (i < 2528) → test i=true := check_join b2400_2464 b2464_2528
theorem b2304_2528 : (i : ℕ) → (2304 ≤ i) → (i < 2528) → test i=true := check_join b2304_2400 b2400_2528
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2528_2656 : (i : ℕ) → (2528 ≤ i) → (i < 2656) → test i=true := check_join b2528_2592 b2592_2656
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2656_2784 : (i : ℕ) → (2656 ≤ i) → (i < 2784) → test i=true := check_join b2656_2720 b2720_2784
theorem b2528_2784 : (i : ℕ) → (2528 ≤ i) → (i < 2784) → test i=true := check_join b2528_2656 b2656_2784
theorem b2304_2784 : (i : ℕ) → (2304 ≤ i) → (i < 2784) → test i=true := check_join b2304_2528 b2528_2784
theorem b1856_2784 : (i : ℕ) → (1856 ≤ i) → (i < 2784) → test i=true := check_join b1856_2304 b2304_2784
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2784_2880 : (i : ℕ) → (2784 ≤ i) → (i < 2880) → test i=true := check_join b2784 b2816_2880
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2880_3008 : (i : ℕ) → (2880 ≤ i) → (i < 3008) → test i=true := check_join b2880_2944 b2944_3008
theorem b2784_3008 : (i : ℕ) → (2784 ≤ i) → (i < 3008) → test i=true := check_join b2784_2880 b2880_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3008_3136 : (i : ℕ) → (3008 ≤ i) → (i < 3136) → test i=true := check_join b3008_3072 b3072_3136
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3136_3264 : (i : ℕ) → (3136 ≤ i) → (i < 3264) → test i=true := check_join b3136_3200 b3200_3264
theorem b3008_3264 : (i : ℕ) → (3008 ≤ i) → (i < 3264) → test i=true := check_join b3008_3136 b3136_3264
theorem b2784_3264 : (i : ℕ) → (2784 ≤ i) → (i < 3264) → test i=true := check_join b2784_3008 b3008_3264
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3264_3360 : (i : ℕ) → (3264 ≤ i) → (i < 3360) → test i=true := check_join b3264 b3296_3360
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3360_3488 : (i : ℕ) → (3360 ≤ i) → (i < 3488) → test i=true := check_join b3360_3424 b3424_3488
theorem b3264_3488 : (i : ℕ) → (3264 ≤ i) → (i < 3488) → test i=true := check_join b3264_3360 b3360_3488
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3488_3616 : (i : ℕ) → (3488 ≤ i) → (i < 3616) → test i=true := check_join b3488_3552 b3552_3616
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3680_3716 : (i : ℕ) → (3680 ≤ i) → (i < 3716) → test i=true := check_join b3680 b3712
theorem b3616_3716 : (i : ℕ) → (3616 ≤ i) → (i < 3716) → test i=true := check_join b3616_3680 b3680_3716
theorem b3488_3716 : (i : ℕ) → (3488 ≤ i) → (i < 3716) → test i=true := check_join b3488_3616 b3616_3716
theorem b3264_3716 : (i : ℕ) → (3264 ≤ i) → (i < 3716) → test i=true := check_join b3264_3488 b3488_3716
theorem b2784_3716 : (i : ℕ) → (2784 ≤ i) → (i < 3716) → test i=true := check_join b2784_3264 b3264_3716
theorem b1856_3716 : (i : ℕ) → (1856 ≤ i) → (i < 3716) → test i=true := check_join b1856_2784 b2784_3716
theorem b0_3716 : (i : ℕ) → (0 ≤ i) → (i < 3716) → test i=true := check_join b0_1856 b1856_3716
theorem sound (i : ℕ) (h : i<3716) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3716 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom200704To204800
#print axioms FiroozCount.CensusAnchorFrom200704To204800.sound
