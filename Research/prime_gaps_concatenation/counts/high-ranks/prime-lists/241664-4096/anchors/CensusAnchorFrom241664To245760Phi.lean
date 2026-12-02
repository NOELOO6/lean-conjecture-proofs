import CensusAnchorFrom241664To245760Check0
import CensusAnchorFrom241664To245760Check1
import CensusAnchorFrom241664To245760Check2
import CensusAnchorFrom241664To245760Check3
import CensusAnchorFrom241664To245760Check4
import CensusAnchorFrom241664To245760Check5
import CensusAnchorFrom241664To245760Check6
import CensusAnchorFrom241664To245760Check7
import CensusAnchorFrom241664To245760Check8
import CensusAnchorFrom241664To245760Check9
import CensusAnchorFrom241664To245760Check10
import CensusAnchorFrom241664To245760Check11
import CensusAnchorFrom241664To245760Check12
import CensusAnchorFrom241664To245760Check13
import CensusAnchorFrom241664To245760Check14
import CensusAnchorFrom241664To245760Check15
import CensusAnchorFrom241664To245760Check16
import CensusAnchorFrom241664To245760Check17
import CensusAnchorFrom241664To245760Check18
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom241664To245760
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
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b864_1024 : (i : ℕ) → (864 ≤ i) → (i < 1024) → test i=true := check_join b864_928 b928_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1024_1184 : (i : ℕ) → (1024 ≤ i) → (i < 1184) → test i=true := check_join b1024_1088 b1088_1184
theorem b864_1184 : (i : ℕ) → (864 ≤ i) → (i < 1184) → test i=true := check_join b864_1024 b1024_1184
theorem b576_1184 : (i : ℕ) → (576 ≤ i) → (i < 1184) → test i=true := check_join b576_864 b864_1184
theorem b0_1184 : (i : ℕ) → (0 ≤ i) → (i < 1184) → test i=true := check_join b0_576 b576_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1312_1472 : (i : ℕ) → (1312 ≤ i) → (i < 1472) → test i=true := check_join b1312_1376 b1376_1472
theorem b1184_1472 : (i : ℕ) → (1184 ≤ i) → (i < 1472) → test i=true := check_join b1184_1312 b1312_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1472_1600 : (i : ℕ) → (1472 ≤ i) → (i < 1600) → test i=true := check_join b1472_1536 b1536_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1664_1760 : (i : ℕ) → (1664 ≤ i) → (i < 1760) → test i=true := check_join b1664 b1696_1760
theorem b1600_1760 : (i : ℕ) → (1600 ≤ i) → (i < 1760) → test i=true := check_join b1600_1664 b1664_1760
theorem b1472_1760 : (i : ℕ) → (1472 ≤ i) → (i < 1760) → test i=true := check_join b1472_1600 b1600_1760
theorem b1184_1760 : (i : ℕ) → (1184 ≤ i) → (i < 1760) → test i=true := check_join b1184_1472 b1472_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1760_1888 : (i : ℕ) → (1760 ≤ i) → (i < 1888) → test i=true := check_join b1760_1824 b1824_1888
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1952_2048 : (i : ℕ) → (1952 ≤ i) → (i < 2048) → test i=true := check_join b1952 b1984_2048
theorem b1888_2048 : (i : ℕ) → (1888 ≤ i) → (i < 2048) → test i=true := check_join b1888_1952 b1952_2048
theorem b1760_2048 : (i : ℕ) → (1760 ≤ i) → (i < 2048) → test i=true := check_join b1760_1888 b1888_2048
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2112_2208 : (i : ℕ) → (2112 ≤ i) → (i < 2208) → test i=true := check_join b2112 b2144_2208
theorem b2048_2208 : (i : ℕ) → (2048 ≤ i) → (i < 2208) → test i=true := check_join b2048_2112 b2112_2208
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2208_2368 : (i : ℕ) → (2208 ≤ i) → (i < 2368) → test i=true := check_join b2208_2272 b2272_2368
theorem b2048_2368 : (i : ℕ) → (2048 ≤ i) → (i < 2368) → test i=true := check_join b2048_2208 b2208_2368
theorem b1760_2368 : (i : ℕ) → (1760 ≤ i) → (i < 2368) → test i=true := check_join b1760_2048 b2048_2368
theorem b1184_2368 : (i : ℕ) → (1184 ≤ i) → (i < 2368) → test i=true := check_join b1184_1760 b1760_2368
theorem b0_2368 : (i : ℕ) → (0 ≤ i) → (i < 2368) → test i=true := check_join b0_1184 b1184_2368
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2368_2496 : (i : ℕ) → (2368 ≤ i) → (i < 2496) → test i=true := check_join b2368_2432 b2432_2496
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2560_2656 : (i : ℕ) → (2560 ≤ i) → (i < 2656) → test i=true := check_join b2560 b2592_2656
theorem b2496_2656 : (i : ℕ) → (2496 ≤ i) → (i < 2656) → test i=true := check_join b2496_2560 b2560_2656
theorem b2368_2656 : (i : ℕ) → (2368 ≤ i) → (i < 2656) → test i=true := check_join b2368_2496 b2496_2656
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2656_2784 : (i : ℕ) → (2656 ≤ i) → (i < 2784) → test i=true := check_join b2656_2720 b2720_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2784_2944 : (i : ℕ) → (2784 ≤ i) → (i < 2944) → test i=true := check_join b2784_2848 b2848_2944
theorem b2656_2944 : (i : ℕ) → (2656 ≤ i) → (i < 2944) → test i=true := check_join b2656_2784 b2784_2944
theorem b2368_2944 : (i : ℕ) → (2368 ≤ i) → (i < 2944) → test i=true := check_join b2368_2656 b2656_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b2944_3072 : (i : ℕ) → (2944 ≤ i) → (i < 3072) → test i=true := check_join b2944_3008 b3008_3072
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3136_3232 : (i : ℕ) → (3136 ≤ i) → (i < 3232) → test i=true := check_join b3136 b3168_3232
theorem b3072_3232 : (i : ℕ) → (3072 ≤ i) → (i < 3232) → test i=true := check_join b3072_3136 b3136_3232
theorem b2944_3232 : (i : ℕ) → (2944 ≤ i) → (i < 3232) → test i=true := check_join b2944_3072 b3072_3232
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3296_3392 : (i : ℕ) → (3296 ≤ i) → (i < 3392) → test i=true := check_join b3296 b3328_3392
theorem b3232_3392 : (i : ℕ) → (3232 ≤ i) → (i < 3392) → test i=true := check_join b3232_3296 b3296_3392
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3456_3552 : (i : ℕ) → (3456 ≤ i) → (i < 3552) → test i=true := check_join b3456 b3488_3552
theorem b3392_3552 : (i : ℕ) → (3392 ≤ i) → (i < 3552) → test i=true := check_join b3392_3456 b3456_3552
theorem b3232_3552 : (i : ℕ) → (3232 ≤ i) → (i < 3552) → test i=true := check_join b3232_3392 b3392_3552
theorem b2944_3552 : (i : ℕ) → (2944 ≤ i) → (i < 3552) → test i=true := check_join b2944_3232 b3232_3552
theorem b2368_3552 : (i : ℕ) → (2368 ≤ i) → (i < 3552) → test i=true := check_join b2368_2944 b2944_3552
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3552_3680 : (i : ℕ) → (3552 ≤ i) → (i < 3680) → test i=true := check_join b3552_3616 b3616_3680
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3744_3840 : (i : ℕ) → (3744 ≤ i) → (i < 3840) → test i=true := check_join b3744 b3776_3840
theorem b3680_3840 : (i : ℕ) → (3680 ≤ i) → (i < 3840) → test i=true := check_join b3680_3744 b3744_3840
theorem b3552_3840 : (i : ℕ) → (3552 ≤ i) → (i < 3840) → test i=true := check_join b3552_3680 b3680_3840
theorem b3840_3904 : (i : ℕ) → (3840 ≤ i) → (i < 3904) → test i=true := check_join b3840 b3872
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3840_3968 : (i : ℕ) → (3840 ≤ i) → (i < 3968) → test i=true := check_join b3840_3904 b3904_3968
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4032_4128 : (i : ℕ) → (4032 ≤ i) → (i < 4128) → test i=true := check_join b4032 b4064_4128
theorem b3968_4128 : (i : ℕ) → (3968 ≤ i) → (i < 4128) → test i=true := check_join b3968_4032 b4032_4128
theorem b3840_4128 : (i : ℕ) → (3840 ≤ i) → (i < 4128) → test i=true := check_join b3840_3968 b3968_4128
theorem b3552_4128 : (i : ℕ) → (3552 ≤ i) → (i < 4128) → test i=true := check_join b3552_3840 b3840_4128
theorem b4128_4192 : (i : ℕ) → (4128 ≤ i) → (i < 4192) → test i=true := check_join b4128 b4160
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4128_4256 : (i : ℕ) → (4128 ≤ i) → (i < 4256) → test i=true := check_join b4128_4192 b4192_4256
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4320_4416 : (i : ℕ) → (4320 ≤ i) → (i < 4416) → test i=true := check_join b4320 b4352_4416
theorem b4256_4416 : (i : ℕ) → (4256 ≤ i) → (i < 4416) → test i=true := check_join b4256_4320 b4320_4416
theorem b4128_4416 : (i : ℕ) → (4128 ≤ i) → (i < 4416) → test i=true := check_join b4128_4256 b4256_4416
theorem b4416_4480 : (i : ℕ) → (4416 ≤ i) → (i < 4480) → test i=true := check_join b4416 b4448
theorem b4512_4576 : (i : ℕ) → (4512 ≤ i) → (i < 4576) → test i=true := check_join b4512 b4544
theorem b4480_4576 : (i : ℕ) → (4480 ≤ i) → (i < 4576) → test i=true := check_join b4480 b4512_4576
theorem b4416_4576 : (i : ℕ) → (4416 ≤ i) → (i < 4576) → test i=true := check_join b4416_4480 b4480_4576
theorem b4576_4640 : (i : ℕ) → (4576 ≤ i) → (i < 4640) → test i=true := check_join b4576 b4608
theorem b4672_4706 : (i : ℕ) → (4672 ≤ i) → (i < 4706) → test i=true := check_join b4672 b4704
theorem b4640_4706 : (i : ℕ) → (4640 ≤ i) → (i < 4706) → test i=true := check_join b4640 b4672_4706
theorem b4576_4706 : (i : ℕ) → (4576 ≤ i) → (i < 4706) → test i=true := check_join b4576_4640 b4640_4706
theorem b4416_4706 : (i : ℕ) → (4416 ≤ i) → (i < 4706) → test i=true := check_join b4416_4576 b4576_4706
theorem b4128_4706 : (i : ℕ) → (4128 ≤ i) → (i < 4706) → test i=true := check_join b4128_4416 b4416_4706
theorem b3552_4706 : (i : ℕ) → (3552 ≤ i) → (i < 4706) → test i=true := check_join b3552_4128 b4128_4706
theorem b2368_4706 : (i : ℕ) → (2368 ≤ i) → (i < 4706) → test i=true := check_join b2368_3552 b3552_4706
theorem b0_4706 : (i : ℕ) → (0 ≤ i) → (i < 4706) → test i=true := check_join b0_2368 b2368_4706
theorem sound (i : ℕ) (h : i<4706) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4706 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom241664To245760
#print axioms FiroozCount.CensusAnchorFrom241664To245760.sound
