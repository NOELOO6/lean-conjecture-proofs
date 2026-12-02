import CensusAnchorFrom184320To188416Check0
import CensusAnchorFrom184320To188416Check1
import CensusAnchorFrom184320To188416Check2
import CensusAnchorFrom184320To188416Check3
import CensusAnchorFrom184320To188416Check4
import CensusAnchorFrom184320To188416Check5
import CensusAnchorFrom184320To188416Check6
import CensusAnchorFrom184320To188416Check7
import CensusAnchorFrom184320To188416Check8
import CensusAnchorFrom184320To188416Check9
import CensusAnchorFrom184320To188416Check10
import CensusAnchorFrom184320To188416Check11
import CensusAnchorFrom184320To188416Check12
import CensusAnchorFrom184320To188416Check13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom184320To188416
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b96_192 : (i : ℕ) → (96 ≤ i) → (i < 192) → test i=true := check_join b96 b128_192
theorem b0_192 : (i : ℕ) → (0 ≤ i) → (i < 192) → test i=true := check_join b0_96 b96_192
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b288_416 : (i : ℕ) → (288 ≤ i) → (i < 416) → test i=true := check_join b288_352 b352_416
theorem b192_416 : (i : ℕ) → (192 ≤ i) → (i < 416) → test i=true := check_join b192_288 b288_416
theorem b0_416 : (i : ℕ) → (0 ≤ i) → (i < 416) → test i=true := check_join b0_192 b192_416
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b416_512 : (i : ℕ) → (416 ≤ i) → (i < 512) → test i=true := check_join b416 b448_512
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b512_608 : (i : ℕ) → (512 ≤ i) → (i < 608) → test i=true := check_join b512 b544_608
theorem b416_608 : (i : ℕ) → (416 ≤ i) → (i < 608) → test i=true := check_join b416_512 b512_608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b608_704 : (i : ℕ) → (608 ≤ i) → (i < 704) → test i=true := check_join b608 b640_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b704_832 : (i : ℕ) → (704 ≤ i) → (i < 832) → test i=true := check_join b704_768 b768_832
theorem b608_832 : (i : ℕ) → (608 ≤ i) → (i < 832) → test i=true := check_join b608_704 b704_832
theorem b416_832 : (i : ℕ) → (416 ≤ i) → (i < 832) → test i=true := check_join b416_608 b608_832
theorem b0_832 : (i : ℕ) → (0 ≤ i) → (i < 832) → test i=true := check_join b0_416 b416_832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b832_1024 : (i : ℕ) → (832 ≤ i) → (i < 1024) → test i=true := check_join b832_928 b928_1024
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1120_1248 : (i : ℕ) → (1120 ≤ i) → (i < 1248) → test i=true := check_join b1120_1184 b1184_1248
theorem b1024_1248 : (i : ℕ) → (1024 ≤ i) → (i < 1248) → test i=true := check_join b1024_1120 b1120_1248
theorem b832_1248 : (i : ℕ) → (832 ≤ i) → (i < 1248) → test i=true := check_join b832_1024 b1024_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1248_1440 : (i : ℕ) → (1248 ≤ i) → (i < 1440) → test i=true := check_join b1248_1344 b1344_1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1440_1536 : (i : ℕ) → (1440 ≤ i) → (i < 1536) → test i=true := check_join b1440 b1472_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1536_1664 : (i : ℕ) → (1536 ≤ i) → (i < 1664) → test i=true := check_join b1536_1600 b1600_1664
theorem b1440_1664 : (i : ℕ) → (1440 ≤ i) → (i < 1664) → test i=true := check_join b1440_1536 b1536_1664
theorem b1248_1664 : (i : ℕ) → (1248 ≤ i) → (i < 1664) → test i=true := check_join b1248_1440 b1440_1664
theorem b832_1664 : (i : ℕ) → (832 ≤ i) → (i < 1664) → test i=true := check_join b832_1248 b1248_1664
theorem b0_1664 : (i : ℕ) → (0 ≤ i) → (i < 1664) → test i=true := check_join b0_832 b832_1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1664_1760 : (i : ℕ) → (1664 ≤ i) → (i < 1760) → test i=true := check_join b1664 b1696_1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1760_1856 : (i : ℕ) → (1760 ≤ i) → (i < 1856) → test i=true := check_join b1760 b1792_1856
theorem b1664_1856 : (i : ℕ) → (1664 ≤ i) → (i < 1856) → test i=true := check_join b1664_1760 b1760_1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1856_1952 : (i : ℕ) → (1856 ≤ i) → (i < 1952) → test i=true := check_join b1856 b1888_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1952_2080 : (i : ℕ) → (1952 ≤ i) → (i < 2080) → test i=true := check_join b1952_2016 b2016_2080
theorem b1856_2080 : (i : ℕ) → (1856 ≤ i) → (i < 2080) → test i=true := check_join b1856_1952 b1952_2080
theorem b1664_2080 : (i : ℕ) → (1664 ≤ i) → (i < 2080) → test i=true := check_join b1664_1856 b1856_2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2080_2272 : (i : ℕ) → (2080 ≤ i) → (i < 2272) → test i=true := check_join b2080_2176 b2176_2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2368_2496 : (i : ℕ) → (2368 ≤ i) → (i < 2496) → test i=true := check_join b2368_2432 b2432_2496
theorem b2272_2496 : (i : ℕ) → (2272 ≤ i) → (i < 2496) → test i=true := check_join b2272_2368 b2368_2496
theorem b2080_2496 : (i : ℕ) → (2080 ≤ i) → (i < 2496) → test i=true := check_join b2080_2272 b2272_2496
theorem b1664_2496 : (i : ℕ) → (1664 ≤ i) → (i < 2496) → test i=true := check_join b1664_2080 b2080_2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2624_2688 : (i : ℕ) → (2624 ≤ i) → (i < 2688) → test i=true := check_join b2624 b2656
theorem b2592_2688 : (i : ℕ) → (2592 ≤ i) → (i < 2688) → test i=true := check_join b2592 b2624_2688
theorem b2496_2688 : (i : ℕ) → (2496 ≤ i) → (i < 2688) → test i=true := check_join b2496_2592 b2592_2688
theorem b2720_2784 : (i : ℕ) → (2720 ≤ i) → (i < 2784) → test i=true := check_join b2720 b2752
theorem b2688_2784 : (i : ℕ) → (2688 ≤ i) → (i < 2784) → test i=true := check_join b2688 b2720_2784
theorem b2784_2848 : (i : ℕ) → (2784 ≤ i) → (i < 2848) → test i=true := check_join b2784 b2816
theorem b2848_2912 : (i : ℕ) → (2848 ≤ i) → (i < 2912) → test i=true := check_join b2848 b2880
theorem b2784_2912 : (i : ℕ) → (2784 ≤ i) → (i < 2912) → test i=true := check_join b2784_2848 b2848_2912
theorem b2688_2912 : (i : ℕ) → (2688 ≤ i) → (i < 2912) → test i=true := check_join b2688_2784 b2784_2912
theorem b2496_2912 : (i : ℕ) → (2496 ≤ i) → (i < 2912) → test i=true := check_join b2496_2688 b2688_2912
theorem b2944_3008 : (i : ℕ) → (2944 ≤ i) → (i < 3008) → test i=true := check_join b2944 b2976
theorem b2912_3008 : (i : ℕ) → (2912 ≤ i) → (i < 3008) → test i=true := check_join b2912 b2944_3008
theorem b3008_3072 : (i : ℕ) → (3008 ≤ i) → (i < 3072) → test i=true := check_join b3008 b3040
theorem b3072_3136 : (i : ℕ) → (3072 ≤ i) → (i < 3136) → test i=true := check_join b3072 b3104
theorem b3008_3136 : (i : ℕ) → (3008 ≤ i) → (i < 3136) → test i=true := check_join b3008_3072 b3072_3136
theorem b2912_3136 : (i : ℕ) → (2912 ≤ i) → (i < 3136) → test i=true := check_join b2912_3008 b3008_3136
theorem b3168_3232 : (i : ℕ) → (3168 ≤ i) → (i < 3232) → test i=true := check_join b3168 b3200
theorem b3136_3232 : (i : ℕ) → (3136 ≤ i) → (i < 3232) → test i=true := check_join b3136 b3168_3232
theorem b3232_3296 : (i : ℕ) → (3232 ≤ i) → (i < 3296) → test i=true := check_join b3232 b3264
theorem b3296_3341 : (i : ℕ) → (3296 ≤ i) → (i < 3341) → test i=true := check_join b3296 b3328
theorem b3232_3341 : (i : ℕ) → (3232 ≤ i) → (i < 3341) → test i=true := check_join b3232_3296 b3296_3341
theorem b3136_3341 : (i : ℕ) → (3136 ≤ i) → (i < 3341) → test i=true := check_join b3136_3232 b3232_3341
theorem b2912_3341 : (i : ℕ) → (2912 ≤ i) → (i < 3341) → test i=true := check_join b2912_3136 b3136_3341
theorem b2496_3341 : (i : ℕ) → (2496 ≤ i) → (i < 3341) → test i=true := check_join b2496_2912 b2912_3341
theorem b1664_3341 : (i : ℕ) → (1664 ≤ i) → (i < 3341) → test i=true := check_join b1664_2496 b2496_3341
theorem b0_3341 : (i : ℕ) → (0 ≤ i) → (i < 3341) → test i=true := check_join b0_1664 b1664_3341
theorem sound (i : ℕ) (h : i<3341) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_3341 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom184320To188416
#print axioms FiroozCount.CensusAnchorFrom184320To188416.sound
