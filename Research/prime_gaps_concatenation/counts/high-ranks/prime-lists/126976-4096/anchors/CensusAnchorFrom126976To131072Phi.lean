import CensusAnchorFrom126976To131072Check0
import CensusAnchorFrom126976To131072Check1
import CensusAnchorFrom126976To131072Check2
import CensusAnchorFrom126976To131072Check3
import CensusAnchorFrom126976To131072Check4
import CensusAnchorFrom126976To131072Check5
import CensusAnchorFrom126976To131072Check6
import CensusAnchorFrom126976To131072Check7
import CensusAnchorFrom126976To131072Check8
import CensusAnchorFrom126976To131072Check9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom126976To131072
theorem b0_64 : (i : ℕ) → (0 ≤ i) → (i < 64) → test i=true := check_join b0 b32
theorem b64_128 : (i : ℕ) → (64 ≤ i) → (i < 128) → test i=true := check_join b64 b96
theorem b0_128 : (i : ℕ) → (0 ≤ i) → (i < 128) → test i=true := check_join b0_64 b64_128
theorem b128_192 : (i : ℕ) → (128 ≤ i) → (i < 192) → test i=true := check_join b128 b160
theorem b224_288 : (i : ℕ) → (224 ≤ i) → (i < 288) → test i=true := check_join b224 b256
theorem b192_288 : (i : ℕ) → (192 ≤ i) → (i < 288) → test i=true := check_join b192 b224_288
theorem b128_288 : (i : ℕ) → (128 ≤ i) → (i < 288) → test i=true := check_join b128_192 b192_288
theorem b0_288 : (i : ℕ) → (0 ≤ i) → (i < 288) → test i=true := check_join b0_128 b128_288
theorem b288_352 : (i : ℕ) → (288 ≤ i) → (i < 352) → test i=true := check_join b288 b320
theorem b352_416 : (i : ℕ) → (352 ≤ i) → (i < 416) → test i=true := check_join b352 b384
theorem b288_416 : (i : ℕ) → (288 ≤ i) → (i < 416) → test i=true := check_join b288_352 b352_416
theorem b416_480 : (i : ℕ) → (416 ≤ i) → (i < 480) → test i=true := check_join b416 b448
theorem b512_576 : (i : ℕ) → (512 ≤ i) → (i < 576) → test i=true := check_join b512 b544
theorem b480_576 : (i : ℕ) → (480 ≤ i) → (i < 576) → test i=true := check_join b480 b512_576
theorem b416_576 : (i : ℕ) → (416 ≤ i) → (i < 576) → test i=true := check_join b416_480 b480_576
theorem b288_576 : (i : ℕ) → (288 ≤ i) → (i < 576) → test i=true := check_join b288_416 b416_576
theorem b0_576 : (i : ℕ) → (0 ≤ i) → (i < 576) → test i=true := check_join b0_288 b288_576
theorem b576_640 : (i : ℕ) → (576 ≤ i) → (i < 640) → test i=true := check_join b576 b608
theorem b640_704 : (i : ℕ) → (640 ≤ i) → (i < 704) → test i=true := check_join b640 b672
theorem b576_704 : (i : ℕ) → (576 ≤ i) → (i < 704) → test i=true := check_join b576_640 b640_704
theorem b704_768 : (i : ℕ) → (704 ≤ i) → (i < 768) → test i=true := check_join b704 b736
theorem b800_864 : (i : ℕ) → (800 ≤ i) → (i < 864) → test i=true := check_join b800 b832
theorem b768_864 : (i : ℕ) → (768 ≤ i) → (i < 864) → test i=true := check_join b768 b800_864
theorem b704_864 : (i : ℕ) → (704 ≤ i) → (i < 864) → test i=true := check_join b704_768 b768_864
theorem b576_864 : (i : ℕ) → (576 ≤ i) → (i < 864) → test i=true := check_join b576_704 b704_864
theorem b864_928 : (i : ℕ) → (864 ≤ i) → (i < 928) → test i=true := check_join b864 b896
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b928_1024 : (i : ℕ) → (928 ≤ i) → (i < 1024) → test i=true := check_join b928 b960_1024
theorem b864_1024 : (i : ℕ) → (864 ≤ i) → (i < 1024) → test i=true := check_join b864_928 b928_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1120_1184 : (i : ℕ) → (1120 ≤ i) → (i < 1184) → test i=true := check_join b1120 b1152
theorem b1088_1184 : (i : ℕ) → (1088 ≤ i) → (i < 1184) → test i=true := check_join b1088 b1120_1184
theorem b1024_1184 : (i : ℕ) → (1024 ≤ i) → (i < 1184) → test i=true := check_join b1024_1088 b1088_1184
theorem b864_1184 : (i : ℕ) → (864 ≤ i) → (i < 1184) → test i=true := check_join b864_1024 b1024_1184
theorem b576_1184 : (i : ℕ) → (576 ≤ i) → (i < 1184) → test i=true := check_join b576_864 b864_1184
theorem b0_1184 : (i : ℕ) → (0 ≤ i) → (i < 1184) → test i=true := check_join b0_576 b576_1184
theorem b1184_1248 : (i : ℕ) → (1184 ≤ i) → (i < 1248) → test i=true := check_join b1184 b1216
theorem b1248_1312 : (i : ℕ) → (1248 ≤ i) → (i < 1312) → test i=true := check_join b1248 b1280
theorem b1184_1312 : (i : ℕ) → (1184 ≤ i) → (i < 1312) → test i=true := check_join b1184_1248 b1248_1312
theorem b1312_1376 : (i : ℕ) → (1312 ≤ i) → (i < 1376) → test i=true := check_join b1312 b1344
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1376_1472 : (i : ℕ) → (1376 ≤ i) → (i < 1472) → test i=true := check_join b1376 b1408_1472
theorem b1312_1472 : (i : ℕ) → (1312 ≤ i) → (i < 1472) → test i=true := check_join b1312_1376 b1376_1472
theorem b1184_1472 : (i : ℕ) → (1184 ≤ i) → (i < 1472) → test i=true := check_join b1184_1312 b1312_1472
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1536_1632 : (i : ℕ) → (1536 ≤ i) → (i < 1632) → test i=true := check_join b1536 b1568_1632
theorem b1472_1632 : (i : ℕ) → (1472 ≤ i) → (i < 1632) → test i=true := check_join b1472_1536 b1536_1632
theorem b1632_1696 : (i : ℕ) → (1632 ≤ i) → (i < 1696) → test i=true := check_join b1632 b1664
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1696_1792 : (i : ℕ) → (1696 ≤ i) → (i < 1792) → test i=true := check_join b1696 b1728_1792
theorem b1632_1792 : (i : ℕ) → (1632 ≤ i) → (i < 1792) → test i=true := check_join b1632_1696 b1696_1792
theorem b1472_1792 : (i : ℕ) → (1472 ≤ i) → (i < 1792) → test i=true := check_join b1472_1632 b1632_1792
theorem b1184_1792 : (i : ℕ) → (1184 ≤ i) → (i < 1792) → test i=true := check_join b1184_1472 b1472_1792
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1792_1920 : (i : ℕ) → (1792 ≤ i) → (i < 1920) → test i=true := check_join b1792_1856 b1856_1920
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b1984_2080 : (i : ℕ) → (1984 ≤ i) → (i < 2080) → test i=true := check_join b1984 b2016_2080
theorem b1920_2080 : (i : ℕ) → (1920 ≤ i) → (i < 2080) → test i=true := check_join b1920_1984 b1984_2080
theorem b1792_2080 : (i : ℕ) → (1792 ≤ i) → (i < 2080) → test i=true := check_join b1792_1920 b1920_2080
theorem b2080_2144 : (i : ℕ) → (2080 ≤ i) → (i < 2144) → test i=true := check_join b2080 b2112
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2144_2240 : (i : ℕ) → (2144 ≤ i) → (i < 2240) → test i=true := check_join b2144 b2176_2240
theorem b2080_2240 : (i : ℕ) → (2080 ≤ i) → (i < 2240) → test i=true := check_join b2080_2144 b2144_2240
theorem b2240_2304 : (i : ℕ) → (2240 ≤ i) → (i < 2304) → test i=true := check_join b2240 b2272
theorem b2336_2383 : (i : ℕ) → (2336 ≤ i) → (i < 2383) → test i=true := check_join b2336 b2368
theorem b2304_2383 : (i : ℕ) → (2304 ≤ i) → (i < 2383) → test i=true := check_join b2304 b2336_2383
theorem b2240_2383 : (i : ℕ) → (2240 ≤ i) → (i < 2383) → test i=true := check_join b2240_2304 b2304_2383
theorem b2080_2383 : (i : ℕ) → (2080 ≤ i) → (i < 2383) → test i=true := check_join b2080_2240 b2240_2383
theorem b1792_2383 : (i : ℕ) → (1792 ≤ i) → (i < 2383) → test i=true := check_join b1792_2080 b2080_2383
theorem b1184_2383 : (i : ℕ) → (1184 ≤ i) → (i < 2383) → test i=true := check_join b1184_1792 b1792_2383
theorem b0_2383 : (i : ℕ) → (0 ≤ i) → (i < 2383) → test i=true := check_join b0_1184 b1184_2383
theorem sound (i : ℕ) (h : i<2383) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2383 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom126976To131072
#print axioms FiroozCount.CensusAnchorFrom126976To131072.sound
