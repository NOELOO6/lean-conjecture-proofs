import CensusAnchorFrom221184To225280Check0
import CensusAnchorFrom221184To225280Check1
import CensusAnchorFrom221184To225280Check2
import CensusAnchorFrom221184To225280Check3
import CensusAnchorFrom221184To225280Check4
import CensusAnchorFrom221184To225280Check5
import CensusAnchorFrom221184To225280Check6
import CensusAnchorFrom221184To225280Check7
import CensusAnchorFrom221184To225280Check8
import CensusAnchorFrom221184To225280Check9
import CensusAnchorFrom221184To225280Check10
import CensusAnchorFrom221184To225280Check11
import CensusAnchorFrom221184To225280Check12
import CensusAnchorFrom221184To225280Check13
import CensusAnchorFrom221184To225280Check14
import CensusAnchorFrom221184To225280Check15
import CensusAnchorFrom221184To225280Check16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom221184To225280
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
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1312_1568 : (i : ℕ) → (1312 ≤ i) → (i < 1568) → test i=true := check_join b1312_1440 b1440_1568
theorem b1056_1568 : (i : ℕ) → (1056 ≤ i) → (i < 1568) → test i=true := check_join b1056_1312 b1312_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1568_1696 : (i : ℕ) → (1568 ≤ i) → (i < 1696) → test i=true := check_join b1568_1632 b1632_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1696_1824 : (i : ℕ) → (1696 ≤ i) → (i < 1824) → test i=true := check_join b1696_1760 b1760_1824
theorem b1568_1824 : (i : ℕ) → (1568 ≤ i) → (i < 1824) → test i=true := check_join b1568_1696 b1696_1824
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1824_1952 : (i : ℕ) → (1824 ≤ i) → (i < 1952) → test i=true := check_join b1824_1888 b1888_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b1952_2112 : (i : ℕ) → (1952 ≤ i) → (i < 2112) → test i=true := check_join b1952_2016 b2016_2112
theorem b1824_2112 : (i : ℕ) → (1824 ≤ i) → (i < 2112) → test i=true := check_join b1824_1952 b1952_2112
theorem b1568_2112 : (i : ℕ) → (1568 ≤ i) → (i < 2112) → test i=true := check_join b1568_1824 b1824_2112
theorem b1056_2112 : (i : ℕ) → (1056 ≤ i) → (i < 2112) → test i=true := check_join b1056_1568 b1568_2112
theorem b0_2112 : (i : ℕ) → (0 ≤ i) → (i < 2112) → test i=true := check_join b0_1056 b1056_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2112_2240 : (i : ℕ) → (2112 ≤ i) → (i < 2240) → test i=true := check_join b2112_2176 b2176_2240
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2240_2368 : (i : ℕ) → (2240 ≤ i) → (i < 2368) → test i=true := check_join b2240_2304 b2304_2368
theorem b2112_2368 : (i : ℕ) → (2112 ≤ i) → (i < 2368) → test i=true := check_join b2112_2240 b2240_2368
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2368_2496 : (i : ℕ) → (2368 ≤ i) → (i < 2496) → test i=true := check_join b2368_2432 b2432_2496
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2496_2624 : (i : ℕ) → (2496 ≤ i) → (i < 2624) → test i=true := check_join b2496_2560 b2560_2624
theorem b2368_2624 : (i : ℕ) → (2368 ≤ i) → (i < 2624) → test i=true := check_join b2368_2496 b2496_2624
theorem b2112_2624 : (i : ℕ) → (2112 ≤ i) → (i < 2624) → test i=true := check_join b2112_2368 b2368_2624
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2624_2752 : (i : ℕ) → (2624 ≤ i) → (i < 2752) → test i=true := check_join b2624_2688 b2688_2752
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2752_2880 : (i : ℕ) → (2752 ≤ i) → (i < 2880) → test i=true := check_join b2752_2816 b2816_2880
theorem b2624_2880 : (i : ℕ) → (2624 ≤ i) → (i < 2880) → test i=true := check_join b2624_2752 b2752_2880
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2880_3008 : (i : ℕ) → (2880 ≤ i) → (i < 3008) → test i=true := check_join b2880_2944 b2944_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3104_3168 : (i : ℕ) → (3104 ≤ i) → (i < 3168) → test i=true := check_join b3104 b3136
theorem b3072_3168 : (i : ℕ) → (3072 ≤ i) → (i < 3168) → test i=true := check_join b3072 b3104_3168
theorem b3008_3168 : (i : ℕ) → (3008 ≤ i) → (i < 3168) → test i=true := check_join b3008_3072 b3072_3168
theorem b2880_3168 : (i : ℕ) → (2880 ≤ i) → (i < 3168) → test i=true := check_join b2880_3008 b3008_3168
theorem b2624_3168 : (i : ℕ) → (2624 ≤ i) → (i < 3168) → test i=true := check_join b2624_2880 b2880_3168
theorem b2112_3168 : (i : ℕ) → (2112 ≤ i) → (i < 3168) → test i=true := check_join b2112_2624 b2624_3168
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3168_3296 : (i : ℕ) → (3168 ≤ i) → (i < 3296) → test i=true := check_join b3168_3232 b3232_3296
theorem b3296_3360 : (i : ℕ) → (3296 ≤ i) → (i < 3360) → test i=true := check_join b3296 b3328
theorem b3360_3424 : (i : ℕ) → (3360 ≤ i) → (i < 3424) → test i=true := check_join b3360 b3392
theorem b3296_3424 : (i : ℕ) → (3296 ≤ i) → (i < 3424) → test i=true := check_join b3296_3360 b3360_3424
theorem b3168_3424 : (i : ℕ) → (3168 ≤ i) → (i < 3424) → test i=true := check_join b3168_3296 b3296_3424
theorem b3424_3488 : (i : ℕ) → (3424 ≤ i) → (i < 3488) → test i=true := check_join b3424 b3456
theorem b3488_3552 : (i : ℕ) → (3488 ≤ i) → (i < 3552) → test i=true := check_join b3488 b3520
theorem b3424_3552 : (i : ℕ) → (3424 ≤ i) → (i < 3552) → test i=true := check_join b3424_3488 b3488_3552
theorem b3552_3616 : (i : ℕ) → (3552 ≤ i) → (i < 3616) → test i=true := check_join b3552 b3584
theorem b3616_3680 : (i : ℕ) → (3616 ≤ i) → (i < 3680) → test i=true := check_join b3616 b3648
theorem b3552_3680 : (i : ℕ) → (3552 ≤ i) → (i < 3680) → test i=true := check_join b3552_3616 b3616_3680
theorem b3424_3680 : (i : ℕ) → (3424 ≤ i) → (i < 3680) → test i=true := check_join b3424_3552 b3552_3680
theorem b3168_3680 : (i : ℕ) → (3168 ≤ i) → (i < 3680) → test i=true := check_join b3168_3424 b3424_3680
theorem b3680_3744 : (i : ℕ) → (3680 ≤ i) → (i < 3744) → test i=true := check_join b3680 b3712
theorem b3744_3808 : (i : ℕ) → (3744 ≤ i) → (i < 3808) → test i=true := check_join b3744 b3776
theorem b3680_3808 : (i : ℕ) → (3680 ≤ i) → (i < 3808) → test i=true := check_join b3680_3744 b3744_3808
theorem b3808_3872 : (i : ℕ) → (3808 ≤ i) → (i < 3872) → test i=true := check_join b3808 b3840
theorem b3872_3936 : (i : ℕ) → (3872 ≤ i) → (i < 3936) → test i=true := check_join b3872 b3904
theorem b3808_3936 : (i : ℕ) → (3808 ≤ i) → (i < 3936) → test i=true := check_join b3808_3872 b3872_3936
theorem b3680_3936 : (i : ℕ) → (3680 ≤ i) → (i < 3936) → test i=true := check_join b3680_3808 b3808_3936
theorem b3936_4000 : (i : ℕ) → (3936 ≤ i) → (i < 4000) → test i=true := check_join b3936 b3968
theorem b4000_4064 : (i : ℕ) → (4000 ≤ i) → (i < 4064) → test i=true := check_join b4000 b4032
theorem b3936_4064 : (i : ℕ) → (3936 ≤ i) → (i < 4064) → test i=true := check_join b3936_4000 b4000_4064
theorem b4064_4128 : (i : ℕ) → (4064 ≤ i) → (i < 4128) → test i=true := check_join b4064 b4096
theorem b4160_4224 : (i : ℕ) → (4160 ≤ i) → (i < 4224) → test i=true := check_join b4160 b4192
theorem b4128_4224 : (i : ℕ) → (4128 ≤ i) → (i < 4224) → test i=true := check_join b4128 b4160_4224
theorem b4064_4224 : (i : ℕ) → (4064 ≤ i) → (i < 4224) → test i=true := check_join b4064_4128 b4128_4224
theorem b3936_4224 : (i : ℕ) → (3936 ≤ i) → (i < 4224) → test i=true := check_join b3936_4064 b4064_4224
theorem b3680_4224 : (i : ℕ) → (3680 ≤ i) → (i < 4224) → test i=true := check_join b3680_3936 b3936_4224
theorem b3168_4224 : (i : ℕ) → (3168 ≤ i) → (i < 4224) → test i=true := check_join b3168_3680 b3680_4224
theorem b2112_4224 : (i : ℕ) → (2112 ≤ i) → (i < 4224) → test i=true := check_join b2112_3168 b3168_4224
theorem b0_4224 : (i : ℕ) → (0 ≤ i) → (i < 4224) → test i=true := check_join b0_2112 b2112_4224
theorem sound (i : ℕ) (h : i<4224) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4224 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom221184To225280
#print axioms FiroozCount.CensusAnchorFrom221184To225280.sound
