import CensusAnchorFrom36864To40960Check0
import CensusAnchorFrom36864To40960Check1
import CensusAnchorFrom36864To40960Check2
import CensusAnchorFrom36864To40960Check3
import CensusAnchorFrom36864To40960Check4
import CensusAnchorFrom36864To40960Check5
import CensusAnchorFrom36864To40960Check6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom36864To40960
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
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b512_608 : (i : ℕ) → (512 ≤ i) → (i < 608) → test i=true := check_join b512 b544_608
theorem b416_608 : (i : ℕ) → (416 ≤ i) → (i < 608) → test i=true := check_join b416_512 b512_608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b608_704 : (i : ℕ) → (608 ≤ i) → (i < 704) → test i=true := check_join b608 b640_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b704_832 : (i : ℕ) → (704 ≤ i) → (i < 832) → test i=true := check_join b704_768 b768_832
theorem b608_832 : (i : ℕ) → (608 ≤ i) → (i < 832) → test i=true := check_join b608_704 b704_832
theorem b416_832 : (i : ℕ) → (416 ≤ i) → (i < 832) → test i=true := check_join b416_608 b608_832
theorem b0_832 : (i : ℕ) → (0 ≤ i) → (i < 832) → test i=true := check_join b0_416 b416_832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b832_1024 : (i : ℕ) → (832 ≤ i) → (i < 1024) → test i=true := check_join b832_928 b928_1024
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1120_1248 : (i : ℕ) → (1120 ≤ i) → (i < 1248) → test i=true := check_join b1120_1184 b1184_1248
theorem b1024_1248 : (i : ℕ) → (1024 ≤ i) → (i < 1248) → test i=true := check_join b1024_1120 b1120_1248
theorem b832_1248 : (i : ℕ) → (832 ≤ i) → (i < 1248) → test i=true := check_join b832_1024 b1024_1248
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1248_1344 : (i : ℕ) → (1248 ≤ i) → (i < 1344) → test i=true := check_join b1248 b1280_1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1248_1440 : (i : ℕ) → (1248 ≤ i) → (i < 1440) → test i=true := check_join b1248_1344 b1344_1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1440_1536 : (i : ℕ) → (1440 ≤ i) → (i < 1536) → test i=true := check_join b1440 b1472_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1600_1637 : (i : ℕ) → (1600 ≤ i) → (i < 1637) → test i=true := check_join b1600 b1632
theorem b1536_1637 : (i : ℕ) → (1536 ≤ i) → (i < 1637) → test i=true := check_join b1536_1600 b1600_1637
theorem b1440_1637 : (i : ℕ) → (1440 ≤ i) → (i < 1637) → test i=true := check_join b1440_1536 b1536_1637
theorem b1248_1637 : (i : ℕ) → (1248 ≤ i) → (i < 1637) → test i=true := check_join b1248_1440 b1440_1637
theorem b832_1637 : (i : ℕ) → (832 ≤ i) → (i < 1637) → test i=true := check_join b832_1248 b1248_1637
theorem b0_1637 : (i : ℕ) → (0 ≤ i) → (i < 1637) → test i=true := check_join b0_832 b832_1637
theorem sound (i : ℕ) (h : i<1637) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1637 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom36864To40960
#print axioms FiroozCount.CensusAnchorFrom36864To40960.sound
