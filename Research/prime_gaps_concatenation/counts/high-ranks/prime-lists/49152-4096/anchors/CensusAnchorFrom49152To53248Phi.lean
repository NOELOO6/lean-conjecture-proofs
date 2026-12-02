import CensusAnchorFrom49152To53248Check0
import CensusAnchorFrom49152To53248Check1
import CensusAnchorFrom49152To53248Check2
import CensusAnchorFrom49152To53248Check3
import CensusAnchorFrom49152To53248Check4
import CensusAnchorFrom49152To53248Check5
import CensusAnchorFrom49152To53248Check6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom49152To53248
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
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b864_1056 : (i : ℕ) → (864 ≤ i) → (i < 1056) → test i=true := check_join b864_960 b960_1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1056_1280 : (i : ℕ) → (1056 ≤ i) → (i < 1280) → test i=true := check_join b1056_1152 b1152_1280
theorem b864_1280 : (i : ℕ) → (864 ≤ i) → (i < 1280) → test i=true := check_join b864_1056 b1056_1280
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1280_1376 : (i : ℕ) → (1280 ≤ i) → (i < 1376) → test i=true := check_join b1280 b1312_1376
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1376_1504 : (i : ℕ) → (1376 ≤ i) → (i < 1504) → test i=true := check_join b1376_1440 b1440_1504
theorem b1280_1504 : (i : ℕ) → (1280 ≤ i) → (i < 1504) → test i=true := check_join b1280_1376 b1376_1504
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1504_1600 : (i : ℕ) → (1504 ≤ i) → (i < 1600) → test i=true := check_join b1504 b1536_1600
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1664_1713 : (i : ℕ) → (1664 ≤ i) → (i < 1713) → test i=true := check_join b1664 b1696
theorem b1600_1713 : (i : ℕ) → (1600 ≤ i) → (i < 1713) → test i=true := check_join b1600_1664 b1664_1713
theorem b1504_1713 : (i : ℕ) → (1504 ≤ i) → (i < 1713) → test i=true := check_join b1504_1600 b1600_1713
theorem b1280_1713 : (i : ℕ) → (1280 ≤ i) → (i < 1713) → test i=true := check_join b1280_1504 b1504_1713
theorem b864_1713 : (i : ℕ) → (864 ≤ i) → (i < 1713) → test i=true := check_join b864_1280 b1280_1713
theorem b0_1713 : (i : ℕ) → (0 ≤ i) → (i < 1713) → test i=true := check_join b0_864 b864_1713
theorem sound (i : ℕ) (h : i<1713) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1713 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom49152To53248
#print axioms FiroozCount.CensusAnchorFrom49152To53248.sound
