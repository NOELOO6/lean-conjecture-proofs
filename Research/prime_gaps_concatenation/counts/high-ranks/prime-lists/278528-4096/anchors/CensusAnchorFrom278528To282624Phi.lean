import CensusAnchorFrom278528To282624Check0
import CensusAnchorFrom278528To282624Check1
import CensusAnchorFrom278528To282624Check2
import CensusAnchorFrom278528To282624Check3
import CensusAnchorFrom278528To282624Check4
import CensusAnchorFrom278528To282624Check5
import CensusAnchorFrom278528To282624Check6
import CensusAnchorFrom278528To282624Check7
import CensusAnchorFrom278528To282624Check8
import CensusAnchorFrom278528To282624Check9
import CensusAnchorFrom278528To282624Check10
import CensusAnchorFrom278528To282624Check11
import CensusAnchorFrom278528To282624Check12
import CensusAnchorFrom278528To282624Check13
import CensusAnchorFrom278528To282624Check14
import CensusAnchorFrom278528To282624Check15
import CensusAnchorFrom278528To282624Check16
import CensusAnchorFrom278528To282624Check17
import CensusAnchorFrom278528To282624Check18
import CensusAnchorFrom278528To282624Check19
import CensusAnchorFrom278528To282624Check20
import CensusAnchorFrom278528To282624Check21
import CensusAnchorFrom278528To282624Check22
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom278528To282624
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
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b416_512 : (i : ℕ) → (416 ≤ i) → (i < 512) → test i=true := check_join b416 b448_512
theorem b352_512 : (i : ℕ) → (352 ≤ i) → (i < 512) → test i=true := check_join b352_416 b416_512
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b512_608 : (i : ℕ) → (512 ≤ i) → (i < 608) → test i=true := check_join b512 b544_608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b608_704 : (i : ℕ) → (608 ≤ i) → (i < 704) → test i=true := check_join b608 b640_704
theorem b512_704 : (i : ℕ) → (512 ≤ i) → (i < 704) → test i=true := check_join b512_608 b608_704
theorem b352_704 : (i : ℕ) → (352 ≤ i) → (i < 704) → test i=true := check_join b352_512 b512_704
theorem b0_704 : (i : ℕ) → (0 ≤ i) → (i < 704) → test i=true := check_join b0_352 b352_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b768_864 : (i : ℕ) → (768 ≤ i) → (i < 864) → test i=true := check_join b768 b800_864
theorem b704_864 : (i : ℕ) → (704 ≤ i) → (i < 864) → test i=true := check_join b704_768 b768_864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b864_1056 : (i : ℕ) → (864 ≤ i) → (i < 1056) → test i=true := check_join b864_960 b960_1056
theorem b704_1056 : (i : ℕ) → (704 ≤ i) → (i < 1056) → test i=true := check_join b704_864 b864_1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1056_1248 : (i : ℕ) → (1056 ≤ i) → (i < 1248) → test i=true := check_join b1056_1152 b1152_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1248_1440 : (i : ℕ) → (1248 ≤ i) → (i < 1440) → test i=true := check_join b1248_1344 b1344_1440
theorem b1056_1440 : (i : ℕ) → (1056 ≤ i) → (i < 1440) → test i=true := check_join b1056_1248 b1248_1440
theorem b704_1440 : (i : ℕ) → (704 ≤ i) → (i < 1440) → test i=true := check_join b704_1056 b1056_1440
theorem b0_1440 : (i : ℕ) → (0 ≤ i) → (i < 1440) → test i=true := check_join b0_704 b704_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1440_1600 : (i : ℕ) → (1440 ≤ i) → (i < 1600) → test i=true := check_join b1440_1504 b1504_1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1696_1792 : (i : ℕ) → (1696 ≤ i) → (i < 1792) → test i=true := check_join b1696 b1728_1792
theorem b1600_1792 : (i : ℕ) → (1600 ≤ i) → (i < 1792) → test i=true := check_join b1600_1696 b1696_1792
theorem b1440_1792 : (i : ℕ) → (1440 ≤ i) → (i < 1792) → test i=true := check_join b1440_1600 b1600_1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1792_1888 : (i : ℕ) → (1792 ≤ i) → (i < 1888) → test i=true := check_join b1792 b1824_1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b1792_1984 : (i : ℕ) → (1792 ≤ i) → (i < 1984) → test i=true := check_join b1792_1888 b1888_1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b1984_2176 : (i : ℕ) → (1984 ≤ i) → (i < 2176) → test i=true := check_join b1984_2080 b2080_2176
theorem b1792_2176 : (i : ℕ) → (1792 ≤ i) → (i < 2176) → test i=true := check_join b1792_1984 b1984_2176
theorem b1440_2176 : (i : ℕ) → (1440 ≤ i) → (i < 2176) → test i=true := check_join b1440_1792 b1792_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2176_2336 : (i : ℕ) → (2176 ≤ i) → (i < 2336) → test i=true := check_join b2176_2240 b2240_2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2336_2432 : (i : ℕ) → (2336 ≤ i) → (i < 2432) → test i=true := check_join b2336 b2368_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2336_2528 : (i : ℕ) → (2336 ≤ i) → (i < 2528) → test i=true := check_join b2336_2432 b2432_2528
theorem b2176_2528 : (i : ℕ) → (2176 ≤ i) → (i < 2528) → test i=true := check_join b2176_2336 b2336_2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2528_2624 : (i : ℕ) → (2528 ≤ i) → (i < 2624) → test i=true := check_join b2528 b2560_2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2624_2720 : (i : ℕ) → (2624 ≤ i) → (i < 2720) → test i=true := check_join b2624 b2656_2720
theorem b2528_2720 : (i : ℕ) → (2528 ≤ i) → (i < 2720) → test i=true := check_join b2528_2624 b2624_2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2720_2816 : (i : ℕ) → (2720 ≤ i) → (i < 2816) → test i=true := check_join b2720 b2752_2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2816_2912 : (i : ℕ) → (2816 ≤ i) → (i < 2912) → test i=true := check_join b2816 b2848_2912
theorem b2720_2912 : (i : ℕ) → (2720 ≤ i) → (i < 2912) → test i=true := check_join b2720_2816 b2816_2912
theorem b2528_2912 : (i : ℕ) → (2528 ≤ i) → (i < 2912) → test i=true := check_join b2528_2720 b2720_2912
theorem b2176_2912 : (i : ℕ) → (2176 ≤ i) → (i < 2912) → test i=true := check_join b2176_2528 b2528_2912
theorem b1440_2912 : (i : ℕ) → (1440 ≤ i) → (i < 2912) → test i=true := check_join b1440_2176 b2176_2912
theorem b0_2912 : (i : ℕ) → (0 ≤ i) → (i < 2912) → test i=true := check_join b0_1440 b1440_2912
theorem b2912_2976 : (i : ℕ) → (2912 ≤ i) → (i < 2976) → test i=true := check_join b2912 b2944
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b2976_3072 : (i : ℕ) → (2976 ≤ i) → (i < 3072) → test i=true := check_join b2976 b3008_3072
theorem b2912_3072 : (i : ℕ) → (2912 ≤ i) → (i < 3072) → test i=true := check_join b2912_2976 b2976_3072
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3072_3168 : (i : ℕ) → (3072 ≤ i) → (i < 3168) → test i=true := check_join b3072 b3104_3168
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3168_3264 : (i : ℕ) → (3168 ≤ i) → (i < 3264) → test i=true := check_join b3168 b3200_3264
theorem b3072_3264 : (i : ℕ) → (3072 ≤ i) → (i < 3264) → test i=true := check_join b3072_3168 b3168_3264
theorem b2912_3264 : (i : ℕ) → (2912 ≤ i) → (i < 3264) → test i=true := check_join b2912_3072 b3072_3264
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3328_3424 : (i : ℕ) → (3328 ≤ i) → (i < 3424) → test i=true := check_join b3328 b3360_3424
theorem b3264_3424 : (i : ℕ) → (3264 ≤ i) → (i < 3424) → test i=true := check_join b3264_3328 b3328_3424
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3424_3520 : (i : ℕ) → (3424 ≤ i) → (i < 3520) → test i=true := check_join b3424 b3456_3520
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3520_3616 : (i : ℕ) → (3520 ≤ i) → (i < 3616) → test i=true := check_join b3520 b3552_3616
theorem b3424_3616 : (i : ℕ) → (3424 ≤ i) → (i < 3616) → test i=true := check_join b3424_3520 b3520_3616
theorem b3264_3616 : (i : ℕ) → (3264 ≤ i) → (i < 3616) → test i=true := check_join b3264_3424 b3424_3616
theorem b2912_3616 : (i : ℕ) → (2912 ≤ i) → (i < 3616) → test i=true := check_join b2912_3264 b3264_3616
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3680_3776 : (i : ℕ) → (3680 ≤ i) → (i < 3776) → test i=true := check_join b3680 b3712_3776
theorem b3616_3776 : (i : ℕ) → (3616 ≤ i) → (i < 3776) → test i=true := check_join b3616_3680 b3680_3776
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3776_3872 : (i : ℕ) → (3776 ≤ i) → (i < 3872) → test i=true := check_join b3776 b3808_3872
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3872_3968 : (i : ℕ) → (3872 ≤ i) → (i < 3968) → test i=true := check_join b3872 b3904_3968
theorem b3776_3968 : (i : ℕ) → (3776 ≤ i) → (i < 3968) → test i=true := check_join b3776_3872 b3872_3968
theorem b3616_3968 : (i : ℕ) → (3616 ≤ i) → (i < 3968) → test i=true := check_join b3616_3776 b3776_3968
theorem b4000_4064 : (i : ℕ) → (4000 ≤ i) → (i < 4064) → test i=true := check_join b4000 b4032
theorem b3968_4064 : (i : ℕ) → (3968 ≤ i) → (i < 4064) → test i=true := check_join b3968 b4000_4064
theorem b4096_4160 : (i : ℕ) → (4096 ≤ i) → (i < 4160) → test i=true := check_join b4096 b4128
theorem b4064_4160 : (i : ℕ) → (4064 ≤ i) → (i < 4160) → test i=true := check_join b4064 b4096_4160
theorem b3968_4160 : (i : ℕ) → (3968 ≤ i) → (i < 4160) → test i=true := check_join b3968_4064 b4064_4160
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4160_4256 : (i : ℕ) → (4160 ≤ i) → (i < 4256) → test i=true := check_join b4160 b4192_4256
theorem b4288_4352 : (i : ℕ) → (4288 ≤ i) → (i < 4352) → test i=true := check_join b4288 b4320
theorem b4256_4352 : (i : ℕ) → (4256 ≤ i) → (i < 4352) → test i=true := check_join b4256 b4288_4352
theorem b4160_4352 : (i : ℕ) → (4160 ≤ i) → (i < 4352) → test i=true := check_join b4160_4256 b4256_4352
theorem b3968_4352 : (i : ℕ) → (3968 ≤ i) → (i < 4352) → test i=true := check_join b3968_4160 b4160_4352
theorem b3616_4352 : (i : ℕ) → (3616 ≤ i) → (i < 4352) → test i=true := check_join b3616_3968 b3968_4352
theorem b2912_4352 : (i : ℕ) → (2912 ≤ i) → (i < 4352) → test i=true := check_join b2912_3616 b3616_4352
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
theorem b4736_4800 : (i : ℕ) → (4736 ≤ i) → (i < 4800) → test i=true := check_join b4736 b4768
theorem b4704_4800 : (i : ℕ) → (4704 ≤ i) → (i < 4800) → test i=true := check_join b4704 b4736_4800
theorem b4832_4896 : (i : ℕ) → (4832 ≤ i) → (i < 4896) → test i=true := check_join b4832 b4864
theorem b4800_4896 : (i : ℕ) → (4800 ≤ i) → (i < 4896) → test i=true := check_join b4800 b4832_4896
theorem b4704_4896 : (i : ℕ) → (4704 ≤ i) → (i < 4896) → test i=true := check_join b4704_4800 b4800_4896
theorem b4928_4992 : (i : ℕ) → (4928 ≤ i) → (i < 4992) → test i=true := check_join b4928 b4960
theorem b4896_4992 : (i : ℕ) → (4896 ≤ i) → (i < 4992) → test i=true := check_join b4896 b4928_4992
theorem b5024_5088 : (i : ℕ) → (5024 ≤ i) → (i < 5088) → test i=true := check_join b5024 b5056
theorem b4992_5088 : (i : ℕ) → (4992 ≤ i) → (i < 5088) → test i=true := check_join b4992 b5024_5088
theorem b4896_5088 : (i : ℕ) → (4896 ≤ i) → (i < 5088) → test i=true := check_join b4896_4992 b4992_5088
theorem b4704_5088 : (i : ℕ) → (4704 ≤ i) → (i < 5088) → test i=true := check_join b4704_4896 b4896_5088
theorem b4352_5088 : (i : ℕ) → (4352 ≤ i) → (i < 5088) → test i=true := check_join b4352_4704 b4704_5088
theorem b5088_5152 : (i : ℕ) → (5088 ≤ i) → (i < 5152) → test i=true := check_join b5088 b5120
theorem b5184_5248 : (i : ℕ) → (5184 ≤ i) → (i < 5248) → test i=true := check_join b5184 b5216
theorem b5152_5248 : (i : ℕ) → (5152 ≤ i) → (i < 5248) → test i=true := check_join b5152 b5184_5248
theorem b5088_5248 : (i : ℕ) → (5088 ≤ i) → (i < 5248) → test i=true := check_join b5088_5152 b5152_5248
theorem b5280_5344 : (i : ℕ) → (5280 ≤ i) → (i < 5344) → test i=true := check_join b5280 b5312
theorem b5248_5344 : (i : ℕ) → (5248 ≤ i) → (i < 5344) → test i=true := check_join b5248 b5280_5344
theorem b5376_5440 : (i : ℕ) → (5376 ≤ i) → (i < 5440) → test i=true := check_join b5376 b5408
theorem b5344_5440 : (i : ℕ) → (5344 ≤ i) → (i < 5440) → test i=true := check_join b5344 b5376_5440
theorem b5248_5440 : (i : ℕ) → (5248 ≤ i) → (i < 5440) → test i=true := check_join b5248_5344 b5344_5440
theorem b5088_5440 : (i : ℕ) → (5088 ≤ i) → (i < 5440) → test i=true := check_join b5088_5248 b5248_5440
theorem b5472_5536 : (i : ℕ) → (5472 ≤ i) → (i < 5536) → test i=true := check_join b5472 b5504
theorem b5440_5536 : (i : ℕ) → (5440 ≤ i) → (i < 5536) → test i=true := check_join b5440 b5472_5536
theorem b5568_5632 : (i : ℕ) → (5568 ≤ i) → (i < 5632) → test i=true := check_join b5568 b5600
theorem b5536_5632 : (i : ℕ) → (5536 ≤ i) → (i < 5632) → test i=true := check_join b5536 b5568_5632
theorem b5440_5632 : (i : ℕ) → (5440 ≤ i) → (i < 5632) → test i=true := check_join b5440_5536 b5536_5632
theorem b5664_5728 : (i : ℕ) → (5664 ≤ i) → (i < 5728) → test i=true := check_join b5664 b5696
theorem b5632_5728 : (i : ℕ) → (5632 ≤ i) → (i < 5728) → test i=true := check_join b5632 b5664_5728
theorem b5760_5808 : (i : ℕ) → (5760 ≤ i) → (i < 5808) → test i=true := check_join b5760 b5792
theorem b5728_5808 : (i : ℕ) → (5728 ≤ i) → (i < 5808) → test i=true := check_join b5728 b5760_5808
theorem b5632_5808 : (i : ℕ) → (5632 ≤ i) → (i < 5808) → test i=true := check_join b5632_5728 b5728_5808
theorem b5440_5808 : (i : ℕ) → (5440 ≤ i) → (i < 5808) → test i=true := check_join b5440_5632 b5632_5808
theorem b5088_5808 : (i : ℕ) → (5088 ≤ i) → (i < 5808) → test i=true := check_join b5088_5440 b5440_5808
theorem b4352_5808 : (i : ℕ) → (4352 ≤ i) → (i < 5808) → test i=true := check_join b4352_5088 b5088_5808
theorem b2912_5808 : (i : ℕ) → (2912 ≤ i) → (i < 5808) → test i=true := check_join b2912_4352 b4352_5808
theorem b0_5808 : (i : ℕ) → (0 ≤ i) → (i < 5808) → test i=true := check_join b0_2912 b2912_5808
theorem sound (i : ℕ) (h : i<5808) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5808 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom278528To282624
#print axioms FiroozCount.CensusAnchorFrom278528To282624.sound
