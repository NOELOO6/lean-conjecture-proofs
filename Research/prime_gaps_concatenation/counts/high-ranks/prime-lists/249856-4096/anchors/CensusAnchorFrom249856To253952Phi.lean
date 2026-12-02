import CensusAnchorFrom249856To253952Check0
import CensusAnchorFrom249856To253952Check1
import CensusAnchorFrom249856To253952Check2
import CensusAnchorFrom249856To253952Check3
import CensusAnchorFrom249856To253952Check4
import CensusAnchorFrom249856To253952Check5
import CensusAnchorFrom249856To253952Check6
import CensusAnchorFrom249856To253952Check7
import CensusAnchorFrom249856To253952Check8
import CensusAnchorFrom249856To253952Check9
import CensusAnchorFrom249856To253952Check10
import CensusAnchorFrom249856To253952Check11
import CensusAnchorFrom249856To253952Check12
import CensusAnchorFrom249856To253952Check13
import CensusAnchorFrom249856To253952Check14
import CensusAnchorFrom249856To253952Check15
import CensusAnchorFrom249856To253952Check16
import CensusAnchorFrom249856To253952Check17
import CensusAnchorFrom249856To253952Check18
import CensusAnchorFrom249856To253952Check19
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom249856To253952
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
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1248_1376 : (i : ℕ) → (1248 ≤ i) → (i < 1376) → test i=true := check_join b1248_1312 b1312_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1440_1536 : (i : ℕ) → (1440 ≤ i) → (i < 1536) → test i=true := check_join b1440 b1472_1536
theorem b1376_1536 : (i : ℕ) → (1376 ≤ i) → (i < 1536) → test i=true := check_join b1376_1440 b1440_1536
theorem b1248_1536 : (i : ℕ) → (1248 ≤ i) → (i < 1536) → test i=true := check_join b1248_1376 b1376_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1536_1696 : (i : ℕ) → (1536 ≤ i) → (i < 1696) → test i=true := check_join b1536_1600 b1600_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1760_1856 : (i : ℕ) → (1760 ≤ i) → (i < 1856) → test i=true := check_join b1760 b1792_1856
theorem b1696_1856 : (i : ℕ) → (1696 ≤ i) → (i < 1856) → test i=true := check_join b1696_1760 b1760_1856
theorem b1536_1856 : (i : ℕ) → (1536 ≤ i) → (i < 1856) → test i=true := check_join b1536_1696 b1696_1856
theorem b1248_1856 : (i : ℕ) → (1248 ≤ i) → (i < 1856) → test i=true := check_join b1248_1536 b1536_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1856_2016 : (i : ℕ) → (1856 ≤ i) → (i < 2016) → test i=true := check_join b1856_1920 b1920_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2016_2176 : (i : ℕ) → (2016 ≤ i) → (i < 2176) → test i=true := check_join b2016_2080 b2080_2176
theorem b1856_2176 : (i : ℕ) → (1856 ≤ i) → (i < 2176) → test i=true := check_join b1856_2016 b2016_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2176_2336 : (i : ℕ) → (2176 ≤ i) → (i < 2336) → test i=true := check_join b2176_2240 b2240_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2400_2496 : (i : ℕ) → (2400 ≤ i) → (i < 2496) → test i=true := check_join b2400 b2432_2496
theorem b2336_2496 : (i : ℕ) → (2336 ≤ i) → (i < 2496) → test i=true := check_join b2336_2400 b2400_2496
theorem b2176_2496 : (i : ℕ) → (2176 ≤ i) → (i < 2496) → test i=true := check_join b2176_2336 b2336_2496
theorem b1856_2496 : (i : ℕ) → (1856 ≤ i) → (i < 2496) → test i=true := check_join b1856_2176 b2176_2496
theorem b1248_2496 : (i : ℕ) → (1248 ≤ i) → (i < 2496) → test i=true := check_join b1248_1856 b1856_2496
theorem b0_2496 : (i : ℕ) → (0 ≤ i) → (i < 2496) → test i=true := check_join b0_1248 b1248_2496
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2496_2624 : (i : ℕ) → (2496 ≤ i) → (i < 2624) → test i=true := check_join b2496_2560 b2560_2624
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2624_2784 : (i : ℕ) → (2624 ≤ i) → (i < 2784) → test i=true := check_join b2624_2688 b2688_2784
theorem b2496_2784 : (i : ℕ) → (2496 ≤ i) → (i < 2784) → test i=true := check_join b2496_2624 b2624_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2848_2944 : (i : ℕ) → (2848 ≤ i) → (i < 2944) → test i=true := check_join b2848 b2880_2944
theorem b2784_2944 : (i : ℕ) → (2784 ≤ i) → (i < 2944) → test i=true := check_join b2784_2848 b2848_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3040_3104 : (i : ℕ) → (3040 ≤ i) → (i < 3104) → test i=true := check_join b3040 b3072
theorem b3008_3104 : (i : ℕ) → (3008 ≤ i) → (i < 3104) → test i=true := check_join b3008 b3040_3104
theorem b2944_3104 : (i : ℕ) → (2944 ≤ i) → (i < 3104) → test i=true := check_join b2944_3008 b3008_3104
theorem b2784_3104 : (i : ℕ) → (2784 ≤ i) → (i < 3104) → test i=true := check_join b2784_2944 b2944_3104
theorem b2496_3104 : (i : ℕ) → (2496 ≤ i) → (i < 3104) → test i=true := check_join b2496_2784 b2784_3104
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3168_3264 : (i : ℕ) → (3168 ≤ i) → (i < 3264) → test i=true := check_join b3168 b3200_3264
theorem b3104_3264 : (i : ℕ) → (3104 ≤ i) → (i < 3264) → test i=true := check_join b3104_3168 b3168_3264
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3328_3424 : (i : ℕ) → (3328 ≤ i) → (i < 3424) → test i=true := check_join b3328 b3360_3424
theorem b3264_3424 : (i : ℕ) → (3264 ≤ i) → (i < 3424) → test i=true := check_join b3264_3328 b3328_3424
theorem b3104_3424 : (i : ℕ) → (3104 ≤ i) → (i < 3424) → test i=true := check_join b3104_3264 b3264_3424
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3488_3584 : (i : ℕ) → (3488 ≤ i) → (i < 3584) → test i=true := check_join b3488 b3520_3584
theorem b3424_3584 : (i : ℕ) → (3424 ≤ i) → (i < 3584) → test i=true := check_join b3424_3488 b3488_3584
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3648_3744 : (i : ℕ) → (3648 ≤ i) → (i < 3744) → test i=true := check_join b3648 b3680_3744
theorem b3584_3744 : (i : ℕ) → (3584 ≤ i) → (i < 3744) → test i=true := check_join b3584_3648 b3648_3744
theorem b3424_3744 : (i : ℕ) → (3424 ≤ i) → (i < 3744) → test i=true := check_join b3424_3584 b3584_3744
theorem b3104_3744 : (i : ℕ) → (3104 ≤ i) → (i < 3744) → test i=true := check_join b3104_3424 b3424_3744
theorem b2496_3744 : (i : ℕ) → (2496 ≤ i) → (i < 3744) → test i=true := check_join b2496_3104 b3104_3744
theorem b3744_3808 : (i : ℕ) → (3744 ≤ i) → (i < 3808) → test i=true := check_join b3744 b3776
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3744_3872 : (i : ℕ) → (3744 ≤ i) → (i < 3872) → test i=true := check_join b3744_3808 b3808_3872
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b3936_4032 : (i : ℕ) → (3936 ≤ i) → (i < 4032) → test i=true := check_join b3936 b3968_4032
theorem b3872_4032 : (i : ℕ) → (3872 ≤ i) → (i < 4032) → test i=true := check_join b3872_3936 b3936_4032
theorem b3744_4032 : (i : ℕ) → (3744 ≤ i) → (i < 4032) → test i=true := check_join b3744_3872 b3872_4032
theorem b4032_4096 : (i : ℕ) → (4032 ≤ i) → (i < 4096) → test i=true := check_join b4032 b4064
theorem b4128_4192 : (i : ℕ) → (4128 ≤ i) → (i < 4192) → test i=true := check_join b4128 b4160
theorem b4096_4192 : (i : ℕ) → (4096 ≤ i) → (i < 4192) → test i=true := check_join b4096 b4128_4192
theorem b4032_4192 : (i : ℕ) → (4032 ≤ i) → (i < 4192) → test i=true := check_join b4032_4096 b4096_4192
theorem b4192_4256 : (i : ℕ) → (4192 ≤ i) → (i < 4256) → test i=true := check_join b4192 b4224
theorem b4288_4352 : (i : ℕ) → (4288 ≤ i) → (i < 4352) → test i=true := check_join b4288 b4320
theorem b4256_4352 : (i : ℕ) → (4256 ≤ i) → (i < 4352) → test i=true := check_join b4256 b4288_4352
theorem b4192_4352 : (i : ℕ) → (4192 ≤ i) → (i < 4352) → test i=true := check_join b4192_4256 b4256_4352
theorem b4032_4352 : (i : ℕ) → (4032 ≤ i) → (i < 4352) → test i=true := check_join b4032_4192 b4192_4352
theorem b3744_4352 : (i : ℕ) → (3744 ≤ i) → (i < 4352) → test i=true := check_join b3744_4032 b4032_4352
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4448_4512 : (i : ℕ) → (4448 ≤ i) → (i < 4512) → test i=true := check_join b4448 b4480
theorem b4416_4512 : (i : ℕ) → (4416 ≤ i) → (i < 4512) → test i=true := check_join b4416 b4448_4512
theorem b4352_4512 : (i : ℕ) → (4352 ≤ i) → (i < 4512) → test i=true := check_join b4352_4416 b4416_4512
theorem b4512_4576 : (i : ℕ) → (4512 ≤ i) → (i < 4576) → test i=true := check_join b4512 b4544
theorem b4608_4672 : (i : ℕ) → (4608 ≤ i) → (i < 4672) → test i=true := check_join b4608 b4640
theorem b4576_4672 : (i : ℕ) → (4576 ≤ i) → (i < 4672) → test i=true := check_join b4576 b4608_4672
theorem b4512_4672 : (i : ℕ) → (4512 ≤ i) → (i < 4672) → test i=true := check_join b4512_4576 b4576_4672
theorem b4352_4672 : (i : ℕ) → (4352 ≤ i) → (i < 4672) → test i=true := check_join b4352_4512 b4512_4672
theorem b4672_4736 : (i : ℕ) → (4672 ≤ i) → (i < 4736) → test i=true := check_join b4672 b4704
theorem b4768_4832 : (i : ℕ) → (4768 ≤ i) → (i < 4832) → test i=true := check_join b4768 b4800
theorem b4736_4832 : (i : ℕ) → (4736 ≤ i) → (i < 4832) → test i=true := check_join b4736 b4768_4832
theorem b4672_4832 : (i : ℕ) → (4672 ≤ i) → (i < 4832) → test i=true := check_join b4672_4736 b4736_4832
theorem b4832_4896 : (i : ℕ) → (4832 ≤ i) → (i < 4896) → test i=true := check_join b4832 b4864
theorem b4928_4962 : (i : ℕ) → (4928 ≤ i) → (i < 4962) → test i=true := check_join b4928 b4960
theorem b4896_4962 : (i : ℕ) → (4896 ≤ i) → (i < 4962) → test i=true := check_join b4896 b4928_4962
theorem b4832_4962 : (i : ℕ) → (4832 ≤ i) → (i < 4962) → test i=true := check_join b4832_4896 b4896_4962
theorem b4672_4962 : (i : ℕ) → (4672 ≤ i) → (i < 4962) → test i=true := check_join b4672_4832 b4832_4962
theorem b4352_4962 : (i : ℕ) → (4352 ≤ i) → (i < 4962) → test i=true := check_join b4352_4672 b4672_4962
theorem b3744_4962 : (i : ℕ) → (3744 ≤ i) → (i < 4962) → test i=true := check_join b3744_4352 b4352_4962
theorem b2496_4962 : (i : ℕ) → (2496 ≤ i) → (i < 4962) → test i=true := check_join b2496_3744 b3744_4962
theorem b0_4962 : (i : ℕ) → (0 ≤ i) → (i < 4962) → test i=true := check_join b0_2496 b2496_4962
theorem sound (i : ℕ) (h : i<4962) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4962 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom249856To253952
#print axioms FiroozCount.CensusAnchorFrom249856To253952.sound
