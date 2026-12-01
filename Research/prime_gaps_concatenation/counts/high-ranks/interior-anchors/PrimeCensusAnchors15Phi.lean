import PrimeCensusAnchors15Check0
import PrimeCensusAnchors15Check1
import PrimeCensusAnchors15Check2
import PrimeCensusAnchors15Check3
import PrimeCensusAnchors15Check4
import PrimeCensusAnchors15Check5
import PrimeCensusAnchors15Check6
import PrimeCensusAnchors15Check7
import PrimeCensusAnchors15Check8
import PrimeCensusAnchors15Check9
import PrimeCensusAnchors15Check10
import PrimeCensusAnchors15Check11
import PrimeCensusAnchors15Check12
import PrimeCensusAnchors15Check13
import PrimeCensusAnchors15Check14
import PrimeCensusAnchors15Check15
import PrimeCensusAnchors15Check16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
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
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b1920_2080 : (i : ℕ) → (1920 ≤ i) → (i < 2080) → test i=true := check_join b1920_1984 b1984_2080
theorem b1792_2080 : (i : ℕ) → (1792 ≤ i) → (i < 2080) → test i=true := check_join b1792_1920 b1920_2080
theorem b1536_2080 : (i : ℕ) → (1536 ≤ i) → (i < 2080) → test i=true := check_join b1536_1792 b1792_2080
theorem b1024_2080 : (i : ℕ) → (1024 ≤ i) → (i < 2080) → test i=true := check_join b1024_1536 b1536_2080
theorem b0_2080 : (i : ℕ) → (0 ≤ i) → (i < 2080) → test i=true := check_join b0_1024 b1024_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2144_2208 : (i : ℕ) → (2144 ≤ i) → (i < 2208) → test i=true := check_join b2144 b2176
theorem b2080_2208 : (i : ℕ) → (2080 ≤ i) → (i < 2208) → test i=true := check_join b2080_2144 b2144_2208
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2208_2336 : (i : ℕ) → (2208 ≤ i) → (i < 2336) → test i=true := check_join b2208_2272 b2272_2336
theorem b2080_2336 : (i : ℕ) → (2080 ≤ i) → (i < 2336) → test i=true := check_join b2080_2208 b2208_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2336_2464 : (i : ℕ) → (2336 ≤ i) → (i < 2464) → test i=true := check_join b2336_2400 b2400_2464
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2464_2592 : (i : ℕ) → (2464 ≤ i) → (i < 2592) → test i=true := check_join b2464_2528 b2528_2592
theorem b2336_2592 : (i : ℕ) → (2336 ≤ i) → (i < 2592) → test i=true := check_join b2336_2464 b2464_2592
theorem b2080_2592 : (i : ℕ) → (2080 ≤ i) → (i < 2592) → test i=true := check_join b2080_2336 b2336_2592
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2592_2720 : (i : ℕ) → (2592 ≤ i) → (i < 2720) → test i=true := check_join b2592_2656 b2656_2720
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2720_2848 : (i : ℕ) → (2720 ≤ i) → (i < 2848) → test i=true := check_join b2720_2784 b2784_2848
theorem b2592_2848 : (i : ℕ) → (2592 ≤ i) → (i < 2848) → test i=true := check_join b2592_2720 b2720_2848
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2912_2976 : (i : ℕ) → (2912 ≤ i) → (i < 2976) → test i=true := check_join b2912 b2944
theorem b2848_2976 : (i : ℕ) → (2848 ≤ i) → (i < 2976) → test i=true := check_join b2848_2912 b2912_2976
theorem b2976_3040 : (i : ℕ) → (2976 ≤ i) → (i < 3040) → test i=true := check_join b2976 b3008
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3040_3136 : (i : ℕ) → (3040 ≤ i) → (i < 3136) → test i=true := check_join b3040 b3072_3136
theorem b2976_3136 : (i : ℕ) → (2976 ≤ i) → (i < 3136) → test i=true := check_join b2976_3040 b3040_3136
theorem b2848_3136 : (i : ℕ) → (2848 ≤ i) → (i < 3136) → test i=true := check_join b2848_2976 b2976_3136
theorem b2592_3136 : (i : ℕ) → (2592 ≤ i) → (i < 3136) → test i=true := check_join b2592_2848 b2848_3136
theorem b2080_3136 : (i : ℕ) → (2080 ≤ i) → (i < 3136) → test i=true := check_join b2080_2592 b2592_3136
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3136_3264 : (i : ℕ) → (3136 ≤ i) → (i < 3264) → test i=true := check_join b3136_3200 b3200_3264
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3264_3392 : (i : ℕ) → (3264 ≤ i) → (i < 3392) → test i=true := check_join b3264_3328 b3328_3392
theorem b3136_3392 : (i : ℕ) → (3136 ≤ i) → (i < 3392) → test i=true := check_join b3136_3264 b3264_3392
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3392_3520 : (i : ℕ) → (3392 ≤ i) → (i < 3520) → test i=true := check_join b3392_3456 b3456_3520
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3520_3648 : (i : ℕ) → (3520 ≤ i) → (i < 3648) → test i=true := check_join b3520_3584 b3584_3648
theorem b3392_3648 : (i : ℕ) → (3392 ≤ i) → (i < 3648) → test i=true := check_join b3392_3520 b3520_3648
theorem b3136_3648 : (i : ℕ) → (3136 ≤ i) → (i < 3648) → test i=true := check_join b3136_3392 b3392_3648
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3648_3776 : (i : ℕ) → (3648 ≤ i) → (i < 3776) → test i=true := check_join b3648_3712 b3712_3776
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3840_3904 : (i : ℕ) → (3840 ≤ i) → (i < 3904) → test i=true := check_join b3840 b3872
theorem b3776_3904 : (i : ℕ) → (3776 ≤ i) → (i < 3904) → test i=true := check_join b3776_3840 b3840_3904
theorem b3648_3904 : (i : ℕ) → (3648 ≤ i) → (i < 3904) → test i=true := check_join b3648_3776 b3776_3904
theorem b3904_3968 : (i : ℕ) → (3904 ≤ i) → (i < 3968) → test i=true := check_join b3904 b3936
theorem b3968_4032 : (i : ℕ) → (3968 ≤ i) → (i < 4032) → test i=true := check_join b3968 b4000
theorem b3904_4032 : (i : ℕ) → (3904 ≤ i) → (i < 4032) → test i=true := check_join b3904_3968 b3968_4032
theorem b4032_4096 : (i : ℕ) → (4032 ≤ i) → (i < 4096) → test i=true := check_join b4032 b4064
theorem b4128_4191 : (i : ℕ) → (4128 ≤ i) → (i < 4191) → test i=true := check_join b4128 b4160
theorem b4096_4191 : (i : ℕ) → (4096 ≤ i) → (i < 4191) → test i=true := check_join b4096 b4128_4191
theorem b4032_4191 : (i : ℕ) → (4032 ≤ i) → (i < 4191) → test i=true := check_join b4032_4096 b4096_4191
theorem b3904_4191 : (i : ℕ) → (3904 ≤ i) → (i < 4191) → test i=true := check_join b3904_4032 b4032_4191
theorem b3648_4191 : (i : ℕ) → (3648 ≤ i) → (i < 4191) → test i=true := check_join b3648_3904 b3904_4191
theorem b3136_4191 : (i : ℕ) → (3136 ≤ i) → (i < 4191) → test i=true := check_join b3136_3648 b3648_4191
theorem b2080_4191 : (i : ℕ) → (2080 ≤ i) → (i < 4191) → test i=true := check_join b2080_3136 b3136_4191
theorem b0_4191 : (i : ℕ) → (0 ≤ i) → (i < 4191) → test i=true := check_join b0_2080 b2080_4191
theorem sound (i : ℕ) (h : i<4191) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_4191 j (Nat.zero_le _) hj) i h
end FiroozCount.PrimeCensusAnchors15
#print axioms FiroozCount.PrimeCensusAnchors15.sound
