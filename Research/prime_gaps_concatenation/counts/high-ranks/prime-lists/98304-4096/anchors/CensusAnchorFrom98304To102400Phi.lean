import CensusAnchorFrom98304To102400Check0
import CensusAnchorFrom98304To102400Check1
import CensusAnchorFrom98304To102400Check2
import CensusAnchorFrom98304To102400Check3
import CensusAnchorFrom98304To102400Check4
import CensusAnchorFrom98304To102400Check5
import CensusAnchorFrom98304To102400Check6
import CensusAnchorFrom98304To102400Check7
import CensusAnchorFrom98304To102400Check8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom98304To102400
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
theorem b448_512 : (i : ℕ) → (448 ≤ i) → (i < 512) → test i=true := check_join b448 b480
theorem b384_512 : (i : ℕ) → (384 ≤ i) → (i < 512) → test i=true := check_join b384_448 b448_512
theorem b256_512 : (i : ℕ) → (256 ≤ i) → (i < 512) → test i=true := check_join b256_384 b384_512
theorem b0_512 : (i : ℕ) → (0 ≤ i) → (i < 512) → test i=true := check_join b0_256 b256_512
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b512_640 : (i : ℕ) → (512 ≤ i) → (i < 640) → test i=true := check_join b512_576 b576_640
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b640_768 : (i : ℕ) → (640 ≤ i) → (i < 768) → test i=true := check_join b640_704 b704_768
theorem b512_768 : (i : ℕ) → (512 ≤ i) → (i < 768) → test i=true := check_join b512_640 b640_768
theorem b768_832 : (i : ℕ) → (768 ≤ i) → (i < 832) → test i=true := check_join b768 b800
theorem b832_896 : (i : ℕ) → (832 ≤ i) → (i < 896) → test i=true := check_join b832 b864
theorem b768_896 : (i : ℕ) → (768 ≤ i) → (i < 896) → test i=true := check_join b768_832 b832_896
theorem b896_960 : (i : ℕ) → (896 ≤ i) → (i < 960) → test i=true := check_join b896 b928
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b960_1056 : (i : ℕ) → (960 ≤ i) → (i < 1056) → test i=true := check_join b960 b992_1056
theorem b896_1056 : (i : ℕ) → (896 ≤ i) → (i < 1056) → test i=true := check_join b896_960 b960_1056
theorem b768_1056 : (i : ℕ) → (768 ≤ i) → (i < 1056) → test i=true := check_join b768_896 b896_1056
theorem b512_1056 : (i : ℕ) → (512 ≤ i) → (i < 1056) → test i=true := check_join b512_768 b768_1056
theorem b0_1056 : (i : ℕ) → (0 ≤ i) → (i < 1056) → test i=true := check_join b0_512 b512_1056
theorem b1056_1120 : (i : ℕ) → (1056 ≤ i) → (i < 1120) → test i=true := check_join b1056 b1088
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1056_1184 : (i : ℕ) → (1056 ≤ i) → (i < 1184) → test i=true := check_join b1056_1120 b1120_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1056_1312 : (i : ℕ) → (1056 ≤ i) → (i < 1312) → test i=true := check_join b1056_1184 b1184_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1312_1440 : (i : ℕ) → (1312 ≤ i) → (i < 1440) → test i=true := check_join b1312_1376 b1376_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1312_1568 : (i : ℕ) → (1312 ≤ i) → (i < 1568) → test i=true := check_join b1312_1440 b1440_1568
theorem b1056_1568 : (i : ℕ) → (1056 ≤ i) → (i < 1568) → test i=true := check_join b1056_1312 b1312_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1568_1696 : (i : ℕ) → (1568 ≤ i) → (i < 1696) → test i=true := check_join b1568_1632 b1632_1696
theorem b1696_1760 : (i : ℕ) → (1696 ≤ i) → (i < 1760) → test i=true := check_join b1696 b1728
theorem b1760_1824 : (i : ℕ) → (1760 ≤ i) → (i < 1824) → test i=true := check_join b1760 b1792
theorem b1696_1824 : (i : ℕ) → (1696 ≤ i) → (i < 1824) → test i=true := check_join b1696_1760 b1760_1824
theorem b1568_1824 : (i : ℕ) → (1568 ≤ i) → (i < 1824) → test i=true := check_join b1568_1696 b1696_1824
theorem b1824_1888 : (i : ℕ) → (1824 ≤ i) → (i < 1888) → test i=true := check_join b1824 b1856
theorem b1888_1952 : (i : ℕ) → (1888 ≤ i) → (i < 1952) → test i=true := check_join b1888 b1920
theorem b1824_1952 : (i : ℕ) → (1824 ≤ i) → (i < 1952) → test i=true := check_join b1824_1888 b1888_1952
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b2048_2093 : (i : ℕ) → (2048 ≤ i) → (i < 2093) → test i=true := check_join b2048 b2080
theorem b2016_2093 : (i : ℕ) → (2016 ≤ i) → (i < 2093) → test i=true := check_join b2016 b2048_2093
theorem b1952_2093 : (i : ℕ) → (1952 ≤ i) → (i < 2093) → test i=true := check_join b1952_2016 b2016_2093
theorem b1824_2093 : (i : ℕ) → (1824 ≤ i) → (i < 2093) → test i=true := check_join b1824_1952 b1952_2093
theorem b1568_2093 : (i : ℕ) → (1568 ≤ i) → (i < 2093) → test i=true := check_join b1568_1824 b1824_2093
theorem b1056_2093 : (i : ℕ) → (1056 ≤ i) → (i < 2093) → test i=true := check_join b1056_1568 b1568_2093
theorem b0_2093 : (i : ℕ) → (0 ≤ i) → (i < 2093) → test i=true := check_join b0_1056 b1056_2093
theorem sound (i : ℕ) (h : i<2093) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2093 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom98304To102400
#print axioms FiroozCount.CensusAnchorFrom98304To102400.sound
