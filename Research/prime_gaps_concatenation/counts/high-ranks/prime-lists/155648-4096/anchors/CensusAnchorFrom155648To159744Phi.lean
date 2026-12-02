import CensusAnchorFrom155648To159744Check0
import CensusAnchorFrom155648To159744Check1
import CensusAnchorFrom155648To159744Check2
import CensusAnchorFrom155648To159744Check3
import CensusAnchorFrom155648To159744Check4
import CensusAnchorFrom155648To159744Check5
import CensusAnchorFrom155648To159744Check6
import CensusAnchorFrom155648To159744Check7
import CensusAnchorFrom155648To159744Check8
import CensusAnchorFrom155648To159744Check9
import CensusAnchorFrom155648To159744Check10
import CensusAnchorFrom155648To159744Check11
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom155648To159744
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
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1056_1216 : (i : ℕ) → (1056 ≤ i) → (i < 1216) → test i=true := check_join b1056_1120 b1120_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1216_1408 : (i : ℕ) → (1216 ≤ i) → (i < 1408) → test i=true := check_join b1216_1312 b1312_1408
theorem b1056_1408 : (i : ℕ) → (1056 ≤ i) → (i < 1408) → test i=true := check_join b1056_1216 b1216_1408
theorem b704_1408 : (i : ℕ) → (704 ≤ i) → (i < 1408) → test i=true := check_join b704_1056 b1056_1408
theorem b0_1408 : (i : ℕ) → (0 ≤ i) → (i < 1408) → test i=true := check_join b0_704 b704_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1472_1568 : (i : ℕ) → (1472 ≤ i) → (i < 1568) → test i=true := check_join b1472 b1504_1568
theorem b1408_1568 : (i : ℕ) → (1408 ≤ i) → (i < 1568) → test i=true := check_join b1408_1472 b1472_1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1664_1760 : (i : ℕ) → (1664 ≤ i) → (i < 1760) → test i=true := check_join b1664 b1696_1760
theorem b1568_1760 : (i : ℕ) → (1568 ≤ i) → (i < 1760) → test i=true := check_join b1568_1664 b1664_1760
theorem b1408_1760 : (i : ℕ) → (1408 ≤ i) → (i < 1760) → test i=true := check_join b1408_1568 b1568_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1760_1920 : (i : ℕ) → (1760 ≤ i) → (i < 1920) → test i=true := check_join b1760_1824 b1824_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b2048_2112 : (i : ℕ) → (2048 ≤ i) → (i < 2112) → test i=true := check_join b2048 b2080
theorem b2016_2112 : (i : ℕ) → (2016 ≤ i) → (i < 2112) → test i=true := check_join b2016 b2048_2112
theorem b1920_2112 : (i : ℕ) → (1920 ≤ i) → (i < 2112) → test i=true := check_join b1920_2016 b2016_2112
theorem b1760_2112 : (i : ℕ) → (1760 ≤ i) → (i < 2112) → test i=true := check_join b1760_1920 b1920_2112
theorem b1408_2112 : (i : ℕ) → (1408 ≤ i) → (i < 2112) → test i=true := check_join b1408_1760 b1760_2112
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2208_2272 : (i : ℕ) → (2208 ≤ i) → (i < 2272) → test i=true := check_join b2208 b2240
theorem b2176_2272 : (i : ℕ) → (2176 ≤ i) → (i < 2272) → test i=true := check_join b2176 b2208_2272
theorem b2112_2272 : (i : ℕ) → (2112 ≤ i) → (i < 2272) → test i=true := check_join b2112_2176 b2176_2272
theorem b2304_2368 : (i : ℕ) → (2304 ≤ i) → (i < 2368) → test i=true := check_join b2304 b2336
theorem b2272_2368 : (i : ℕ) → (2272 ≤ i) → (i < 2368) → test i=true := check_join b2272 b2304_2368
theorem b2400_2464 : (i : ℕ) → (2400 ≤ i) → (i < 2464) → test i=true := check_join b2400 b2432
theorem b2368_2464 : (i : ℕ) → (2368 ≤ i) → (i < 2464) → test i=true := check_join b2368 b2400_2464
theorem b2272_2464 : (i : ℕ) → (2272 ≤ i) → (i < 2464) → test i=true := check_join b2272_2368 b2368_2464
theorem b2112_2464 : (i : ℕ) → (2112 ≤ i) → (i < 2464) → test i=true := check_join b2112_2272 b2272_2464
theorem b2496_2560 : (i : ℕ) → (2496 ≤ i) → (i < 2560) → test i=true := check_join b2496 b2528
theorem b2464_2560 : (i : ℕ) → (2464 ≤ i) → (i < 2560) → test i=true := check_join b2464 b2496_2560
theorem b2592_2656 : (i : ℕ) → (2592 ≤ i) → (i < 2656) → test i=true := check_join b2592 b2624
theorem b2560_2656 : (i : ℕ) → (2560 ≤ i) → (i < 2656) → test i=true := check_join b2560 b2592_2656
theorem b2464_2656 : (i : ℕ) → (2464 ≤ i) → (i < 2656) → test i=true := check_join b2464_2560 b2560_2656
theorem b2688_2752 : (i : ℕ) → (2688 ≤ i) → (i < 2752) → test i=true := check_join b2688 b2720
theorem b2656_2752 : (i : ℕ) → (2656 ≤ i) → (i < 2752) → test i=true := check_join b2656 b2688_2752
theorem b2784_2822 : (i : ℕ) → (2784 ≤ i) → (i < 2822) → test i=true := check_join b2784 b2816
theorem b2752_2822 : (i : ℕ) → (2752 ≤ i) → (i < 2822) → test i=true := check_join b2752 b2784_2822
theorem b2656_2822 : (i : ℕ) → (2656 ≤ i) → (i < 2822) → test i=true := check_join b2656_2752 b2752_2822
theorem b2464_2822 : (i : ℕ) → (2464 ≤ i) → (i < 2822) → test i=true := check_join b2464_2656 b2656_2822
theorem b2112_2822 : (i : ℕ) → (2112 ≤ i) → (i < 2822) → test i=true := check_join b2112_2464 b2464_2822
theorem b1408_2822 : (i : ℕ) → (1408 ≤ i) → (i < 2822) → test i=true := check_join b1408_2112 b2112_2822
theorem b0_2822 : (i : ℕ) → (0 ≤ i) → (i < 2822) → test i=true := check_join b0_1408 b1408_2822
theorem sound (i : ℕ) (h : i<2822) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2822 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom155648To159744
#print axioms FiroozCount.CensusAnchorFrom155648To159744.sound
