import CensusAnchorFrom73728To77824Check0
import CensusAnchorFrom73728To77824Check1
import CensusAnchorFrom73728To77824Check2
import CensusAnchorFrom73728To77824Check3
import CensusAnchorFrom73728To77824Check4
import CensusAnchorFrom73728To77824Check5
import CensusAnchorFrom73728To77824Check6
import CensusAnchorFrom73728To77824Check7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom73728To77824
theorem b32_96 : (i : ℕ) → (32 ≤ i) → (i < 96) → test i=true := check_join b32 b64
theorem b0_96 : (i : ℕ) → (0 ≤ i) → (i < 96) → test i=true := check_join b0 b32_96
theorem b96_160 : (i : ℕ) → (96 ≤ i) → (i < 160) → test i=true := check_join b96 b128
theorem b160_224 : (i : ℕ) → (160 ≤ i) → (i < 224) → test i=true := check_join b160 b192
theorem b96_224 : (i : ℕ) → (96 ≤ i) → (i < 224) → test i=true := check_join b96_160 b160_224
theorem b0_224 : (i : ℕ) → (0 ≤ i) → (i < 224) → test i=true := check_join b0_96 b96_224
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b224_352 : (i : ℕ) → (224 ≤ i) → (i < 352) → test i=true := check_join b224_288 b288_352
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b352_480 : (i : ℕ) → (352 ≤ i) → (i < 480) → test i=true := check_join b352_416 b416_480
theorem b224_480 : (i : ℕ) → (224 ≤ i) → (i < 480) → test i=true := check_join b224_352 b352_480
theorem b0_480 : (i : ℕ) → (0 ≤ i) → (i < 480) → test i=true := check_join b0_224 b224_480
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b576_704 : (i : ℕ) → (576 ≤ i) → (i < 704) → test i=true := check_join b576_640 b640_704
theorem b480_704 : (i : ℕ) → (480 ≤ i) → (i < 704) → test i=true := check_join b480_576 b576_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b704_832 : (i : ℕ) → (704 ≤ i) → (i < 832) → test i=true := check_join b704_768 b768_832
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b832_960 : (i : ℕ) → (832 ≤ i) → (i < 960) → test i=true := check_join b832_896 b896_960
theorem b704_960 : (i : ℕ) → (704 ≤ i) → (i < 960) → test i=true := check_join b704_832 b832_960
theorem b480_960 : (i : ℕ) → (480 ≤ i) → (i < 960) → test i=true := check_join b480_704 b704_960
theorem b0_960 : (i : ℕ) → (0 ≤ i) → (i < 960) → test i=true := check_join b0_480 b480_960
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1056_1184 : (i : ℕ) → (1056 ≤ i) → (i < 1184) → test i=true := check_join b1056_1120 b1120_1184
theorem b960_1184 : (i : ℕ) → (960 ≤ i) → (i < 1184) → test i=true := check_join b960_1056 b1056_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1312_1440 : (i : ℕ) → (1312 ≤ i) → (i < 1440) → test i=true := check_join b1312_1376 b1376_1440
theorem b1184_1440 : (i : ℕ) → (1184 ≤ i) → (i < 1440) → test i=true := check_join b1184_1312 b1312_1440
theorem b960_1440 : (i : ℕ) → (960 ≤ i) → (i < 1440) → test i=true := check_join b960_1184 b1184_1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1440_1536 : (i : ℕ) → (1440 ≤ i) → (i < 1536) → test i=true := check_join b1440 b1472_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1536_1664 : (i : ℕ) → (1536 ≤ i) → (i < 1664) → test i=true := check_join b1536_1600 b1600_1664
theorem b1440_1664 : (i : ℕ) → (1440 ≤ i) → (i < 1664) → test i=true := check_join b1440_1536 b1536_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1664_1792 : (i : ℕ) → (1664 ≤ i) → (i < 1792) → test i=true := check_join b1664_1728 b1728_1792
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1856_1898 : (i : ℕ) → (1856 ≤ i) → (i < 1898) → test i=true := check_join b1856 b1888
theorem b1792_1898 : (i : ℕ) → (1792 ≤ i) → (i < 1898) → test i=true := check_join b1792_1856 b1856_1898
theorem b1664_1898 : (i : ℕ) → (1664 ≤ i) → (i < 1898) → test i=true := check_join b1664_1792 b1792_1898
theorem b1440_1898 : (i : ℕ) → (1440 ≤ i) → (i < 1898) → test i=true := check_join b1440_1664 b1664_1898
theorem b960_1898 : (i : ℕ) → (960 ≤ i) → (i < 1898) → test i=true := check_join b960_1440 b1440_1898
theorem b0_1898 : (i : ℕ) → (0 ≤ i) → (i < 1898) → test i=true := check_join b0_960 b960_1898
theorem sound (i : ℕ) (h : i<1898) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_1898 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom73728To77824
#print axioms FiroozCount.CensusAnchorFrom73728To77824.sound
