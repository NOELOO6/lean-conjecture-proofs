import CensusAnchorFrom274432To278528Check0
import CensusAnchorFrom274432To278528Check1
import CensusAnchorFrom274432To278528Check2
import CensusAnchorFrom274432To278528Check3
import CensusAnchorFrom274432To278528Check4
import CensusAnchorFrom274432To278528Check5
import CensusAnchorFrom274432To278528Check6
import CensusAnchorFrom274432To278528Check7
import CensusAnchorFrom274432To278528Check8
import CensusAnchorFrom274432To278528Check9
import CensusAnchorFrom274432To278528Check10
import CensusAnchorFrom274432To278528Check11
import CensusAnchorFrom274432To278528Check12
import CensusAnchorFrom274432To278528Check13
import CensusAnchorFrom274432To278528Check14
import CensusAnchorFrom274432To278528Check15
import CensusAnchorFrom274432To278528Check16
import CensusAnchorFrom274432To278528Check17
import CensusAnchorFrom274432To278528Check18
import CensusAnchorFrom274432To278528Check19
import CensusAnchorFrom274432To278528Check20
import CensusAnchorFrom274432To278528Check21
import CensusAnchorFrom274432To278528Check22
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom274432To278528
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
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1056_1216 : (i : ℕ) → (1056 ≤ i) → (i < 1216) → test i=true := check_join b1056_1120 b1120_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1216_1408 : (i : ℕ) → (1216 ≤ i) → (i < 1408) → test i=true := check_join b1216_1312 b1312_1408
theorem b1056_1408 : (i : ℕ) → (1056 ≤ i) → (i < 1408) → test i=true := check_join b1056_1216 b1216_1408
theorem b704_1408 : (i : ℕ) → (704 ≤ i) → (i < 1408) → test i=true := check_join b704_1056 b1056_1408
theorem b0_1408 : (i : ℕ) → (0 ≤ i) → (i < 1408) → test i=true := check_join b0_704 b704_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1472_1568 : (i : ℕ) → (1472 ≤ i) → (i < 1568) → test i=true := check_join b1472 b1504_1568
theorem b1408_1568 : (i : ℕ) → (1408 ≤ i) → (i < 1568) → test i=true := check_join b1408_1472 b1472_1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1664_1760 : (i : ℕ) → (1664 ≤ i) → (i < 1760) → test i=true := check_join b1664 b1696_1760
theorem b1568_1760 : (i : ℕ) → (1568 ≤ i) → (i < 1760) → test i=true := check_join b1568_1664 b1664_1760
theorem b1408_1760 : (i : ℕ) → (1408 ≤ i) → (i < 1760) → test i=true := check_join b1408_1568 b1568_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1760_1920 : (i : ℕ) → (1760 ≤ i) → (i < 1920) → test i=true := check_join b1760_1824 b1824_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b1920_2112 : (i : ℕ) → (1920 ≤ i) → (i < 2112) → test i=true := check_join b1920_2016 b2016_2112
theorem b1760_2112 : (i : ℕ) → (1760 ≤ i) → (i < 2112) → test i=true := check_join b1760_1920 b1920_2112
theorem b1408_2112 : (i : ℕ) → (1408 ≤ i) → (i < 2112) → test i=true := check_join b1408_1760 b1760_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2112_2272 : (i : ℕ) → (2112 ≤ i) → (i < 2272) → test i=true := check_join b2112_2176 b2176_2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2368_2464 : (i : ℕ) → (2368 ≤ i) → (i < 2464) → test i=true := check_join b2368 b2400_2464
theorem b2272_2464 : (i : ℕ) → (2272 ≤ i) → (i < 2464) → test i=true := check_join b2272_2368 b2368_2464
theorem b2112_2464 : (i : ℕ) → (2112 ≤ i) → (i < 2464) → test i=true := check_join b2112_2272 b2272_2464
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2528_2624 : (i : ℕ) → (2528 ≤ i) → (i < 2624) → test i=true := check_join b2528 b2560_2624
theorem b2464_2624 : (i : ℕ) → (2464 ≤ i) → (i < 2624) → test i=true := check_join b2464_2528 b2528_2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2624_2720 : (i : ℕ) → (2624 ≤ i) → (i < 2720) → test i=true := check_join b2624 b2656_2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2720_2816 : (i : ℕ) → (2720 ≤ i) → (i < 2816) → test i=true := check_join b2720 b2752_2816
theorem b2624_2816 : (i : ℕ) → (2624 ≤ i) → (i < 2816) → test i=true := check_join b2624_2720 b2720_2816
theorem b2464_2816 : (i : ℕ) → (2464 ≤ i) → (i < 2816) → test i=true := check_join b2464_2624 b2624_2816
theorem b2112_2816 : (i : ℕ) → (2112 ≤ i) → (i < 2816) → test i=true := check_join b2112_2464 b2464_2816
theorem b1408_2816 : (i : ℕ) → (1408 ≤ i) → (i < 2816) → test i=true := check_join b1408_2112 b2112_2816
theorem b0_2816 : (i : ℕ) → (0 ≤ i) → (i < 2816) → test i=true := check_join b0_1408 b1408_2816
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2912_2976 : (i : ℕ) → (2912 ≤ i) → (i < 2976) → test i=true := check_join b2912 b2944
theorem b2880_2976 : (i : ℕ) → (2880 ≤ i) → (i < 2976) → test i=true := check_join b2880 b2912_2976
theorem b2816_2976 : (i : ℕ) → (2816 ≤ i) → (i < 2976) → test i=true := check_join b2816_2880 b2880_2976
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b2976_3072 : (i : ℕ) → (2976 ≤ i) → (i < 3072) → test i=true := check_join b2976 b3008_3072
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3072_3168 : (i : ℕ) → (3072 ≤ i) → (i < 3168) → test i=true := check_join b3072 b3104_3168
theorem b2976_3168 : (i : ℕ) → (2976 ≤ i) → (i < 3168) → test i=true := check_join b2976_3072 b3072_3168
theorem b2816_3168 : (i : ℕ) → (2816 ≤ i) → (i < 3168) → test i=true := check_join b2816_2976 b2976_3168
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3232_3328 : (i : ℕ) → (3232 ≤ i) → (i < 3328) → test i=true := check_join b3232 b3264_3328
theorem b3168_3328 : (i : ℕ) → (3168 ≤ i) → (i < 3328) → test i=true := check_join b3168_3232 b3232_3328
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3328_3424 : (i : ℕ) → (3328 ≤ i) → (i < 3424) → test i=true := check_join b3328 b3360_3424
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3424_3520 : (i : ℕ) → (3424 ≤ i) → (i < 3520) → test i=true := check_join b3424 b3456_3520
theorem b3328_3520 : (i : ℕ) → (3328 ≤ i) → (i < 3520) → test i=true := check_join b3328_3424 b3424_3520
theorem b3168_3520 : (i : ℕ) → (3168 ≤ i) → (i < 3520) → test i=true := check_join b3168_3328 b3328_3520
theorem b2816_3520 : (i : ℕ) → (2816 ≤ i) → (i < 3520) → test i=true := check_join b2816_3168 b3168_3520
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3584_3680 : (i : ℕ) → (3584 ≤ i) → (i < 3680) → test i=true := check_join b3584 b3616_3680
theorem b3520_3680 : (i : ℕ) → (3520 ≤ i) → (i < 3680) → test i=true := check_join b3520_3584 b3584_3680
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3680_3776 : (i : ℕ) → (3680 ≤ i) → (i < 3776) → test i=true := check_join b3680 b3712_3776
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3776_3872 : (i : ℕ) → (3776 ≤ i) → (i < 3872) → test i=true := check_join b3776 b3808_3872
theorem b3680_3872 : (i : ℕ) → (3680 ≤ i) → (i < 3872) → test i=true := check_join b3680_3776 b3776_3872
theorem b3520_3872 : (i : ℕ) → (3520 ≤ i) → (i < 3872) → test i=true := check_join b3520_3680 b3680_3872
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b3936_4032 : (i : ℕ) → (3936 ≤ i) → (i < 4032) → test i=true := check_join b3936 b3968_4032
theorem b3872_4032 : (i : ℕ) → (3872 ≤ i) → (i < 4032) → test i=true := check_join b3872_3936 b3936_4032
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4032_4128 : (i : ℕ) → (4032 ≤ i) → (i < 4128) → test i=true := check_join b4032 b4064_4128
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4128_4224 : (i : ℕ) → (4128 ≤ i) → (i < 4224) → test i=true := check_join b4128 b4160_4224
theorem b4032_4224 : (i : ℕ) → (4032 ≤ i) → (i < 4224) → test i=true := check_join b4032_4128 b4128_4224
theorem b3872_4224 : (i : ℕ) → (3872 ≤ i) → (i < 4224) → test i=true := check_join b3872_4032 b4032_4224
theorem b3520_4224 : (i : ℕ) → (3520 ≤ i) → (i < 4224) → test i=true := check_join b3520_3872 b3872_4224
theorem b2816_4224 : (i : ℕ) → (2816 ≤ i) → (i < 4224) → test i=true := check_join b2816_3520 b3520_4224
theorem b4224_4288 : (i : ℕ) → (4224 ≤ i) → (i < 4288) → test i=true := check_join b4224 b4256
theorem b4320_4384 : (i : ℕ) → (4320 ≤ i) → (i < 4384) → test i=true := check_join b4320 b4352
theorem b4288_4384 : (i : ℕ) → (4288 ≤ i) → (i < 4384) → test i=true := check_join b4288 b4320_4384
theorem b4224_4384 : (i : ℕ) → (4224 ≤ i) → (i < 4384) → test i=true := check_join b4224_4288 b4288_4384
theorem b4416_4480 : (i : ℕ) → (4416 ≤ i) → (i < 4480) → test i=true := check_join b4416 b4448
theorem b4384_4480 : (i : ℕ) → (4384 ≤ i) → (i < 4480) → test i=true := check_join b4384 b4416_4480
theorem b4512_4576 : (i : ℕ) → (4512 ≤ i) → (i < 4576) → test i=true := check_join b4512 b4544
theorem b4480_4576 : (i : ℕ) → (4480 ≤ i) → (i < 4576) → test i=true := check_join b4480 b4512_4576
theorem b4384_4576 : (i : ℕ) → (4384 ≤ i) → (i < 4576) → test i=true := check_join b4384_4480 b4480_4576
theorem b4224_4576 : (i : ℕ) → (4224 ≤ i) → (i < 4576) → test i=true := check_join b4224_4384 b4384_4576
theorem b4576_4640 : (i : ℕ) → (4576 ≤ i) → (i < 4640) → test i=true := check_join b4576 b4608
theorem b4672_4736 : (i : ℕ) → (4672 ≤ i) → (i < 4736) → test i=true := check_join b4672 b4704
theorem b4640_4736 : (i : ℕ) → (4640 ≤ i) → (i < 4736) → test i=true := check_join b4640 b4672_4736
theorem b4576_4736 : (i : ℕ) → (4576 ≤ i) → (i < 4736) → test i=true := check_join b4576_4640 b4640_4736
theorem b4768_4832 : (i : ℕ) → (4768 ≤ i) → (i < 4832) → test i=true := check_join b4768 b4800
theorem b4736_4832 : (i : ℕ) → (4736 ≤ i) → (i < 4832) → test i=true := check_join b4736 b4768_4832
theorem b4864_4928 : (i : ℕ) → (4864 ≤ i) → (i < 4928) → test i=true := check_join b4864 b4896
theorem b4832_4928 : (i : ℕ) → (4832 ≤ i) → (i < 4928) → test i=true := check_join b4832 b4864_4928
theorem b4736_4928 : (i : ℕ) → (4736 ≤ i) → (i < 4928) → test i=true := check_join b4736_4832 b4832_4928
theorem b4576_4928 : (i : ℕ) → (4576 ≤ i) → (i < 4928) → test i=true := check_join b4576_4736 b4736_4928
theorem b4224_4928 : (i : ℕ) → (4224 ≤ i) → (i < 4928) → test i=true := check_join b4224_4576 b4576_4928
theorem b4928_4992 : (i : ℕ) → (4928 ≤ i) → (i < 4992) → test i=true := check_join b4928 b4960
theorem b5024_5088 : (i : ℕ) → (5024 ≤ i) → (i < 5088) → test i=true := check_join b5024 b5056
theorem b4992_5088 : (i : ℕ) → (4992 ≤ i) → (i < 5088) → test i=true := check_join b4992 b5024_5088
theorem b4928_5088 : (i : ℕ) → (4928 ≤ i) → (i < 5088) → test i=true := check_join b4928_4992 b4992_5088
theorem b5120_5184 : (i : ℕ) → (5120 ≤ i) → (i < 5184) → test i=true := check_join b5120 b5152
theorem b5088_5184 : (i : ℕ) → (5088 ≤ i) → (i < 5184) → test i=true := check_join b5088 b5120_5184
theorem b5216_5280 : (i : ℕ) → (5216 ≤ i) → (i < 5280) → test i=true := check_join b5216 b5248
theorem b5184_5280 : (i : ℕ) → (5184 ≤ i) → (i < 5280) → test i=true := check_join b5184 b5216_5280
theorem b5088_5280 : (i : ℕ) → (5088 ≤ i) → (i < 5280) → test i=true := check_join b5088_5184 b5184_5280
theorem b4928_5280 : (i : ℕ) → (4928 ≤ i) → (i < 5280) → test i=true := check_join b4928_5088 b5088_5280
theorem b5312_5376 : (i : ℕ) → (5312 ≤ i) → (i < 5376) → test i=true := check_join b5312 b5344
theorem b5280_5376 : (i : ℕ) → (5280 ≤ i) → (i < 5376) → test i=true := check_join b5280 b5312_5376
theorem b5408_5472 : (i : ℕ) → (5408 ≤ i) → (i < 5472) → test i=true := check_join b5408 b5440
theorem b5376_5472 : (i : ℕ) → (5376 ≤ i) → (i < 5472) → test i=true := check_join b5376 b5408_5472
theorem b5280_5472 : (i : ℕ) → (5280 ≤ i) → (i < 5472) → test i=true := check_join b5280_5376 b5376_5472
theorem b5504_5568 : (i : ℕ) → (5504 ≤ i) → (i < 5568) → test i=true := check_join b5504 b5536
theorem b5472_5568 : (i : ℕ) → (5472 ≤ i) → (i < 5568) → test i=true := check_join b5472 b5504_5568
theorem b5600_5645 : (i : ℕ) → (5600 ≤ i) → (i < 5645) → test i=true := check_join b5600 b5632
theorem b5568_5645 : (i : ℕ) → (5568 ≤ i) → (i < 5645) → test i=true := check_join b5568 b5600_5645
theorem b5472_5645 : (i : ℕ) → (5472 ≤ i) → (i < 5645) → test i=true := check_join b5472_5568 b5568_5645
theorem b5280_5645 : (i : ℕ) → (5280 ≤ i) → (i < 5645) → test i=true := check_join b5280_5472 b5472_5645
theorem b4928_5645 : (i : ℕ) → (4928 ≤ i) → (i < 5645) → test i=true := check_join b4928_5280 b5280_5645
theorem b4224_5645 : (i : ℕ) → (4224 ≤ i) → (i < 5645) → test i=true := check_join b4224_4928 b4928_5645
theorem b2816_5645 : (i : ℕ) → (2816 ≤ i) → (i < 5645) → test i=true := check_join b2816_4224 b4224_5645
theorem b0_5645 : (i : ℕ) → (0 ≤ i) → (i < 5645) → test i=true := check_join b0_2816 b2816_5645
theorem sound (i : ℕ) (h : i<5645) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5645 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom274432To278528
#print axioms FiroozCount.CensusAnchorFrom274432To278528.sound
