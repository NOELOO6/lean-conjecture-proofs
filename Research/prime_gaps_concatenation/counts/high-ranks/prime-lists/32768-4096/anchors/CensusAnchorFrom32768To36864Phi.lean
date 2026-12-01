import CensusAnchorFrom32768To36864Check0
import CensusAnchorFrom32768To36864Check1
import CensusAnchorFrom32768To36864Check2
import CensusAnchorFrom32768To36864Check3
import CensusAnchorFrom32768To36864Check4
import CensusAnchorFrom32768To36864Check5
import CensusAnchorFrom32768To36864Check6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom32768To36864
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
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b672_800 : (i : ℕ) → (672 ≤ i) → (i < 800) → test i=true := check_join b672_736 b736_800
theorem b576_800 : (i : ℕ) → (576 ≤ i) → (i < 800) → test i=true := check_join b576_672 b672_800
theorem b384_800 : (i : ℕ) → (384 ≤ i) → (i < 800) → test i=true := check_join b384_576 b576_800
theorem b0_800 : (i : ℕ) → (0 ≤ i) → (i < 800) → test i=true := check_join b0_384 b384_800
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b800_896 : (i : ℕ) → (800 ≤ i) → (i < 896) → test i=true := check_join b800 b832_896
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b896_992 : (i : ℕ) → (896 ≤ i) → (i < 992) → test i=true := check_join b896 b928_992
theorem b800_992 : (i : ℕ) → (800 ≤ i) → (i < 992) → test i=true := check_join b800_896 b896_992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b992_1088 : (i : ℕ) → (992 ≤ i) → (i < 1088) → test i=true := check_join b992 b1024_1088
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1088_1216 : (i : ℕ) → (1088 ≤ i) → (i < 1216) → test i=true := check_join b1088_1152 b1152_1216
theorem b992_1216 : (i : ℕ) → (992 ≤ i) → (i < 1216) → test i=true := check_join b992_1088 b1088_1216
theorem b800_1216 : (i : ℕ) → (800 ≤ i) → (i < 1216) → test i=true := check_join b800_992 b992_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1216_1408 : (i : ℕ) → (1216 ≤ i) → (i < 1408) → test i=true := check_join b1216_1312 b1312_1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1408_1504 : (i : ℕ) → (1408 ≤ i) → (i < 1504) → test i=true := check_join b1408 b1440_1504
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1568_1610 : (i : ℕ) → (1568 ≤ i) → (i < 1610) → test i=true := check_join b1568 b1600
theorem b1504_1610 : (i : ℕ) → (1504 ≤ i) → (i < 1610) → test i=true := check_join b1504_1568 b1568_1610
theorem b1408_1610 : (i : ℕ) → (1408 ≤ i) → (i < 1610) → test i=true := check_join b1408_1504 b1504_1610
theorem b1216_1610 : (i : ℕ) → (1216 ≤ i) → (i < 1610) → test i=true := check_join b1216_1408 b1408_1610
theorem b800_1610 : (i : ℕ) → (800 ≤ i) → (i < 1610) → test i=true := check_join b800_1216 b1216_1610
theorem b0_1610 : (i : ℕ) → (0 ≤ i) → (i < 1610) → test i=true := check_join b0_800 b800_1610
theorem sound (i : ℕ) (h : i<1610) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1610 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom32768To36864
#print axioms FiroozCount.CensusAnchorFrom32768To36864.sound
