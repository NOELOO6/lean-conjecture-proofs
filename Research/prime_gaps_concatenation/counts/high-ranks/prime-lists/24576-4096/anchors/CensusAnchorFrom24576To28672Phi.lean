import CensusAnchorFrom24576To28672Check0
import CensusAnchorFrom24576To28672Check1
import CensusAnchorFrom24576To28672Check2
import CensusAnchorFrom24576To28672Check3
import CensusAnchorFrom24576To28672Check4
import CensusAnchorFrom24576To28672Check5
import CensusAnchorFrom24576To28672Check6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom24576To28672
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b96_192 : (i : ℕ) → (96 ≤ i) → (i < 192) → test i=true := check_join b96 b128_192
theorem b0_192 : (i : ℕ) → (0 ≤ i) → (i < 192) → test i=true := check_join b0_96 b96_192
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b320_384 : (i : ℕ) → (320 ≤ i) → (i < 384) → test i=true := check_join b320 b352
theorem b288_384 : (i : ℕ) → (288 ≤ i) → (i < 384) → test i=true := check_join b288 b320_384
theorem b192_384 : (i : ℕ) → (192 ≤ i) → (i < 384) → test i=true := check_join b192_288 b288_384
theorem b0_384 : (i : ℕ) → (0 ≤ i) → (i < 384) → test i=true := check_join b0_192 b192_384
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b384_480 : (i : ℕ) → (384 ≤ i) → (i < 480) → test i=true := check_join b384 b416_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b384_576 : (i : ℕ) → (384 ≤ i) → (i < 576) → test i=true := check_join b384_480 b480_576
theorem b608_672 : (i : ℕ) → (608 ≤ i) → (i < 672) → test i=true := check_join b608 b640
theorem b576_672 : (i : ℕ) → (576 ≤ i) → (i < 672) → test i=true := check_join b576 b608_672
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b672_768 : (i : ℕ) → (672 ≤ i) → (i < 768) → test i=true := check_join b672 b704_768
theorem b576_768 : (i : ℕ) → (576 ≤ i) → (i < 768) → test i=true := check_join b576_672 b672_768
theorem b384_768 : (i : ℕ) → (384 ≤ i) → (i < 768) → test i=true := check_join b384_576 b576_768
theorem b0_768 : (i : ℕ) → (0 ≤ i) → (i < 768) → test i=true := check_join b0_384 b384_768
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b768_864 : (i : ℕ) → (768 ≤ i) → (i < 864) → test i=true := check_join b768 b800_864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b768_960 : (i : ℕ) → (768 ≤ i) → (i < 960) → test i=true := check_join b768_864 b864_960
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b960_1152 : (i : ℕ) → (960 ≤ i) → (i < 1152) → test i=true := check_join b960_1056 b1056_1152
theorem b768_1152 : (i : ℕ) → (768 ≤ i) → (i < 1152) → test i=true := check_join b768_960 b960_1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1152_1248 : (i : ℕ) → (1152 ≤ i) → (i < 1248) → test i=true := check_join b1152 b1184_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1152_1344 : (i : ℕ) → (1152 ≤ i) → (i < 1344) → test i=true := check_join b1152_1248 b1248_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1562 : (i : ℕ) → (1504 ≤ i) → (i < 1562) → test i=true := check_join b1504 b1536
theorem b1440_1562 : (i : ℕ) → (1440 ≤ i) → (i < 1562) → test i=true := check_join b1440_1504 b1504_1562
theorem b1344_1562 : (i : ℕ) → (1344 ≤ i) → (i < 1562) → test i=true := check_join b1344_1440 b1440_1562
theorem b1152_1562 : (i : ℕ) → (1152 ≤ i) → (i < 1562) → test i=true := check_join b1152_1344 b1344_1562
theorem b768_1562 : (i : ℕ) → (768 ≤ i) → (i < 1562) → test i=true := check_join b768_1152 b1152_1562
theorem b0_1562 : (i : ℕ) → (0 ≤ i) → (i < 1562) → test i=true := check_join b0_768 b768_1562
theorem sound (i : ℕ) (h : i<1562) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1562 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom24576To28672
#print axioms FiroozCount.CensusAnchorFrom24576To28672.sound
