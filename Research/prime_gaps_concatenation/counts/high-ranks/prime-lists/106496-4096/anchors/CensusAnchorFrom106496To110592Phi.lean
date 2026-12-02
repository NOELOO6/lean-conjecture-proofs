import CensusAnchorFrom106496To110592Check0
import CensusAnchorFrom106496To110592Check1
import CensusAnchorFrom106496To110592Check2
import CensusAnchorFrom106496To110592Check3
import CensusAnchorFrom106496To110592Check4
import CensusAnchorFrom106496To110592Check5
import CensusAnchorFrom106496To110592Check6
import CensusAnchorFrom106496To110592Check7
import CensusAnchorFrom106496To110592Check8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom106496To110592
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
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b384_544 : (i : ℕ) → (384 ≤ i) → (i < 544) → test i=true := check_join b384_448 b448_544
theorem b256_544 : (i : ℕ) → (256 ≤ i) → (i < 544) → test i=true := check_join b256_384 b384_544
theorem b0_544 : (i : ℕ) → (0 ≤ i) → (i < 544) → test i=true := check_join b0_256 b256_544
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b544_672 : (i : ℕ) → (544 ≤ i) → (i < 672) → test i=true := check_join b544_608 b608_672
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b544_800 : (i : ℕ) → (544 ≤ i) → (i < 800) → test i=true := check_join b544_672 b672_800
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b800_928 : (i : ℕ) → (800 ≤ i) → (i < 928) → test i=true := check_join b800_864 b864_928
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b928_1088 : (i : ℕ) → (928 ≤ i) → (i < 1088) → test i=true := check_join b928_992 b992_1088
theorem b800_1088 : (i : ℕ) → (800 ≤ i) → (i < 1088) → test i=true := check_join b800_928 b928_1088
theorem b544_1088 : (i : ℕ) → (544 ≤ i) → (i < 1088) → test i=true := check_join b544_800 b800_1088
theorem b0_1088 : (i : ℕ) → (0 ≤ i) → (i < 1088) → test i=true := check_join b0_544 b544_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1088_1216 : (i : ℕ) → (1088 ≤ i) → (i < 1216) → test i=true := check_join b1088_1152 b1152_1216
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1216_1344 : (i : ℕ) → (1216 ≤ i) → (i < 1344) → test i=true := check_join b1216_1280 b1280_1344
theorem b1088_1344 : (i : ℕ) → (1088 ≤ i) → (i < 1344) → test i=true := check_join b1088_1216 b1216_1344
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1344_1472 : (i : ℕ) → (1344 ≤ i) → (i < 1472) → test i=true := check_join b1344_1408 b1408_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1472_1632 : (i : ℕ) → (1472 ≤ i) → (i < 1632) → test i=true := check_join b1472_1536 b1536_1632
theorem b1344_1632 : (i : ℕ) → (1344 ≤ i) → (i < 1632) → test i=true := check_join b1344_1472 b1472_1632
theorem b1088_1632 : (i : ℕ) → (1088 ≤ i) → (i < 1632) → test i=true := check_join b1088_1344 b1344_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1632_1760 : (i : ℕ) → (1632 ≤ i) → (i < 1760) → test i=true := check_join b1632_1696 b1696_1760
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1760_1888 : (i : ℕ) → (1760 ≤ i) → (i < 1888) → test i=true := check_join b1760_1824 b1824_1888
theorem b1632_1888 : (i : ℕ) → (1632 ≤ i) → (i < 1888) → test i=true := check_join b1632_1760 b1760_1888
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1888_2016 : (i : ℕ) → (1888 ≤ i) → (i < 2016) → test i=true := check_join b1888_1952 b1952_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2112_2153 : (i : ℕ) → (2112 ≤ i) → (i < 2153) → test i=true := check_join b2112 b2144
theorem b2080_2153 : (i : ℕ) → (2080 ≤ i) → (i < 2153) → test i=true := check_join b2080 b2112_2153
theorem b2016_2153 : (i : ℕ) → (2016 ≤ i) → (i < 2153) → test i=true := check_join b2016_2080 b2080_2153
theorem b1888_2153 : (i : ℕ) → (1888 ≤ i) → (i < 2153) → test i=true := check_join b1888_2016 b2016_2153
theorem b1632_2153 : (i : ℕ) → (1632 ≤ i) → (i < 2153) → test i=true := check_join b1632_1888 b1888_2153
theorem b1088_2153 : (i : ℕ) → (1088 ≤ i) → (i < 2153) → test i=true := check_join b1088_1632 b1632_2153
theorem b0_2153 : (i : ℕ) → (0 ≤ i) → (i < 2153) → test i=true := check_join b0_1088 b1088_2153
theorem sound (i : ℕ) (h : i<2153) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2153 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom106496To110592
#print axioms FiroozCount.CensusAnchorFrom106496To110592.sound
