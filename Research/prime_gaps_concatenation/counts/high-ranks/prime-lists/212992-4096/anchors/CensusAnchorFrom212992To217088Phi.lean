import CensusAnchorFrom212992To217088Check0
import CensusAnchorFrom212992To217088Check1
import CensusAnchorFrom212992To217088Check2
import CensusAnchorFrom212992To217088Check3
import CensusAnchorFrom212992To217088Check4
import CensusAnchorFrom212992To217088Check5
import CensusAnchorFrom212992To217088Check6
import CensusAnchorFrom212992To217088Check7
import CensusAnchorFrom212992To217088Check8
import CensusAnchorFrom212992To217088Check9
import CensusAnchorFrom212992To217088Check10
import CensusAnchorFrom212992To217088Check11
import CensusAnchorFrom212992To217088Check12
import CensusAnchorFrom212992To217088Check13
import CensusAnchorFrom212992To217088Check14
import CensusAnchorFrom212992To217088Check15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom212992To217088
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b96_224 : (i : ℕ) → (96 ≤ i) → (i < 224) → test i=true := check_join b96_160 b160_224
theorem b0_224 : (i : ℕ) → (0 ≤ i) → (i < 224) → test i=true := check_join b0_96 b96_224
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b224_352 : (i : ℕ) → (224 ≤ i) → (i < 352) → test i=true := check_join b224_288 b288_352
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b352_480 : (i : ℕ) → (352 ≤ i) → (i < 480) → test i=true := check_join b352_416 b416_480
theorem b224_480 : (i : ℕ) → (224 ≤ i) → (i < 480) → test i=true := check_join b224_352 b352_480
theorem b0_480 : (i : ℕ) → (0 ≤ i) → (i < 480) → test i=true := check_join b0_224 b224_480
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b480_608 : (i : ℕ) → (480 ≤ i) → (i < 608) → test i=true := check_join b480_544 b544_608
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b608_736 : (i : ℕ) → (608 ≤ i) → (i < 736) → test i=true := check_join b608_672 b672_736
theorem b480_736 : (i : ℕ) → (480 ≤ i) → (i < 736) → test i=true := check_join b480_608 b608_736
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b736_864 : (i : ℕ) → (736 ≤ i) → (i < 864) → test i=true := check_join b736_800 b800_864
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b864_992 : (i : ℕ) → (864 ≤ i) → (i < 992) → test i=true := check_join b864_928 b928_992
theorem b736_992 : (i : ℕ) → (736 ≤ i) → (i < 992) → test i=true := check_join b736_864 b864_992
theorem b480_992 : (i : ℕ) → (480 ≤ i) → (i < 992) → test i=true := check_join b480_736 b736_992
theorem b0_992 : (i : ℕ) → (0 ≤ i) → (i < 992) → test i=true := check_join b0_480 b480_992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1088_1216 : (i : ℕ) → (1088 ≤ i) → (i < 1216) → test i=true := check_join b1088_1152 b1152_1216
theorem b992_1216 : (i : ℕ) → (992 ≤ i) → (i < 1216) → test i=true := check_join b992_1088 b1088_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1344_1472 : (i : ℕ) → (1344 ≤ i) → (i < 1472) → test i=true := check_join b1344_1408 b1408_1472
theorem b1216_1472 : (i : ℕ) → (1216 ≤ i) → (i < 1472) → test i=true := check_join b1216_1344 b1344_1472
theorem b992_1472 : (i : ℕ) → (992 ≤ i) → (i < 1472) → test i=true := check_join b992_1216 b1216_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1472_1600 : (i : ℕ) → (1472 ≤ i) → (i < 1600) → test i=true := check_join b1472_1536 b1536_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1600_1728 : (i : ℕ) → (1600 ≤ i) → (i < 1728) → test i=true := check_join b1600_1664 b1664_1728
theorem b1472_1728 : (i : ℕ) → (1472 ≤ i) → (i < 1728) → test i=true := check_join b1472_1600 b1600_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1728_1856 : (i : ℕ) → (1728 ≤ i) → (i < 1856) → test i=true := check_join b1728_1792 b1792_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1856_1984 : (i : ℕ) → (1856 ≤ i) → (i < 1984) → test i=true := check_join b1856_1920 b1920_1984
theorem b1728_1984 : (i : ℕ) → (1728 ≤ i) → (i < 1984) → test i=true := check_join b1728_1856 b1856_1984
theorem b1472_1984 : (i : ℕ) → (1472 ≤ i) → (i < 1984) → test i=true := check_join b1472_1728 b1728_1984
theorem b992_1984 : (i : ℕ) → (992 ≤ i) → (i < 1984) → test i=true := check_join b992_1472 b1472_1984
theorem b0_1984 : (i : ℕ) → (0 ≤ i) → (i < 1984) → test i=true := check_join b0_992 b992_1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2080_2208 : (i : ℕ) → (2080 ≤ i) → (i < 2208) → test i=true := check_join b2080_2144 b2144_2208
theorem b1984_2208 : (i : ℕ) → (1984 ≤ i) → (i < 2208) → test i=true := check_join b1984_2080 b2080_2208
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2208_2336 : (i : ℕ) → (2208 ≤ i) → (i < 2336) → test i=true := check_join b2208_2272 b2272_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2336_2464 : (i : ℕ) → (2336 ≤ i) → (i < 2464) → test i=true := check_join b2336_2400 b2400_2464
theorem b2208_2464 : (i : ℕ) → (2208 ≤ i) → (i < 2464) → test i=true := check_join b2208_2336 b2336_2464
theorem b1984_2464 : (i : ℕ) → (1984 ≤ i) → (i < 2464) → test i=true := check_join b1984_2208 b2208_2464
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2464_2592 : (i : ℕ) → (2464 ≤ i) → (i < 2592) → test i=true := check_join b2464_2528 b2528_2592
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2592_2720 : (i : ℕ) → (2592 ≤ i) → (i < 2720) → test i=true := check_join b2592_2656 b2656_2720
theorem b2464_2720 : (i : ℕ) → (2464 ≤ i) → (i < 2720) → test i=true := check_join b2464_2592 b2592_2720
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2720_2848 : (i : ℕ) → (2720 ≤ i) → (i < 2848) → test i=true := check_join b2720_2784 b2784_2848
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2912_2976 : (i : ℕ) → (2912 ≤ i) → (i < 2976) → test i=true := check_join b2912 b2944
theorem b2848_2976 : (i : ℕ) → (2848 ≤ i) → (i < 2976) → test i=true := check_join b2848_2912 b2912_2976
theorem b2720_2976 : (i : ℕ) → (2720 ≤ i) → (i < 2976) → test i=true := check_join b2720_2848 b2848_2976
theorem b2464_2976 : (i : ℕ) → (2464 ≤ i) → (i < 2976) → test i=true := check_join b2464_2720 b2720_2976
theorem b1984_2976 : (i : ℕ) → (1984 ≤ i) → (i < 2976) → test i=true := check_join b1984_2464 b2464_2976
theorem b2976_3040 : (i : ℕ) → (2976 ≤ i) → (i < 3040) → test i=true := check_join b2976 b3008
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b2976_3104 : (i : ℕ) → (2976 ≤ i) → (i < 3104) → test i=true := check_join b2976_3040 b3040_3104
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3104_3232 : (i : ℕ) → (3104 ≤ i) → (i < 3232) → test i=true := check_join b3104_3168 b3168_3232
theorem b2976_3232 : (i : ℕ) → (2976 ≤ i) → (i < 3232) → test i=true := check_join b2976_3104 b3104_3232
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3232_3360 : (i : ℕ) → (3232 ≤ i) → (i < 3360) → test i=true := check_join b3232_3296 b3296_3360
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3360_3488 : (i : ℕ) → (3360 ≤ i) → (i < 3488) → test i=true := check_join b3360_3424 b3424_3488
theorem b3232_3488 : (i : ℕ) → (3232 ≤ i) → (i < 3488) → test i=true := check_join b3232_3360 b3360_3488
theorem b2976_3488 : (i : ℕ) → (2976 ≤ i) → (i < 3488) → test i=true := check_join b2976_3232 b3232_3488
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3488_3616 : (i : ℕ) → (3488 ≤ i) → (i < 3616) → test i=true := check_join b3488_3552 b3552_3616
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3616_3744 : (i : ℕ) → (3616 ≤ i) → (i < 3744) → test i=true := check_join b3616_3680 b3680_3744
theorem b3488_3744 : (i : ℕ) → (3488 ≤ i) → (i < 3744) → test i=true := check_join b3488_3616 b3616_3744
theorem b3744_3808 : (i : ℕ) → (3744 ≤ i) → (i < 3808) → test i=true := check_join b3744 b3776
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3744_3872 : (i : ℕ) → (3744 ≤ i) → (i < 3872) → test i=true := check_join b3744_3808 b3808_3872
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3936_3994 : (i : ℕ) → (3936 ≤ i) → (i < 3994) → test i=true := check_join b3936 b3968
theorem b3872_3994 : (i : ℕ) → (3872 ≤ i) → (i < 3994) → test i=true := check_join b3872_3936 b3936_3994
theorem b3744_3994 : (i : ℕ) → (3744 ≤ i) → (i < 3994) → test i=true := check_join b3744_3872 b3872_3994
theorem b3488_3994 : (i : ℕ) → (3488 ≤ i) → (i < 3994) → test i=true := check_join b3488_3744 b3744_3994
theorem b2976_3994 : (i : ℕ) → (2976 ≤ i) → (i < 3994) → test i=true := check_join b2976_3488 b3488_3994
theorem b1984_3994 : (i : ℕ) → (1984 ≤ i) → (i < 3994) → test i=true := check_join b1984_2976 b2976_3994
theorem b0_3994 : (i : ℕ) → (0 ≤ i) → (i < 3994) → test i=true := check_join b0_1984 b1984_3994
theorem sound (i : ℕ) (h : i<3994) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3994 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom212992To217088
#print axioms FiroozCount.CensusAnchorFrom212992To217088.sound
