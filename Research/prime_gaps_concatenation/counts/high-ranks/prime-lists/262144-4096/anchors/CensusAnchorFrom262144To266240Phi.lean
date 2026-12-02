import CensusAnchorFrom262144To266240Check0
import CensusAnchorFrom262144To266240Check1
import CensusAnchorFrom262144To266240Check2
import CensusAnchorFrom262144To266240Check3
import CensusAnchorFrom262144To266240Check4
import CensusAnchorFrom262144To266240Check5
import CensusAnchorFrom262144To266240Check6
import CensusAnchorFrom262144To266240Check7
import CensusAnchorFrom262144To266240Check8
import CensusAnchorFrom262144To266240Check9
import CensusAnchorFrom262144To266240Check10
import CensusAnchorFrom262144To266240Check11
import CensusAnchorFrom262144To266240Check12
import CensusAnchorFrom262144To266240Check13
import CensusAnchorFrom262144To266240Check14
import CensusAnchorFrom262144To266240Check15
import CensusAnchorFrom262144To266240Check16
import CensusAnchorFrom262144To266240Check17
import CensusAnchorFrom262144To266240Check18
import CensusAnchorFrom262144To266240Check19
import CensusAnchorFrom262144To266240Check20
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom262144To266240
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
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1120_1312 : (i : ℕ) → (1120 ≤ i) → (i < 1312) → test i=true := check_join b1120_1216 b1216_1312
theorem b960_1312 : (i : ℕ) → (960 ≤ i) → (i < 1312) → test i=true := check_join b960_1120 b1120_1312
theorem b640_1312 : (i : ℕ) → (640 ≤ i) → (i < 1312) → test i=true := check_join b640_960 b960_1312
theorem b0_1312 : (i : ℕ) → (0 ≤ i) → (i < 1312) → test i=true := check_join b0_640 b640_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1312_1472 : (i : ℕ) → (1312 ≤ i) → (i < 1472) → test i=true := check_join b1312_1376 b1376_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1472_1632 : (i : ℕ) → (1472 ≤ i) → (i < 1632) → test i=true := check_join b1472_1536 b1536_1632
theorem b1312_1632 : (i : ℕ) → (1312 ≤ i) → (i < 1632) → test i=true := check_join b1312_1472 b1472_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1696_1792 : (i : ℕ) → (1696 ≤ i) → (i < 1792) → test i=true := check_join b1696 b1728_1792
theorem b1632_1792 : (i : ℕ) → (1632 ≤ i) → (i < 1792) → test i=true := check_join b1632_1696 b1696_1792
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1856_1952 : (i : ℕ) → (1856 ≤ i) → (i < 1952) → test i=true := check_join b1856 b1888_1952
theorem b1792_1952 : (i : ℕ) → (1792 ≤ i) → (i < 1952) → test i=true := check_join b1792_1856 b1856_1952
theorem b1632_1952 : (i : ℕ) → (1632 ≤ i) → (i < 1952) → test i=true := check_join b1632_1792 b1792_1952
theorem b1312_1952 : (i : ℕ) → (1312 ≤ i) → (i < 1952) → test i=true := check_join b1312_1632 b1632_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b1952_2112 : (i : ℕ) → (1952 ≤ i) → (i < 2112) → test i=true := check_join b1952_2016 b2016_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2112_2272 : (i : ℕ) → (2112 ≤ i) → (i < 2272) → test i=true := check_join b2112_2176 b2176_2272
theorem b1952_2272 : (i : ℕ) → (1952 ≤ i) → (i < 2272) → test i=true := check_join b1952_2112 b2112_2272
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2336_2432 : (i : ℕ) → (2336 ≤ i) → (i < 2432) → test i=true := check_join b2336 b2368_2432
theorem b2272_2432 : (i : ℕ) → (2272 ≤ i) → (i < 2432) → test i=true := check_join b2272_2336 b2336_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2528_2624 : (i : ℕ) → (2528 ≤ i) → (i < 2624) → test i=true := check_join b2528 b2560_2624
theorem b2432_2624 : (i : ℕ) → (2432 ≤ i) → (i < 2624) → test i=true := check_join b2432_2528 b2528_2624
theorem b2272_2624 : (i : ℕ) → (2272 ≤ i) → (i < 2624) → test i=true := check_join b2272_2432 b2432_2624
theorem b1952_2624 : (i : ℕ) → (1952 ≤ i) → (i < 2624) → test i=true := check_join b1952_2272 b2272_2624
theorem b1312_2624 : (i : ℕ) → (1312 ≤ i) → (i < 2624) → test i=true := check_join b1312_1952 b1952_2624
theorem b0_2624 : (i : ℕ) → (0 ≤ i) → (i < 2624) → test i=true := check_join b0_1312 b1312_2624
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2624_2784 : (i : ℕ) → (2624 ≤ i) → (i < 2784) → test i=true := check_join b2624_2688 b2688_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2784_2944 : (i : ℕ) → (2784 ≤ i) → (i < 2944) → test i=true := check_join b2784_2848 b2848_2944
theorem b2624_2944 : (i : ℕ) → (2624 ≤ i) → (i < 2944) → test i=true := check_join b2624_2784 b2784_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3008_3104 : (i : ℕ) → (3008 ≤ i) → (i < 3104) → test i=true := check_join b3008 b3040_3104
theorem b2944_3104 : (i : ℕ) → (2944 ≤ i) → (i < 3104) → test i=true := check_join b2944_3008 b3008_3104
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3168_3264 : (i : ℕ) → (3168 ≤ i) → (i < 3264) → test i=true := check_join b3168 b3200_3264
theorem b3104_3264 : (i : ℕ) → (3104 ≤ i) → (i < 3264) → test i=true := check_join b3104_3168 b3168_3264
theorem b2944_3264 : (i : ℕ) → (2944 ≤ i) → (i < 3264) → test i=true := check_join b2944_3104 b3104_3264
theorem b2624_3264 : (i : ℕ) → (2624 ≤ i) → (i < 3264) → test i=true := check_join b2624_2944 b2944_3264
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3328_3424 : (i : ℕ) → (3328 ≤ i) → (i < 3424) → test i=true := check_join b3328 b3360_3424
theorem b3264_3424 : (i : ℕ) → (3264 ≤ i) → (i < 3424) → test i=true := check_join b3264_3328 b3328_3424
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3488_3584 : (i : ℕ) → (3488 ≤ i) → (i < 3584) → test i=true := check_join b3488 b3520_3584
theorem b3424_3584 : (i : ℕ) → (3424 ≤ i) → (i < 3584) → test i=true := check_join b3424_3488 b3488_3584
theorem b3264_3584 : (i : ℕ) → (3264 ≤ i) → (i < 3584) → test i=true := check_join b3264_3424 b3424_3584
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3648_3744 : (i : ℕ) → (3648 ≤ i) → (i < 3744) → test i=true := check_join b3648 b3680_3744
theorem b3584_3744 : (i : ℕ) → (3584 ≤ i) → (i < 3744) → test i=true := check_join b3584_3648 b3648_3744
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3744_3840 : (i : ℕ) → (3744 ≤ i) → (i < 3840) → test i=true := check_join b3744 b3776_3840
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3840_3936 : (i : ℕ) → (3840 ≤ i) → (i < 3936) → test i=true := check_join b3840 b3872_3936
theorem b3744_3936 : (i : ℕ) → (3744 ≤ i) → (i < 3936) → test i=true := check_join b3744_3840 b3840_3936
theorem b3584_3936 : (i : ℕ) → (3584 ≤ i) → (i < 3936) → test i=true := check_join b3584_3744 b3744_3936
theorem b3264_3936 : (i : ℕ) → (3264 ≤ i) → (i < 3936) → test i=true := check_join b3264_3584 b3584_3936
theorem b2624_3936 : (i : ℕ) → (2624 ≤ i) → (i < 3936) → test i=true := check_join b2624_3264 b3264_3936
theorem b3936_4000 : (i : ℕ) → (3936 ≤ i) → (i < 4000) → test i=true := check_join b3936 b3968
theorem b4032_4096 : (i : ℕ) → (4032 ≤ i) → (i < 4096) → test i=true := check_join b4032 b4064
theorem b4000_4096 : (i : ℕ) → (4000 ≤ i) → (i < 4096) → test i=true := check_join b4000 b4032_4096
theorem b3936_4096 : (i : ℕ) → (3936 ≤ i) → (i < 4096) → test i=true := check_join b3936_4000 b4000_4096
theorem b4096_4160 : (i : ℕ) → (4096 ≤ i) → (i < 4160) → test i=true := check_join b4096 b4128
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4160_4256 : (i : ℕ) → (4160 ≤ i) → (i < 4256) → test i=true := check_join b4160 b4192_4256
theorem b4096_4256 : (i : ℕ) → (4096 ≤ i) → (i < 4256) → test i=true := check_join b4096_4160 b4160_4256
theorem b3936_4256 : (i : ℕ) → (3936 ≤ i) → (i < 4256) → test i=true := check_join b3936_4096 b4096_4256
theorem b4256_4320 : (i : ℕ) → (4256 ≤ i) → (i < 4320) → test i=true := check_join b4256 b4288
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4320_4416 : (i : ℕ) → (4320 ≤ i) → (i < 4416) → test i=true := check_join b4320 b4352_4416
theorem b4256_4416 : (i : ℕ) → (4256 ≤ i) → (i < 4416) → test i=true := check_join b4256_4320 b4320_4416
theorem b4416_4480 : (i : ℕ) → (4416 ≤ i) → (i < 4480) → test i=true := check_join b4416 b4448
theorem b4512_4576 : (i : ℕ) → (4512 ≤ i) → (i < 4576) → test i=true := check_join b4512 b4544
theorem b4480_4576 : (i : ℕ) → (4480 ≤ i) → (i < 4576) → test i=true := check_join b4480 b4512_4576
theorem b4416_4576 : (i : ℕ) → (4416 ≤ i) → (i < 4576) → test i=true := check_join b4416_4480 b4480_4576
theorem b4256_4576 : (i : ℕ) → (4256 ≤ i) → (i < 4576) → test i=true := check_join b4256_4416 b4416_4576
theorem b3936_4576 : (i : ℕ) → (3936 ≤ i) → (i < 4576) → test i=true := check_join b3936_4256 b4256_4576
theorem b4576_4640 : (i : ℕ) → (4576 ≤ i) → (i < 4640) → test i=true := check_join b4576 b4608
theorem b4672_4736 : (i : ℕ) → (4672 ≤ i) → (i < 4736) → test i=true := check_join b4672 b4704
theorem b4640_4736 : (i : ℕ) → (4640 ≤ i) → (i < 4736) → test i=true := check_join b4640 b4672_4736
theorem b4576_4736 : (i : ℕ) → (4576 ≤ i) → (i < 4736) → test i=true := check_join b4576_4640 b4640_4736
theorem b4736_4800 : (i : ℕ) → (4736 ≤ i) → (i < 4800) → test i=true := check_join b4736 b4768
theorem b4832_4896 : (i : ℕ) → (4832 ≤ i) → (i < 4896) → test i=true := check_join b4832 b4864
theorem b4800_4896 : (i : ℕ) → (4800 ≤ i) → (i < 4896) → test i=true := check_join b4800 b4832_4896
theorem b4736_4896 : (i : ℕ) → (4736 ≤ i) → (i < 4896) → test i=true := check_join b4736_4800 b4800_4896
theorem b4576_4896 : (i : ℕ) → (4576 ≤ i) → (i < 4896) → test i=true := check_join b4576_4736 b4736_4896
theorem b4896_4960 : (i : ℕ) → (4896 ≤ i) → (i < 4960) → test i=true := check_join b4896 b4928
theorem b4992_5056 : (i : ℕ) → (4992 ≤ i) → (i < 5056) → test i=true := check_join b4992 b5024
theorem b4960_5056 : (i : ℕ) → (4960 ≤ i) → (i < 5056) → test i=true := check_join b4960 b4992_5056
theorem b4896_5056 : (i : ℕ) → (4896 ≤ i) → (i < 5056) → test i=true := check_join b4896_4960 b4960_5056
theorem b5088_5152 : (i : ℕ) → (5088 ≤ i) → (i < 5152) → test i=true := check_join b5088 b5120
theorem b5056_5152 : (i : ℕ) → (5056 ≤ i) → (i < 5152) → test i=true := check_join b5056 b5088_5152
theorem b5184_5223 : (i : ℕ) → (5184 ≤ i) → (i < 5223) → test i=true := check_join b5184 b5216
theorem b5152_5223 : (i : ℕ) → (5152 ≤ i) → (i < 5223) → test i=true := check_join b5152 b5184_5223
theorem b5056_5223 : (i : ℕ) → (5056 ≤ i) → (i < 5223) → test i=true := check_join b5056_5152 b5152_5223
theorem b4896_5223 : (i : ℕ) → (4896 ≤ i) → (i < 5223) → test i=true := check_join b4896_5056 b5056_5223
theorem b4576_5223 : (i : ℕ) → (4576 ≤ i) → (i < 5223) → test i=true := check_join b4576_4896 b4896_5223
theorem b3936_5223 : (i : ℕ) → (3936 ≤ i) → (i < 5223) → test i=true := check_join b3936_4576 b4576_5223
theorem b2624_5223 : (i : ℕ) → (2624 ≤ i) → (i < 5223) → test i=true := check_join b2624_3936 b3936_5223
theorem b0_5223 : (i : ℕ) → (0 ≤ i) → (i < 5223) → test i=true := check_join b0_2624 b2624_5223
theorem sound (i : ℕ) (h : i<5223) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_5223 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom262144To266240
#print axioms FiroozCount.CensusAnchorFrom262144To266240.sound
