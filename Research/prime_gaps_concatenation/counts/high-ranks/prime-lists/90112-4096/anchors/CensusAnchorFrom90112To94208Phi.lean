import CensusAnchorFrom90112To94208Check0
import CensusAnchorFrom90112To94208Check1
import CensusAnchorFrom90112To94208Check2
import CensusAnchorFrom90112To94208Check3
import CensusAnchorFrom90112To94208Check4
import CensusAnchorFrom90112To94208Check5
import CensusAnchorFrom90112To94208Check6
import CensusAnchorFrom90112To94208Check7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom90112To94208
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
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b480_608 : (i : ℕ) → (480 ≤ i) → (i < 608) → test i=true := check_join b480_544 b544_608
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b608_736 : (i : ℕ) → (608 ≤ i) → (i < 736) → test i=true := check_join b608_672 b672_736
theorem b480_736 : (i : ℕ) → (480 ≤ i) → (i < 736) → test i=true := check_join b480_608 b608_736
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b736_864 : (i : ℕ) → (736 ≤ i) → (i < 864) → test i=true := check_join b736_800 b800_864
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b864_992 : (i : ℕ) → (864 ≤ i) → (i < 992) → test i=true := check_join b864_928 b928_992
theorem b736_992 : (i : ℕ) → (736 ≤ i) → (i < 992) → test i=true := check_join b736_864 b864_992
theorem b480_992 : (i : ℕ) → (480 ≤ i) → (i < 992) → test i=true := check_join b480_736 b736_992
theorem b0_992 : (i : ℕ) → (0 ≤ i) → (i < 992) → test i=true := check_join b0_480 b480_992
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b992_1120 : (i : ℕ) → (992 ≤ i) → (i < 1120) → test i=true := check_join b992_1056 b1056_1120
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1120_1248 : (i : ℕ) → (1120 ≤ i) → (i < 1248) → test i=true := check_join b1120_1184 b1184_1248
theorem b992_1248 : (i : ℕ) → (992 ≤ i) → (i < 1248) → test i=true := check_join b992_1120 b1120_1248
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1248_1376 : (i : ℕ) → (1248 ≤ i) → (i < 1376) → test i=true := check_join b1248_1312 b1312_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1376_1504 : (i : ℕ) → (1376 ≤ i) → (i < 1504) → test i=true := check_join b1376_1440 b1440_1504
theorem b1248_1504 : (i : ℕ) → (1248 ≤ i) → (i < 1504) → test i=true := check_join b1248_1376 b1376_1504
theorem b992_1504 : (i : ℕ) → (992 ≤ i) → (i < 1504) → test i=true := check_join b992_1248 b1248_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1504_1632 : (i : ℕ) → (1504 ≤ i) → (i < 1632) → test i=true := check_join b1504_1568 b1568_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1632_1760 : (i : ℕ) → (1632 ≤ i) → (i < 1760) → test i=true := check_join b1632_1696 b1696_1760
theorem b1504_1760 : (i : ℕ) → (1504 ≤ i) → (i < 1760) → test i=true := check_join b1504_1632 b1632_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1760_1888 : (i : ℕ) → (1760 ≤ i) → (i < 1888) → test i=true := check_join b1760_1824 b1824_1888
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1952_2006 : (i : ℕ) → (1952 ≤ i) → (i < 2006) → test i=true := check_join b1952 b1984
theorem b1888_2006 : (i : ℕ) → (1888 ≤ i) → (i < 2006) → test i=true := check_join b1888_1952 b1952_2006
theorem b1760_2006 : (i : ℕ) → (1760 ≤ i) → (i < 2006) → test i=true := check_join b1760_1888 b1888_2006
theorem b1504_2006 : (i : ℕ) → (1504 ≤ i) → (i < 2006) → test i=true := check_join b1504_1760 b1760_2006
theorem b992_2006 : (i : ℕ) → (992 ≤ i) → (i < 2006) → test i=true := check_join b992_1504 b1504_2006
theorem b0_2006 : (i : ℕ) → (0 ≤ i) → (i < 2006) → test i=true := check_join b0_992 b992_2006
theorem sound (i : ℕ) (h : i<2006) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2006 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom90112To94208
#print axioms FiroozCount.CensusAnchorFrom90112To94208.sound
