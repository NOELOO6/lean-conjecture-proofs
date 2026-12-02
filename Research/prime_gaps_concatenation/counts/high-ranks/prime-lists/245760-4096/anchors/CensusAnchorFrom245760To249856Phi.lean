import CensusAnchorFrom245760To249856Check0
import CensusAnchorFrom245760To249856Check1
import CensusAnchorFrom245760To249856Check2
import CensusAnchorFrom245760To249856Check3
import CensusAnchorFrom245760To249856Check4
import CensusAnchorFrom245760To249856Check5
import CensusAnchorFrom245760To249856Check6
import CensusAnchorFrom245760To249856Check7
import CensusAnchorFrom245760To249856Check8
import CensusAnchorFrom245760To249856Check9
import CensusAnchorFrom245760To249856Check10
import CensusAnchorFrom245760To249856Check11
import CensusAnchorFrom245760To249856Check12
import CensusAnchorFrom245760To249856Check13
import CensusAnchorFrom245760To249856Check14
import CensusAnchorFrom245760To249856Check15
import CensusAnchorFrom245760To249856Check16
import CensusAnchorFrom245760To249856Check17
import CensusAnchorFrom245760To249856Check18
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom245760To249856
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b64_128 : (i : ℕ) → (64 ≤ i) → (i < 128) → test i=true := check_join b64 b96
theorem b0_128 : (i : ℕ) → (0 ≤ i) → (i < 128) → test i=true := check_join b0_64 b64_128
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b128_288 : (i : ℕ) → (128 ≤ i) → (i < 288) → test i=true := check_join b128_192 b192_288
theorem b0_288 : (i : ℕ) → (0 ≤ i) → (i < 288) → test i=true := check_join b0_128 b128_288
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b352_448 : (i : ℕ) → (352 ≤ i) → (i < 448) → test i=true := check_join b352 b384_448
theorem b288_448 : (i : ℕ) → (288 ≤ i) → (i < 448) → test i=true := check_join b288_352 b352_448
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b512_608 : (i : ℕ) → (512 ≤ i) → (i < 608) → test i=true := check_join b512 b544_608
theorem b448_608 : (i : ℕ) → (448 ≤ i) → (i < 608) → test i=true := check_join b448_512 b512_608
theorem b288_608 : (i : ℕ) → (288 ≤ i) → (i < 608) → test i=true := check_join b288_448 b448_608
theorem b0_608 : (i : ℕ) → (0 ≤ i) → (i < 608) → test i=true := check_join b0_288 b288_608
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b608_736 : (i : ℕ) → (608 ≤ i) → (i < 736) → test i=true := check_join b608_672 b672_736
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b800_896 : (i : ℕ) → (800 ≤ i) → (i < 896) → test i=true := check_join b800 b832_896
theorem b736_896 : (i : ℕ) → (736 ≤ i) → (i < 896) → test i=true := check_join b736_800 b800_896
theorem b608_896 : (i : ℕ) → (608 ≤ i) → (i < 896) → test i=true := check_join b608_736 b736_896
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b896_1056 : (i : ℕ) → (896 ≤ i) → (i < 1056) → test i=true := check_join b896_960 b960_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1056_1216 : (i : ℕ) → (1056 ≤ i) → (i < 1216) → test i=true := check_join b1056_1120 b1120_1216
theorem b896_1216 : (i : ℕ) → (896 ≤ i) → (i < 1216) → test i=true := check_join b896_1056 b1056_1216
theorem b608_1216 : (i : ℕ) → (608 ≤ i) → (i < 1216) → test i=true := check_join b608_896 b896_1216
theorem b0_1216 : (i : ℕ) → (0 ≤ i) → (i < 1216) → test i=true := check_join b0_608 b608_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1344_1504 : (i : ℕ) → (1344 ≤ i) → (i < 1504) → test i=true := check_join b1344_1408 b1408_1504
theorem b1216_1504 : (i : ℕ) → (1216 ≤ i) → (i < 1504) → test i=true := check_join b1216_1344 b1344_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1504_1664 : (i : ℕ) → (1504 ≤ i) → (i < 1664) → test i=true := check_join b1504_1568 b1568_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1664_1824 : (i : ℕ) → (1664 ≤ i) → (i < 1824) → test i=true := check_join b1664_1728 b1728_1824
theorem b1504_1824 : (i : ℕ) → (1504 ≤ i) → (i < 1824) → test i=true := check_join b1504_1664 b1664_1824
theorem b1216_1824 : (i : ℕ) → (1216 ≤ i) → (i < 1824) → test i=true := check_join b1216_1504 b1504_1824
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1824_1952 : (i : ℕ) → (1824 ≤ i) → (i < 1952) → test i=true := check_join b1824_1888 b1888_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b1952_2112 : (i : ℕ) → (1952 ≤ i) → (i < 2112) → test i=true := check_join b1952_2016 b2016_2112
theorem b1824_2112 : (i : ℕ) → (1824 ≤ i) → (i < 2112) → test i=true := check_join b1824_1952 b1952_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2112_2272 : (i : ℕ) → (2112 ≤ i) → (i < 2272) → test i=true := check_join b2112_2176 b2176_2272
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2336_2432 : (i : ℕ) → (2336 ≤ i) → (i < 2432) → test i=true := check_join b2336 b2368_2432
theorem b2272_2432 : (i : ℕ) → (2272 ≤ i) → (i < 2432) → test i=true := check_join b2272_2336 b2336_2432
theorem b2112_2432 : (i : ℕ) → (2112 ≤ i) → (i < 2432) → test i=true := check_join b2112_2272 b2272_2432
theorem b1824_2432 : (i : ℕ) → (1824 ≤ i) → (i < 2432) → test i=true := check_join b1824_2112 b2112_2432
theorem b1216_2432 : (i : ℕ) → (1216 ≤ i) → (i < 2432) → test i=true := check_join b1216_1824 b1824_2432
theorem b0_2432 : (i : ℕ) → (0 ≤ i) → (i < 2432) → test i=true := check_join b0_1216 b1216_2432
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2432_2560 : (i : ℕ) → (2432 ≤ i) → (i < 2560) → test i=true := check_join b2432_2496 b2496_2560
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2624_2720 : (i : ℕ) → (2624 ≤ i) → (i < 2720) → test i=true := check_join b2624 b2656_2720
theorem b2560_2720 : (i : ℕ) → (2560 ≤ i) → (i < 2720) → test i=true := check_join b2560_2624 b2624_2720
theorem b2432_2720 : (i : ℕ) → (2432 ≤ i) → (i < 2720) → test i=true := check_join b2432_2560 b2560_2720
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2784_2880 : (i : ℕ) → (2784 ≤ i) → (i < 2880) → test i=true := check_join b2784 b2816_2880
theorem b2720_2880 : (i : ℕ) → (2720 ≤ i) → (i < 2880) → test i=true := check_join b2720_2784 b2784_2880
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2976_3040 : (i : ℕ) → (2976 ≤ i) → (i < 3040) → test i=true := check_join b2976 b3008
theorem b2944_3040 : (i : ℕ) → (2944 ≤ i) → (i < 3040) → test i=true := check_join b2944 b2976_3040
theorem b2880_3040 : (i : ℕ) → (2880 ≤ i) → (i < 3040) → test i=true := check_join b2880_2944 b2944_3040
theorem b2720_3040 : (i : ℕ) → (2720 ≤ i) → (i < 3040) → test i=true := check_join b2720_2880 b2880_3040
theorem b2432_3040 : (i : ℕ) → (2432 ≤ i) → (i < 3040) → test i=true := check_join b2432_2720 b2720_3040
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3040_3168 : (i : ℕ) → (3040 ≤ i) → (i < 3168) → test i=true := check_join b3040_3104 b3104_3168
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3232_3328 : (i : ℕ) → (3232 ≤ i) → (i < 3328) → test i=true := check_join b3232 b3264_3328
theorem b3168_3328 : (i : ℕ) → (3168 ≤ i) → (i < 3328) → test i=true := check_join b3168_3232 b3232_3328
theorem b3040_3328 : (i : ℕ) → (3040 ≤ i) → (i < 3328) → test i=true := check_join b3040_3168 b3168_3328
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3392_3488 : (i : ℕ) → (3392 ≤ i) → (i < 3488) → test i=true := check_join b3392 b3424_3488
theorem b3328_3488 : (i : ℕ) → (3328 ≤ i) → (i < 3488) → test i=true := check_join b3328_3392 b3392_3488
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3552_3648 : (i : ℕ) → (3552 ≤ i) → (i < 3648) → test i=true := check_join b3552 b3584_3648
theorem b3488_3648 : (i : ℕ) → (3488 ≤ i) → (i < 3648) → test i=true := check_join b3488_3552 b3552_3648
theorem b3328_3648 : (i : ℕ) → (3328 ≤ i) → (i < 3648) → test i=true := check_join b3328_3488 b3488_3648
theorem b3040_3648 : (i : ℕ) → (3040 ≤ i) → (i < 3648) → test i=true := check_join b3040_3328 b3328_3648
theorem b2432_3648 : (i : ℕ) → (2432 ≤ i) → (i < 3648) → test i=true := check_join b2432_3040 b3040_3648
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3648_3776 : (i : ℕ) → (3648 ≤ i) → (i < 3776) → test i=true := check_join b3648_3712 b3712_3776
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3840_3936 : (i : ℕ) → (3840 ≤ i) → (i < 3936) → test i=true := check_join b3840 b3872_3936
theorem b3776_3936 : (i : ℕ) → (3776 ≤ i) → (i < 3936) → test i=true := check_join b3776_3840 b3840_3936
theorem b3648_3936 : (i : ℕ) → (3648 ≤ i) → (i < 3936) → test i=true := check_join b3648_3776 b3776_3936
theorem b3936_4000 : (i : ℕ) → (3936 ≤ i) → (i < 4000) → test i=true := check_join b3936 b3968
theorem b4032_4096 : (i : ℕ) → (4032 ≤ i) → (i < 4096) → test i=true := check_join b4032 b4064
theorem b4000_4096 : (i : ℕ) → (4000 ≤ i) → (i < 4096) → test i=true := check_join b4000 b4032_4096
theorem b3936_4096 : (i : ℕ) → (3936 ≤ i) → (i < 4096) → test i=true := check_join b3936_4000 b4000_4096
theorem b4096_4160 : (i : ℕ) → (4096 ≤ i) → (i < 4160) → test i=true := check_join b4096 b4128
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4160_4256 : (i : ℕ) → (4160 ≤ i) → (i < 4256) → test i=true := check_join b4160 b4192_4256
theorem b4096_4256 : (i : ℕ) → (4096 ≤ i) → (i < 4256) → test i=true := check_join b4096_4160 b4160_4256
theorem b3936_4256 : (i : ℕ) → (3936 ≤ i) → (i < 4256) → test i=true := check_join b3936_4096 b4096_4256
theorem b3648_4256 : (i : ℕ) → (3648 ≤ i) → (i < 4256) → test i=true := check_join b3648_3936 b3936_4256
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4320_4384 : (i : ℕ) → (4320 ≤ i) → (i < 4384) → test i=true := check_join b4320 b4352
theorem b4256_4384 : (i : ℕ) → (4256 ≤ i) → (i < 4384) → test i=true := check_join b4256_4320 b4320_4384
theorem b4384_4448 : (i : ℕ) → (4384 ≤ i) → (i < 4448) → test i=true := check_join b4384 b4416
theorem b4480_4544 : (i : ℕ) → (4480 ≤ i) → (i < 4544) → test i=true := check_join b4480 b4512
theorem b4448_4544 : (i : ℕ) → (4448 ≤ i) → (i < 4544) → test i=true := check_join b4448 b4480_4544
theorem b4384_4544 : (i : ℕ) → (4384 ≤ i) → (i < 4544) → test i=true := check_join b4384_4448 b4448_4544
theorem b4256_4544 : (i : ℕ) → (4256 ≤ i) → (i < 4544) → test i=true := check_join b4256_4384 b4384_4544
theorem b4544_4608 : (i : ℕ) → (4544 ≤ i) → (i < 4608) → test i=true := check_join b4544 b4576
theorem b4640_4704 : (i : ℕ) → (4640 ≤ i) → (i < 4704) → test i=true := check_join b4640 b4672
theorem b4608_4704 : (i : ℕ) → (4608 ≤ i) → (i < 4704) → test i=true := check_join b4608 b4640_4704
theorem b4544_4704 : (i : ℕ) → (4544 ≤ i) → (i < 4704) → test i=true := check_join b4544_4608 b4608_4704
theorem b4704_4768 : (i : ℕ) → (4704 ≤ i) → (i < 4768) → test i=true := check_join b4704 b4736
theorem b4800_4852 : (i : ℕ) → (4800 ≤ i) → (i < 4852) → test i=true := check_join b4800 b4832
theorem b4768_4852 : (i : ℕ) → (4768 ≤ i) → (i < 4852) → test i=true := check_join b4768 b4800_4852
theorem b4704_4852 : (i : ℕ) → (4704 ≤ i) → (i < 4852) → test i=true := check_join b4704_4768 b4768_4852
theorem b4544_4852 : (i : ℕ) → (4544 ≤ i) → (i < 4852) → test i=true := check_join b4544_4704 b4704_4852
theorem b4256_4852 : (i : ℕ) → (4256 ≤ i) → (i < 4852) → test i=true := check_join b4256_4544 b4544_4852
theorem b3648_4852 : (i : ℕ) → (3648 ≤ i) → (i < 4852) → test i=true := check_join b3648_4256 b4256_4852
theorem b2432_4852 : (i : ℕ) → (2432 ≤ i) → (i < 4852) → test i=true := check_join b2432_3648 b3648_4852
theorem b0_4852 : (i : ℕ) → (0 ≤ i) → (i < 4852) → test i=true := check_join b0_2432 b2432_4852
theorem sound (i : ℕ) (h : i<4852) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4852 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom245760To249856
#print axioms FiroozCount.CensusAnchorFrom245760To249856.sound
