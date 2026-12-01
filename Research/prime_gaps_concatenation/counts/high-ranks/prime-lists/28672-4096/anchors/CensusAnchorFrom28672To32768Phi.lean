import CensusAnchorFrom28672To32768Check0
import CensusAnchorFrom28672To32768Check1
import CensusAnchorFrom28672To32768Check2
import CensusAnchorFrom28672To32768Check3
import CensusAnchorFrom28672To32768Check4
import CensusAnchorFrom28672To32768Check5
import CensusAnchorFrom28672To32768Check6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom28672To32768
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
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b992_1184 : (i : ℕ) → (992 ≤ i) → (i < 1184) → test i=true := check_join b992_1088 b1088_1184
theorem b800_1184 : (i : ℕ) → (800 ≤ i) → (i < 1184) → test i=true := check_join b800_992 b992_1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1184_1280 : (i : ℕ) → (1184 ≤ i) → (i < 1280) → test i=true := check_join b1184 b1216_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1184_1376 : (i : ℕ) → (1184 ≤ i) → (i < 1376) → test i=true := check_join b1184_1280 b1280_1376
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1536_1584 : (i : ℕ) → (1536 ≤ i) → (i < 1584) → test i=true := check_join b1536 b1568
theorem b1472_1584 : (i : ℕ) → (1472 ≤ i) → (i < 1584) → test i=true := check_join b1472_1536 b1536_1584
theorem b1376_1584 : (i : ℕ) → (1376 ≤ i) → (i < 1584) → test i=true := check_join b1376_1472 b1472_1584
theorem b1184_1584 : (i : ℕ) → (1184 ≤ i) → (i < 1584) → test i=true := check_join b1184_1376 b1376_1584
theorem b800_1584 : (i : ℕ) → (800 ≤ i) → (i < 1584) → test i=true := check_join b800_1184 b1184_1584
theorem b0_1584 : (i : ℕ) → (0 ≤ i) → (i < 1584) → test i=true := check_join b0_800 b800_1584
theorem sound (i : ℕ) (h : i<1584) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1584 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom28672To32768
#print axioms FiroozCount.CensusAnchorFrom28672To32768.sound
