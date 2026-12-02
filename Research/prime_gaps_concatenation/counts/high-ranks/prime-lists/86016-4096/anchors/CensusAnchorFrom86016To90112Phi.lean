import CensusAnchorFrom86016To90112Check0
import CensusAnchorFrom86016To90112Check1
import CensusAnchorFrom86016To90112Check2
import CensusAnchorFrom86016To90112Check3
import CensusAnchorFrom86016To90112Check4
import CensusAnchorFrom86016To90112Check5
import CensusAnchorFrom86016To90112Check6
import CensusAnchorFrom86016To90112Check7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom86016To90112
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
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1088_1216 : (i : ℕ) → (1088 ≤ i) → (i < 1216) → test i=true := check_join b1088_1152 b1152_1216
theorem b992_1216 : (i : ℕ) → (992 ≤ i) → (i < 1216) → test i=true := check_join b992_1088 b1088_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1344_1472 : (i : ℕ) → (1344 ≤ i) → (i < 1472) → test i=true := check_join b1344_1408 b1408_1472
theorem b1216_1472 : (i : ℕ) → (1216 ≤ i) → (i < 1472) → test i=true := check_join b1216_1344 b1344_1472
theorem b992_1472 : (i : ℕ) → (992 ≤ i) → (i < 1472) → test i=true := check_join b992_1216 b1216_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1472_1600 : (i : ℕ) → (1472 ≤ i) → (i < 1600) → test i=true := check_join b1472_1536 b1536_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1600_1728 : (i : ℕ) → (1600 ≤ i) → (i < 1728) → test i=true := check_join b1600_1664 b1664_1728
theorem b1472_1728 : (i : ℕ) → (1472 ≤ i) → (i < 1728) → test i=true := check_join b1472_1600 b1600_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1728_1856 : (i : ℕ) → (1728 ≤ i) → (i < 1856) → test i=true := check_join b1728_1792 b1792_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1920_1978 : (i : ℕ) → (1920 ≤ i) → (i < 1978) → test i=true := check_join b1920 b1952
theorem b1856_1978 : (i : ℕ) → (1856 ≤ i) → (i < 1978) → test i=true := check_join b1856_1920 b1920_1978
theorem b1728_1978 : (i : ℕ) → (1728 ≤ i) → (i < 1978) → test i=true := check_join b1728_1856 b1856_1978
theorem b1472_1978 : (i : ℕ) → (1472 ≤ i) → (i < 1978) → test i=true := check_join b1472_1728 b1728_1978
theorem b992_1978 : (i : ℕ) → (992 ≤ i) → (i < 1978) → test i=true := check_join b992_1472 b1472_1978
theorem b0_1978 : (i : ℕ) → (0 ≤ i) → (i < 1978) → test i=true := check_join b0_992 b992_1978
theorem sound (i : ℕ) (h : i<1978) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1978 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom86016To90112
#print axioms FiroozCount.CensusAnchorFrom86016To90112.sound
