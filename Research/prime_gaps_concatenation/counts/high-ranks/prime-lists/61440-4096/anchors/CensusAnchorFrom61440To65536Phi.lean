import CensusAnchorFrom61440To65536Check0
import CensusAnchorFrom61440To65536Check1
import CensusAnchorFrom61440To65536Check2
import CensusAnchorFrom61440To65536Check3
import CensusAnchorFrom61440To65536Check4
import CensusAnchorFrom61440To65536Check5
import CensusAnchorFrom61440To65536Check6
import CensusAnchorFrom61440To65536Check7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom61440To65536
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
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b672_768 : (i : ℕ) → (672 ≤ i) → (i < 768) → test i=true := check_join b672 b704_768
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b768_896 : (i : ℕ) → (768 ≤ i) → (i < 896) → test i=true := check_join b768_832 b832_896
theorem b672_896 : (i : ℕ) → (672 ≤ i) → (i < 896) → test i=true := check_join b672_768 b768_896
theorem b448_896 : (i : ℕ) → (448 ≤ i) → (i < 896) → test i=true := check_join b448_672 b672_896
theorem b0_896 : (i : ℕ) → (0 ≤ i) → (i < 896) → test i=true := check_join b0_448 b448_896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b992_1120 : (i : ℕ) → (992 ≤ i) → (i < 1120) → test i=true := check_join b992_1056 b1056_1120
theorem b896_1120 : (i : ℕ) → (896 ≤ i) → (i < 1120) → test i=true := check_join b896_992 b992_1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1120_1344 : (i : ℕ) → (1120 ≤ i) → (i < 1344) → test i=true := check_join b1120_1216 b1216_1344
theorem b896_1344 : (i : ℕ) → (896 ≤ i) → (i < 1344) → test i=true := check_join b896_1120 b1120_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1344_1568 : (i : ℕ) → (1344 ≤ i) → (i < 1568) → test i=true := check_join b1344_1440 b1440_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1568_1696 : (i : ℕ) → (1568 ≤ i) → (i < 1696) → test i=true := check_join b1568_1632 b1632_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1760_1804 : (i : ℕ) → (1760 ≤ i) → (i < 1804) → test i=true := check_join b1760 b1792
theorem b1696_1804 : (i : ℕ) → (1696 ≤ i) → (i < 1804) → test i=true := check_join b1696_1760 b1760_1804
theorem b1568_1804 : (i : ℕ) → (1568 ≤ i) → (i < 1804) → test i=true := check_join b1568_1696 b1696_1804
theorem b1344_1804 : (i : ℕ) → (1344 ≤ i) → (i < 1804) → test i=true := check_join b1344_1568 b1568_1804
theorem b896_1804 : (i : ℕ) → (896 ≤ i) → (i < 1804) → test i=true := check_join b896_1344 b1344_1804
theorem b0_1804 : (i : ℕ) → (0 ≤ i) → (i < 1804) → test i=true := check_join b0_896 b896_1804
theorem sound (i : ℕ) (h : i<1804) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1804 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom61440To65536
#print axioms FiroozCount.CensusAnchorFrom61440To65536.sound
