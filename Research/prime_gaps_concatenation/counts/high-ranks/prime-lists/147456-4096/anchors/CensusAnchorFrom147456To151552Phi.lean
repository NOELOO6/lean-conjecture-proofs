import CensusAnchorFrom147456To151552Check0
import CensusAnchorFrom147456To151552Check1
import CensusAnchorFrom147456To151552Check2
import CensusAnchorFrom147456To151552Check3
import CensusAnchorFrom147456To151552Check4
import CensusAnchorFrom147456To151552Check5
import CensusAnchorFrom147456To151552Check6
import CensusAnchorFrom147456To151552Check7
import CensusAnchorFrom147456To151552Check8
import CensusAnchorFrom147456To151552Check9
import CensusAnchorFrom147456To151552Check10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom147456To151552
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b64_160 : (i : ℕ) → (64 ≤ i) → (i < 160) → test i=true := check_join b64 b96_160
theorem b0_160 : (i : ℕ) → (0 ≤ i) → (i < 160) → test i=true := check_join b0_64 b64_160
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b224_320 : (i : ℕ) → (224 ≤ i) → (i < 320) → test i=true := check_join b224 b256_320
theorem b160_320 : (i : ℕ) → (160 ≤ i) → (i < 320) → test i=true := check_join b160_224 b224_320
theorem b0_320 : (i : ℕ) → (0 ≤ i) → (i < 320) → test i=true := check_join b0_160 b160_320
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b384_480 : (i : ℕ) → (384 ≤ i) → (i < 480) → test i=true := check_join b384 b416_480
theorem b320_480 : (i : ℕ) → (320 ≤ i) → (i < 480) → test i=true := check_join b320_384 b384_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b576_672 : (i : ℕ) → (576 ≤ i) → (i < 672) → test i=true := check_join b576 b608_672
theorem b480_672 : (i : ℕ) → (480 ≤ i) → (i < 672) → test i=true := check_join b480_576 b576_672
theorem b320_672 : (i : ℕ) → (320 ≤ i) → (i < 672) → test i=true := check_join b320_480 b480_672
theorem b0_672 : (i : ℕ) → (0 ≤ i) → (i < 672) → test i=true := check_join b0_320 b320_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b736_832 : (i : ℕ) → (736 ≤ i) → (i < 832) → test i=true := check_join b736 b768_832
theorem b672_832 : (i : ℕ) → (672 ≤ i) → (i < 832) → test i=true := check_join b672_736 b736_832
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b832_992 : (i : ℕ) → (832 ≤ i) → (i < 992) → test i=true := check_join b832_896 b896_992
theorem b672_992 : (i : ℕ) → (672 ≤ i) → (i < 992) → test i=true := check_join b672_832 b832_992
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b992_1152 : (i : ℕ) → (992 ≤ i) → (i < 1152) → test i=true := check_join b992_1056 b1056_1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1152_1344 : (i : ℕ) → (1152 ≤ i) → (i < 1344) → test i=true := check_join b1152_1248 b1248_1344
theorem b992_1344 : (i : ℕ) → (992 ≤ i) → (i < 1344) → test i=true := check_join b992_1152 b1152_1344
theorem b672_1344 : (i : ℕ) → (672 ≤ i) → (i < 1344) → test i=true := check_join b672_992 b992_1344
theorem b0_1344 : (i : ℕ) → (0 ≤ i) → (i < 1344) → test i=true := check_join b0_672 b672_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1344_1504 : (i : ℕ) → (1344 ≤ i) → (i < 1504) → test i=true := check_join b1344_1408 b1408_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1568_1664 : (i : ℕ) → (1568 ≤ i) → (i < 1664) → test i=true := check_join b1568 b1600_1664
theorem b1504_1664 : (i : ℕ) → (1504 ≤ i) → (i < 1664) → test i=true := check_join b1504_1568 b1568_1664
theorem b1344_1664 : (i : ℕ) → (1344 ≤ i) → (i < 1664) → test i=true := check_join b1344_1504 b1504_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1728_1824 : (i : ℕ) → (1728 ≤ i) → (i < 1824) → test i=true := check_join b1728 b1760_1824
theorem b1664_1824 : (i : ℕ) → (1664 ≤ i) → (i < 1824) → test i=true := check_join b1664_1728 b1728_1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1824_1920 : (i : ℕ) → (1824 ≤ i) → (i < 1920) → test i=true := check_join b1824 b1856_1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1824_2016 : (i : ℕ) → (1824 ≤ i) → (i < 2016) → test i=true := check_join b1824_1920 b1920_2016
theorem b1664_2016 : (i : ℕ) → (1664 ≤ i) → (i < 2016) → test i=true := check_join b1664_1824 b1824_2016
theorem b1344_2016 : (i : ℕ) → (1344 ≤ i) → (i < 2016) → test i=true := check_join b1344_1664 b1664_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2016_2176 : (i : ℕ) → (2016 ≤ i) → (i < 2176) → test i=true := check_join b2016_2080 b2080_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2272_2336 : (i : ℕ) → (2272 ≤ i) → (i < 2336) → test i=true := check_join b2272 b2304
theorem b2240_2336 : (i : ℕ) → (2240 ≤ i) → (i < 2336) → test i=true := check_join b2240 b2272_2336
theorem b2176_2336 : (i : ℕ) → (2176 ≤ i) → (i < 2336) → test i=true := check_join b2176_2240 b2240_2336
theorem b2016_2336 : (i : ℕ) → (2016 ≤ i) → (i < 2336) → test i=true := check_join b2016_2176 b2176_2336
theorem b2336_2400 : (i : ℕ) → (2336 ≤ i) → (i < 2400) → test i=true := check_join b2336 b2368
theorem b2432_2496 : (i : ℕ) → (2432 ≤ i) → (i < 2496) → test i=true := check_join b2432 b2464
theorem b2400_2496 : (i : ℕ) → (2400 ≤ i) → (i < 2496) → test i=true := check_join b2400 b2432_2496
theorem b2336_2496 : (i : ℕ) → (2336 ≤ i) → (i < 2496) → test i=true := check_join b2336_2400 b2400_2496
theorem b2528_2592 : (i : ℕ) → (2528 ≤ i) → (i < 2592) → test i=true := check_join b2528 b2560
theorem b2496_2592 : (i : ℕ) → (2496 ≤ i) → (i < 2592) → test i=true := check_join b2496 b2528_2592
theorem b2624_2675 : (i : ℕ) → (2624 ≤ i) → (i < 2675) → test i=true := check_join b2624 b2656
theorem b2592_2675 : (i : ℕ) → (2592 ≤ i) → (i < 2675) → test i=true := check_join b2592 b2624_2675
theorem b2496_2675 : (i : ℕ) → (2496 ≤ i) → (i < 2675) → test i=true := check_join b2496_2592 b2592_2675
theorem b2336_2675 : (i : ℕ) → (2336 ≤ i) → (i < 2675) → test i=true := check_join b2336_2496 b2496_2675
theorem b2016_2675 : (i : ℕ) → (2016 ≤ i) → (i < 2675) → test i=true := check_join b2016_2336 b2336_2675
theorem b1344_2675 : (i : ℕ) → (1344 ≤ i) → (i < 2675) → test i=true := check_join b1344_2016 b2016_2675
theorem b0_2675 : (i : ℕ) → (0 ≤ i) → (i < 2675) → test i=true := check_join b0_1344 b1344_2675
theorem sound (i : ℕ) (h : i<2675) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2675 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom147456To151552
#print axioms FiroozCount.CensusAnchorFrom147456To151552.sound
