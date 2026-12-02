import CensusAnchorFrom253952To258048Check0
import CensusAnchorFrom253952To258048Check1
import CensusAnchorFrom253952To258048Check2
import CensusAnchorFrom253952To258048Check3
import CensusAnchorFrom253952To258048Check4
import CensusAnchorFrom253952To258048Check5
import CensusAnchorFrom253952To258048Check6
import CensusAnchorFrom253952To258048Check7
import CensusAnchorFrom253952To258048Check8
import CensusAnchorFrom253952To258048Check9
import CensusAnchorFrom253952To258048Check10
import CensusAnchorFrom253952To258048Check11
import CensusAnchorFrom253952To258048Check12
import CensusAnchorFrom253952To258048Check13
import CensusAnchorFrom253952To258048Check14
import CensusAnchorFrom253952To258048Check15
import CensusAnchorFrom253952To258048Check16
import CensusAnchorFrom253952To258048Check17
import CensusAnchorFrom253952To258048Check18
import CensusAnchorFrom253952To258048Check19
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom253952To258048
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
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b672_768 : (i : ℕ) → (672 ≤ i) → (i < 768) → test i=true := check_join b672 b704_768
theorem b608_768 : (i : ℕ) → (608 ≤ i) → (i < 768) → test i=true := check_join b608_672 b672_768
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b768_928 : (i : ℕ) → (768 ≤ i) → (i < 928) → test i=true := check_join b768_832 b832_928
theorem b608_928 : (i : ℕ) → (608 ≤ i) → (i < 928) → test i=true := check_join b608_768 b768_928
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b928_1088 : (i : ℕ) → (928 ≤ i) → (i < 1088) → test i=true := check_join b928_992 b992_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1088_1248 : (i : ℕ) → (1088 ≤ i) → (i < 1248) → test i=true := check_join b1088_1152 b1152_1248
theorem b928_1248 : (i : ℕ) → (928 ≤ i) → (i < 1248) → test i=true := check_join b928_1088 b1088_1248
theorem b608_1248 : (i : ℕ) → (608 ≤ i) → (i < 1248) → test i=true := check_join b608_928 b928_1248
theorem b0_1248 : (i : ℕ) → (0 ≤ i) → (i < 1248) → test i=true := check_join b0_608 b608_1248
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1248_1408 : (i : ℕ) → (1248 ≤ i) → (i < 1408) → test i=true := check_join b1248_1312 b1312_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1472_1568 : (i : ℕ) → (1472 ≤ i) → (i < 1568) → test i=true := check_join b1472 b1504_1568
theorem b1408_1568 : (i : ℕ) → (1408 ≤ i) → (i < 1568) → test i=true := check_join b1408_1472 b1472_1568
theorem b1248_1568 : (i : ℕ) → (1248 ≤ i) → (i < 1568) → test i=true := check_join b1248_1408 b1408_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1632_1728 : (i : ℕ) → (1632 ≤ i) → (i < 1728) → test i=true := check_join b1632 b1664_1728
theorem b1568_1728 : (i : ℕ) → (1568 ≤ i) → (i < 1728) → test i=true := check_join b1568_1632 b1632_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1792_1888 : (i : ℕ) → (1792 ≤ i) → (i < 1888) → test i=true := check_join b1792 b1824_1888
theorem b1728_1888 : (i : ℕ) → (1728 ≤ i) → (i < 1888) → test i=true := check_join b1728_1792 b1792_1888
theorem b1568_1888 : (i : ℕ) → (1568 ≤ i) → (i < 1888) → test i=true := check_join b1568_1728 b1728_1888
theorem b1248_1888 : (i : ℕ) → (1248 ≤ i) → (i < 1888) → test i=true := check_join b1248_1568 b1568_1888
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1952_2048 : (i : ℕ) → (1952 ≤ i) → (i < 2048) → test i=true := check_join b1952 b1984_2048
theorem b1888_2048 : (i : ℕ) → (1888 ≤ i) → (i < 2048) → test i=true := check_join b1888_1952 b1952_2048
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2112_2208 : (i : ℕ) → (2112 ≤ i) → (i < 2208) → test i=true := check_join b2112 b2144_2208
theorem b2048_2208 : (i : ℕ) → (2048 ≤ i) → (i < 2208) → test i=true := check_join b2048_2112 b2112_2208
theorem b1888_2208 : (i : ℕ) → (1888 ≤ i) → (i < 2208) → test i=true := check_join b1888_2048 b2048_2208
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2208_2368 : (i : ℕ) → (2208 ≤ i) → (i < 2368) → test i=true := check_join b2208_2272 b2272_2368
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2368_2528 : (i : ℕ) → (2368 ≤ i) → (i < 2528) → test i=true := check_join b2368_2432 b2432_2528
theorem b2208_2528 : (i : ℕ) → (2208 ≤ i) → (i < 2528) → test i=true := check_join b2208_2368 b2368_2528
theorem b1888_2528 : (i : ℕ) → (1888 ≤ i) → (i < 2528) → test i=true := check_join b1888_2208 b2208_2528
theorem b1248_2528 : (i : ℕ) → (1248 ≤ i) → (i < 2528) → test i=true := check_join b1248_1888 b1888_2528
theorem b0_2528 : (i : ℕ) → (0 ≤ i) → (i < 2528) → test i=true := check_join b0_1248 b1248_2528
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2528_2688 : (i : ℕ) → (2528 ≤ i) → (i < 2688) → test i=true := check_join b2528_2592 b2592_2688
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2752_2848 : (i : ℕ) → (2752 ≤ i) → (i < 2848) → test i=true := check_join b2752 b2784_2848
theorem b2688_2848 : (i : ℕ) → (2688 ≤ i) → (i < 2848) → test i=true := check_join b2688_2752 b2752_2848
theorem b2528_2848 : (i : ℕ) → (2528 ≤ i) → (i < 2848) → test i=true := check_join b2528_2688 b2688_2848
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b2848_3008 : (i : ℕ) → (2848 ≤ i) → (i < 3008) → test i=true := check_join b2848_2912 b2912_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3072_3168 : (i : ℕ) → (3072 ≤ i) → (i < 3168) → test i=true := check_join b3072 b3104_3168
theorem b3008_3168 : (i : ℕ) → (3008 ≤ i) → (i < 3168) → test i=true := check_join b3008_3072 b3072_3168
theorem b2848_3168 : (i : ℕ) → (2848 ≤ i) → (i < 3168) → test i=true := check_join b2848_3008 b3008_3168
theorem b2528_3168 : (i : ℕ) → (2528 ≤ i) → (i < 3168) → test i=true := check_join b2528_2848 b2848_3168
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3232_3328 : (i : ℕ) → (3232 ≤ i) → (i < 3328) → test i=true := check_join b3232 b3264_3328
theorem b3168_3328 : (i : ℕ) → (3168 ≤ i) → (i < 3328) → test i=true := check_join b3168_3232 b3232_3328
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3392_3488 : (i : ℕ) → (3392 ≤ i) → (i < 3488) → test i=true := check_join b3392 b3424_3488
theorem b3328_3488 : (i : ℕ) → (3328 ≤ i) → (i < 3488) → test i=true := check_join b3328_3392 b3392_3488
theorem b3168_3488 : (i : ℕ) → (3168 ≤ i) → (i < 3488) → test i=true := check_join b3168_3328 b3328_3488
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3552_3648 : (i : ℕ) → (3552 ≤ i) → (i < 3648) → test i=true := check_join b3552 b3584_3648
theorem b3488_3648 : (i : ℕ) → (3488 ≤ i) → (i < 3648) → test i=true := check_join b3488_3552 b3552_3648
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3744_3808 : (i : ℕ) → (3744 ≤ i) → (i < 3808) → test i=true := check_join b3744 b3776
theorem b3712_3808 : (i : ℕ) → (3712 ≤ i) → (i < 3808) → test i=true := check_join b3712 b3744_3808
theorem b3648_3808 : (i : ℕ) → (3648 ≤ i) → (i < 3808) → test i=true := check_join b3648_3712 b3712_3808
theorem b3488_3808 : (i : ℕ) → (3488 ≤ i) → (i < 3808) → test i=true := check_join b3488_3648 b3648_3808
theorem b3168_3808 : (i : ℕ) → (3168 ≤ i) → (i < 3808) → test i=true := check_join b3168_3488 b3488_3808
theorem b2528_3808 : (i : ℕ) → (2528 ≤ i) → (i < 3808) → test i=true := check_join b2528_3168 b3168_3808
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3872_3968 : (i : ℕ) → (3872 ≤ i) → (i < 3968) → test i=true := check_join b3872 b3904_3968
theorem b3808_3968 : (i : ℕ) → (3808 ≤ i) → (i < 3968) → test i=true := check_join b3808_3872 b3872_3968
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4032_4128 : (i : ℕ) → (4032 ≤ i) → (i < 4128) → test i=true := check_join b4032 b4064_4128
theorem b3968_4128 : (i : ℕ) → (3968 ≤ i) → (i < 4128) → test i=true := check_join b3968_4032 b4032_4128
theorem b3808_4128 : (i : ℕ) → (3808 ≤ i) → (i < 4128) → test i=true := check_join b3808_3968 b3968_4128
theorem b4128_4192 : (i : ℕ) → (4128 ≤ i) → (i < 4192) → test i=true := check_join b4128 b4160
theorem b4224_4288 : (i : ℕ) → (4224 ≤ i) → (i < 4288) → test i=true := check_join b4224 b4256
theorem b4192_4288 : (i : ℕ) → (4192 ≤ i) → (i < 4288) → test i=true := check_join b4192 b4224_4288
theorem b4128_4288 : (i : ℕ) → (4128 ≤ i) → (i < 4288) → test i=true := check_join b4128_4192 b4192_4288
theorem b4288_4352 : (i : ℕ) → (4288 ≤ i) → (i < 4352) → test i=true := check_join b4288 b4320
theorem b4384_4448 : (i : ℕ) → (4384 ≤ i) → (i < 4448) → test i=true := check_join b4384 b4416
theorem b4352_4448 : (i : ℕ) → (4352 ≤ i) → (i < 4448) → test i=true := check_join b4352 b4384_4448
theorem b4288_4448 : (i : ℕ) → (4288 ≤ i) → (i < 4448) → test i=true := check_join b4288_4352 b4352_4448
theorem b4128_4448 : (i : ℕ) → (4128 ≤ i) → (i < 4448) → test i=true := check_join b4128_4288 b4288_4448
theorem b3808_4448 : (i : ℕ) → (3808 ≤ i) → (i < 4448) → test i=true := check_join b3808_4128 b4128_4448
theorem b4448_4512 : (i : ℕ) → (4448 ≤ i) → (i < 4512) → test i=true := check_join b4448 b4480
theorem b4544_4608 : (i : ℕ) → (4544 ≤ i) → (i < 4608) → test i=true := check_join b4544 b4576
theorem b4512_4608 : (i : ℕ) → (4512 ≤ i) → (i < 4608) → test i=true := check_join b4512 b4544_4608
theorem b4448_4608 : (i : ℕ) → (4448 ≤ i) → (i < 4608) → test i=true := check_join b4448_4512 b4512_4608
theorem b4608_4672 : (i : ℕ) → (4608 ≤ i) → (i < 4672) → test i=true := check_join b4608 b4640
theorem b4704_4768 : (i : ℕ) → (4704 ≤ i) → (i < 4768) → test i=true := check_join b4704 b4736
theorem b4672_4768 : (i : ℕ) → (4672 ≤ i) → (i < 4768) → test i=true := check_join b4672 b4704_4768
theorem b4608_4768 : (i : ℕ) → (4608 ≤ i) → (i < 4768) → test i=true := check_join b4608_4672 b4672_4768
theorem b4448_4768 : (i : ℕ) → (4448 ≤ i) → (i < 4768) → test i=true := check_join b4448_4608 b4608_4768
theorem b4768_4832 : (i : ℕ) → (4768 ≤ i) → (i < 4832) → test i=true := check_join b4768 b4800
theorem b4864_4928 : (i : ℕ) → (4864 ≤ i) → (i < 4928) → test i=true := check_join b4864 b4896
theorem b4832_4928 : (i : ℕ) → (4832 ≤ i) → (i < 4928) → test i=true := check_join b4832 b4864_4928
theorem b4768_4928 : (i : ℕ) → (4768 ≤ i) → (i < 4928) → test i=true := check_join b4768_4832 b4832_4928
theorem b4928_4992 : (i : ℕ) → (4928 ≤ i) → (i < 4992) → test i=true := check_join b4928 b4960
theorem b5024_5058 : (i : ℕ) → (5024 ≤ i) → (i < 5058) → test i=true := check_join b5024 b5056
theorem b4992_5058 : (i : ℕ) → (4992 ≤ i) → (i < 5058) → test i=true := check_join b4992 b5024_5058
theorem b4928_5058 : (i : ℕ) → (4928 ≤ i) → (i < 5058) → test i=true := check_join b4928_4992 b4992_5058
theorem b4768_5058 : (i : ℕ) → (4768 ≤ i) → (i < 5058) → test i=true := check_join b4768_4928 b4928_5058
theorem b4448_5058 : (i : ℕ) → (4448 ≤ i) → (i < 5058) → test i=true := check_join b4448_4768 b4768_5058
theorem b3808_5058 : (i : ℕ) → (3808 ≤ i) → (i < 5058) → test i=true := check_join b3808_4448 b4448_5058
theorem b2528_5058 : (i : ℕ) → (2528 ≤ i) → (i < 5058) → test i=true := check_join b2528_3808 b3808_5058
theorem b0_5058 : (i : ℕ) → (0 ≤ i) → (i < 5058) → test i=true := check_join b0_2528 b2528_5058
theorem sound (i : ℕ) (h : i<5058) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5058 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom253952To258048
#print axioms FiroozCount.CensusAnchorFrom253952To258048.sound
