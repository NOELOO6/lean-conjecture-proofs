import CensusAnchorFrom69632To73728Check0
import CensusAnchorFrom69632To73728Check1
import CensusAnchorFrom69632To73728Check2
import CensusAnchorFrom69632To73728Check3
import CensusAnchorFrom69632To73728Check4
import CensusAnchorFrom69632To73728Check5
import CensusAnchorFrom69632To73728Check6
import CensusAnchorFrom69632To73728Check7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom69632To73728
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b96_224 : (i : ℕ) → (96 ≤ i) → (i < 224) → test i=true := check_join b96_160 b160_224
theorem b0_224 : (i : ℕ) → (0 ≤ i) → (i < 224) → test i=true := check_join b0_96 b96_224
theorem b256_320 : (i : ℕ) → (256 ≤ i) → (i < 320) → test i=true := check_join b256 b288
theorem b224_320 : (i : ℕ) → (224 ≤ i) → (i < 320) → test i=true := check_join b224 b256_320
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b320_448 : (i : ℕ) → (320 ≤ i) → (i < 448) → test i=true := check_join b320_384 b384_448
theorem b224_448 : (i : ℕ) → (224 ≤ i) → (i < 448) → test i=true := check_join b224_320 b320_448
theorem b0_448 : (i : ℕ) → (0 ≤ i) → (i < 448) → test i=true := check_join b0_224 b224_448
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b544_672 : (i : ℕ) → (544 ≤ i) → (i < 672) → test i=true := check_join b544_608 b608_672
theorem b448_672 : (i : ℕ) → (448 ≤ i) → (i < 672) → test i=true := check_join b448_544 b544_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b800_928 : (i : ℕ) → (800 ≤ i) → (i < 928) → test i=true := check_join b800_864 b864_928
theorem b672_928 : (i : ℕ) → (672 ≤ i) → (i < 928) → test i=true := check_join b672_800 b800_928
theorem b448_928 : (i : ℕ) → (448 ≤ i) → (i < 928) → test i=true := check_join b448_672 b672_928
theorem b0_928 : (i : ℕ) → (0 ≤ i) → (i < 928) → test i=true := check_join b0_448 b448_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1024_1152 : (i : ℕ) → (1024 ≤ i) → (i < 1152) → test i=true := check_join b1024_1088 b1088_1152
theorem b928_1152 : (i : ℕ) → (928 ≤ i) → (i < 1152) → test i=true := check_join b928_1024 b1024_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1280_1408 : (i : ℕ) → (1280 ≤ i) → (i < 1408) → test i=true := check_join b1280_1344 b1344_1408
theorem b1152_1408 : (i : ℕ) → (1152 ≤ i) → (i < 1408) → test i=true := check_join b1152_1280 b1280_1408
theorem b928_1408 : (i : ℕ) → (928 ≤ i) → (i < 1408) → test i=true := check_join b928_1152 b1152_1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1504_1632 : (i : ℕ) → (1504 ≤ i) → (i < 1632) → test i=true := check_join b1504_1568 b1568_1632
theorem b1408_1632 : (i : ℕ) → (1408 ≤ i) → (i < 1632) → test i=true := check_join b1408_1504 b1504_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1632_1760 : (i : ℕ) → (1632 ≤ i) → (i < 1760) → test i=true := check_join b1632_1696 b1696_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1824_1867 : (i : ℕ) → (1824 ≤ i) → (i < 1867) → test i=true := check_join b1824 b1856
theorem b1760_1867 : (i : ℕ) → (1760 ≤ i) → (i < 1867) → test i=true := check_join b1760_1824 b1824_1867
theorem b1632_1867 : (i : ℕ) → (1632 ≤ i) → (i < 1867) → test i=true := check_join b1632_1760 b1760_1867
theorem b1408_1867 : (i : ℕ) → (1408 ≤ i) → (i < 1867) → test i=true := check_join b1408_1632 b1632_1867
theorem b928_1867 : (i : ℕ) → (928 ≤ i) → (i < 1867) → test i=true := check_join b928_1408 b1408_1867
theorem b0_1867 : (i : ℕ) → (0 ≤ i) → (i < 1867) → test i=true := check_join b0_928 b928_1867
theorem sound (i : ℕ) (h : i<1867) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1867 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom69632To73728
#print axioms FiroozCount.CensusAnchorFrom69632To73728.sound
