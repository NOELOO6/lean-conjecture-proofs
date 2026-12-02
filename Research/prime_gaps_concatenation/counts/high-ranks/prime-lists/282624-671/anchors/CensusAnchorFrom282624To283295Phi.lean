import CensusAnchorFrom282624To283295Check0
import CensusAnchorFrom282624To283295Check1
import CensusAnchorFrom282624To283295Check2
import CensusAnchorFrom282624To283295Check3
import CensusAnchorFrom282624To283295Check4
import CensusAnchorFrom282624To283295Check5
import CensusAnchorFrom282624To283295Check6
import CensusAnchorFrom282624To283295Check7
import CensusAnchorFrom282624To283295Check8
import CensusAnchorFrom282624To283295Check9
import CensusAnchorFrom282624To283295Check10
import CensusAnchorFrom282624To283295Check11
import CensusAnchorFrom282624To283295Check12
import CensusAnchorFrom282624To283295Check13
import CensusAnchorFrom282624To283295Check14
import CensusAnchorFrom282624To283295Check15
import CensusAnchorFrom282624To283295Check16
import CensusAnchorFrom282624To283295Check17
import CensusAnchorFrom282624To283295Check18
import CensusAnchorFrom282624To283295Check19
import CensusAnchorFrom282624To283295Check20
import CensusAnchorFrom282624To283295Check21
import CensusAnchorFrom282624To283295Check22
import CensusAnchorFrom282624To283295Check23
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom282624To283295
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b64_160 : (i : ℕ) → (64 ≤ i) → (i < 160) → test i=true := check_join b64 b96_160
theorem b0_160 : (i : ℕ) → (0 ≤ i) → (i < 160) → test i=true := check_join b0_64 b64_160
theorem b192_256 : (i : ℕ) → (192 ≤ i) → (i < 256) → test i=true := check_join b192 b224
theorem b160_256 : (i : ℕ) → (160 ≤ i) → (i < 256) → test i=true := check_join b160 b192_256
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b256_352 : (i : ℕ) → (256 ≤ i) → (i < 352) → test i=true := check_join b256 b288_352
theorem b160_352 : (i : ℕ) → (160 ≤ i) → (i < 352) → test i=true := check_join b160_256 b256_352
theorem b0_352 : (i : ℕ) → (0 ≤ i) → (i < 352) → test i=true := check_join b0_160 b160_352
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b352_448 : (i : ℕ) → (352 ≤ i) → (i < 448) → test i=true := check_join b352 b384_448
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b352_544 : (i : ℕ) → (352 ≤ i) → (i < 544) → test i=true := check_join b352_448 b448_544
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b544_640 : (i : ℕ) → (544 ≤ i) → (i < 640) → test i=true := check_join b544 b576_640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b640_736 : (i : ℕ) → (640 ≤ i) → (i < 736) → test i=true := check_join b640 b672_736
theorem b544_736 : (i : ℕ) → (544 ≤ i) → (i < 736) → test i=true := check_join b544_640 b640_736
theorem b352_736 : (i : ℕ) → (352 ≤ i) → (i < 736) → test i=true := check_join b352_544 b544_736
theorem b0_736 : (i : ℕ) → (0 ≤ i) → (i < 736) → test i=true := check_join b0_352 b352_736
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b800_896 : (i : ℕ) → (800 ≤ i) → (i < 896) → test i=true := check_join b800 b832_896
theorem b736_896 : (i : ℕ) → (736 ≤ i) → (i < 896) → test i=true := check_join b736_800 b800_896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b896_1088 : (i : ℕ) → (896 ≤ i) → (i < 1088) → test i=true := check_join b896_992 b992_1088
theorem b736_1088 : (i : ℕ) → (736 ≤ i) → (i < 1088) → test i=true := check_join b736_896 b896_1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1088_1280 : (i : ℕ) → (1088 ≤ i) → (i < 1280) → test i=true := check_join b1088_1184 b1184_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1280_1472 : (i : ℕ) → (1280 ≤ i) → (i < 1472) → test i=true := check_join b1280_1376 b1376_1472
theorem b1088_1472 : (i : ℕ) → (1088 ≤ i) → (i < 1472) → test i=true := check_join b1088_1280 b1280_1472
theorem b736_1472 : (i : ℕ) → (736 ≤ i) → (i < 1472) → test i=true := check_join b736_1088 b1088_1472
theorem b0_1472 : (i : ℕ) → (0 ≤ i) → (i < 1472) → test i=true := check_join b0_736 b736_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1472_1632 : (i : ℕ) → (1472 ≤ i) → (i < 1632) → test i=true := check_join b1472_1536 b1536_1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1632_1728 : (i : ℕ) → (1632 ≤ i) → (i < 1728) → test i=true := check_join b1632 b1664_1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1632_1824 : (i : ℕ) → (1632 ≤ i) → (i < 1824) → test i=true := check_join b1632_1728 b1728_1824
theorem b1472_1824 : (i : ℕ) → (1472 ≤ i) → (i < 1824) → test i=true := check_join b1472_1632 b1632_1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1824_2016 : (i : ℕ) → (1824 ≤ i) → (i < 2016) → test i=true := check_join b1824_1920 b1920_2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2112_2208 : (i : ℕ) → (2112 ≤ i) → (i < 2208) → test i=true := check_join b2112 b2144_2208
theorem b2016_2208 : (i : ℕ) → (2016 ≤ i) → (i < 2208) → test i=true := check_join b2016_2112 b2112_2208
theorem b1824_2208 : (i : ℕ) → (1824 ≤ i) → (i < 2208) → test i=true := check_join b1824_2016 b2016_2208
theorem b1472_2208 : (i : ℕ) → (1472 ≤ i) → (i < 2208) → test i=true := check_join b1472_1824 b1824_2208
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2208_2368 : (i : ℕ) → (2208 ≤ i) → (i < 2368) → test i=true := check_join b2208_2272 b2272_2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2368_2464 : (i : ℕ) → (2368 ≤ i) → (i < 2464) → test i=true := check_join b2368 b2400_2464
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2464_2560 : (i : ℕ) → (2464 ≤ i) → (i < 2560) → test i=true := check_join b2464 b2496_2560
theorem b2368_2560 : (i : ℕ) → (2368 ≤ i) → (i < 2560) → test i=true := check_join b2368_2464 b2464_2560
theorem b2208_2560 : (i : ℕ) → (2208 ≤ i) → (i < 2560) → test i=true := check_join b2208_2368 b2368_2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2560_2656 : (i : ℕ) → (2560 ≤ i) → (i < 2656) → test i=true := check_join b2560 b2592_2656
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2656_2752 : (i : ℕ) → (2656 ≤ i) → (i < 2752) → test i=true := check_join b2656 b2688_2752
theorem b2560_2752 : (i : ℕ) → (2560 ≤ i) → (i < 2752) → test i=true := check_join b2560_2656 b2656_2752
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2752_2848 : (i : ℕ) → (2752 ≤ i) → (i < 2848) → test i=true := check_join b2752 b2784_2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2752_2944 : (i : ℕ) → (2752 ≤ i) → (i < 2944) → test i=true := check_join b2752_2848 b2848_2944
theorem b2560_2944 : (i : ℕ) → (2560 ≤ i) → (i < 2944) → test i=true := check_join b2560_2752 b2752_2944
theorem b2208_2944 : (i : ℕ) → (2208 ≤ i) → (i < 2944) → test i=true := check_join b2208_2560 b2560_2944
theorem b1472_2944 : (i : ℕ) → (1472 ≤ i) → (i < 2944) → test i=true := check_join b1472_2208 b2208_2944
theorem b0_2944 : (i : ℕ) → (0 ≤ i) → (i < 2944) → test i=true := check_join b0_1472 b1472_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3008_3104 : (i : ℕ) → (3008 ≤ i) → (i < 3104) → test i=true := check_join b3008 b3040_3104
theorem b2944_3104 : (i : ℕ) → (2944 ≤ i) → (i < 3104) → test i=true := check_join b2944_3008 b3008_3104
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3104_3200 : (i : ℕ) → (3104 ≤ i) → (i < 3200) → test i=true := check_join b3104 b3136_3200
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3200_3296 : (i : ℕ) → (3200 ≤ i) → (i < 3296) → test i=true := check_join b3200 b3232_3296
theorem b3104_3296 : (i : ℕ) → (3104 ≤ i) → (i < 3296) → test i=true := check_join b3104_3200 b3200_3296
theorem b2944_3296 : (i : ℕ) → (2944 ≤ i) → (i < 3296) → test i=true := check_join b2944_3104 b3104_3296
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3296_3392 : (i : ℕ) → (3296 ≤ i) → (i < 3392) → test i=true := check_join b3296 b3328_3392
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3392_3488 : (i : ℕ) → (3392 ≤ i) → (i < 3488) → test i=true := check_join b3392 b3424_3488
theorem b3296_3488 : (i : ℕ) → (3296 ≤ i) → (i < 3488) → test i=true := check_join b3296_3392 b3392_3488
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3488_3584 : (i : ℕ) → (3488 ≤ i) → (i < 3584) → test i=true := check_join b3488 b3520_3584
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3584_3680 : (i : ℕ) → (3584 ≤ i) → (i < 3680) → test i=true := check_join b3584 b3616_3680
theorem b3488_3680 : (i : ℕ) → (3488 ≤ i) → (i < 3680) → test i=true := check_join b3488_3584 b3584_3680
theorem b3296_3680 : (i : ℕ) → (3296 ≤ i) → (i < 3680) → test i=true := check_join b3296_3488 b3488_3680
theorem b2944_3680 : (i : ℕ) → (2944 ≤ i) → (i < 3680) → test i=true := check_join b2944_3296 b3296_3680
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
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4032_4128 : (i : ℕ) → (4032 ≤ i) → (i < 4128) → test i=true := check_join b4032 b4064_4128
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4128_4224 : (i : ℕ) → (4128 ≤ i) → (i < 4224) → test i=true := check_join b4128 b4160_4224
theorem b4032_4224 : (i : ℕ) → (4032 ≤ i) → (i < 4224) → test i=true := check_join b4032_4128 b4128_4224
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4224_4320 : (i : ℕ) → (4224 ≤ i) → (i < 4320) → test i=true := check_join b4224 b4256_4320
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4320_4416 : (i : ℕ) → (4320 ≤ i) → (i < 4416) → test i=true := check_join b4320 b4352_4416
theorem b4224_4416 : (i : ℕ) → (4224 ≤ i) → (i < 4416) → test i=true := check_join b4224_4320 b4320_4416
theorem b4032_4416 : (i : ℕ) → (4032 ≤ i) → (i < 4416) → test i=true := check_join b4032_4224 b4224_4416
theorem b3680_4416 : (i : ℕ) → (3680 ≤ i) → (i < 4416) → test i=true := check_join b3680_4032 b4032_4416
theorem b2944_4416 : (i : ℕ) → (2944 ≤ i) → (i < 4416) → test i=true := check_join b2944_3680 b3680_4416
theorem b4416_4480 : (i : ℕ) → (4416 ≤ i) → (i < 4480) → test i=true := check_join b4416 b4448
theorem b4512_4576 : (i : ℕ) → (4512 ≤ i) → (i < 4576) → test i=true := check_join b4512 b4544
theorem b4480_4576 : (i : ℕ) → (4480 ≤ i) → (i < 4576) → test i=true := check_join b4480 b4512_4576
theorem b4416_4576 : (i : ℕ) → (4416 ≤ i) → (i < 4576) → test i=true := check_join b4416_4480 b4480_4576
theorem b4608_4672 : (i : ℕ) → (4608 ≤ i) → (i < 4672) → test i=true := check_join b4608 b4640
theorem b4576_4672 : (i : ℕ) → (4576 ≤ i) → (i < 4672) → test i=true := check_join b4576 b4608_4672
theorem b4704_4768 : (i : ℕ) → (4704 ≤ i) → (i < 4768) → test i=true := check_join b4704 b4736
theorem b4672_4768 : (i : ℕ) → (4672 ≤ i) → (i < 4768) → test i=true := check_join b4672 b4704_4768
theorem b4576_4768 : (i : ℕ) → (4576 ≤ i) → (i < 4768) → test i=true := check_join b4576_4672 b4672_4768
theorem b4416_4768 : (i : ℕ) → (4416 ≤ i) → (i < 4768) → test i=true := check_join b4416_4576 b4576_4768
theorem b4800_4864 : (i : ℕ) → (4800 ≤ i) → (i < 4864) → test i=true := check_join b4800 b4832
theorem b4768_4864 : (i : ℕ) → (4768 ≤ i) → (i < 4864) → test i=true := check_join b4768 b4800_4864
theorem b4896_4960 : (i : ℕ) → (4896 ≤ i) → (i < 4960) → test i=true := check_join b4896 b4928
theorem b4864_4960 : (i : ℕ) → (4864 ≤ i) → (i < 4960) → test i=true := check_join b4864 b4896_4960
theorem b4768_4960 : (i : ℕ) → (4768 ≤ i) → (i < 4960) → test i=true := check_join b4768_4864 b4864_4960
theorem b4992_5056 : (i : ℕ) → (4992 ≤ i) → (i < 5056) → test i=true := check_join b4992 b5024
theorem b4960_5056 : (i : ℕ) → (4960 ≤ i) → (i < 5056) → test i=true := check_join b4960 b4992_5056
theorem b5088_5152 : (i : ℕ) → (5088 ≤ i) → (i < 5152) → test i=true := check_join b5088 b5120
theorem b5056_5152 : (i : ℕ) → (5056 ≤ i) → (i < 5152) → test i=true := check_join b5056 b5088_5152
theorem b4960_5152 : (i : ℕ) → (4960 ≤ i) → (i < 5152) → test i=true := check_join b4960_5056 b5056_5152
theorem b4768_5152 : (i : ℕ) → (4768 ≤ i) → (i < 5152) → test i=true := check_join b4768_4960 b4960_5152
theorem b4416_5152 : (i : ℕ) → (4416 ≤ i) → (i < 5152) → test i=true := check_join b4416_4768 b4768_5152
theorem b5184_5248 : (i : ℕ) → (5184 ≤ i) → (i < 5248) → test i=true := check_join b5184 b5216
theorem b5152_5248 : (i : ℕ) → (5152 ≤ i) → (i < 5248) → test i=true := check_join b5152 b5184_5248
theorem b5280_5344 : (i : ℕ) → (5280 ≤ i) → (i < 5344) → test i=true := check_join b5280 b5312
theorem b5248_5344 : (i : ℕ) → (5248 ≤ i) → (i < 5344) → test i=true := check_join b5248 b5280_5344
theorem b5152_5344 : (i : ℕ) → (5152 ≤ i) → (i < 5344) → test i=true := check_join b5152_5248 b5248_5344
theorem b5376_5440 : (i : ℕ) → (5376 ≤ i) → (i < 5440) → test i=true := check_join b5376 b5408
theorem b5344_5440 : (i : ℕ) → (5344 ≤ i) → (i < 5440) → test i=true := check_join b5344 b5376_5440
theorem b5472_5536 : (i : ℕ) → (5472 ≤ i) → (i < 5536) → test i=true := check_join b5472 b5504
theorem b5440_5536 : (i : ℕ) → (5440 ≤ i) → (i < 5536) → test i=true := check_join b5440 b5472_5536
theorem b5344_5536 : (i : ℕ) → (5344 ≤ i) → (i < 5536) → test i=true := check_join b5344_5440 b5440_5536
theorem b5152_5536 : (i : ℕ) → (5152 ≤ i) → (i < 5536) → test i=true := check_join b5152_5344 b5344_5536
theorem b5568_5632 : (i : ℕ) → (5568 ≤ i) → (i < 5632) → test i=true := check_join b5568 b5600
theorem b5536_5632 : (i : ℕ) → (5536 ≤ i) → (i < 5632) → test i=true := check_join b5536 b5568_5632
theorem b5664_5728 : (i : ℕ) → (5664 ≤ i) → (i < 5728) → test i=true := check_join b5664 b5696
theorem b5632_5728 : (i : ℕ) → (5632 ≤ i) → (i < 5728) → test i=true := check_join b5632 b5664_5728
theorem b5536_5728 : (i : ℕ) → (5536 ≤ i) → (i < 5728) → test i=true := check_join b5536_5632 b5632_5728
theorem b5760_5824 : (i : ℕ) → (5760 ≤ i) → (i < 5824) → test i=true := check_join b5760 b5792
theorem b5728_5824 : (i : ℕ) → (5728 ≤ i) → (i < 5824) → test i=true := check_join b5728 b5760_5824
theorem b5856_5906 : (i : ℕ) → (5856 ≤ i) → (i < 5906) → test i=true := check_join b5856 b5888
theorem b5824_5906 : (i : ℕ) → (5824 ≤ i) → (i < 5906) → test i=true := check_join b5824 b5856_5906
theorem b5728_5906 : (i : ℕ) → (5728 ≤ i) → (i < 5906) → test i=true := check_join b5728_5824 b5824_5906
theorem b5536_5906 : (i : ℕ) → (5536 ≤ i) → (i < 5906) → test i=true := check_join b5536_5728 b5728_5906
theorem b5152_5906 : (i : ℕ) → (5152 ≤ i) → (i < 5906) → test i=true := check_join b5152_5536 b5536_5906
theorem b4416_5906 : (i : ℕ) → (4416 ≤ i) → (i < 5906) → test i=true := check_join b4416_5152 b5152_5906
theorem b2944_5906 : (i : ℕ) → (2944 ≤ i) → (i < 5906) → test i=true := check_join b2944_4416 b4416_5906
theorem b0_5906 : (i : ℕ) → (0 ≤ i) → (i < 5906) → test i=true := check_join b0_2944 b2944_5906
theorem sound (i : ℕ) (h : i<5906) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5906 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom282624To283295
#print axioms FiroozCount.CensusAnchorFrom282624To283295.sound
