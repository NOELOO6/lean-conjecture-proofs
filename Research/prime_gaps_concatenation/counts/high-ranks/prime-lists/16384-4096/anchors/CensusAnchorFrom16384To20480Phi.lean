import CensusAnchorFrom16384To20480Check0
import CensusAnchorFrom16384To20480Check1
import CensusAnchorFrom16384To20480Check2
import CensusAnchorFrom16384To20480Check3
import CensusAnchorFrom16384To20480Check4
import CensusAnchorFrom16384To20480Check5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom16384To20480
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b64_160 : (i : ℕ) → (64 ≤ i) → (i < 160) → test i=true := check_join b64 b96_160
theorem b0_160 : (i : ℕ) → (0 ≤ i) → (i < 160) → test i=true := check_join b0_64 b64_160
theorem b192_256 : (i : ℕ) → (192 ≤ i) → (i < 256) → test i=true := check_join b192 b224
theorem b160_256 : (i : ℕ) → (160 ≤ i) → (i < 256) → test i=true := check_join b160 b192_256
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b256_352 : (i : ℕ) → (256 ≤ i) → (i < 352) → test i=true := check_join b256 b288_352
theorem b160_352 : (i : ℕ) → (160 ≤ i) → (i < 352) → test i=true := check_join b160_256 b256_352
theorem b0_352 : (i : ℕ) → (0 ≤ i) → (i < 352) → test i=true := check_join b0_160 b160_352
theorem b384_448 : (i : ℕ) → (384 ≤ i) → (i < 448) → test i=true := check_join b384 b416
theorem b352_448 : (i : ℕ) → (352 ≤ i) → (i < 448) → test i=true := check_join b352 b384_448
theorem b480_544 : (i : ℕ) → (480 ≤ i) → (i < 544) → test i=true := check_join b480 b512
theorem b448_544 : (i : ℕ) → (448 ≤ i) → (i < 544) → test i=true := check_join b448 b480_544
theorem b352_544 : (i : ℕ) → (352 ≤ i) → (i < 544) → test i=true := check_join b352_448 b448_544
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b544_640 : (i : ℕ) → (544 ≤ i) → (i < 640) → test i=true := check_join b544 b576_640
theorem b672_736 : (i : ℕ) → (672 ≤ i) → (i < 736) → test i=true := check_join b672 b704
theorem b640_736 : (i : ℕ) → (640 ≤ i) → (i < 736) → test i=true := check_join b640 b672_736
theorem b544_736 : (i : ℕ) → (544 ≤ i) → (i < 736) → test i=true := check_join b544_640 b640_736
theorem b352_736 : (i : ℕ) → (352 ≤ i) → (i < 736) → test i=true := check_join b352_544 b544_736
theorem b0_736 : (i : ℕ) → (0 ≤ i) → (i < 736) → test i=true := check_join b0_352 b352_736
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b736_832 : (i : ℕ) → (736 ≤ i) → (i < 832) → test i=true := check_join b736 b768_832
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b832_928 : (i : ℕ) → (832 ≤ i) → (i < 928) → test i=true := check_join b832 b864_928
theorem b736_928 : (i : ℕ) → (736 ≤ i) → (i < 928) → test i=true := check_join b736_832 b832_928
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1024_1120 : (i : ℕ) → (1024 ≤ i) → (i < 1120) → test i=true := check_join b1024 b1056_1120
theorem b928_1120 : (i : ℕ) → (928 ≤ i) → (i < 1120) → test i=true := check_join b928_1024 b1024_1120
theorem b736_1120 : (i : ℕ) → (736 ≤ i) → (i < 1120) → test i=true := check_join b736_928 b928_1120
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1120_1312 : (i : ℕ) → (1120 ≤ i) → (i < 1312) → test i=true := check_join b1120_1216 b1216_1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1312_1408 : (i : ℕ) → (1312 ≤ i) → (i < 1408) → test i=true := check_join b1312 b1344_1408
theorem b1440_1503 : (i : ℕ) → (1440 ≤ i) → (i < 1503) → test i=true := check_join b1440 b1472
theorem b1408_1503 : (i : ℕ) → (1408 ≤ i) → (i < 1503) → test i=true := check_join b1408 b1440_1503
theorem b1312_1503 : (i : ℕ) → (1312 ≤ i) → (i < 1503) → test i=true := check_join b1312_1408 b1408_1503
theorem b1120_1503 : (i : ℕ) → (1120 ≤ i) → (i < 1503) → test i=true := check_join b1120_1312 b1312_1503
theorem b736_1503 : (i : ℕ) → (736 ≤ i) → (i < 1503) → test i=true := check_join b736_1120 b1120_1503
theorem b0_1503 : (i : ℕ) → (0 ≤ i) → (i < 1503) → test i=true := check_join b0_736 b736_1503
theorem sound (i : ℕ) (h : i<1503) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1503 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom16384To20480
#print axioms FiroozCount.CensusAnchorFrom16384To20480.sound
