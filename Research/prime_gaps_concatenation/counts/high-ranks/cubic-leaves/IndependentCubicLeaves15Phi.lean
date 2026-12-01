import IndependentCubicLeaves15Check0
import IndependentCubicLeaves15Check1
import IndependentCubicLeaves15Check2
import IndependentCubicLeaves15Check3
import IndependentCubicLeaves15Check4
import IndependentCubicLeaves15Check5
import IndependentCubicLeaves15Check6
import IndependentCubicLeaves15Check7
import IndependentCubicLeaves15Check8
import IndependentCubicLeaves15Check9
import IndependentCubicLeaves15Check10
import IndependentCubicLeaves15Check11
import IndependentCubicLeaves15Check12
import IndependentCubicLeaves15Check13
import IndependentCubicLeaves15Check14
import IndependentCubicLeaves15Check15
import IndependentCubicLeaves15Check16
import IndependentCubicLeaves15Check17
import IndependentCubicLeaves15Check18
import IndependentCubicLeaves15Check19
import IndependentCubicLeaves15Check20
import IndependentCubicLeaves15Check21
import IndependentCubicLeaves15Check22
import IndependentCubicLeaves15Check23
import IndependentCubicLeaves15Check24
import IndependentCubicLeaves15Check25
import IndependentCubicLeaves15Check26
import IndependentCubicLeaves15Check27
import IndependentCubicLeaves15Check28
import IndependentCubicLeaves15Check29
import IndependentCubicLeaves15Check30
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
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
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b576_704 : (i : ℕ) → (576 ≤ i) → (i < 704) → test i=true := check_join b576_640 b640_704
theorem b480_704 : (i : ℕ) → (480 ≤ i) → (i < 704) → test i=true := check_join b480_576 b576_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b704_832 : (i : ℕ) → (704 ≤ i) → (i < 832) → test i=true := check_join b704_768 b768_832
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b832_960 : (i : ℕ) → (832 ≤ i) → (i < 960) → test i=true := check_join b832_896 b896_960
theorem b704_960 : (i : ℕ) → (704 ≤ i) → (i < 960) → test i=true := check_join b704_832 b832_960
theorem b480_960 : (i : ℕ) → (480 ≤ i) → (i < 960) → test i=true := check_join b480_704 b704_960
theorem b0_960 : (i : ℕ) → (0 ≤ i) → (i < 960) → test i=true := check_join b0_480 b480_960
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1056_1184 : (i : ℕ) → (1056 ≤ i) → (i < 1184) → test i=true := check_join b1056_1120 b1120_1184
theorem b960_1184 : (i : ℕ) → (960 ≤ i) → (i < 1184) → test i=true := check_join b960_1056 b1056_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1312_1440 : (i : ℕ) → (1312 ≤ i) → (i < 1440) → test i=true := check_join b1312_1376 b1376_1440
theorem b1184_1440 : (i : ℕ) → (1184 ≤ i) → (i < 1440) → test i=true := check_join b1184_1312 b1312_1440
theorem b960_1440 : (i : ℕ) → (960 ≤ i) → (i < 1440) → test i=true := check_join b960_1184 b1184_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1568_1696 : (i : ℕ) → (1568 ≤ i) → (i < 1696) → test i=true := check_join b1568_1632 b1632_1696
theorem b1440_1696 : (i : ℕ) → (1440 ≤ i) → (i < 1696) → test i=true := check_join b1440_1568 b1568_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1696_1824 : (i : ℕ) → (1696 ≤ i) → (i < 1824) → test i=true := check_join b1696_1760 b1760_1824
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1824_1952 : (i : ℕ) → (1824 ≤ i) → (i < 1952) → test i=true := check_join b1824_1888 b1888_1952
theorem b1696_1952 : (i : ℕ) → (1696 ≤ i) → (i < 1952) → test i=true := check_join b1696_1824 b1824_1952
theorem b1440_1952 : (i : ℕ) → (1440 ≤ i) → (i < 1952) → test i=true := check_join b1440_1696 b1696_1952
theorem b960_1952 : (i : ℕ) → (960 ≤ i) → (i < 1952) → test i=true := check_join b960_1440 b1440_1952
theorem b0_1952 : (i : ℕ) → (0 ≤ i) → (i < 1952) → test i=true := check_join b0_960 b960_1952
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1952_2048 : (i : ℕ) → (1952 ≤ i) → (i < 2048) → test i=true := check_join b1952 b1984_2048
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2048_2176 : (i : ℕ) → (2048 ≤ i) → (i < 2176) → test i=true := check_join b2048_2112 b2112_2176
theorem b1952_2176 : (i : ℕ) → (1952 ≤ i) → (i < 2176) → test i=true := check_join b1952_2048 b2048_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2176_2304 : (i : ℕ) → (2176 ≤ i) → (i < 2304) → test i=true := check_join b2176_2240 b2240_2304
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2304_2432 : (i : ℕ) → (2304 ≤ i) → (i < 2432) → test i=true := check_join b2304_2368 b2368_2432
theorem b2176_2432 : (i : ℕ) → (2176 ≤ i) → (i < 2432) → test i=true := check_join b2176_2304 b2304_2432
theorem b1952_2432 : (i : ℕ) → (1952 ≤ i) → (i < 2432) → test i=true := check_join b1952_2176 b2176_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2528_2656 : (i : ℕ) → (2528 ≤ i) → (i < 2656) → test i=true := check_join b2528_2592 b2592_2656
theorem b2432_2656 : (i : ℕ) → (2432 ≤ i) → (i < 2656) → test i=true := check_join b2432_2528 b2528_2656
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2656_2784 : (i : ℕ) → (2656 ≤ i) → (i < 2784) → test i=true := check_join b2656_2720 b2720_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2784_2912 : (i : ℕ) → (2784 ≤ i) → (i < 2912) → test i=true := check_join b2784_2848 b2848_2912
theorem b2656_2912 : (i : ℕ) → (2656 ≤ i) → (i < 2912) → test i=true := check_join b2656_2784 b2784_2912
theorem b2432_2912 : (i : ℕ) → (2432 ≤ i) → (i < 2912) → test i=true := check_join b2432_2656 b2656_2912
theorem b1952_2912 : (i : ℕ) → (1952 ≤ i) → (i < 2912) → test i=true := check_join b1952_2432 b2432_2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3008_3136 : (i : ℕ) → (3008 ≤ i) → (i < 3136) → test i=true := check_join b3008_3072 b3072_3136
theorem b2912_3136 : (i : ℕ) → (2912 ≤ i) → (i < 3136) → test i=true := check_join b2912_3008 b3008_3136
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3136_3264 : (i : ℕ) → (3136 ≤ i) → (i < 3264) → test i=true := check_join b3136_3200 b3200_3264
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3264_3392 : (i : ℕ) → (3264 ≤ i) → (i < 3392) → test i=true := check_join b3264_3328 b3328_3392
theorem b3136_3392 : (i : ℕ) → (3136 ≤ i) → (i < 3392) → test i=true := check_join b3136_3264 b3264_3392
theorem b2912_3392 : (i : ℕ) → (2912 ≤ i) → (i < 3392) → test i=true := check_join b2912_3136 b3136_3392
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3392_3520 : (i : ℕ) → (3392 ≤ i) → (i < 3520) → test i=true := check_join b3392_3456 b3456_3520
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3520_3648 : (i : ℕ) → (3520 ≤ i) → (i < 3648) → test i=true := check_join b3520_3584 b3584_3648
theorem b3392_3648 : (i : ℕ) → (3392 ≤ i) → (i < 3648) → test i=true := check_join b3392_3520 b3520_3648
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3648_3776 : (i : ℕ) → (3648 ≤ i) → (i < 3776) → test i=true := check_join b3648_3712 b3712_3776
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3840_3904 : (i : ℕ) → (3840 ≤ i) → (i < 3904) → test i=true := check_join b3840 b3872
theorem b3776_3904 : (i : ℕ) → (3776 ≤ i) → (i < 3904) → test i=true := check_join b3776_3840 b3840_3904
theorem b3648_3904 : (i : ℕ) → (3648 ≤ i) → (i < 3904) → test i=true := check_join b3648_3776 b3776_3904
theorem b3392_3904 : (i : ℕ) → (3392 ≤ i) → (i < 3904) → test i=true := check_join b3392_3648 b3648_3904
theorem b2912_3904 : (i : ℕ) → (2912 ≤ i) → (i < 3904) → test i=true := check_join b2912_3392 b3392_3904
theorem b1952_3904 : (i : ℕ) → (1952 ≤ i) → (i < 3904) → test i=true := check_join b1952_2912 b2912_3904
theorem b0_3904 : (i : ℕ) → (0 ≤ i) → (i < 3904) → test i=true := check_join b0_1952 b1952_3904
theorem b3936_4000 : (i : ℕ) → (3936 ≤ i) → (i < 4000) → test i=true := check_join b3936 b3968
theorem b3904_4000 : (i : ℕ) → (3904 ≤ i) → (i < 4000) → test i=true := check_join b3904 b3936_4000
theorem b4000_4064 : (i : ℕ) → (4000 ≤ i) → (i < 4064) → test i=true := check_join b4000 b4032
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4000_4128 : (i : ℕ) → (4000 ≤ i) → (i < 4128) → test i=true := check_join b4000_4064 b4064_4128
theorem b3904_4128 : (i : ℕ) → (3904 ≤ i) → (i < 4128) → test i=true := check_join b3904_4000 b4000_4128
theorem b4128_4192 : (i : ℕ) → (4128 ≤ i) → (i < 4192) → test i=true := check_join b4128 b4160
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4128_4256 : (i : ℕ) → (4128 ≤ i) → (i < 4256) → test i=true := check_join b4128_4192 b4192_4256
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4320_4384 : (i : ℕ) → (4320 ≤ i) → (i < 4384) → test i=true := check_join b4320 b4352
theorem b4256_4384 : (i : ℕ) → (4256 ≤ i) → (i < 4384) → test i=true := check_join b4256_4320 b4320_4384
theorem b4128_4384 : (i : ℕ) → (4128 ≤ i) → (i < 4384) → test i=true := check_join b4128_4256 b4256_4384
theorem b3904_4384 : (i : ℕ) → (3904 ≤ i) → (i < 4384) → test i=true := check_join b3904_4128 b4128_4384
theorem b4416_4480 : (i : ℕ) → (4416 ≤ i) → (i < 4480) → test i=true := check_join b4416 b4448
theorem b4384_4480 : (i : ℕ) → (4384 ≤ i) → (i < 4480) → test i=true := check_join b4384 b4416_4480
theorem b4480_4544 : (i : ℕ) → (4480 ≤ i) → (i < 4544) → test i=true := check_join b4480 b4512
theorem b4544_4608 : (i : ℕ) → (4544 ≤ i) → (i < 4608) → test i=true := check_join b4544 b4576
theorem b4480_4608 : (i : ℕ) → (4480 ≤ i) → (i < 4608) → test i=true := check_join b4480_4544 b4544_4608
theorem b4384_4608 : (i : ℕ) → (4384 ≤ i) → (i < 4608) → test i=true := check_join b4384_4480 b4480_4608
theorem b4608_4672 : (i : ℕ) → (4608 ≤ i) → (i < 4672) → test i=true := check_join b4608 b4640
theorem b4672_4736 : (i : ℕ) → (4672 ≤ i) → (i < 4736) → test i=true := check_join b4672 b4704
theorem b4608_4736 : (i : ℕ) → (4608 ≤ i) → (i < 4736) → test i=true := check_join b4608_4672 b4672_4736
theorem b4736_4800 : (i : ℕ) → (4736 ≤ i) → (i < 4800) → test i=true := check_join b4736 b4768
theorem b4800_4864 : (i : ℕ) → (4800 ≤ i) → (i < 4864) → test i=true := check_join b4800 b4832
theorem b4736_4864 : (i : ℕ) → (4736 ≤ i) → (i < 4864) → test i=true := check_join b4736_4800 b4800_4864
theorem b4608_4864 : (i : ℕ) → (4608 ≤ i) → (i < 4864) → test i=true := check_join b4608_4736 b4736_4864
theorem b4384_4864 : (i : ℕ) → (4384 ≤ i) → (i < 4864) → test i=true := check_join b4384_4608 b4608_4864
theorem b3904_4864 : (i : ℕ) → (3904 ≤ i) → (i < 4864) → test i=true := check_join b3904_4384 b4384_4864
theorem b4896_4960 : (i : ℕ) → (4896 ≤ i) → (i < 4960) → test i=true := check_join b4896 b4928
theorem b4864_4960 : (i : ℕ) → (4864 ≤ i) → (i < 4960) → test i=true := check_join b4864 b4896_4960
theorem b4960_5024 : (i : ℕ) → (4960 ≤ i) → (i < 5024) → test i=true := check_join b4960 b4992
theorem b5024_5088 : (i : ℕ) → (5024 ≤ i) → (i < 5088) → test i=true := check_join b5024 b5056
theorem b4960_5088 : (i : ℕ) → (4960 ≤ i) → (i < 5088) → test i=true := check_join b4960_5024 b5024_5088
theorem b4864_5088 : (i : ℕ) → (4864 ≤ i) → (i < 5088) → test i=true := check_join b4864_4960 b4960_5088
theorem b5088_5152 : (i : ℕ) → (5088 ≤ i) → (i < 5152) → test i=true := check_join b5088 b5120
theorem b5152_5216 : (i : ℕ) → (5152 ≤ i) → (i < 5216) → test i=true := check_join b5152 b5184
theorem b5088_5216 : (i : ℕ) → (5088 ≤ i) → (i < 5216) → test i=true := check_join b5088_5152 b5152_5216
theorem b5216_5280 : (i : ℕ) → (5216 ≤ i) → (i < 5280) → test i=true := check_join b5216 b5248
theorem b5280_5344 : (i : ℕ) → (5280 ≤ i) → (i < 5344) → test i=true := check_join b5280 b5312
theorem b5216_5344 : (i : ℕ) → (5216 ≤ i) → (i < 5344) → test i=true := check_join b5216_5280 b5280_5344
theorem b5088_5344 : (i : ℕ) → (5088 ≤ i) → (i < 5344) → test i=true := check_join b5088_5216 b5216_5344
theorem b4864_5344 : (i : ℕ) → (4864 ≤ i) → (i < 5344) → test i=true := check_join b4864_5088 b5088_5344
theorem b5344_5408 : (i : ℕ) → (5344 ≤ i) → (i < 5408) → test i=true := check_join b5344 b5376
theorem b5408_5472 : (i : ℕ) → (5408 ≤ i) → (i < 5472) → test i=true := check_join b5408 b5440
theorem b5344_5472 : (i : ℕ) → (5344 ≤ i) → (i < 5472) → test i=true := check_join b5344_5408 b5408_5472
theorem b5472_5536 : (i : ℕ) → (5472 ≤ i) → (i < 5536) → test i=true := check_join b5472 b5504
theorem b5536_5600 : (i : ℕ) → (5536 ≤ i) → (i < 5600) → test i=true := check_join b5536 b5568
theorem b5472_5600 : (i : ℕ) → (5472 ≤ i) → (i < 5600) → test i=true := check_join b5472_5536 b5536_5600
theorem b5344_5600 : (i : ℕ) → (5344 ≤ i) → (i < 5600) → test i=true := check_join b5344_5472 b5472_5600
theorem b5600_5664 : (i : ℕ) → (5600 ≤ i) → (i < 5664) → test i=true := check_join b5600 b5632
theorem b5664_5728 : (i : ℕ) → (5664 ≤ i) → (i < 5728) → test i=true := check_join b5664 b5696
theorem b5600_5728 : (i : ℕ) → (5600 ≤ i) → (i < 5728) → test i=true := check_join b5600_5664 b5664_5728
theorem b5728_5792 : (i : ℕ) → (5728 ≤ i) → (i < 5792) → test i=true := check_join b5728 b5760
theorem b5792_5856 : (i : ℕ) → (5792 ≤ i) → (i < 5856) → test i=true := check_join b5792 b5824
theorem b5728_5856 : (i : ℕ) → (5728 ≤ i) → (i < 5856) → test i=true := check_join b5728_5792 b5792_5856
theorem b5600_5856 : (i : ℕ) → (5600 ≤ i) → (i < 5856) → test i=true := check_join b5600_5728 b5728_5856
theorem b5344_5856 : (i : ℕ) → (5344 ≤ i) → (i < 5856) → test i=true := check_join b5344_5600 b5600_5856
theorem b4864_5856 : (i : ℕ) → (4864 ≤ i) → (i < 5856) → test i=true := check_join b4864_5344 b5344_5856
theorem b3904_5856 : (i : ℕ) → (3904 ≤ i) → (i < 5856) → test i=true := check_join b3904_4864 b4864_5856
theorem b5888_5952 : (i : ℕ) → (5888 ≤ i) → (i < 5952) → test i=true := check_join b5888 b5920
theorem b5856_5952 : (i : ℕ) → (5856 ≤ i) → (i < 5952) → test i=true := check_join b5856 b5888_5952
theorem b5952_6016 : (i : ℕ) → (5952 ≤ i) → (i < 6016) → test i=true := check_join b5952 b5984
theorem b6016_6080 : (i : ℕ) → (6016 ≤ i) → (i < 6080) → test i=true := check_join b6016 b6048
theorem b5952_6080 : (i : ℕ) → (5952 ≤ i) → (i < 6080) → test i=true := check_join b5952_6016 b6016_6080
theorem b5856_6080 : (i : ℕ) → (5856 ≤ i) → (i < 6080) → test i=true := check_join b5856_5952 b5952_6080
theorem b6080_6144 : (i : ℕ) → (6080 ≤ i) → (i < 6144) → test i=true := check_join b6080 b6112
theorem b6144_6208 : (i : ℕ) → (6144 ≤ i) → (i < 6208) → test i=true := check_join b6144 b6176
theorem b6080_6208 : (i : ℕ) → (6080 ≤ i) → (i < 6208) → test i=true := check_join b6080_6144 b6144_6208
theorem b6208_6272 : (i : ℕ) → (6208 ≤ i) → (i < 6272) → test i=true := check_join b6208 b6240
theorem b6272_6336 : (i : ℕ) → (6272 ≤ i) → (i < 6336) → test i=true := check_join b6272 b6304
theorem b6208_6336 : (i : ℕ) → (6208 ≤ i) → (i < 6336) → test i=true := check_join b6208_6272 b6272_6336
theorem b6080_6336 : (i : ℕ) → (6080 ≤ i) → (i < 6336) → test i=true := check_join b6080_6208 b6208_6336
theorem b5856_6336 : (i : ℕ) → (5856 ≤ i) → (i < 6336) → test i=true := check_join b5856_6080 b6080_6336
theorem b6336_6400 : (i : ℕ) → (6336 ≤ i) → (i < 6400) → test i=true := check_join b6336 b6368
theorem b6400_6464 : (i : ℕ) → (6400 ≤ i) → (i < 6464) → test i=true := check_join b6400 b6432
theorem b6336_6464 : (i : ℕ) → (6336 ≤ i) → (i < 6464) → test i=true := check_join b6336_6400 b6400_6464
theorem b6464_6528 : (i : ℕ) → (6464 ≤ i) → (i < 6528) → test i=true := check_join b6464 b6496
theorem b6528_6592 : (i : ℕ) → (6528 ≤ i) → (i < 6592) → test i=true := check_join b6528 b6560
theorem b6464_6592 : (i : ℕ) → (6464 ≤ i) → (i < 6592) → test i=true := check_join b6464_6528 b6528_6592
theorem b6336_6592 : (i : ℕ) → (6336 ≤ i) → (i < 6592) → test i=true := check_join b6336_6464 b6464_6592
theorem b6592_6656 : (i : ℕ) → (6592 ≤ i) → (i < 6656) → test i=true := check_join b6592 b6624
theorem b6656_6720 : (i : ℕ) → (6656 ≤ i) → (i < 6720) → test i=true := check_join b6656 b6688
theorem b6592_6720 : (i : ℕ) → (6592 ≤ i) → (i < 6720) → test i=true := check_join b6592_6656 b6656_6720
theorem b6720_6784 : (i : ℕ) → (6720 ≤ i) → (i < 6784) → test i=true := check_join b6720 b6752
theorem b6784_6848 : (i : ℕ) → (6784 ≤ i) → (i < 6848) → test i=true := check_join b6784 b6816
theorem b6720_6848 : (i : ℕ) → (6720 ≤ i) → (i < 6848) → test i=true := check_join b6720_6784 b6784_6848
theorem b6592_6848 : (i : ℕ) → (6592 ≤ i) → (i < 6848) → test i=true := check_join b6592_6720 b6720_6848
theorem b6336_6848 : (i : ℕ) → (6336 ≤ i) → (i < 6848) → test i=true := check_join b6336_6592 b6592_6848
theorem b5856_6848 : (i : ℕ) → (5856 ≤ i) → (i < 6848) → test i=true := check_join b5856_6336 b6336_6848
theorem b6880_6944 : (i : ℕ) → (6880 ≤ i) → (i < 6944) → test i=true := check_join b6880 b6912
theorem b6848_6944 : (i : ℕ) → (6848 ≤ i) → (i < 6944) → test i=true := check_join b6848 b6880_6944
theorem b6944_7008 : (i : ℕ) → (6944 ≤ i) → (i < 7008) → test i=true := check_join b6944 b6976
theorem b7008_7072 : (i : ℕ) → (7008 ≤ i) → (i < 7072) → test i=true := check_join b7008 b7040
theorem b6944_7072 : (i : ℕ) → (6944 ≤ i) → (i < 7072) → test i=true := check_join b6944_7008 b7008_7072
theorem b6848_7072 : (i : ℕ) → (6848 ≤ i) → (i < 7072) → test i=true := check_join b6848_6944 b6944_7072
theorem b7072_7136 : (i : ℕ) → (7072 ≤ i) → (i < 7136) → test i=true := check_join b7072 b7104
theorem b7136_7200 : (i : ℕ) → (7136 ≤ i) → (i < 7200) → test i=true := check_join b7136 b7168
theorem b7072_7200 : (i : ℕ) → (7072 ≤ i) → (i < 7200) → test i=true := check_join b7072_7136 b7136_7200
theorem b7200_7264 : (i : ℕ) → (7200 ≤ i) → (i < 7264) → test i=true := check_join b7200 b7232
theorem b7264_7328 : (i : ℕ) → (7264 ≤ i) → (i < 7328) → test i=true := check_join b7264 b7296
theorem b7200_7328 : (i : ℕ) → (7200 ≤ i) → (i < 7328) → test i=true := check_join b7200_7264 b7264_7328
theorem b7072_7328 : (i : ℕ) → (7072 ≤ i) → (i < 7328) → test i=true := check_join b7072_7200 b7200_7328
theorem b6848_7328 : (i : ℕ) → (6848 ≤ i) → (i < 7328) → test i=true := check_join b6848_7072 b7072_7328
theorem b7328_7392 : (i : ℕ) → (7328 ≤ i) → (i < 7392) → test i=true := check_join b7328 b7360
theorem b7392_7456 : (i : ℕ) → (7392 ≤ i) → (i < 7456) → test i=true := check_join b7392 b7424
theorem b7328_7456 : (i : ℕ) → (7328 ≤ i) → (i < 7456) → test i=true := check_join b7328_7392 b7392_7456
theorem b7456_7520 : (i : ℕ) → (7456 ≤ i) → (i < 7520) → test i=true := check_join b7456 b7488
theorem b7520_7584 : (i : ℕ) → (7520 ≤ i) → (i < 7584) → test i=true := check_join b7520 b7552
theorem b7456_7584 : (i : ℕ) → (7456 ≤ i) → (i < 7584) → test i=true := check_join b7456_7520 b7520_7584
theorem b7328_7584 : (i : ℕ) → (7328 ≤ i) → (i < 7584) → test i=true := check_join b7328_7456 b7456_7584
theorem b7584_7648 : (i : ℕ) → (7584 ≤ i) → (i < 7648) → test i=true := check_join b7584 b7616
theorem b7648_7712 : (i : ℕ) → (7648 ≤ i) → (i < 7712) → test i=true := check_join b7648 b7680
theorem b7584_7712 : (i : ℕ) → (7584 ≤ i) → (i < 7712) → test i=true := check_join b7584_7648 b7648_7712
theorem b7712_7776 : (i : ℕ) → (7712 ≤ i) → (i < 7776) → test i=true := check_join b7712 b7744
theorem b7776_7836 : (i : ℕ) → (7776 ≤ i) → (i < 7836) → test i=true := check_join b7776 b7808
theorem b7712_7836 : (i : ℕ) → (7712 ≤ i) → (i < 7836) → test i=true := check_join b7712_7776 b7776_7836
theorem b7584_7836 : (i : ℕ) → (7584 ≤ i) → (i < 7836) → test i=true := check_join b7584_7712 b7712_7836
theorem b7328_7836 : (i : ℕ) → (7328 ≤ i) → (i < 7836) → test i=true := check_join b7328_7584 b7584_7836
theorem b6848_7836 : (i : ℕ) → (6848 ≤ i) → (i < 7836) → test i=true := check_join b6848_7328 b7328_7836
theorem b5856_7836 : (i : ℕ) → (5856 ≤ i) → (i < 7836) → test i=true := check_join b5856_6848 b6848_7836
theorem b3904_7836 : (i : ℕ) → (3904 ≤ i) → (i < 7836) → test i=true := check_join b3904_5856 b5856_7836
theorem b0_7836 : (i : ℕ) → (0 ≤ i) → (i < 7836) → test i=true := check_join b0_3904 b3904_7836
theorem sound (i : ℕ) (h : i<7836) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_7836 j (Nat.zero_le _) hj) i h
end FiroozCount.IndependentCubicLeaves15
#print axioms FiroozCount.IndependentCubicLeaves15.sound
