import CensusAnchorFrom237568To241664Check0
import CensusAnchorFrom237568To241664Check1
import CensusAnchorFrom237568To241664Check2
import CensusAnchorFrom237568To241664Check3
import CensusAnchorFrom237568To241664Check4
import CensusAnchorFrom237568To241664Check5
import CensusAnchorFrom237568To241664Check6
import CensusAnchorFrom237568To241664Check7
import CensusAnchorFrom237568To241664Check8
import CensusAnchorFrom237568To241664Check9
import CensusAnchorFrom237568To241664Check10
import CensusAnchorFrom237568To241664Check11
import CensusAnchorFrom237568To241664Check12
import CensusAnchorFrom237568To241664Check13
import CensusAnchorFrom237568To241664Check14
import CensusAnchorFrom237568To241664Check15
import CensusAnchorFrom237568To241664Check16
import CensusAnchorFrom237568To241664Check17
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom237568To241664
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b64_128 : (i : ℕ) → (64 ≤ i) → (i < 128) → test i=true := check_join b64 b96
theorem b0_128 : (i : ℕ) → (0 ≤ i) → (i < 128) → test i=true := check_join b0_64 b64_128
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b128_288 : (i : ℕ) → (128 ≤ i) → (i < 288) → test i=true := check_join b128_192 b192_288
theorem b0_288 : (i : ℕ) → (0 ≤ i) → (i < 288) → test i=true := check_join b0_128 b128_288
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b288_416 : (i : ℕ) → (288 ≤ i) → (i < 416) → test i=true := check_join b288_352 b352_416
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b416_576 : (i : ℕ) → (416 ≤ i) → (i < 576) → test i=true := check_join b416_480 b480_576
theorem b288_576 : (i : ℕ) → (288 ≤ i) → (i < 576) → test i=true := check_join b288_416 b416_576
theorem b0_576 : (i : ℕ) → (0 ≤ i) → (i < 576) → test i=true := check_join b0_288 b288_576
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b576_704 : (i : ℕ) → (576 ≤ i) → (i < 704) → test i=true := check_join b576_640 b640_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b768_864 : (i : ℕ) → (768 ≤ i) → (i < 864) → test i=true := check_join b768 b800_864
theorem b704_864 : (i : ℕ) → (704 ≤ i) → (i < 864) → test i=true := check_join b704_768 b768_864
theorem b576_864 : (i : ℕ) → (576 ≤ i) → (i < 864) → test i=true := check_join b576_704 b704_864
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b864_992 : (i : ℕ) → (864 ≤ i) → (i < 992) → test i=true := check_join b864_928 b928_992
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b992_1152 : (i : ℕ) → (992 ≤ i) → (i < 1152) → test i=true := check_join b992_1056 b1056_1152
theorem b864_1152 : (i : ℕ) → (864 ≤ i) → (i < 1152) → test i=true := check_join b864_992 b992_1152
theorem b576_1152 : (i : ℕ) → (576 ≤ i) → (i < 1152) → test i=true := check_join b576_864 b864_1152
theorem b0_1152 : (i : ℕ) → (0 ≤ i) → (i < 1152) → test i=true := check_join b0_576 b576_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1280_1440 : (i : ℕ) → (1280 ≤ i) → (i < 1440) → test i=true := check_join b1280_1344 b1344_1440
theorem b1152_1440 : (i : ℕ) → (1152 ≤ i) → (i < 1440) → test i=true := check_join b1152_1280 b1280_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1632_1728 : (i : ℕ) → (1632 ≤ i) → (i < 1728) → test i=true := check_join b1632 b1664_1728
theorem b1568_1728 : (i : ℕ) → (1568 ≤ i) → (i < 1728) → test i=true := check_join b1568_1632 b1632_1728
theorem b1440_1728 : (i : ℕ) → (1440 ≤ i) → (i < 1728) → test i=true := check_join b1440_1568 b1568_1728
theorem b1152_1728 : (i : ℕ) → (1152 ≤ i) → (i < 1728) → test i=true := check_join b1152_1440 b1440_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1728_1856 : (i : ℕ) → (1728 ≤ i) → (i < 1856) → test i=true := check_join b1728_1792 b1792_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1856_2016 : (i : ℕ) → (1856 ≤ i) → (i < 2016) → test i=true := check_join b1856_1920 b1920_2016
theorem b1728_2016 : (i : ℕ) → (1728 ≤ i) → (i < 2016) → test i=true := check_join b1728_1856 b1856_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2016_2144 : (i : ℕ) → (2016 ≤ i) → (i < 2144) → test i=true := check_join b2016_2080 b2080_2144
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2208_2304 : (i : ℕ) → (2208 ≤ i) → (i < 2304) → test i=true := check_join b2208 b2240_2304
theorem b2144_2304 : (i : ℕ) → (2144 ≤ i) → (i < 2304) → test i=true := check_join b2144_2208 b2208_2304
theorem b2016_2304 : (i : ℕ) → (2016 ≤ i) → (i < 2304) → test i=true := check_join b2016_2144 b2144_2304
theorem b1728_2304 : (i : ℕ) → (1728 ≤ i) → (i < 2304) → test i=true := check_join b1728_2016 b2016_2304
theorem b1152_2304 : (i : ℕ) → (1152 ≤ i) → (i < 2304) → test i=true := check_join b1152_1728 b1728_2304
theorem b0_2304 : (i : ℕ) → (0 ≤ i) → (i < 2304) → test i=true := check_join b0_1152 b1152_2304
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2304_2432 : (i : ℕ) → (2304 ≤ i) → (i < 2432) → test i=true := check_join b2304_2368 b2368_2432
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2432_2592 : (i : ℕ) → (2432 ≤ i) → (i < 2592) → test i=true := check_join b2432_2496 b2496_2592
theorem b2304_2592 : (i : ℕ) → (2304 ≤ i) → (i < 2592) → test i=true := check_join b2304_2432 b2432_2592
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2592_2720 : (i : ℕ) → (2592 ≤ i) → (i < 2720) → test i=true := check_join b2592_2656 b2656_2720
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2784_2880 : (i : ℕ) → (2784 ≤ i) → (i < 2880) → test i=true := check_join b2784 b2816_2880
theorem b2720_2880 : (i : ℕ) → (2720 ≤ i) → (i < 2880) → test i=true := check_join b2720_2784 b2784_2880
theorem b2592_2880 : (i : ℕ) → (2592 ≤ i) → (i < 2880) → test i=true := check_join b2592_2720 b2720_2880
theorem b2304_2880 : (i : ℕ) → (2304 ≤ i) → (i < 2880) → test i=true := check_join b2304_2592 b2592_2880
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2880_3008 : (i : ℕ) → (2880 ≤ i) → (i < 3008) → test i=true := check_join b2880_2944 b2944_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3072_3168 : (i : ℕ) → (3072 ≤ i) → (i < 3168) → test i=true := check_join b3072 b3104_3168
theorem b3008_3168 : (i : ℕ) → (3008 ≤ i) → (i < 3168) → test i=true := check_join b3008_3072 b3072_3168
theorem b2880_3168 : (i : ℕ) → (2880 ≤ i) → (i < 3168) → test i=true := check_join b2880_3008 b3008_3168
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3168_3296 : (i : ℕ) → (3168 ≤ i) → (i < 3296) → test i=true := check_join b3168_3232 b3232_3296
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3360_3456 : (i : ℕ) → (3360 ≤ i) → (i < 3456) → test i=true := check_join b3360 b3392_3456
theorem b3296_3456 : (i : ℕ) → (3296 ≤ i) → (i < 3456) → test i=true := check_join b3296_3360 b3360_3456
theorem b3168_3456 : (i : ℕ) → (3168 ≤ i) → (i < 3456) → test i=true := check_join b3168_3296 b3296_3456
theorem b2880_3456 : (i : ℕ) → (2880 ≤ i) → (i < 3456) → test i=true := check_join b2880_3168 b3168_3456
theorem b2304_3456 : (i : ℕ) → (2304 ≤ i) → (i < 3456) → test i=true := check_join b2304_2880 b2880_3456
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3456_3584 : (i : ℕ) → (3456 ≤ i) → (i < 3584) → test i=true := check_join b3456_3520 b3520_3584
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3648_3744 : (i : ℕ) → (3648 ≤ i) → (i < 3744) → test i=true := check_join b3648 b3680_3744
theorem b3584_3744 : (i : ℕ) → (3584 ≤ i) → (i < 3744) → test i=true := check_join b3584_3648 b3648_3744
theorem b3456_3744 : (i : ℕ) → (3456 ≤ i) → (i < 3744) → test i=true := check_join b3456_3584 b3584_3744
theorem b3744_3808 : (i : ℕ) → (3744 ≤ i) → (i < 3808) → test i=true := check_join b3744 b3776
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3744_3872 : (i : ℕ) → (3744 ≤ i) → (i < 3872) → test i=true := check_join b3744_3808 b3808_3872
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b3936_4032 : (i : ℕ) → (3936 ≤ i) → (i < 4032) → test i=true := check_join b3936 b3968_4032
theorem b3872_4032 : (i : ℕ) → (3872 ≤ i) → (i < 4032) → test i=true := check_join b3872_3936 b3936_4032
theorem b3744_4032 : (i : ℕ) → (3744 ≤ i) → (i < 4032) → test i=true := check_join b3744_3872 b3872_4032
theorem b3456_4032 : (i : ℕ) → (3456 ≤ i) → (i < 4032) → test i=true := check_join b3456_3744 b3744_4032
theorem b4032_4096 : (i : ℕ) → (4032 ≤ i) → (i < 4096) → test i=true := check_join b4032 b4064
theorem b4096_4160 : (i : ℕ) → (4096 ≤ i) → (i < 4160) → test i=true := check_join b4096 b4128
theorem b4032_4160 : (i : ℕ) → (4032 ≤ i) → (i < 4160) → test i=true := check_join b4032_4096 b4096_4160
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4224_4320 : (i : ℕ) → (4224 ≤ i) → (i < 4320) → test i=true := check_join b4224 b4256_4320
theorem b4160_4320 : (i : ℕ) → (4160 ≤ i) → (i < 4320) → test i=true := check_join b4160_4224 b4224_4320
theorem b4032_4320 : (i : ℕ) → (4032 ≤ i) → (i < 4320) → test i=true := check_join b4032_4160 b4160_4320
theorem b4320_4384 : (i : ℕ) → (4320 ≤ i) → (i < 4384) → test i=true := check_join b4320 b4352
theorem b4384_4448 : (i : ℕ) → (4384 ≤ i) → (i < 4448) → test i=true := check_join b4384 b4416
theorem b4320_4448 : (i : ℕ) → (4320 ≤ i) → (i < 4448) → test i=true := check_join b4320_4384 b4384_4448
theorem b4448_4512 : (i : ℕ) → (4448 ≤ i) → (i < 4512) → test i=true := check_join b4448 b4480
theorem b4544_4585 : (i : ℕ) → (4544 ≤ i) → (i < 4585) → test i=true := check_join b4544 b4576
theorem b4512_4585 : (i : ℕ) → (4512 ≤ i) → (i < 4585) → test i=true := check_join b4512 b4544_4585
theorem b4448_4585 : (i : ℕ) → (4448 ≤ i) → (i < 4585) → test i=true := check_join b4448_4512 b4512_4585
theorem b4320_4585 : (i : ℕ) → (4320 ≤ i) → (i < 4585) → test i=true := check_join b4320_4448 b4448_4585
theorem b4032_4585 : (i : ℕ) → (4032 ≤ i) → (i < 4585) → test i=true := check_join b4032_4320 b4320_4585
theorem b3456_4585 : (i : ℕ) → (3456 ≤ i) → (i < 4585) → test i=true := check_join b3456_4032 b4032_4585
theorem b2304_4585 : (i : ℕ) → (2304 ≤ i) → (i < 4585) → test i=true := check_join b2304_3456 b3456_4585
theorem b0_4585 : (i : ℕ) → (0 ≤ i) → (i < 4585) → test i=true := check_join b0_2304 b2304_4585
theorem sound (i : ℕ) (h : i<4585) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4585 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom237568To241664
#print axioms FiroozCount.CensusAnchorFrom237568To241664.sound
