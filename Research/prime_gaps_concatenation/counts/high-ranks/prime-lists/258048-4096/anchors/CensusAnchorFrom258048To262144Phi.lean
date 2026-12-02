import CensusAnchorFrom258048To262144Check0
import CensusAnchorFrom258048To262144Check1
import CensusAnchorFrom258048To262144Check2
import CensusAnchorFrom258048To262144Check3
import CensusAnchorFrom258048To262144Check4
import CensusAnchorFrom258048To262144Check5
import CensusAnchorFrom258048To262144Check6
import CensusAnchorFrom258048To262144Check7
import CensusAnchorFrom258048To262144Check8
import CensusAnchorFrom258048To262144Check9
import CensusAnchorFrom258048To262144Check10
import CensusAnchorFrom258048To262144Check11
import CensusAnchorFrom258048To262144Check12
import CensusAnchorFrom258048To262144Check13
import CensusAnchorFrom258048To262144Check14
import CensusAnchorFrom258048To262144Check15
import CensusAnchorFrom258048To262144Check16
import CensusAnchorFrom258048To262144Check17
import CensusAnchorFrom258048To262144Check18
import CensusAnchorFrom258048To262144Check19
import CensusAnchorFrom258048To262144Check20
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom258048To262144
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
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b544_640 : (i : ℕ) → (544 ≤ i) → (i < 640) → test i=true := check_join b544 b576_640
theorem b480_640 : (i : ℕ) → (480 ≤ i) → (i < 640) → test i=true := check_join b480_544 b544_640
theorem b320_640 : (i : ℕ) → (320 ≤ i) → (i < 640) → test i=true := check_join b320_480 b480_640
theorem b0_640 : (i : ℕ) → (0 ≤ i) → (i < 640) → test i=true := check_join b0_320 b320_640
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b704_800 : (i : ℕ) → (704 ≤ i) → (i < 800) → test i=true := check_join b704 b736_800
theorem b640_800 : (i : ℕ) → (640 ≤ i) → (i < 800) → test i=true := check_join b640_704 b704_800
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b800_960 : (i : ℕ) → (800 ≤ i) → (i < 960) → test i=true := check_join b800_864 b864_960
theorem b640_960 : (i : ℕ) → (640 ≤ i) → (i < 960) → test i=true := check_join b640_800 b800_960
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b960_1120 : (i : ℕ) → (960 ≤ i) → (i < 1120) → test i=true := check_join b960_1024 b1024_1120
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1120_1280 : (i : ℕ) → (1120 ≤ i) → (i < 1280) → test i=true := check_join b1120_1184 b1184_1280
theorem b960_1280 : (i : ℕ) → (960 ≤ i) → (i < 1280) → test i=true := check_join b960_1120 b1120_1280
theorem b640_1280 : (i : ℕ) → (640 ≤ i) → (i < 1280) → test i=true := check_join b640_960 b960_1280
theorem b0_1280 : (i : ℕ) → (0 ≤ i) → (i < 1280) → test i=true := check_join b0_640 b640_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1280_1440 : (i : ℕ) → (1280 ≤ i) → (i < 1440) → test i=true := check_join b1280_1344 b1344_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1440_1600 : (i : ℕ) → (1440 ≤ i) → (i < 1600) → test i=true := check_join b1440_1504 b1504_1600
theorem b1280_1600 : (i : ℕ) → (1280 ≤ i) → (i < 1600) → test i=true := check_join b1280_1440 b1440_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1664_1760 : (i : ℕ) → (1664 ≤ i) → (i < 1760) → test i=true := check_join b1664 b1696_1760
theorem b1600_1760 : (i : ℕ) → (1600 ≤ i) → (i < 1760) → test i=true := check_join b1600_1664 b1664_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1760_1920 : (i : ℕ) → (1760 ≤ i) → (i < 1920) → test i=true := check_join b1760_1824 b1824_1920
theorem b1600_1920 : (i : ℕ) → (1600 ≤ i) → (i < 1920) → test i=true := check_join b1600_1760 b1760_1920
theorem b1280_1920 : (i : ℕ) → (1280 ≤ i) → (i < 1920) → test i=true := check_join b1280_1600 b1600_1920
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b1920_2080 : (i : ℕ) → (1920 ≤ i) → (i < 2080) → test i=true := check_join b1920_1984 b1984_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2144_2240 : (i : ℕ) → (2144 ≤ i) → (i < 2240) → test i=true := check_join b2144 b2176_2240
theorem b2080_2240 : (i : ℕ) → (2080 ≤ i) → (i < 2240) → test i=true := check_join b2080_2144 b2144_2240
theorem b1920_2240 : (i : ℕ) → (1920 ≤ i) → (i < 2240) → test i=true := check_join b1920_2080 b2080_2240
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2304_2400 : (i : ℕ) → (2304 ≤ i) → (i < 2400) → test i=true := check_join b2304 b2336_2400
theorem b2240_2400 : (i : ℕ) → (2240 ≤ i) → (i < 2400) → test i=true := check_join b2240_2304 b2304_2400
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2464_2560 : (i : ℕ) → (2464 ≤ i) → (i < 2560) → test i=true := check_join b2464 b2496_2560
theorem b2400_2560 : (i : ℕ) → (2400 ≤ i) → (i < 2560) → test i=true := check_join b2400_2464 b2464_2560
theorem b2240_2560 : (i : ℕ) → (2240 ≤ i) → (i < 2560) → test i=true := check_join b2240_2400 b2400_2560
theorem b1920_2560 : (i : ℕ) → (1920 ≤ i) → (i < 2560) → test i=true := check_join b1920_2240 b2240_2560
theorem b1280_2560 : (i : ℕ) → (1280 ≤ i) → (i < 2560) → test i=true := check_join b1280_1920 b1920_2560
theorem b0_2560 : (i : ℕ) → (0 ≤ i) → (i < 2560) → test i=true := check_join b0_1280 b1280_2560
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2624_2720 : (i : ℕ) → (2624 ≤ i) → (i < 2720) → test i=true := check_join b2624 b2656_2720
theorem b2560_2720 : (i : ℕ) → (2560 ≤ i) → (i < 2720) → test i=true := check_join b2560_2624 b2624_2720
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2784_2880 : (i : ℕ) → (2784 ≤ i) → (i < 2880) → test i=true := check_join b2784 b2816_2880
theorem b2720_2880 : (i : ℕ) → (2720 ≤ i) → (i < 2880) → test i=true := check_join b2720_2784 b2784_2880
theorem b2560_2880 : (i : ℕ) → (2560 ≤ i) → (i < 2880) → test i=true := check_join b2560_2720 b2720_2880
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2976_3040 : (i : ℕ) → (2976 ≤ i) → (i < 3040) → test i=true := check_join b2976 b3008
theorem b2944_3040 : (i : ℕ) → (2944 ≤ i) → (i < 3040) → test i=true := check_join b2944 b2976_3040
theorem b2880_3040 : (i : ℕ) → (2880 ≤ i) → (i < 3040) → test i=true := check_join b2880_2944 b2944_3040
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3104_3200 : (i : ℕ) → (3104 ≤ i) → (i < 3200) → test i=true := check_join b3104 b3136_3200
theorem b3040_3200 : (i : ℕ) → (3040 ≤ i) → (i < 3200) → test i=true := check_join b3040_3104 b3104_3200
theorem b2880_3200 : (i : ℕ) → (2880 ≤ i) → (i < 3200) → test i=true := check_join b2880_3040 b3040_3200
theorem b2560_3200 : (i : ℕ) → (2560 ≤ i) → (i < 3200) → test i=true := check_join b2560_2880 b2880_3200
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3264_3360 : (i : ℕ) → (3264 ≤ i) → (i < 3360) → test i=true := check_join b3264 b3296_3360
theorem b3200_3360 : (i : ℕ) → (3200 ≤ i) → (i < 3360) → test i=true := check_join b3200_3264 b3264_3360
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3424_3520 : (i : ℕ) → (3424 ≤ i) → (i < 3520) → test i=true := check_join b3424 b3456_3520
theorem b3360_3520 : (i : ℕ) → (3360 ≤ i) → (i < 3520) → test i=true := check_join b3360_3424 b3424_3520
theorem b3200_3520 : (i : ℕ) → (3200 ≤ i) → (i < 3520) → test i=true := check_join b3200_3360 b3360_3520
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3584_3680 : (i : ℕ) → (3584 ≤ i) → (i < 3680) → test i=true := check_join b3584 b3616_3680
theorem b3520_3680 : (i : ℕ) → (3520 ≤ i) → (i < 3680) → test i=true := check_join b3520_3584 b3584_3680
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3744_3840 : (i : ℕ) → (3744 ≤ i) → (i < 3840) → test i=true := check_join b3744 b3776_3840
theorem b3680_3840 : (i : ℕ) → (3680 ≤ i) → (i < 3840) → test i=true := check_join b3680_3744 b3744_3840
theorem b3520_3840 : (i : ℕ) → (3520 ≤ i) → (i < 3840) → test i=true := check_join b3520_3680 b3680_3840
theorem b3200_3840 : (i : ℕ) → (3200 ≤ i) → (i < 3840) → test i=true := check_join b3200_3520 b3520_3840
theorem b2560_3840 : (i : ℕ) → (2560 ≤ i) → (i < 3840) → test i=true := check_join b2560_3200 b3200_3840
theorem b3840_3904 : (i : ℕ) → (3840 ≤ i) → (i < 3904) → test i=true := check_join b3840 b3872
theorem b3936_4000 : (i : ℕ) → (3936 ≤ i) → (i < 4000) → test i=true := check_join b3936 b3968
theorem b3904_4000 : (i : ℕ) → (3904 ≤ i) → (i < 4000) → test i=true := check_join b3904 b3936_4000
theorem b3840_4000 : (i : ℕ) → (3840 ≤ i) → (i < 4000) → test i=true := check_join b3840_3904 b3904_4000
theorem b4000_4064 : (i : ℕ) → (4000 ≤ i) → (i < 4064) → test i=true := check_join b4000 b4032
theorem b4096_4160 : (i : ℕ) → (4096 ≤ i) → (i < 4160) → test i=true := check_join b4096 b4128
theorem b4064_4160 : (i : ℕ) → (4064 ≤ i) → (i < 4160) → test i=true := check_join b4064 b4096_4160
theorem b4000_4160 : (i : ℕ) → (4000 ≤ i) → (i < 4160) → test i=true := check_join b4000_4064 b4064_4160
theorem b3840_4160 : (i : ℕ) → (3840 ≤ i) → (i < 4160) → test i=true := check_join b3840_4000 b4000_4160
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4224_4320 : (i : ℕ) → (4224 ≤ i) → (i < 4320) → test i=true := check_join b4224 b4256_4320
theorem b4160_4320 : (i : ℕ) → (4160 ≤ i) → (i < 4320) → test i=true := check_join b4160_4224 b4224_4320
theorem b4320_4384 : (i : ℕ) → (4320 ≤ i) → (i < 4384) → test i=true := check_join b4320 b4352
theorem b4416_4480 : (i : ℕ) → (4416 ≤ i) → (i < 4480) → test i=true := check_join b4416 b4448
theorem b4384_4480 : (i : ℕ) → (4384 ≤ i) → (i < 4480) → test i=true := check_join b4384 b4416_4480
theorem b4320_4480 : (i : ℕ) → (4320 ≤ i) → (i < 4480) → test i=true := check_join b4320_4384 b4384_4480
theorem b4160_4480 : (i : ℕ) → (4160 ≤ i) → (i < 4480) → test i=true := check_join b4160_4320 b4320_4480
theorem b3840_4480 : (i : ℕ) → (3840 ≤ i) → (i < 4480) → test i=true := check_join b3840_4160 b4160_4480
theorem b4480_4544 : (i : ℕ) → (4480 ≤ i) → (i < 4544) → test i=true := check_join b4480 b4512
theorem b4576_4640 : (i : ℕ) → (4576 ≤ i) → (i < 4640) → test i=true := check_join b4576 b4608
theorem b4544_4640 : (i : ℕ) → (4544 ≤ i) → (i < 4640) → test i=true := check_join b4544 b4576_4640
theorem b4480_4640 : (i : ℕ) → (4480 ≤ i) → (i < 4640) → test i=true := check_join b4480_4544 b4544_4640
theorem b4640_4704 : (i : ℕ) → (4640 ≤ i) → (i < 4704) → test i=true := check_join b4640 b4672
theorem b4736_4800 : (i : ℕ) → (4736 ≤ i) → (i < 4800) → test i=true := check_join b4736 b4768
theorem b4704_4800 : (i : ℕ) → (4704 ≤ i) → (i < 4800) → test i=true := check_join b4704 b4736_4800
theorem b4640_4800 : (i : ℕ) → (4640 ≤ i) → (i < 4800) → test i=true := check_join b4640_4704 b4704_4800
theorem b4480_4800 : (i : ℕ) → (4480 ≤ i) → (i < 4800) → test i=true := check_join b4480_4640 b4640_4800
theorem b4800_4864 : (i : ℕ) → (4800 ≤ i) → (i < 4864) → test i=true := check_join b4800 b4832
theorem b4896_4960 : (i : ℕ) → (4896 ≤ i) → (i < 4960) → test i=true := check_join b4896 b4928
theorem b4864_4960 : (i : ℕ) → (4864 ≤ i) → (i < 4960) → test i=true := check_join b4864 b4896_4960
theorem b4800_4960 : (i : ℕ) → (4800 ≤ i) → (i < 4960) → test i=true := check_join b4800_4864 b4864_4960
theorem b4992_5056 : (i : ℕ) → (4992 ≤ i) → (i < 5056) → test i=true := check_join b4992 b5024
theorem b4960_5056 : (i : ℕ) → (4960 ≤ i) → (i < 5056) → test i=true := check_join b4960 b4992_5056
theorem b5088_5147 : (i : ℕ) → (5088 ≤ i) → (i < 5147) → test i=true := check_join b5088 b5120
theorem b5056_5147 : (i : ℕ) → (5056 ≤ i) → (i < 5147) → test i=true := check_join b5056 b5088_5147
theorem b4960_5147 : (i : ℕ) → (4960 ≤ i) → (i < 5147) → test i=true := check_join b4960_5056 b5056_5147
theorem b4800_5147 : (i : ℕ) → (4800 ≤ i) → (i < 5147) → test i=true := check_join b4800_4960 b4960_5147
theorem b4480_5147 : (i : ℕ) → (4480 ≤ i) → (i < 5147) → test i=true := check_join b4480_4800 b4800_5147
theorem b3840_5147 : (i : ℕ) → (3840 ≤ i) → (i < 5147) → test i=true := check_join b3840_4480 b4480_5147
theorem b2560_5147 : (i : ℕ) → (2560 ≤ i) → (i < 5147) → test i=true := check_join b2560_3840 b3840_5147
theorem b0_5147 : (i : ℕ) → (0 ≤ i) → (i < 5147) → test i=true := check_join b0_2560 b2560_5147
theorem sound (i : ℕ) (h : i<5147) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5147 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom258048To262144
#print axioms FiroozCount.CensusAnchorFrom258048To262144.sound
