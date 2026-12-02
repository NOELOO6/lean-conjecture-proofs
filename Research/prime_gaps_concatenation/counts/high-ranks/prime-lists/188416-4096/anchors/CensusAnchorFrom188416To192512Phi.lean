import CensusAnchorFrom188416To192512Check0
import CensusAnchorFrom188416To192512Check1
import CensusAnchorFrom188416To192512Check2
import CensusAnchorFrom188416To192512Check3
import CensusAnchorFrom188416To192512Check4
import CensusAnchorFrom188416To192512Check5
import CensusAnchorFrom188416To192512Check6
import CensusAnchorFrom188416To192512Check7
import CensusAnchorFrom188416To192512Check8
import CensusAnchorFrom188416To192512Check9
import CensusAnchorFrom188416To192512Check10
import CensusAnchorFrom188416To192512Check11
import CensusAnchorFrom188416To192512Check12
import CensusAnchorFrom188416To192512Check13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom188416To192512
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
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b864_1056 : (i : ℕ) → (864 ≤ i) → (i < 1056) → test i=true := check_join b864_960 b960_1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1056_1280 : (i : ℕ) → (1056 ≤ i) → (i < 1280) → test i=true := check_join b1056_1152 b1152_1280
theorem b864_1280 : (i : ℕ) → (864 ≤ i) → (i < 1280) → test i=true := check_join b864_1056 b1056_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1376_1504 : (i : ℕ) → (1376 ≤ i) → (i < 1504) → test i=true := check_join b1376_1440 b1440_1504
theorem b1280_1504 : (i : ℕ) → (1280 ≤ i) → (i < 1504) → test i=true := check_join b1280_1376 b1376_1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1600_1728 : (i : ℕ) → (1600 ≤ i) → (i < 1728) → test i=true := check_join b1600_1664 b1664_1728
theorem b1504_1728 : (i : ℕ) → (1504 ≤ i) → (i < 1728) → test i=true := check_join b1504_1600 b1600_1728
theorem b1280_1728 : (i : ℕ) → (1280 ≤ i) → (i < 1728) → test i=true := check_join b1280_1504 b1504_1728
theorem b864_1728 : (i : ℕ) → (864 ≤ i) → (i < 1728) → test i=true := check_join b864_1280 b1280_1728
theorem b0_1728 : (i : ℕ) → (0 ≤ i) → (i < 1728) → test i=true := check_join b0_864 b864_1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1728_1920 : (i : ℕ) → (1728 ≤ i) → (i < 1920) → test i=true := check_join b1728_1824 b1824_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2016_2144 : (i : ℕ) → (2016 ≤ i) → (i < 2144) → test i=true := check_join b2016_2080 b2080_2144
theorem b1920_2144 : (i : ℕ) → (1920 ≤ i) → (i < 2144) → test i=true := check_join b1920_2016 b2016_2144
theorem b1728_2144 : (i : ℕ) → (1728 ≤ i) → (i < 2144) → test i=true := check_join b1728_1920 b1920_2144
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2144_2240 : (i : ℕ) → (2144 ≤ i) → (i < 2240) → test i=true := check_join b2144 b2176_2240
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2240_2368 : (i : ℕ) → (2240 ≤ i) → (i < 2368) → test i=true := check_join b2240_2304 b2304_2368
theorem b2144_2368 : (i : ℕ) → (2144 ≤ i) → (i < 2368) → test i=true := check_join b2144_2240 b2240_2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2368_2464 : (i : ℕ) → (2368 ≤ i) → (i < 2464) → test i=true := check_join b2368 b2400_2464
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2464_2592 : (i : ℕ) → (2464 ≤ i) → (i < 2592) → test i=true := check_join b2464_2528 b2528_2592
theorem b2368_2592 : (i : ℕ) → (2368 ≤ i) → (i < 2592) → test i=true := check_join b2368_2464 b2464_2592
theorem b2144_2592 : (i : ℕ) → (2144 ≤ i) → (i < 2592) → test i=true := check_join b2144_2368 b2368_2592
theorem b1728_2592 : (i : ℕ) → (1728 ≤ i) → (i < 2592) → test i=true := check_join b1728_2144 b2144_2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2592_2784 : (i : ℕ) → (2592 ≤ i) → (i < 2784) → test i=true := check_join b2592_2688 b2688_2784
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2784_2880 : (i : ℕ) → (2784 ≤ i) → (i < 2880) → test i=true := check_join b2784 b2816_2880
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2880_3008 : (i : ℕ) → (2880 ≤ i) → (i < 3008) → test i=true := check_join b2880_2944 b2944_3008
theorem b2784_3008 : (i : ℕ) → (2784 ≤ i) → (i < 3008) → test i=true := check_join b2784_2880 b2880_3008
theorem b2592_3008 : (i : ℕ) → (2592 ≤ i) → (i < 3008) → test i=true := check_join b2592_2784 b2784_3008
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3008_3104 : (i : ℕ) → (3008 ≤ i) → (i < 3104) → test i=true := check_join b3008 b3040_3104
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3104_3232 : (i : ℕ) → (3104 ≤ i) → (i < 3232) → test i=true := check_join b3104_3168 b3168_3232
theorem b3008_3232 : (i : ℕ) → (3008 ≤ i) → (i < 3232) → test i=true := check_join b3008_3104 b3104_3232
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3232_3328 : (i : ℕ) → (3232 ≤ i) → (i < 3328) → test i=true := check_join b3232 b3264_3328
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3392_3448 : (i : ℕ) → (3392 ≤ i) → (i < 3448) → test i=true := check_join b3392 b3424
theorem b3328_3448 : (i : ℕ) → (3328 ≤ i) → (i < 3448) → test i=true := check_join b3328_3392 b3392_3448
theorem b3232_3448 : (i : ℕ) → (3232 ≤ i) → (i < 3448) → test i=true := check_join b3232_3328 b3328_3448
theorem b3008_3448 : (i : ℕ) → (3008 ≤ i) → (i < 3448) → test i=true := check_join b3008_3232 b3232_3448
theorem b2592_3448 : (i : ℕ) → (2592 ≤ i) → (i < 3448) → test i=true := check_join b2592_3008 b3008_3448
theorem b1728_3448 : (i : ℕ) → (1728 ≤ i) → (i < 3448) → test i=true := check_join b1728_2592 b2592_3448
theorem b0_3448 : (i : ℕ) → (0 ≤ i) → (i < 3448) → test i=true := check_join b0_1728 b1728_3448
theorem sound (i : ℕ) (h : i<3448) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3448 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom188416To192512
#print axioms FiroozCount.CensusAnchorFrom188416To192512.sound
