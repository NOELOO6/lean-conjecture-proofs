import CensusAnchorFrom192512To196608Check0
import CensusAnchorFrom192512To196608Check1
import CensusAnchorFrom192512To196608Check2
import CensusAnchorFrom192512To196608Check3
import CensusAnchorFrom192512To196608Check4
import CensusAnchorFrom192512To196608Check5
import CensusAnchorFrom192512To196608Check6
import CensusAnchorFrom192512To196608Check7
import CensusAnchorFrom192512To196608Check8
import CensusAnchorFrom192512To196608Check9
import CensusAnchorFrom192512To196608Check10
import CensusAnchorFrom192512To196608Check11
import CensusAnchorFrom192512To196608Check12
import CensusAnchorFrom192512To196608Check13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom192512To196608
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b96_192 : (i : ℕ) → (96 ≤ i) → (i < 192) → test i=true := check_join b96 b128_192
theorem b0_192 : (i : ℕ) → (0 ≤ i) → (i < 192) → test i=true := check_join b0_96 b96_192
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b288_416 : (i : ℕ) → (288 ≤ i) → (i < 416) → test i=true := check_join b288_352 b352_416
theorem b192_416 : (i : ℕ) → (192 ≤ i) → (i < 416) → test i=true := check_join b192_288 b288_416
theorem b0_416 : (i : ℕ) → (0 ≤ i) → (i < 416) → test i=true := check_join b0_192 b192_416
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b416_512 : (i : ℕ) → (416 ≤ i) → (i < 512) → test i=true := check_join b416 b448_512
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b512_640 : (i : ℕ) → (512 ≤ i) → (i < 640) → test i=true := check_join b512_576 b576_640
theorem b416_640 : (i : ℕ) → (416 ≤ i) → (i < 640) → test i=true := check_join b416_512 b512_640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b640_736 : (i : ℕ) → (640 ≤ i) → (i < 736) → test i=true := check_join b640 b672_736
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b736_864 : (i : ℕ) → (736 ≤ i) → (i < 864) → test i=true := check_join b736_800 b800_864
theorem b640_864 : (i : ℕ) → (640 ≤ i) → (i < 864) → test i=true := check_join b640_736 b736_864
theorem b416_864 : (i : ℕ) → (416 ≤ i) → (i < 864) → test i=true := check_join b416_640 b640_864
theorem b0_864 : (i : ℕ) → (0 ≤ i) → (i < 864) → test i=true := check_join b0_416 b416_864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b960_1088 : (i : ℕ) → (960 ≤ i) → (i < 1088) → test i=true := check_join b960_1024 b1024_1088
theorem b864_1088 : (i : ℕ) → (864 ≤ i) → (i < 1088) → test i=true := check_join b864_960 b960_1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1088_1312 : (i : ℕ) → (1088 ≤ i) → (i < 1312) → test i=true := check_join b1088_1184 b1184_1312
theorem b864_1312 : (i : ℕ) → (864 ≤ i) → (i < 1312) → test i=true := check_join b864_1088 b1088_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1408_1536 : (i : ℕ) → (1408 ≤ i) → (i < 1536) → test i=true := check_join b1408_1472 b1472_1536
theorem b1312_1536 : (i : ℕ) → (1312 ≤ i) → (i < 1536) → test i=true := check_join b1312_1408 b1408_1536
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1632_1760 : (i : ℕ) → (1632 ≤ i) → (i < 1760) → test i=true := check_join b1632_1696 b1696_1760
theorem b1536_1760 : (i : ℕ) → (1536 ≤ i) → (i < 1760) → test i=true := check_join b1536_1632 b1632_1760
theorem b1312_1760 : (i : ℕ) → (1312 ≤ i) → (i < 1760) → test i=true := check_join b1312_1536 b1536_1760
theorem b864_1760 : (i : ℕ) → (864 ≤ i) → (i < 1760) → test i=true := check_join b864_1312 b1312_1760
theorem b0_1760 : (i : ℕ) → (0 ≤ i) → (i < 1760) → test i=true := check_join b0_864 b864_1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1760_1856 : (i : ℕ) → (1760 ≤ i) → (i < 1856) → test i=true := check_join b1760 b1792_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1856_1984 : (i : ℕ) → (1856 ≤ i) → (i < 1984) → test i=true := check_join b1856_1920 b1920_1984
theorem b1760_1984 : (i : ℕ) → (1760 ≤ i) → (i < 1984) → test i=true := check_join b1760_1856 b1856_1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2080_2208 : (i : ℕ) → (2080 ≤ i) → (i < 2208) → test i=true := check_join b2080_2144 b2144_2208
theorem b1984_2208 : (i : ℕ) → (1984 ≤ i) → (i < 2208) → test i=true := check_join b1984_2080 b2080_2208
theorem b1760_2208 : (i : ℕ) → (1760 ≤ i) → (i < 2208) → test i=true := check_join b1760_1984 b1984_2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2208_2304 : (i : ℕ) → (2208 ≤ i) → (i < 2304) → test i=true := check_join b2208 b2240_2304
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2304_2432 : (i : ℕ) → (2304 ≤ i) → (i < 2432) → test i=true := check_join b2304_2368 b2368_2432
theorem b2208_2432 : (i : ℕ) → (2208 ≤ i) → (i < 2432) → test i=true := check_join b2208_2304 b2304_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2528_2656 : (i : ℕ) → (2528 ≤ i) → (i < 2656) → test i=true := check_join b2528_2592 b2592_2656
theorem b2432_2656 : (i : ℕ) → (2432 ≤ i) → (i < 2656) → test i=true := check_join b2432_2528 b2528_2656
theorem b2208_2656 : (i : ℕ) → (2208 ≤ i) → (i < 2656) → test i=true := check_join b2208_2432 b2432_2656
theorem b1760_2656 : (i : ℕ) → (1760 ≤ i) → (i < 2656) → test i=true := check_join b1760_2208 b2208_2656
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2656_2752 : (i : ℕ) → (2656 ≤ i) → (i < 2752) → test i=true := check_join b2656 b2688_2752
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2752_2880 : (i : ℕ) → (2752 ≤ i) → (i < 2880) → test i=true := check_join b2752_2816 b2816_2880
theorem b2656_2880 : (i : ℕ) → (2656 ≤ i) → (i < 2880) → test i=true := check_join b2656_2752 b2752_2880
theorem b2912_2976 : (i : ℕ) → (2912 ≤ i) → (i < 2976) → test i=true := check_join b2912 b2944
theorem b2880_2976 : (i : ℕ) → (2880 ≤ i) → (i < 2976) → test i=true := check_join b2880 b2912_2976
theorem b2976_3040 : (i : ℕ) → (2976 ≤ i) → (i < 3040) → test i=true := check_join b2976 b3008
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b2976_3104 : (i : ℕ) → (2976 ≤ i) → (i < 3104) → test i=true := check_join b2976_3040 b3040_3104
theorem b2880_3104 : (i : ℕ) → (2880 ≤ i) → (i < 3104) → test i=true := check_join b2880_2976 b2976_3104
theorem b2656_3104 : (i : ℕ) → (2656 ≤ i) → (i < 3104) → test i=true := check_join b2656_2880 b2880_3104
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3104_3200 : (i : ℕ) → (3104 ≤ i) → (i < 3200) → test i=true := check_join b3104 b3136_3200
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3200_3328 : (i : ℕ) → (3200 ≤ i) → (i < 3328) → test i=true := check_join b3200_3264 b3264_3328
theorem b3104_3328 : (i : ℕ) → (3104 ≤ i) → (i < 3328) → test i=true := check_join b3104_3200 b3200_3328
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3328_3424 : (i : ℕ) → (3328 ≤ i) → (i < 3424) → test i=true := check_join b3328 b3360_3424
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3488_3532 : (i : ℕ) → (3488 ≤ i) → (i < 3532) → test i=true := check_join b3488 b3520
theorem b3424_3532 : (i : ℕ) → (3424 ≤ i) → (i < 3532) → test i=true := check_join b3424_3488 b3488_3532
theorem b3328_3532 : (i : ℕ) → (3328 ≤ i) → (i < 3532) → test i=true := check_join b3328_3424 b3424_3532
theorem b3104_3532 : (i : ℕ) → (3104 ≤ i) → (i < 3532) → test i=true := check_join b3104_3328 b3328_3532
theorem b2656_3532 : (i : ℕ) → (2656 ≤ i) → (i < 3532) → test i=true := check_join b2656_3104 b3104_3532
theorem b1760_3532 : (i : ℕ) → (1760 ≤ i) → (i < 3532) → test i=true := check_join b1760_2656 b2656_3532
theorem b0_3532 : (i : ℕ) → (0 ≤ i) → (i < 3532) → test i=true := check_join b0_1760 b1760_3532
theorem sound (i : ℕ) (h : i<3532) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3532 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom192512To196608
#print axioms FiroozCount.CensusAnchorFrom192512To196608.sound
