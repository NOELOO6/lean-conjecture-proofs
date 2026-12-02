import CensusAnchorFrom1024To4096Check0
import CensusAnchorFrom1024To4096Check1
import CensusAnchorFrom1024To4096Check2
import CensusAnchorFrom1024To4096Check3
import CensusAnchorFrom1024To4096Check4
import CensusAnchorFrom1024To4096Check5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom1024To4096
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
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b416_512 : (i : ℕ) → (416 ≤ i) → (i < 512) → test i=true := check_join b416 b448_512
theorem b352_512 : (i : ℕ) → (352 ≤ i) → (i < 512) → test i=true := check_join b352_416 b416_512
theorem b544_608 : (i : ℕ) → (544 ≤ i) → (i < 608) → test i=true := check_join b544 b576
theorem b512_608 : (i : ℕ) → (512 ≤ i) → (i < 608) → test i=true := check_join b512 b544_608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b608_704 : (i : ℕ) → (608 ≤ i) → (i < 704) → test i=true := check_join b608 b640_704
theorem b512_704 : (i : ℕ) → (512 ≤ i) → (i < 704) → test i=true := check_join b512_608 b608_704
theorem b352_704 : (i : ℕ) → (352 ≤ i) → (i < 704) → test i=true := check_join b352_512 b512_704
theorem b0_704 : (i : ℕ) → (0 ≤ i) → (i < 704) → test i=true := check_join b0_352 b352_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b768_864 : (i : ℕ) → (768 ≤ i) → (i < 864) → test i=true := check_join b768 b800_864
theorem b704_864 : (i : ℕ) → (704 ≤ i) → (i < 864) → test i=true := check_join b704_768 b768_864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b864_960 : (i : ℕ) → (864 ≤ i) → (i < 960) → test i=true := check_join b864 b896_960
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b864_1056 : (i : ℕ) → (864 ≤ i) → (i < 1056) → test i=true := check_join b864_960 b960_1056
theorem b704_1056 : (i : ℕ) → (704 ≤ i) → (i < 1056) → test i=true := check_join b704_864 b864_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1120_1216 : (i : ℕ) → (1120 ≤ i) → (i < 1216) → test i=true := check_join b1120 b1152_1216
theorem b1056_1216 : (i : ℕ) → (1056 ≤ i) → (i < 1216) → test i=true := check_join b1056_1120 b1120_1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1216_1312 : (i : ℕ) → (1216 ≤ i) → (i < 1312) → test i=true := check_join b1216 b1248_1312
theorem b1344_1400 : (i : ℕ) → (1344 ≤ i) → (i < 1400) → test i=true := check_join b1344 b1376
theorem b1312_1400 : (i : ℕ) → (1312 ≤ i) → (i < 1400) → test i=true := check_join b1312 b1344_1400
theorem b1216_1400 : (i : ℕ) → (1216 ≤ i) → (i < 1400) → test i=true := check_join b1216_1312 b1312_1400
theorem b1056_1400 : (i : ℕ) → (1056 ≤ i) → (i < 1400) → test i=true := check_join b1056_1216 b1216_1400
theorem b704_1400 : (i : ℕ) → (704 ≤ i) → (i < 1400) → test i=true := check_join b704_1056 b1056_1400
theorem b0_1400 : (i : ℕ) → (0 ≤ i) → (i < 1400) → test i=true := check_join b0_704 b704_1400
theorem sound (i : ℕ) (h : i<1400) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1400 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom1024To4096
#print axioms FiroozCount.CensusAnchorFrom1024To4096.sound
