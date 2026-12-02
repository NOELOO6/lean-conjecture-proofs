import CensusAnchorFrom217088To221184Check0
import CensusAnchorFrom217088To221184Check1
import CensusAnchorFrom217088To221184Check2
import CensusAnchorFrom217088To221184Check3
import CensusAnchorFrom217088To221184Check4
import CensusAnchorFrom217088To221184Check5
import CensusAnchorFrom217088To221184Check6
import CensusAnchorFrom217088To221184Check7
import CensusAnchorFrom217088To221184Check8
import CensusAnchorFrom217088To221184Check9
import CensusAnchorFrom217088To221184Check10
import CensusAnchorFrom217088To221184Check11
import CensusAnchorFrom217088To221184Check12
import CensusAnchorFrom217088To221184Check13
import CensusAnchorFrom217088To221184Check14
import CensusAnchorFrom217088To221184Check15
import CensusAnchorFrom217088To221184Check16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom217088To221184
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
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b896_1024 : (i : ℕ) → (896 ≤ i) → (i < 1024) → test i=true := check_join b896_960 b960_1024
theorem b768_1024 : (i : ℕ) → (768 ≤ i) → (i < 1024) → test i=true := check_join b768_896 b896_1024
theorem b512_1024 : (i : ℕ) → (512 ≤ i) → (i < 1024) → test i=true := check_join b512_768 b768_1024
theorem b0_1024 : (i : ℕ) → (0 ≤ i) → (i < 1024) → test i=true := check_join b0_512 b512_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1024_1152 : (i : ℕ) → (1024 ≤ i) → (i < 1152) → test i=true := check_join b1024_1088 b1088_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1024_1280 : (i : ℕ) → (1024 ≤ i) → (i < 1280) → test i=true := check_join b1024_1152 b1152_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1280_1408 : (i : ℕ) → (1280 ≤ i) → (i < 1408) → test i=true := check_join b1280_1344 b1344_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1408_1536 : (i : ℕ) → (1408 ≤ i) → (i < 1536) → test i=true := check_join b1408_1472 b1472_1536
theorem b1280_1536 : (i : ℕ) → (1280 ≤ i) → (i < 1536) → test i=true := check_join b1280_1408 b1408_1536
theorem b1024_1536 : (i : ℕ) → (1024 ≤ i) → (i < 1536) → test i=true := check_join b1024_1280 b1280_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1536_1664 : (i : ℕ) → (1536 ≤ i) → (i < 1664) → test i=true := check_join b1536_1600 b1600_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1664_1792 : (i : ℕ) → (1664 ≤ i) → (i < 1792) → test i=true := check_join b1664_1728 b1728_1792
theorem b1536_1792 : (i : ℕ) → (1536 ≤ i) → (i < 1792) → test i=true := check_join b1536_1664 b1664_1792
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1792_1920 : (i : ℕ) → (1792 ≤ i) → (i < 1920) → test i=true := check_join b1792_1856 b1856_1920
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1920_2048 : (i : ℕ) → (1920 ≤ i) → (i < 2048) → test i=true := check_join b1920_1984 b1984_2048
theorem b1792_2048 : (i : ℕ) → (1792 ≤ i) → (i < 2048) → test i=true := check_join b1792_1920 b1920_2048
theorem b1536_2048 : (i : ℕ) → (1536 ≤ i) → (i < 2048) → test i=true := check_join b1536_1792 b1792_2048
theorem b1024_2048 : (i : ℕ) → (1024 ≤ i) → (i < 2048) → test i=true := check_join b1024_1536 b1536_2048
theorem b0_2048 : (i : ℕ) → (0 ≤ i) → (i < 2048) → test i=true := check_join b0_1024 b1024_2048
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2048_2176 : (i : ℕ) → (2048 ≤ i) → (i < 2176) → test i=true := check_join b2048_2112 b2112_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2176_2304 : (i : ℕ) → (2176 ≤ i) → (i < 2304) → test i=true := check_join b2176_2240 b2240_2304
theorem b2048_2304 : (i : ℕ) → (2048 ≤ i) → (i < 2304) → test i=true := check_join b2048_2176 b2176_2304
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2304_2432 : (i : ℕ) → (2304 ≤ i) → (i < 2432) → test i=true := check_join b2304_2368 b2368_2432
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2432_2560 : (i : ℕ) → (2432 ≤ i) → (i < 2560) → test i=true := check_join b2432_2496 b2496_2560
theorem b2304_2560 : (i : ℕ) → (2304 ≤ i) → (i < 2560) → test i=true := check_join b2304_2432 b2432_2560
theorem b2048_2560 : (i : ℕ) → (2048 ≤ i) → (i < 2560) → test i=true := check_join b2048_2304 b2304_2560
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2560_2688 : (i : ℕ) → (2560 ≤ i) → (i < 2688) → test i=true := check_join b2560_2624 b2624_2688
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2688_2816 : (i : ℕ) → (2688 ≤ i) → (i < 2816) → test i=true := check_join b2688_2752 b2752_2816
theorem b2560_2816 : (i : ℕ) → (2560 ≤ i) → (i < 2816) → test i=true := check_join b2560_2688 b2688_2816
theorem b2816_2880 : (i : ℕ) → (2816 ≤ i) → (i < 2880) → test i=true := check_join b2816 b2848
theorem b2880_2944 : (i : ℕ) → (2880 ≤ i) → (i < 2944) → test i=true := check_join b2880 b2912
theorem b2816_2944 : (i : ℕ) → (2816 ≤ i) → (i < 2944) → test i=true := check_join b2816_2880 b2880_2944
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b2944_3072 : (i : ℕ) → (2944 ≤ i) → (i < 3072) → test i=true := check_join b2944_3008 b3008_3072
theorem b2816_3072 : (i : ℕ) → (2816 ≤ i) → (i < 3072) → test i=true := check_join b2816_2944 b2944_3072
theorem b2560_3072 : (i : ℕ) → (2560 ≤ i) → (i < 3072) → test i=true := check_join b2560_2816 b2816_3072
theorem b2048_3072 : (i : ℕ) → (2048 ≤ i) → (i < 3072) → test i=true := check_join b2048_2560 b2560_3072
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3072_3200 : (i : ℕ) → (3072 ≤ i) → (i < 3200) → test i=true := check_join b3072_3136 b3136_3200
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3200_3328 : (i : ℕ) → (3200 ≤ i) → (i < 3328) → test i=true := check_join b3200_3264 b3264_3328
theorem b3072_3328 : (i : ℕ) → (3072 ≤ i) → (i < 3328) → test i=true := check_join b3072_3200 b3200_3328
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3328_3456 : (i : ℕ) → (3328 ≤ i) → (i < 3456) → test i=true := check_join b3328_3392 b3392_3456
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3456_3584 : (i : ℕ) → (3456 ≤ i) → (i < 3584) → test i=true := check_join b3456_3520 b3520_3584
theorem b3328_3584 : (i : ℕ) → (3328 ≤ i) → (i < 3584) → test i=true := check_join b3328_3456 b3456_3584
theorem b3072_3584 : (i : ℕ) → (3072 ≤ i) → (i < 3584) → test i=true := check_join b3072_3328 b3328_3584
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3584_3712 : (i : ℕ) → (3584 ≤ i) → (i < 3712) → test i=true := check_join b3584_3648 b3648_3712
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3712_3840 : (i : ℕ) → (3712 ≤ i) → (i < 3840) → test i=true := check_join b3712_3776 b3776_3840
theorem b3584_3840 : (i : ℕ) → (3584 ≤ i) → (i < 3840) → test i=true := check_join b3584_3712 b3712_3840
theorem b3840_3904 : (i : ℕ) → (3840 ≤ i) → (i < 3904) → test i=true := check_join b3840 b3872
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3840_3968 : (i : ℕ) → (3840 ≤ i) → (i < 3968) → test i=true := check_join b3840_3904 b3904_3968
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b4064_4123 : (i : ℕ) → (4064 ≤ i) → (i < 4123) → test i=true := check_join b4064 b4096
theorem b4032_4123 : (i : ℕ) → (4032 ≤ i) → (i < 4123) → test i=true := check_join b4032 b4064_4123
theorem b3968_4123 : (i : ℕ) → (3968 ≤ i) → (i < 4123) → test i=true := check_join b3968_4032 b4032_4123
theorem b3840_4123 : (i : ℕ) → (3840 ≤ i) → (i < 4123) → test i=true := check_join b3840_3968 b3968_4123
theorem b3584_4123 : (i : ℕ) → (3584 ≤ i) → (i < 4123) → test i=true := check_join b3584_3840 b3840_4123
theorem b3072_4123 : (i : ℕ) → (3072 ≤ i) → (i < 4123) → test i=true := check_join b3072_3584 b3584_4123
theorem b2048_4123 : (i : ℕ) → (2048 ≤ i) → (i < 4123) → test i=true := check_join b2048_3072 b3072_4123
theorem b0_4123 : (i : ℕ) → (0 ≤ i) → (i < 4123) → test i=true := check_join b0_2048 b2048_4123
theorem sound (i : ℕ) (h : i<4123) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4123 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom217088To221184
#print axioms FiroozCount.CensusAnchorFrom217088To221184.sound
