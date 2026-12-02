import CensusAnchorFrom159744To163840Check0
import CensusAnchorFrom159744To163840Check1
import CensusAnchorFrom159744To163840Check2
import CensusAnchorFrom159744To163840Check3
import CensusAnchorFrom159744To163840Check4
import CensusAnchorFrom159744To163840Check5
import CensusAnchorFrom159744To163840Check6
import CensusAnchorFrom159744To163840Check7
import CensusAnchorFrom159744To163840Check8
import CensusAnchorFrom159744To163840Check9
import CensusAnchorFrom159744To163840Check10
import CensusAnchorFrom159744To163840Check11
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom159744To163840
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
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1056_1248 : (i : ℕ) → (1056 ≤ i) → (i < 1248) → test i=true := check_join b1056_1152 b1152_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1248_1440 : (i : ℕ) → (1248 ≤ i) → (i < 1440) → test i=true := check_join b1248_1344 b1344_1440
theorem b1056_1440 : (i : ℕ) → (1056 ≤ i) → (i < 1440) → test i=true := check_join b1056_1248 b1248_1440
theorem b704_1440 : (i : ℕ) → (704 ≤ i) → (i < 1440) → test i=true := check_join b704_1056 b1056_1440
theorem b0_1440 : (i : ℕ) → (0 ≤ i) → (i < 1440) → test i=true := check_join b0_704 b704_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1440_1600 : (i : ℕ) → (1440 ≤ i) → (i < 1600) → test i=true := check_join b1440_1504 b1504_1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1600_1696 : (i : ℕ) → (1600 ≤ i) → (i < 1696) → test i=true := check_join b1600 b1632_1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1696_1792 : (i : ℕ) → (1696 ≤ i) → (i < 1792) → test i=true := check_join b1696 b1728_1792
theorem b1600_1792 : (i : ℕ) → (1600 ≤ i) → (i < 1792) → test i=true := check_join b1600_1696 b1696_1792
theorem b1440_1792 : (i : ℕ) → (1440 ≤ i) → (i < 1792) → test i=true := check_join b1440_1600 b1600_1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1792_1888 : (i : ℕ) → (1792 ≤ i) → (i < 1888) → test i=true := check_join b1792 b1824_1888
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1888_1984 : (i : ℕ) → (1888 ≤ i) → (i < 1984) → test i=true := check_join b1888 b1920_1984
theorem b1792_1984 : (i : ℕ) → (1792 ≤ i) → (i < 1984) → test i=true := check_join b1792_1888 b1888_1984
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b1984_2176 : (i : ℕ) → (1984 ≤ i) → (i < 2176) → test i=true := check_join b1984_2080 b2080_2176
theorem b1792_2176 : (i : ℕ) → (1792 ≤ i) → (i < 2176) → test i=true := check_join b1792_1984 b1984_2176
theorem b1440_2176 : (i : ℕ) → (1440 ≤ i) → (i < 2176) → test i=true := check_join b1440_1792 b1792_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2176_2336 : (i : ℕ) → (2176 ≤ i) → (i < 2336) → test i=true := check_join b2176_2240 b2240_2336
theorem b2368_2432 : (i : ℕ) → (2368 ≤ i) → (i < 2432) → test i=true := check_join b2368 b2400
theorem b2336_2432 : (i : ℕ) → (2336 ≤ i) → (i < 2432) → test i=true := check_join b2336 b2368_2432
theorem b2464_2528 : (i : ℕ) → (2464 ≤ i) → (i < 2528) → test i=true := check_join b2464 b2496
theorem b2432_2528 : (i : ℕ) → (2432 ≤ i) → (i < 2528) → test i=true := check_join b2432 b2464_2528
theorem b2336_2528 : (i : ℕ) → (2336 ≤ i) → (i < 2528) → test i=true := check_join b2336_2432 b2432_2528
theorem b2176_2528 : (i : ℕ) → (2176 ≤ i) → (i < 2528) → test i=true := check_join b2176_2336 b2336_2528
theorem b2560_2624 : (i : ℕ) → (2560 ≤ i) → (i < 2624) → test i=true := check_join b2560 b2592
theorem b2528_2624 : (i : ℕ) → (2528 ≤ i) → (i < 2624) → test i=true := check_join b2528 b2560_2624
theorem b2656_2720 : (i : ℕ) → (2656 ≤ i) → (i < 2720) → test i=true := check_join b2656 b2688
theorem b2624_2720 : (i : ℕ) → (2624 ≤ i) → (i < 2720) → test i=true := check_join b2624 b2656_2720
theorem b2528_2720 : (i : ℕ) → (2528 ≤ i) → (i < 2720) → test i=true := check_join b2528_2624 b2624_2720
theorem b2752_2816 : (i : ℕ) → (2752 ≤ i) → (i < 2816) → test i=true := check_join b2752 b2784
theorem b2720_2816 : (i : ℕ) → (2720 ≤ i) → (i < 2816) → test i=true := check_join b2720 b2752_2816
theorem b2848_2883 : (i : ℕ) → (2848 ≤ i) → (i < 2883) → test i=true := check_join b2848 b2880
theorem b2816_2883 : (i : ℕ) → (2816 ≤ i) → (i < 2883) → test i=true := check_join b2816 b2848_2883
theorem b2720_2883 : (i : ℕ) → (2720 ≤ i) → (i < 2883) → test i=true := check_join b2720_2816 b2816_2883
theorem b2528_2883 : (i : ℕ) → (2528 ≤ i) → (i < 2883) → test i=true := check_join b2528_2720 b2720_2883
theorem b2176_2883 : (i : ℕ) → (2176 ≤ i) → (i < 2883) → test i=true := check_join b2176_2528 b2528_2883
theorem b1440_2883 : (i : ℕ) → (1440 ≤ i) → (i < 2883) → test i=true := check_join b1440_2176 b2176_2883
theorem b0_2883 : (i : ℕ) → (0 ≤ i) → (i < 2883) → test i=true := check_join b0_1440 b1440_2883
theorem sound (i : ℕ) (h : i<2883) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2883 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom159744To163840
#print axioms FiroozCount.CensusAnchorFrom159744To163840.sound
