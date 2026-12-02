import CensusAnchorFrom225280To229376Check0
import CensusAnchorFrom225280To229376Check1
import CensusAnchorFrom225280To229376Check2
import CensusAnchorFrom225280To229376Check3
import CensusAnchorFrom225280To229376Check4
import CensusAnchorFrom225280To229376Check5
import CensusAnchorFrom225280To229376Check6
import CensusAnchorFrom225280To229376Check7
import CensusAnchorFrom225280To229376Check8
import CensusAnchorFrom225280To229376Check9
import CensusAnchorFrom225280To229376Check10
import CensusAnchorFrom225280To229376Check11
import CensusAnchorFrom225280To229376Check12
import CensusAnchorFrom225280To229376Check13
import CensusAnchorFrom225280To229376Check14
import CensusAnchorFrom225280To229376Check15
import CensusAnchorFrom225280To229376Check16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom225280To229376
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
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b384_512 : (i : ℕ) → (384 ≤ i) → (i < 512) → test i=true := check_join b384_448 b448_512
theorem b256_512 : (i : ℕ) → (256 ≤ i) → (i < 512) → test i=true := check_join b256_384 b384_512
theorem b0_512 : (i : ℕ) → (0 ≤ i) → (i < 512) → test i=true := check_join b0_256 b256_512
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b512_640 : (i : ℕ) → (512 ≤ i) → (i < 640) → test i=true := check_join b512_576 b576_640
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b640_768 : (i : ℕ) → (640 ≤ i) → (i < 768) → test i=true := check_join b640_704 b704_768
theorem b512_768 : (i : ℕ) → (512 ≤ i) → (i < 768) → test i=true := check_join b512_640 b640_768
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b768_896 : (i : ℕ) → (768 ≤ i) → (i < 896) → test i=true := check_join b768_832 b832_896
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b896_1056 : (i : ℕ) → (896 ≤ i) → (i < 1056) → test i=true := check_join b896_960 b960_1056
theorem b768_1056 : (i : ℕ) → (768 ≤ i) → (i < 1056) → test i=true := check_join b768_896 b896_1056
theorem b512_1056 : (i : ℕ) → (512 ≤ i) → (i < 1056) → test i=true := check_join b512_768 b768_1056
theorem b0_1056 : (i : ℕ) → (0 ≤ i) → (i < 1056) → test i=true := check_join b0_512 b512_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1056_1184 : (i : ℕ) → (1056 ≤ i) → (i < 1184) → test i=true := check_join b1056_1120 b1120_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1056_1312 : (i : ℕ) → (1056 ≤ i) → (i < 1312) → test i=true := check_join b1056_1184 b1184_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1312_1440 : (i : ℕ) → (1312 ≤ i) → (i < 1440) → test i=true := check_join b1312_1376 b1376_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1440_1600 : (i : ℕ) → (1440 ≤ i) → (i < 1600) → test i=true := check_join b1440_1504 b1504_1600
theorem b1312_1600 : (i : ℕ) → (1312 ≤ i) → (i < 1600) → test i=true := check_join b1312_1440 b1440_1600
theorem b1056_1600 : (i : ℕ) → (1056 ≤ i) → (i < 1600) → test i=true := check_join b1056_1312 b1312_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1600_1728 : (i : ℕ) → (1600 ≤ i) → (i < 1728) → test i=true := check_join b1600_1664 b1664_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1728_1856 : (i : ℕ) → (1728 ≤ i) → (i < 1856) → test i=true := check_join b1728_1792 b1792_1856
theorem b1600_1856 : (i : ℕ) → (1600 ≤ i) → (i < 1856) → test i=true := check_join b1600_1728 b1728_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1856_1984 : (i : ℕ) → (1856 ≤ i) → (i < 1984) → test i=true := check_join b1856_1920 b1920_1984
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2048_2144 : (i : ℕ) → (2048 ≤ i) → (i < 2144) → test i=true := check_join b2048 b2080_2144
theorem b1984_2144 : (i : ℕ) → (1984 ≤ i) → (i < 2144) → test i=true := check_join b1984_2048 b2048_2144
theorem b1856_2144 : (i : ℕ) → (1856 ≤ i) → (i < 2144) → test i=true := check_join b1856_1984 b1984_2144
theorem b1600_2144 : (i : ℕ) → (1600 ≤ i) → (i < 2144) → test i=true := check_join b1600_1856 b1856_2144
theorem b1056_2144 : (i : ℕ) → (1056 ≤ i) → (i < 2144) → test i=true := check_join b1056_1600 b1600_2144
theorem b0_2144 : (i : ℕ) → (0 ≤ i) → (i < 2144) → test i=true := check_join b0_1056 b1056_2144
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2144_2272 : (i : ℕ) → (2144 ≤ i) → (i < 2272) → test i=true := check_join b2144_2208 b2208_2272
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2272_2400 : (i : ℕ) → (2272 ≤ i) → (i < 2400) → test i=true := check_join b2272_2336 b2336_2400
theorem b2144_2400 : (i : ℕ) → (2144 ≤ i) → (i < 2400) → test i=true := check_join b2144_2272 b2272_2400
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2400_2528 : (i : ℕ) → (2400 ≤ i) → (i < 2528) → test i=true := check_join b2400_2464 b2464_2528
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2528_2688 : (i : ℕ) → (2528 ≤ i) → (i < 2688) → test i=true := check_join b2528_2592 b2592_2688
theorem b2400_2688 : (i : ℕ) → (2400 ≤ i) → (i < 2688) → test i=true := check_join b2400_2528 b2528_2688
theorem b2144_2688 : (i : ℕ) → (2144 ≤ i) → (i < 2688) → test i=true := check_join b2144_2400 b2400_2688
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2688_2816 : (i : ℕ) → (2688 ≤ i) → (i < 2816) → test i=true := check_join b2688_2752 b2752_2816
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2816_2944 : (i : ℕ) → (2816 ≤ i) → (i < 2944) → test i=true := check_join b2816_2880 b2880_2944
theorem b2688_2944 : (i : ℕ) → (2688 ≤ i) → (i < 2944) → test i=true := check_join b2688_2816 b2816_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b2944_3072 : (i : ℕ) → (2944 ≤ i) → (i < 3072) → test i=true := check_join b2944_3008 b3008_3072
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3136_3232 : (i : ℕ) → (3136 ≤ i) → (i < 3232) → test i=true := check_join b3136 b3168_3232
theorem b3072_3232 : (i : ℕ) → (3072 ≤ i) → (i < 3232) → test i=true := check_join b3072_3136 b3136_3232
theorem b2944_3232 : (i : ℕ) → (2944 ≤ i) → (i < 3232) → test i=true := check_join b2944_3072 b3072_3232
theorem b2688_3232 : (i : ℕ) → (2688 ≤ i) → (i < 3232) → test i=true := check_join b2688_2944 b2944_3232
theorem b2144_3232 : (i : ℕ) → (2144 ≤ i) → (i < 3232) → test i=true := check_join b2144_2688 b2688_3232
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3232_3360 : (i : ℕ) → (3232 ≤ i) → (i < 3360) → test i=true := check_join b3232_3296 b3296_3360
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3360_3488 : (i : ℕ) → (3360 ≤ i) → (i < 3488) → test i=true := check_join b3360_3424 b3424_3488
theorem b3232_3488 : (i : ℕ) → (3232 ≤ i) → (i < 3488) → test i=true := check_join b3232_3360 b3360_3488
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3488_3616 : (i : ℕ) → (3488 ≤ i) → (i < 3616) → test i=true := check_join b3488_3552 b3552_3616
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3680_3776 : (i : ℕ) → (3680 ≤ i) → (i < 3776) → test i=true := check_join b3680 b3712_3776
theorem b3616_3776 : (i : ℕ) → (3616 ≤ i) → (i < 3776) → test i=true := check_join b3616_3680 b3680_3776
theorem b3488_3776 : (i : ℕ) → (3488 ≤ i) → (i < 3776) → test i=true := check_join b3488_3616 b3616_3776
theorem b3232_3776 : (i : ℕ) → (3232 ≤ i) → (i < 3776) → test i=true := check_join b3232_3488 b3488_3776
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3840_3904 : (i : ℕ) → (3840 ≤ i) → (i < 3904) → test i=true := check_join b3840 b3872
theorem b3776_3904 : (i : ℕ) → (3776 ≤ i) → (i < 3904) → test i=true := check_join b3776_3840 b3840_3904
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b3904_4032 : (i : ℕ) → (3904 ≤ i) → (i < 4032) → test i=true := check_join b3904_3968 b3968_4032
theorem b3776_4032 : (i : ℕ) → (3776 ≤ i) → (i < 4032) → test i=true := check_join b3776_3904 b3904_4032
theorem b4032_4096 : (i : ℕ) → (4032 ≤ i) → (i < 4096) → test i=true := check_join b4032 b4064
theorem b4096_4160 : (i : ℕ) → (4096 ≤ i) → (i < 4160) → test i=true := check_join b4096 b4128
theorem b4032_4160 : (i : ℕ) → (4032 ≤ i) → (i < 4160) → test i=true := check_join b4032_4096 b4096_4160
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4256_4291 : (i : ℕ) → (4256 ≤ i) → (i < 4291) → test i=true := check_join b4256 b4288
theorem b4224_4291 : (i : ℕ) → (4224 ≤ i) → (i < 4291) → test i=true := check_join b4224 b4256_4291
theorem b4160_4291 : (i : ℕ) → (4160 ≤ i) → (i < 4291) → test i=true := check_join b4160_4224 b4224_4291
theorem b4032_4291 : (i : ℕ) → (4032 ≤ i) → (i < 4291) → test i=true := check_join b4032_4160 b4160_4291
theorem b3776_4291 : (i : ℕ) → (3776 ≤ i) → (i < 4291) → test i=true := check_join b3776_4032 b4032_4291
theorem b3232_4291 : (i : ℕ) → (3232 ≤ i) → (i < 4291) → test i=true := check_join b3232_3776 b3776_4291
theorem b2144_4291 : (i : ℕ) → (2144 ≤ i) → (i < 4291) → test i=true := check_join b2144_3232 b3232_4291
theorem b0_4291 : (i : ℕ) → (0 ≤ i) → (i < 4291) → test i=true := check_join b0_2144 b2144_4291
theorem sound (i : ℕ) (h : i<4291) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4291 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom225280To229376
#print axioms FiroozCount.CensusAnchorFrom225280To229376.sound
