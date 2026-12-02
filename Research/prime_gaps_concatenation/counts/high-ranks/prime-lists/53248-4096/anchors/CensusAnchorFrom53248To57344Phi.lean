import CensusAnchorFrom53248To57344Check0
import CensusAnchorFrom53248To57344Check1
import CensusAnchorFrom53248To57344Check2
import CensusAnchorFrom53248To57344Check3
import CensusAnchorFrom53248To57344Check4
import CensusAnchorFrom53248To57344Check5
import CensusAnchorFrom53248To57344Check6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom53248To57344
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b96_192 : (i : ℕ) → (96 ≤ i) → (i < 192) → test i=true := check_join b96 b128_192
theorem b0_192 : (i : ℕ) → (0 ≤ i) → (i < 192) → test i=true := check_join b0_96 b96_192
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b288_416 : (i : ℕ) → (288 ≤ i) → (i < 416) → test i=true := check_join b288_352 b352_416
theorem b192_416 : (i : ℕ) → (192 ≤ i) → (i < 416) → test i=true := check_join b192_288 b288_416
theorem b0_416 : (i : ℕ) → (0 ≤ i) → (i < 416) → test i=true := check_join b0_192 b192_416
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b416_512 : (i : ℕ) → (416 ≤ i) → (i < 512) → test i=true := check_join b416 b448_512
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b512_640 : (i : ℕ) → (512 ≤ i) → (i < 640) → test i=true := check_join b512_576 b576_640
theorem b416_640 : (i : ℕ) → (416 ≤ i) → (i < 640) → test i=true := check_join b416_512 b512_640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b640_736 : (i : ℕ) → (640 ≤ i) → (i < 736) → test i=true := check_join b640 b672_736
theorem b736_800 : (i : ℕ) → (736 ≤ i) → (i < 800) → test i=true := check_join b736 b768
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b736_864 : (i : ℕ) → (736 ≤ i) → (i < 864) → test i=true := check_join b736_800 b800_864
theorem b640_864 : (i : ℕ) → (640 ≤ i) → (i < 864) → test i=true := check_join b640_736 b736_864
theorem b416_864 : (i : ℕ) → (416 ≤ i) → (i < 864) → test i=true := check_join b416_640 b640_864
theorem b0_864 : (i : ℕ) → (0 ≤ i) → (i < 864) → test i=true := check_join b0_416 b416_864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b960_1088 : (i : ℕ) → (960 ≤ i) → (i < 1088) → test i=true := check_join b960_1024 b1024_1088
theorem b864_1088 : (i : ℕ) → (864 ≤ i) → (i < 1088) → test i=true := check_join b864_960 b960_1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1088_1312 : (i : ℕ) → (1088 ≤ i) → (i < 1312) → test i=true := check_join b1088_1184 b1184_1312
theorem b864_1312 : (i : ℕ) → (864 ≤ i) → (i < 1312) → test i=true := check_join b864_1088 b1088_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1408_1536 : (i : ℕ) → (1408 ≤ i) → (i < 1536) → test i=true := check_join b1408_1472 b1472_1536
theorem b1312_1536 : (i : ℕ) → (1312 ≤ i) → (i < 1536) → test i=true := check_join b1312_1408 b1408_1536
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1696_1743 : (i : ℕ) → (1696 ≤ i) → (i < 1743) → test i=true := check_join b1696 b1728
theorem b1632_1743 : (i : ℕ) → (1632 ≤ i) → (i < 1743) → test i=true := check_join b1632_1696 b1696_1743
theorem b1536_1743 : (i : ℕ) → (1536 ≤ i) → (i < 1743) → test i=true := check_join b1536_1632 b1632_1743
theorem b1312_1743 : (i : ℕ) → (1312 ≤ i) → (i < 1743) → test i=true := check_join b1312_1536 b1536_1743
theorem b864_1743 : (i : ℕ) → (864 ≤ i) → (i < 1743) → test i=true := check_join b864_1312 b1312_1743
theorem b0_1743 : (i : ℕ) → (0 ≤ i) → (i < 1743) → test i=true := check_join b0_864 b864_1743
theorem sound (i : ℕ) (h : i<1743) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1743 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom53248To57344
#print axioms FiroozCount.CensusAnchorFrom53248To57344.sound
