import CensusAnchorFrom270336To274432Check0
import CensusAnchorFrom270336To274432Check1
import CensusAnchorFrom270336To274432Check2
import CensusAnchorFrom270336To274432Check3
import CensusAnchorFrom270336To274432Check4
import CensusAnchorFrom270336To274432Check5
import CensusAnchorFrom270336To274432Check6
import CensusAnchorFrom270336To274432Check7
import CensusAnchorFrom270336To274432Check8
import CensusAnchorFrom270336To274432Check9
import CensusAnchorFrom270336To274432Check10
import CensusAnchorFrom270336To274432Check11
import CensusAnchorFrom270336To274432Check12
import CensusAnchorFrom270336To274432Check13
import CensusAnchorFrom270336To274432Check14
import CensusAnchorFrom270336To274432Check15
import CensusAnchorFrom270336To274432Check16
import CensusAnchorFrom270336To274432Check17
import CensusAnchorFrom270336To274432Check18
import CensusAnchorFrom270336To274432Check19
import CensusAnchorFrom270336To274432Check20
import CensusAnchorFrom270336To274432Check21
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom270336To274432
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
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b832_1024 : (i : ℕ) → (832 ≤ i) → (i < 1024) → test i=true := check_join b832_928 b928_1024
theorem b672_1024 : (i : ℕ) → (672 ≤ i) → (i < 1024) → test i=true := check_join b672_832 b832_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1024_1184 : (i : ℕ) → (1024 ≤ i) → (i < 1184) → test i=true := check_join b1024_1088 b1088_1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1184_1376 : (i : ℕ) → (1184 ≤ i) → (i < 1376) → test i=true := check_join b1184_1280 b1280_1376
theorem b1024_1376 : (i : ℕ) → (1024 ≤ i) → (i < 1376) → test i=true := check_join b1024_1184 b1184_1376
theorem b672_1376 : (i : ℕ) → (672 ≤ i) → (i < 1376) → test i=true := check_join b672_1024 b1024_1376
theorem b0_1376 : (i : ℕ) → (0 ≤ i) → (i < 1376) → test i=true := check_join b0_672 b672_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1440_1536 : (i : ℕ) → (1440 ≤ i) → (i < 1536) → test i=true := check_join b1440 b1472_1536
theorem b1376_1536 : (i : ℕ) → (1376 ≤ i) → (i < 1536) → test i=true := check_join b1376_1440 b1440_1536
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1632_1728 : (i : ℕ) → (1632 ≤ i) → (i < 1728) → test i=true := check_join b1632 b1664_1728
theorem b1536_1728 : (i : ℕ) → (1536 ≤ i) → (i < 1728) → test i=true := check_join b1536_1632 b1632_1728
theorem b1376_1728 : (i : ℕ) → (1376 ≤ i) → (i < 1728) → test i=true := check_join b1376_1536 b1536_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1792_1888 : (i : ℕ) → (1792 ≤ i) → (i < 1888) → test i=true := check_join b1792 b1824_1888
theorem b1728_1888 : (i : ℕ) → (1728 ≤ i) → (i < 1888) → test i=true := check_join b1728_1792 b1792_1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b1888_2080 : (i : ℕ) → (1888 ≤ i) → (i < 2080) → test i=true := check_join b1888_1984 b1984_2080
theorem b1728_2080 : (i : ℕ) → (1728 ≤ i) → (i < 2080) → test i=true := check_join b1728_1888 b1888_2080
theorem b1376_2080 : (i : ℕ) → (1376 ≤ i) → (i < 2080) → test i=true := check_join b1376_1728 b1728_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2144_2240 : (i : ℕ) → (2144 ≤ i) → (i < 2240) → test i=true := check_join b2144 b2176_2240
theorem b2080_2240 : (i : ℕ) → (2080 ≤ i) → (i < 2240) → test i=true := check_join b2080_2144 b2144_2240
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2336_2432 : (i : ℕ) → (2336 ≤ i) → (i < 2432) → test i=true := check_join b2336 b2368_2432
theorem b2240_2432 : (i : ℕ) → (2240 ≤ i) → (i < 2432) → test i=true := check_join b2240_2336 b2336_2432
theorem b2080_2432 : (i : ℕ) → (2080 ≤ i) → (i < 2432) → test i=true := check_join b2080_2240 b2240_2432
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2432_2592 : (i : ℕ) → (2432 ≤ i) → (i < 2592) → test i=true := check_join b2432_2496 b2496_2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2592_2784 : (i : ℕ) → (2592 ≤ i) → (i < 2784) → test i=true := check_join b2592_2688 b2688_2784
theorem b2432_2784 : (i : ℕ) → (2432 ≤ i) → (i < 2784) → test i=true := check_join b2432_2592 b2592_2784
theorem b2080_2784 : (i : ℕ) → (2080 ≤ i) → (i < 2784) → test i=true := check_join b2080_2432 b2432_2784
theorem b1376_2784 : (i : ℕ) → (1376 ≤ i) → (i < 2784) → test i=true := check_join b1376_2080 b2080_2784
theorem b0_2784 : (i : ℕ) → (0 ≤ i) → (i < 2784) → test i=true := check_join b0_1376 b1376_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2784_2944 : (i : ℕ) → (2784 ≤ i) → (i < 2944) → test i=true := check_join b2784_2848 b2848_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3008_3104 : (i : ℕ) → (3008 ≤ i) → (i < 3104) → test i=true := check_join b3008 b3040_3104
theorem b2944_3104 : (i : ℕ) → (2944 ≤ i) → (i < 3104) → test i=true := check_join b2944_3008 b3008_3104
theorem b2784_3104 : (i : ℕ) → (2784 ≤ i) → (i < 3104) → test i=true := check_join b2784_2944 b2944_3104
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3168_3264 : (i : ℕ) → (3168 ≤ i) → (i < 3264) → test i=true := check_join b3168 b3200_3264
theorem b3104_3264 : (i : ℕ) → (3104 ≤ i) → (i < 3264) → test i=true := check_join b3104_3168 b3168_3264
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3264_3360 : (i : ℕ) → (3264 ≤ i) → (i < 3360) → test i=true := check_join b3264 b3296_3360
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3360_3456 : (i : ℕ) → (3360 ≤ i) → (i < 3456) → test i=true := check_join b3360 b3392_3456
theorem b3264_3456 : (i : ℕ) → (3264 ≤ i) → (i < 3456) → test i=true := check_join b3264_3360 b3360_3456
theorem b3104_3456 : (i : ℕ) → (3104 ≤ i) → (i < 3456) → test i=true := check_join b3104_3264 b3264_3456
theorem b2784_3456 : (i : ℕ) → (2784 ≤ i) → (i < 3456) → test i=true := check_join b2784_3104 b3104_3456
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3520_3616 : (i : ℕ) → (3520 ≤ i) → (i < 3616) → test i=true := check_join b3520 b3552_3616
theorem b3456_3616 : (i : ℕ) → (3456 ≤ i) → (i < 3616) → test i=true := check_join b3456_3520 b3520_3616
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3616_3712 : (i : ℕ) → (3616 ≤ i) → (i < 3712) → test i=true := check_join b3616 b3648_3712
theorem b3744_3808 : (i : ℕ) → (3744 ≤ i) → (i < 3808) → test i=true := check_join b3744 b3776
theorem b3712_3808 : (i : ℕ) → (3712 ≤ i) → (i < 3808) → test i=true := check_join b3712 b3744_3808
theorem b3616_3808 : (i : ℕ) → (3616 ≤ i) → (i < 3808) → test i=true := check_join b3616_3712 b3712_3808
theorem b3456_3808 : (i : ℕ) → (3456 ≤ i) → (i < 3808) → test i=true := check_join b3456_3616 b3616_3808
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3872_3968 : (i : ℕ) → (3872 ≤ i) → (i < 3968) → test i=true := check_join b3872 b3904_3968
theorem b3808_3968 : (i : ℕ) → (3808 ≤ i) → (i < 3968) → test i=true := check_join b3808_3872 b3872_3968
theorem b4000_4064 : (i : ℕ) → (4000 ≤ i) → (i < 4064) → test i=true := check_join b4000 b4032
theorem b3968_4064 : (i : ℕ) → (3968 ≤ i) → (i < 4064) → test i=true := check_join b3968 b4000_4064
theorem b4096_4160 : (i : ℕ) → (4096 ≤ i) → (i < 4160) → test i=true := check_join b4096 b4128
theorem b4064_4160 : (i : ℕ) → (4064 ≤ i) → (i < 4160) → test i=true := check_join b4064 b4096_4160
theorem b3968_4160 : (i : ℕ) → (3968 ≤ i) → (i < 4160) → test i=true := check_join b3968_4064 b4064_4160
theorem b3808_4160 : (i : ℕ) → (3808 ≤ i) → (i < 4160) → test i=true := check_join b3808_3968 b3968_4160
theorem b3456_4160 : (i : ℕ) → (3456 ≤ i) → (i < 4160) → test i=true := check_join b3456_3808 b3808_4160
theorem b2784_4160 : (i : ℕ) → (2784 ≤ i) → (i < 4160) → test i=true := check_join b2784_3456 b3456_4160
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4224_4320 : (i : ℕ) → (4224 ≤ i) → (i < 4320) → test i=true := check_join b4224 b4256_4320
theorem b4160_4320 : (i : ℕ) → (4160 ≤ i) → (i < 4320) → test i=true := check_join b4160_4224 b4224_4320
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4320_4416 : (i : ℕ) → (4320 ≤ i) → (i < 4416) → test i=true := check_join b4320 b4352_4416
theorem b4448_4512 : (i : ℕ) → (4448 ≤ i) → (i < 4512) → test i=true := check_join b4448 b4480
theorem b4416_4512 : (i : ℕ) → (4416 ≤ i) → (i < 4512) → test i=true := check_join b4416 b4448_4512
theorem b4320_4512 : (i : ℕ) → (4320 ≤ i) → (i < 4512) → test i=true := check_join b4320_4416 b4416_4512
theorem b4160_4512 : (i : ℕ) → (4160 ≤ i) → (i < 4512) → test i=true := check_join b4160_4320 b4320_4512
theorem b4512_4576 : (i : ℕ) → (4512 ≤ i) → (i < 4576) → test i=true := check_join b4512 b4544
theorem b4608_4672 : (i : ℕ) → (4608 ≤ i) → (i < 4672) → test i=true := check_join b4608 b4640
theorem b4576_4672 : (i : ℕ) → (4576 ≤ i) → (i < 4672) → test i=true := check_join b4576 b4608_4672
theorem b4512_4672 : (i : ℕ) → (4512 ≤ i) → (i < 4672) → test i=true := check_join b4512_4576 b4576_4672
theorem b4704_4768 : (i : ℕ) → (4704 ≤ i) → (i < 4768) → test i=true := check_join b4704 b4736
theorem b4672_4768 : (i : ℕ) → (4672 ≤ i) → (i < 4768) → test i=true := check_join b4672 b4704_4768
theorem b4800_4864 : (i : ℕ) → (4800 ≤ i) → (i < 4864) → test i=true := check_join b4800 b4832
theorem b4768_4864 : (i : ℕ) → (4768 ≤ i) → (i < 4864) → test i=true := check_join b4768 b4800_4864
theorem b4672_4864 : (i : ℕ) → (4672 ≤ i) → (i < 4864) → test i=true := check_join b4672_4768 b4768_4864
theorem b4512_4864 : (i : ℕ) → (4512 ≤ i) → (i < 4864) → test i=true := check_join b4512_4672 b4672_4864
theorem b4160_4864 : (i : ℕ) → (4160 ≤ i) → (i < 4864) → test i=true := check_join b4160_4512 b4512_4864
theorem b4864_4928 : (i : ℕ) → (4864 ≤ i) → (i < 4928) → test i=true := check_join b4864 b4896
theorem b4960_5024 : (i : ℕ) → (4960 ≤ i) → (i < 5024) → test i=true := check_join b4960 b4992
theorem b4928_5024 : (i : ℕ) → (4928 ≤ i) → (i < 5024) → test i=true := check_join b4928 b4960_5024
theorem b4864_5024 : (i : ℕ) → (4864 ≤ i) → (i < 5024) → test i=true := check_join b4864_4928 b4928_5024
theorem b5056_5120 : (i : ℕ) → (5056 ≤ i) → (i < 5120) → test i=true := check_join b5056 b5088
theorem b5024_5120 : (i : ℕ) → (5024 ≤ i) → (i < 5120) → test i=true := check_join b5024 b5056_5120
theorem b5152_5216 : (i : ℕ) → (5152 ≤ i) → (i < 5216) → test i=true := check_join b5152 b5184
theorem b5120_5216 : (i : ℕ) → (5120 ≤ i) → (i < 5216) → test i=true := check_join b5120 b5152_5216
theorem b5024_5216 : (i : ℕ) → (5024 ≤ i) → (i < 5216) → test i=true := check_join b5024_5120 b5120_5216
theorem b4864_5216 : (i : ℕ) → (4864 ≤ i) → (i < 5216) → test i=true := check_join b4864_5024 b5024_5216
theorem b5216_5280 : (i : ℕ) → (5216 ≤ i) → (i < 5280) → test i=true := check_join b5216 b5248
theorem b5312_5376 : (i : ℕ) → (5312 ≤ i) → (i < 5376) → test i=true := check_join b5312 b5344
theorem b5280_5376 : (i : ℕ) → (5280 ≤ i) → (i < 5376) → test i=true := check_join b5280 b5312_5376
theorem b5216_5376 : (i : ℕ) → (5216 ≤ i) → (i < 5376) → test i=true := check_join b5216_5280 b5280_5376
theorem b5408_5472 : (i : ℕ) → (5408 ≤ i) → (i < 5472) → test i=true := check_join b5408 b5440
theorem b5376_5472 : (i : ℕ) → (5376 ≤ i) → (i < 5472) → test i=true := check_join b5376 b5408_5472
theorem b5504_5541 : (i : ℕ) → (5504 ≤ i) → (i < 5541) → test i=true := check_join b5504 b5536
theorem b5472_5541 : (i : ℕ) → (5472 ≤ i) → (i < 5541) → test i=true := check_join b5472 b5504_5541
theorem b5376_5541 : (i : ℕ) → (5376 ≤ i) → (i < 5541) → test i=true := check_join b5376_5472 b5472_5541
theorem b5216_5541 : (i : ℕ) → (5216 ≤ i) → (i < 5541) → test i=true := check_join b5216_5376 b5376_5541
theorem b4864_5541 : (i : ℕ) → (4864 ≤ i) → (i < 5541) → test i=true := check_join b4864_5216 b5216_5541
theorem b4160_5541 : (i : ℕ) → (4160 ≤ i) → (i < 5541) → test i=true := check_join b4160_4864 b4864_5541
theorem b2784_5541 : (i : ℕ) → (2784 ≤ i) → (i < 5541) → test i=true := check_join b2784_4160 b4160_5541
theorem b0_5541 : (i : ℕ) → (0 ≤ i) → (i < 5541) → test i=true := check_join b0_2784 b2784_5541
theorem sound (i : ℕ) (h : i<5541) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5541 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom270336To274432
#print axioms FiroozCount.CensusAnchorFrom270336To274432.sound
