import CensusAnchorFrom233472To237568Check0
import CensusAnchorFrom233472To237568Check1
import CensusAnchorFrom233472To237568Check2
import CensusAnchorFrom233472To237568Check3
import CensusAnchorFrom233472To237568Check4
import CensusAnchorFrom233472To237568Check5
import CensusAnchorFrom233472To237568Check6
import CensusAnchorFrom233472To237568Check7
import CensusAnchorFrom233472To237568Check8
import CensusAnchorFrom233472To237568Check9
import CensusAnchorFrom233472To237568Check10
import CensusAnchorFrom233472To237568Check11
import CensusAnchorFrom233472To237568Check12
import CensusAnchorFrom233472To237568Check13
import CensusAnchorFrom233472To237568Check14
import CensusAnchorFrom233472To237568Check15
import CensusAnchorFrom233472To237568Check16
import CensusAnchorFrom233472To237568Check17
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom233472To237568
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b64_128 : (i : ℕ) → (64 ≤ i) → (i < 128) → test i=true := check_join b64 b96
theorem b0_128 : (i : ℕ) → (0 ≤ i) → (i < 128) → test i=true := check_join b0_64 b64_128
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b192_256 : (i : ℕ) → (192 ≤ i) → (i < 256) → test i=true := check_join b192 b224
theorem b128_256 : (i : ℕ) → (128 ≤ i) → (i < 256) → test i=true := check_join b128_192 b192_256
theorem b0_256 : (i : ℕ) → (0 ≤ i) → (i < 256) → test i=true := check_join b0_128 b128_256
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b256_384 : (i : ℕ) → (256 ≤ i) → (i < 384) → test i=true := check_join b256_320 b320_384
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b384_544 : (i : ℕ) → (384 ≤ i) → (i < 544) → test i=true := check_join b384_448 b448_544
theorem b256_544 : (i : ℕ) → (256 ≤ i) → (i < 544) → test i=true := check_join b256_384 b384_544
theorem b0_544 : (i : ℕ) → (0 ≤ i) → (i < 544) → test i=true := check_join b0_256 b256_544
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b544_672 : (i : ℕ) → (544 ≤ i) → (i < 672) → test i=true := check_join b544_608 b608_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b736_832 : (i : ℕ) → (736 ≤ i) → (i < 832) → test i=true := check_join b736 b768_832
theorem b672_832 : (i : ℕ) → (672 ≤ i) → (i < 832) → test i=true := check_join b672_736 b736_832
theorem b544_832 : (i : ℕ) → (544 ≤ i) → (i < 832) → test i=true := check_join b544_672 b672_832
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b832_960 : (i : ℕ) → (832 ≤ i) → (i < 960) → test i=true := check_join b832_896 b896_960
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b960_1120 : (i : ℕ) → (960 ≤ i) → (i < 1120) → test i=true := check_join b960_1024 b1024_1120
theorem b832_1120 : (i : ℕ) → (832 ≤ i) → (i < 1120) → test i=true := check_join b832_960 b960_1120
theorem b544_1120 : (i : ℕ) → (544 ≤ i) → (i < 1120) → test i=true := check_join b544_832 b832_1120
theorem b0_1120 : (i : ℕ) → (0 ≤ i) → (i < 1120) → test i=true := check_join b0_544 b544_1120
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1120_1248 : (i : ℕ) → (1120 ≤ i) → (i < 1248) → test i=true := check_join b1120_1184 b1184_1248
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1248_1376 : (i : ℕ) → (1248 ≤ i) → (i < 1376) → test i=true := check_join b1248_1312 b1312_1376
theorem b1120_1376 : (i : ℕ) → (1120 ≤ i) → (i < 1376) → test i=true := check_join b1120_1248 b1248_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1376_1504 : (i : ℕ) → (1376 ≤ i) → (i < 1504) → test i=true := check_join b1376_1440 b1440_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1504_1664 : (i : ℕ) → (1504 ≤ i) → (i < 1664) → test i=true := check_join b1504_1568 b1568_1664
theorem b1376_1664 : (i : ℕ) → (1376 ≤ i) → (i < 1664) → test i=true := check_join b1376_1504 b1504_1664
theorem b1120_1664 : (i : ℕ) → (1120 ≤ i) → (i < 1664) → test i=true := check_join b1120_1376 b1376_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1664_1792 : (i : ℕ) → (1664 ≤ i) → (i < 1792) → test i=true := check_join b1664_1728 b1728_1792
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1856_1952 : (i : ℕ) → (1856 ≤ i) → (i < 1952) → test i=true := check_join b1856 b1888_1952
theorem b1792_1952 : (i : ℕ) → (1792 ≤ i) → (i < 1952) → test i=true := check_join b1792_1856 b1856_1952
theorem b1664_1952 : (i : ℕ) → (1664 ≤ i) → (i < 1952) → test i=true := check_join b1664_1792 b1792_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1952_2080 : (i : ℕ) → (1952 ≤ i) → (i < 2080) → test i=true := check_join b1952_2016 b2016_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2144_2240 : (i : ℕ) → (2144 ≤ i) → (i < 2240) → test i=true := check_join b2144 b2176_2240
theorem b2080_2240 : (i : ℕ) → (2080 ≤ i) → (i < 2240) → test i=true := check_join b2080_2144 b2144_2240
theorem b1952_2240 : (i : ℕ) → (1952 ≤ i) → (i < 2240) → test i=true := check_join b1952_2080 b2080_2240
theorem b1664_2240 : (i : ℕ) → (1664 ≤ i) → (i < 2240) → test i=true := check_join b1664_1952 b1952_2240
theorem b1120_2240 : (i : ℕ) → (1120 ≤ i) → (i < 2240) → test i=true := check_join b1120_1664 b1664_2240
theorem b0_2240 : (i : ℕ) → (0 ≤ i) → (i < 2240) → test i=true := check_join b0_1120 b1120_2240
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2240_2368 : (i : ℕ) → (2240 ≤ i) → (i < 2368) → test i=true := check_join b2240_2304 b2304_2368
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2368_2496 : (i : ℕ) → (2368 ≤ i) → (i < 2496) → test i=true := check_join b2368_2432 b2432_2496
theorem b2240_2496 : (i : ℕ) → (2240 ≤ i) → (i < 2496) → test i=true := check_join b2240_2368 b2368_2496
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2496_2624 : (i : ℕ) → (2496 ≤ i) → (i < 2624) → test i=true := check_join b2496_2560 b2560_2624
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2624_2784 : (i : ℕ) → (2624 ≤ i) → (i < 2784) → test i=true := check_join b2624_2688 b2688_2784
theorem b2496_2784 : (i : ℕ) → (2496 ≤ i) → (i < 2784) → test i=true := check_join b2496_2624 b2624_2784
theorem b2240_2784 : (i : ℕ) → (2240 ≤ i) → (i < 2784) → test i=true := check_join b2240_2496 b2496_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2784_2912 : (i : ℕ) → (2784 ≤ i) → (i < 2912) → test i=true := check_join b2784_2848 b2848_2912
theorem b2912_2976 : (i : ℕ) → (2912 ≤ i) → (i < 2976) → test i=true := check_join b2912 b2944
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b2976_3072 : (i : ℕ) → (2976 ≤ i) → (i < 3072) → test i=true := check_join b2976 b3008_3072
theorem b2912_3072 : (i : ℕ) → (2912 ≤ i) → (i < 3072) → test i=true := check_join b2912_2976 b2976_3072
theorem b2784_3072 : (i : ℕ) → (2784 ≤ i) → (i < 3072) → test i=true := check_join b2784_2912 b2912_3072
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3072_3200 : (i : ℕ) → (3072 ≤ i) → (i < 3200) → test i=true := check_join b3072_3136 b3136_3200
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3264_3360 : (i : ℕ) → (3264 ≤ i) → (i < 3360) → test i=true := check_join b3264 b3296_3360
theorem b3200_3360 : (i : ℕ) → (3200 ≤ i) → (i < 3360) → test i=true := check_join b3200_3264 b3264_3360
theorem b3072_3360 : (i : ℕ) → (3072 ≤ i) → (i < 3360) → test i=true := check_join b3072_3200 b3200_3360
theorem b2784_3360 : (i : ℕ) → (2784 ≤ i) → (i < 3360) → test i=true := check_join b2784_3072 b3072_3360
theorem b2240_3360 : (i : ℕ) → (2240 ≤ i) → (i < 3360) → test i=true := check_join b2240_2784 b2784_3360
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3360_3488 : (i : ℕ) → (3360 ≤ i) → (i < 3488) → test i=true := check_join b3360_3424 b3424_3488
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3552_3648 : (i : ℕ) → (3552 ≤ i) → (i < 3648) → test i=true := check_join b3552 b3584_3648
theorem b3488_3648 : (i : ℕ) → (3488 ≤ i) → (i < 3648) → test i=true := check_join b3488_3552 b3552_3648
theorem b3360_3648 : (i : ℕ) → (3360 ≤ i) → (i < 3648) → test i=true := check_join b3360_3488 b3488_3648
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3648_3776 : (i : ℕ) → (3648 ≤ i) → (i < 3776) → test i=true := check_join b3648_3712 b3712_3776
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3840_3936 : (i : ℕ) → (3840 ≤ i) → (i < 3936) → test i=true := check_join b3840 b3872_3936
theorem b3776_3936 : (i : ℕ) → (3776 ≤ i) → (i < 3936) → test i=true := check_join b3776_3840 b3840_3936
theorem b3648_3936 : (i : ℕ) → (3648 ≤ i) → (i < 3936) → test i=true := check_join b3648_3776 b3776_3936
theorem b3360_3936 : (i : ℕ) → (3360 ≤ i) → (i < 3936) → test i=true := check_join b3360_3648 b3648_3936
theorem b3936_4000 : (i : ℕ) → (3936 ≤ i) → (i < 4000) → test i=true := check_join b3936 b3968
theorem b4000_4064 : (i : ℕ) → (4000 ≤ i) → (i < 4064) → test i=true := check_join b4000 b4032
theorem b3936_4064 : (i : ℕ) → (3936 ≤ i) → (i < 4064) → test i=true := check_join b3936_4000 b4000_4064
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4128_4224 : (i : ℕ) → (4128 ≤ i) → (i < 4224) → test i=true := check_join b4128 b4160_4224
theorem b4064_4224 : (i : ℕ) → (4064 ≤ i) → (i < 4224) → test i=true := check_join b4064_4128 b4128_4224
theorem b3936_4224 : (i : ℕ) → (3936 ≤ i) → (i < 4224) → test i=true := check_join b3936_4064 b4064_4224
theorem b4224_4288 : (i : ℕ) → (4224 ≤ i) → (i < 4288) → test i=true := check_join b4224 b4256
theorem b4288_4352 : (i : ℕ) → (4288 ≤ i) → (i < 4352) → test i=true := check_join b4288 b4320
theorem b4224_4352 : (i : ℕ) → (4224 ≤ i) → (i < 4352) → test i=true := check_join b4224_4288 b4288_4352
theorem b4352_4416 : (i : ℕ) → (4352 ≤ i) → (i < 4416) → test i=true := check_join b4352 b4384
theorem b4448_4496 : (i : ℕ) → (4448 ≤ i) → (i < 4496) → test i=true := check_join b4448 b4480
theorem b4416_4496 : (i : ℕ) → (4416 ≤ i) → (i < 4496) → test i=true := check_join b4416 b4448_4496
theorem b4352_4496 : (i : ℕ) → (4352 ≤ i) → (i < 4496) → test i=true := check_join b4352_4416 b4416_4496
theorem b4224_4496 : (i : ℕ) → (4224 ≤ i) → (i < 4496) → test i=true := check_join b4224_4352 b4352_4496
theorem b3936_4496 : (i : ℕ) → (3936 ≤ i) → (i < 4496) → test i=true := check_join b3936_4224 b4224_4496
theorem b3360_4496 : (i : ℕ) → (3360 ≤ i) → (i < 4496) → test i=true := check_join b3360_3936 b3936_4496
theorem b2240_4496 : (i : ℕ) → (2240 ≤ i) → (i < 4496) → test i=true := check_join b2240_3360 b3360_4496
theorem b0_4496 : (i : ℕ) → (0 ≤ i) → (i < 4496) → test i=true := check_join b0_2240 b2240_4496
theorem sound (i : ℕ) (h : i<4496) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4496 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom233472To237568
#print axioms FiroozCount.CensusAnchorFrom233472To237568.sound
