import CensusAnchorFrom266240To270336Check0
import CensusAnchorFrom266240To270336Check1
import CensusAnchorFrom266240To270336Check2
import CensusAnchorFrom266240To270336Check3
import CensusAnchorFrom266240To270336Check4
import CensusAnchorFrom266240To270336Check5
import CensusAnchorFrom266240To270336Check6
import CensusAnchorFrom266240To270336Check7
import CensusAnchorFrom266240To270336Check8
import CensusAnchorFrom266240To270336Check9
import CensusAnchorFrom266240To270336Check10
import CensusAnchorFrom266240To270336Check11
import CensusAnchorFrom266240To270336Check12
import CensusAnchorFrom266240To270336Check13
import CensusAnchorFrom266240To270336Check14
import CensusAnchorFrom266240To270336Check15
import CensusAnchorFrom266240To270336Check16
import CensusAnchorFrom266240To270336Check17
import CensusAnchorFrom266240To270336Check18
import CensusAnchorFrom266240To270336Check19
import CensusAnchorFrom266240To270336Check20
import CensusAnchorFrom266240To270336Check21
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom266240To270336
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b64_160 : (i : ℕ) → (64 ≤ i) → (i < 160) → test i=true := check_join b64 b96_160
theorem b0_160 : (i : ℕ) → (0 ≤ i) → (i < 160) → test i=true := check_join b0_64 b64_160
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b224_320 : (i : ℕ) → (224 ≤ i) → (i < 320) → test i=true := check_join b224 b256_320
theorem b160_320 : (i : ℕ) → (160 ≤ i) → (i < 320) → test i=true := check_join b160_224 b224_320
theorem b0_320 : (i : ℕ) → (0 ≤ i) → (i < 320) → test i=true := check_join b0_160 b160_320
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b384_480 : (i : ℕ) → (384 ≤ i) → (i < 480) → test i=true := check_join b384 b416_480
theorem b320_480 : (i : ℕ) → (320 ≤ i) → (i < 480) → test i=true := check_join b320_384 b384_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b576_672 : (i : ℕ) → (576 ≤ i) → (i < 672) → test i=true := check_join b576 b608_672
theorem b480_672 : (i : ℕ) → (480 ≤ i) → (i < 672) → test i=true := check_join b480_576 b576_672
theorem b320_672 : (i : ℕ) → (320 ≤ i) → (i < 672) → test i=true := check_join b320_480 b480_672
theorem b0_672 : (i : ℕ) → (0 ≤ i) → (i < 672) → test i=true := check_join b0_320 b320_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b736_832 : (i : ℕ) → (736 ≤ i) → (i < 832) → test i=true := check_join b736 b768_832
theorem b672_832 : (i : ℕ) → (672 ≤ i) → (i < 832) → test i=true := check_join b672_736 b736_832
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b832_992 : (i : ℕ) → (832 ≤ i) → (i < 992) → test i=true := check_join b832_896 b896_992
theorem b672_992 : (i : ℕ) → (672 ≤ i) → (i < 992) → test i=true := check_join b672_832 b832_992
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b992_1152 : (i : ℕ) → (992 ≤ i) → (i < 1152) → test i=true := check_join b992_1056 b1056_1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1152_1344 : (i : ℕ) → (1152 ≤ i) → (i < 1344) → test i=true := check_join b1152_1248 b1248_1344
theorem b992_1344 : (i : ℕ) → (992 ≤ i) → (i < 1344) → test i=true := check_join b992_1152 b1152_1344
theorem b672_1344 : (i : ℕ) → (672 ≤ i) → (i < 1344) → test i=true := check_join b672_992 b992_1344
theorem b0_1344 : (i : ℕ) → (0 ≤ i) → (i < 1344) → test i=true := check_join b0_672 b672_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1344_1504 : (i : ℕ) → (1344 ≤ i) → (i < 1504) → test i=true := check_join b1344_1408 b1408_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1504_1664 : (i : ℕ) → (1504 ≤ i) → (i < 1664) → test i=true := check_join b1504_1568 b1568_1664
theorem b1344_1664 : (i : ℕ) → (1344 ≤ i) → (i < 1664) → test i=true := check_join b1344_1504 b1504_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1664_1824 : (i : ℕ) → (1664 ≤ i) → (i < 1824) → test i=true := check_join b1664_1728 b1728_1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1824_2016 : (i : ℕ) → (1824 ≤ i) → (i < 2016) → test i=true := check_join b1824_1920 b1920_2016
theorem b1664_2016 : (i : ℕ) → (1664 ≤ i) → (i < 2016) → test i=true := check_join b1664_1824 b1824_2016
theorem b1344_2016 : (i : ℕ) → (1344 ≤ i) → (i < 2016) → test i=true := check_join b1344_1664 b1664_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2016_2176 : (i : ℕ) → (2016 ≤ i) → (i < 2176) → test i=true := check_join b2016_2080 b2080_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2176_2336 : (i : ℕ) → (2176 ≤ i) → (i < 2336) → test i=true := check_join b2176_2240 b2240_2336
theorem b2016_2336 : (i : ℕ) → (2016 ≤ i) → (i < 2336) → test i=true := check_join b2016_2176 b2176_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2400_2496 : (i : ℕ) → (2400 ≤ i) → (i < 2496) → test i=true := check_join b2400 b2432_2496
theorem b2336_2496 : (i : ℕ) → (2336 ≤ i) → (i < 2496) → test i=true := check_join b2336_2400 b2400_2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2496_2688 : (i : ℕ) → (2496 ≤ i) → (i < 2688) → test i=true := check_join b2496_2592 b2592_2688
theorem b2336_2688 : (i : ℕ) → (2336 ≤ i) → (i < 2688) → test i=true := check_join b2336_2496 b2496_2688
theorem b2016_2688 : (i : ℕ) → (2016 ≤ i) → (i < 2688) → test i=true := check_join b2016_2336 b2336_2688
theorem b1344_2688 : (i : ℕ) → (1344 ≤ i) → (i < 2688) → test i=true := check_join b1344_2016 b2016_2688
theorem b0_2688 : (i : ℕ) → (0 ≤ i) → (i < 2688) → test i=true := check_join b0_1344 b1344_2688
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2752_2848 : (i : ℕ) → (2752 ≤ i) → (i < 2848) → test i=true := check_join b2752 b2784_2848
theorem b2688_2848 : (i : ℕ) → (2688 ≤ i) → (i < 2848) → test i=true := check_join b2688_2752 b2752_2848
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b2848_3008 : (i : ℕ) → (2848 ≤ i) → (i < 3008) → test i=true := check_join b2848_2912 b2912_3008
theorem b2688_3008 : (i : ℕ) → (2688 ≤ i) → (i < 3008) → test i=true := check_join b2688_2848 b2848_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3072_3168 : (i : ℕ) → (3072 ≤ i) → (i < 3168) → test i=true := check_join b3072 b3104_3168
theorem b3008_3168 : (i : ℕ) → (3008 ≤ i) → (i < 3168) → test i=true := check_join b3008_3072 b3072_3168
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3168_3264 : (i : ℕ) → (3168 ≤ i) → (i < 3264) → test i=true := check_join b3168 b3200_3264
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3264_3360 : (i : ℕ) → (3264 ≤ i) → (i < 3360) → test i=true := check_join b3264 b3296_3360
theorem b3168_3360 : (i : ℕ) → (3168 ≤ i) → (i < 3360) → test i=true := check_join b3168_3264 b3264_3360
theorem b3008_3360 : (i : ℕ) → (3008 ≤ i) → (i < 3360) → test i=true := check_join b3008_3168 b3168_3360
theorem b2688_3360 : (i : ℕ) → (2688 ≤ i) → (i < 3360) → test i=true := check_join b2688_3008 b3008_3360
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3424_3520 : (i : ℕ) → (3424 ≤ i) → (i < 3520) → test i=true := check_join b3424 b3456_3520
theorem b3360_3520 : (i : ℕ) → (3360 ≤ i) → (i < 3520) → test i=true := check_join b3360_3424 b3424_3520
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3584_3680 : (i : ℕ) → (3584 ≤ i) → (i < 3680) → test i=true := check_join b3584 b3616_3680
theorem b3520_3680 : (i : ℕ) → (3520 ≤ i) → (i < 3680) → test i=true := check_join b3520_3584 b3584_3680
theorem b3360_3680 : (i : ℕ) → (3360 ≤ i) → (i < 3680) → test i=true := check_join b3360_3520 b3520_3680
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3744_3840 : (i : ℕ) → (3744 ≤ i) → (i < 3840) → test i=true := check_join b3744 b3776_3840
theorem b3680_3840 : (i : ℕ) → (3680 ≤ i) → (i < 3840) → test i=true := check_join b3680_3744 b3744_3840
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3840_3936 : (i : ℕ) → (3840 ≤ i) → (i < 3936) → test i=true := check_join b3840 b3872_3936
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b3936_4032 : (i : ℕ) → (3936 ≤ i) → (i < 4032) → test i=true := check_join b3936 b3968_4032
theorem b3840_4032 : (i : ℕ) → (3840 ≤ i) → (i < 4032) → test i=true := check_join b3840_3936 b3936_4032
theorem b3680_4032 : (i : ℕ) → (3680 ≤ i) → (i < 4032) → test i=true := check_join b3680_3840 b3840_4032
theorem b3360_4032 : (i : ℕ) → (3360 ≤ i) → (i < 4032) → test i=true := check_join b3360_3680 b3680_4032
theorem b2688_4032 : (i : ℕ) → (2688 ≤ i) → (i < 4032) → test i=true := check_join b2688_3360 b3360_4032
theorem b4032_4096 : (i : ℕ) → (4032 ≤ i) → (i < 4096) → test i=true := check_join b4032 b4064
theorem b4128_4192 : (i : ℕ) → (4128 ≤ i) → (i < 4192) → test i=true := check_join b4128 b4160
theorem b4096_4192 : (i : ℕ) → (4096 ≤ i) → (i < 4192) → test i=true := check_join b4096 b4128_4192
theorem b4032_4192 : (i : ℕ) → (4032 ≤ i) → (i < 4192) → test i=true := check_join b4032_4096 b4096_4192
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4288_4352 : (i : ℕ) → (4288 ≤ i) → (i < 4352) → test i=true := check_join b4288 b4320
theorem b4256_4352 : (i : ℕ) → (4256 ≤ i) → (i < 4352) → test i=true := check_join b4256 b4288_4352
theorem b4192_4352 : (i : ℕ) → (4192 ≤ i) → (i < 4352) → test i=true := check_join b4192_4256 b4256_4352
theorem b4032_4352 : (i : ℕ) → (4032 ≤ i) → (i < 4352) → test i=true := check_join b4032_4192 b4192_4352
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4448_4512 : (i : ℕ) → (4448 ≤ i) → (i < 4512) → test i=true := check_join b4448 b4480
theorem b4416_4512 : (i : ℕ) → (4416 ≤ i) → (i < 4512) → test i=true := check_join b4416 b4448_4512
theorem b4352_4512 : (i : ℕ) → (4352 ≤ i) → (i < 4512) → test i=true := check_join b4352_4416 b4416_4512
theorem b4544_4608 : (i : ℕ) → (4544 ≤ i) → (i < 4608) → test i=true := check_join b4544 b4576
theorem b4512_4608 : (i : ℕ) → (4512 ≤ i) → (i < 4608) → test i=true := check_join b4512 b4544_4608
theorem b4640_4704 : (i : ℕ) → (4640 ≤ i) → (i < 4704) → test i=true := check_join b4640 b4672
theorem b4608_4704 : (i : ℕ) → (4608 ≤ i) → (i < 4704) → test i=true := check_join b4608 b4640_4704
theorem b4512_4704 : (i : ℕ) → (4512 ≤ i) → (i < 4704) → test i=true := check_join b4512_4608 b4608_4704
theorem b4352_4704 : (i : ℕ) → (4352 ≤ i) → (i < 4704) → test i=true := check_join b4352_4512 b4512_4704
theorem b4032_4704 : (i : ℕ) → (4032 ≤ i) → (i < 4704) → test i=true := check_join b4032_4352 b4352_4704
theorem b4704_4768 : (i : ℕ) → (4704 ≤ i) → (i < 4768) → test i=true := check_join b4704 b4736
theorem b4800_4864 : (i : ℕ) → (4800 ≤ i) → (i < 4864) → test i=true := check_join b4800 b4832
theorem b4768_4864 : (i : ℕ) → (4768 ≤ i) → (i < 4864) → test i=true := check_join b4768 b4800_4864
theorem b4704_4864 : (i : ℕ) → (4704 ≤ i) → (i < 4864) → test i=true := check_join b4704_4768 b4768_4864
theorem b4896_4960 : (i : ℕ) → (4896 ≤ i) → (i < 4960) → test i=true := check_join b4896 b4928
theorem b4864_4960 : (i : ℕ) → (4864 ≤ i) → (i < 4960) → test i=true := check_join b4864 b4896_4960
theorem b4992_5056 : (i : ℕ) → (4992 ≤ i) → (i < 5056) → test i=true := check_join b4992 b5024
theorem b4960_5056 : (i : ℕ) → (4960 ≤ i) → (i < 5056) → test i=true := check_join b4960 b4992_5056
theorem b4864_5056 : (i : ℕ) → (4864 ≤ i) → (i < 5056) → test i=true := check_join b4864_4960 b4960_5056
theorem b4704_5056 : (i : ℕ) → (4704 ≤ i) → (i < 5056) → test i=true := check_join b4704_4864 b4864_5056
theorem b5056_5120 : (i : ℕ) → (5056 ≤ i) → (i < 5120) → test i=true := check_join b5056 b5088
theorem b5152_5216 : (i : ℕ) → (5152 ≤ i) → (i < 5216) → test i=true := check_join b5152 b5184
theorem b5120_5216 : (i : ℕ) → (5120 ≤ i) → (i < 5216) → test i=true := check_join b5120 b5152_5216
theorem b5056_5216 : (i : ℕ) → (5056 ≤ i) → (i < 5216) → test i=true := check_join b5056_5120 b5120_5216
theorem b5248_5312 : (i : ℕ) → (5248 ≤ i) → (i < 5312) → test i=true := check_join b5248 b5280
theorem b5216_5312 : (i : ℕ) → (5216 ≤ i) → (i < 5312) → test i=true := check_join b5216 b5248_5312
theorem b5344_5386 : (i : ℕ) → (5344 ≤ i) → (i < 5386) → test i=true := check_join b5344 b5376
theorem b5312_5386 : (i : ℕ) → (5312 ≤ i) → (i < 5386) → test i=true := check_join b5312 b5344_5386
theorem b5216_5386 : (i : ℕ) → (5216 ≤ i) → (i < 5386) → test i=true := check_join b5216_5312 b5312_5386
theorem b5056_5386 : (i : ℕ) → (5056 ≤ i) → (i < 5386) → test i=true := check_join b5056_5216 b5216_5386
theorem b4704_5386 : (i : ℕ) → (4704 ≤ i) → (i < 5386) → test i=true := check_join b4704_5056 b5056_5386
theorem b4032_5386 : (i : ℕ) → (4032 ≤ i) → (i < 5386) → test i=true := check_join b4032_4704 b4704_5386
theorem b2688_5386 : (i : ℕ) → (2688 ≤ i) → (i < 5386) → test i=true := check_join b2688_4032 b4032_5386
theorem b0_5386 : (i : ℕ) → (0 ≤ i) → (i < 5386) → test i=true := check_join b0_2688 b2688_5386
theorem sound (i : ℕ) (h : i<5386) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5386 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom266240To270336
#print axioms FiroozCount.CensusAnchorFrom266240To270336.sound
