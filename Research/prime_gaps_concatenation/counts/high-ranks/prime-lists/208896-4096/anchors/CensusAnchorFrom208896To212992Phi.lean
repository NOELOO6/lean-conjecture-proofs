import CensusAnchorFrom208896To212992Check0
import CensusAnchorFrom208896To212992Check1
import CensusAnchorFrom208896To212992Check2
import CensusAnchorFrom208896To212992Check3
import CensusAnchorFrom208896To212992Check4
import CensusAnchorFrom208896To212992Check5
import CensusAnchorFrom208896To212992Check6
import CensusAnchorFrom208896To212992Check7
import CensusAnchorFrom208896To212992Check8
import CensusAnchorFrom208896To212992Check9
import CensusAnchorFrom208896To212992Check10
import CensusAnchorFrom208896To212992Check11
import CensusAnchorFrom208896To212992Check12
import CensusAnchorFrom208896To212992Check13
import CensusAnchorFrom208896To212992Check14
import CensusAnchorFrom208896To212992Check15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom208896To212992
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b96_224 : (i : ℕ) → (96 ≤ i) → (i < 224) → test i=true := check_join b96_160 b160_224
theorem b0_224 : (i : ℕ) → (0 ≤ i) → (i < 224) → test i=true := check_join b0_96 b96_224
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b224_352 : (i : ℕ) → (224 ≤ i) → (i < 352) → test i=true := check_join b224_288 b288_352
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b352_480 : (i : ℕ) → (352 ≤ i) → (i < 480) → test i=true := check_join b352_416 b416_480
theorem b224_480 : (i : ℕ) → (224 ≤ i) → (i < 480) → test i=true := check_join b224_352 b352_480
theorem b0_480 : (i : ℕ) → (0 ≤ i) → (i < 480) → test i=true := check_join b0_224 b224_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b576_704 : (i : ℕ) → (576 ≤ i) → (i < 704) → test i=true := check_join b576_640 b640_704
theorem b480_704 : (i : ℕ) → (480 ≤ i) → (i < 704) → test i=true := check_join b480_576 b576_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b704_832 : (i : ℕ) → (704 ≤ i) → (i < 832) → test i=true := check_join b704_768 b768_832
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b832_960 : (i : ℕ) → (832 ≤ i) → (i < 960) → test i=true := check_join b832_896 b896_960
theorem b704_960 : (i : ℕ) → (704 ≤ i) → (i < 960) → test i=true := check_join b704_832 b832_960
theorem b480_960 : (i : ℕ) → (480 ≤ i) → (i < 960) → test i=true := check_join b480_704 b704_960
theorem b0_960 : (i : ℕ) → (0 ≤ i) → (i < 960) → test i=true := check_join b0_480 b480_960
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1056_1184 : (i : ℕ) → (1056 ≤ i) → (i < 1184) → test i=true := check_join b1056_1120 b1120_1184
theorem b960_1184 : (i : ℕ) → (960 ≤ i) → (i < 1184) → test i=true := check_join b960_1056 b1056_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1312_1440 : (i : ℕ) → (1312 ≤ i) → (i < 1440) → test i=true := check_join b1312_1376 b1376_1440
theorem b1184_1440 : (i : ℕ) → (1184 ≤ i) → (i < 1440) → test i=true := check_join b1184_1312 b1312_1440
theorem b960_1440 : (i : ℕ) → (960 ≤ i) → (i < 1440) → test i=true := check_join b960_1184 b1184_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1568_1696 : (i : ℕ) → (1568 ≤ i) → (i < 1696) → test i=true := check_join b1568_1632 b1632_1696
theorem b1440_1696 : (i : ℕ) → (1440 ≤ i) → (i < 1696) → test i=true := check_join b1440_1568 b1568_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1696_1824 : (i : ℕ) → (1696 ≤ i) → (i < 1824) → test i=true := check_join b1696_1760 b1760_1824
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1824_1952 : (i : ℕ) → (1824 ≤ i) → (i < 1952) → test i=true := check_join b1824_1888 b1888_1952
theorem b1696_1952 : (i : ℕ) → (1696 ≤ i) → (i < 1952) → test i=true := check_join b1696_1824 b1824_1952
theorem b1440_1952 : (i : ℕ) → (1440 ≤ i) → (i < 1952) → test i=true := check_join b1440_1696 b1696_1952
theorem b960_1952 : (i : ℕ) → (960 ≤ i) → (i < 1952) → test i=true := check_join b960_1440 b1440_1952
theorem b0_1952 : (i : ℕ) → (0 ≤ i) → (i < 1952) → test i=true := check_join b0_960 b960_1952
theorem b1984_2048 : (i : ℕ) → (1984 ≤ i) → (i < 2048) → test i=true := check_join b1984 b2016
theorem b1952_2048 : (i : ℕ) → (1952 ≤ i) → (i < 2048) → test i=true := check_join b1952 b1984_2048
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2048_2176 : (i : ℕ) → (2048 ≤ i) → (i < 2176) → test i=true := check_join b2048_2112 b2112_2176
theorem b1952_2176 : (i : ℕ) → (1952 ≤ i) → (i < 2176) → test i=true := check_join b1952_2048 b2048_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2176_2304 : (i : ℕ) → (2176 ≤ i) → (i < 2304) → test i=true := check_join b2176_2240 b2240_2304
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2304_2432 : (i : ℕ) → (2304 ≤ i) → (i < 2432) → test i=true := check_join b2304_2368 b2368_2432
theorem b2176_2432 : (i : ℕ) → (2176 ≤ i) → (i < 2432) → test i=true := check_join b2176_2304 b2304_2432
theorem b1952_2432 : (i : ℕ) → (1952 ≤ i) → (i < 2432) → test i=true := check_join b1952_2176 b2176_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2528_2656 : (i : ℕ) → (2528 ≤ i) → (i < 2656) → test i=true := check_join b2528_2592 b2592_2656
theorem b2432_2656 : (i : ℕ) → (2432 ≤ i) → (i < 2656) → test i=true := check_join b2432_2528 b2528_2656
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2656_2784 : (i : ℕ) → (2656 ≤ i) → (i < 2784) → test i=true := check_join b2656_2720 b2720_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2784_2912 : (i : ℕ) → (2784 ≤ i) → (i < 2912) → test i=true := check_join b2784_2848 b2848_2912
theorem b2656_2912 : (i : ℕ) → (2656 ≤ i) → (i < 2912) → test i=true := check_join b2656_2784 b2784_2912
theorem b2432_2912 : (i : ℕ) → (2432 ≤ i) → (i < 2912) → test i=true := check_join b2432_2656 b2656_2912
theorem b1952_2912 : (i : ℕ) → (1952 ≤ i) → (i < 2912) → test i=true := check_join b1952_2432 b2432_2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3008_3136 : (i : ℕ) → (3008 ≤ i) → (i < 3136) → test i=true := check_join b3008_3072 b3072_3136
theorem b2912_3136 : (i : ℕ) → (2912 ≤ i) → (i < 3136) → test i=true := check_join b2912_3008 b3008_3136
theorem b3136_3200 : (i : ℕ) → (3136 ≤ i) → (i < 3200) → test i=true := check_join b3136 b3168
theorem b3200_3264 : (i : ℕ) → (3200 ≤ i) → (i < 3264) → test i=true := check_join b3200 b3232
theorem b3136_3264 : (i : ℕ) → (3136 ≤ i) → (i < 3264) → test i=true := check_join b3136_3200 b3200_3264
theorem b3264_3328 : (i : ℕ) → (3264 ≤ i) → (i < 3328) → test i=true := check_join b3264 b3296
theorem b3328_3392 : (i : ℕ) → (3328 ≤ i) → (i < 3392) → test i=true := check_join b3328 b3360
theorem b3264_3392 : (i : ℕ) → (3264 ≤ i) → (i < 3392) → test i=true := check_join b3264_3328 b3328_3392
theorem b3136_3392 : (i : ℕ) → (3136 ≤ i) → (i < 3392) → test i=true := check_join b3136_3264 b3264_3392
theorem b2912_3392 : (i : ℕ) → (2912 ≤ i) → (i < 3392) → test i=true := check_join b2912_3136 b3136_3392
theorem b3392_3456 : (i : ℕ) → (3392 ≤ i) → (i < 3456) → test i=true := check_join b3392 b3424
theorem b3456_3520 : (i : ℕ) → (3456 ≤ i) → (i < 3520) → test i=true := check_join b3456 b3488
theorem b3392_3520 : (i : ℕ) → (3392 ≤ i) → (i < 3520) → test i=true := check_join b3392_3456 b3456_3520
theorem b3520_3584 : (i : ℕ) → (3520 ≤ i) → (i < 3584) → test i=true := check_join b3520 b3552
theorem b3584_3648 : (i : ℕ) → (3584 ≤ i) → (i < 3648) → test i=true := check_join b3584 b3616
theorem b3520_3648 : (i : ℕ) → (3520 ≤ i) → (i < 3648) → test i=true := check_join b3520_3584 b3584_3648
theorem b3392_3648 : (i : ℕ) → (3392 ≤ i) → (i < 3648) → test i=true := check_join b3392_3520 b3520_3648
theorem b3648_3712 : (i : ℕ) → (3648 ≤ i) → (i < 3712) → test i=true := check_join b3648 b3680
theorem b3712_3776 : (i : ℕ) → (3712 ≤ i) → (i < 3776) → test i=true := check_join b3712 b3744
theorem b3648_3776 : (i : ℕ) → (3648 ≤ i) → (i < 3776) → test i=true := check_join b3648_3712 b3712_3776
theorem b3776_3840 : (i : ℕ) → (3776 ≤ i) → (i < 3840) → test i=true := check_join b3776 b3808
theorem b3840_3886 : (i : ℕ) → (3840 ≤ i) → (i < 3886) → test i=true := check_join b3840 b3872
theorem b3776_3886 : (i : ℕ) → (3776 ≤ i) → (i < 3886) → test i=true := check_join b3776_3840 b3840_3886
theorem b3648_3886 : (i : ℕ) → (3648 ≤ i) → (i < 3886) → test i=true := check_join b3648_3776 b3776_3886
theorem b3392_3886 : (i : ℕ) → (3392 ≤ i) → (i < 3886) → test i=true := check_join b3392_3648 b3648_3886
theorem b2912_3886 : (i : ℕ) → (2912 ≤ i) → (i < 3886) → test i=true := check_join b2912_3392 b3392_3886
theorem b1952_3886 : (i : ℕ) → (1952 ≤ i) → (i < 3886) → test i=true := check_join b1952_2912 b2912_3886
theorem b0_3886 : (i : ℕ) → (0 ≤ i) → (i < 3886) → test i=true := check_join b0_1952 b1952_3886
theorem sound (i : ℕ) (h : i<3886) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3886 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom208896To212992
#print axioms FiroozCount.CensusAnchorFrom208896To212992.sound
