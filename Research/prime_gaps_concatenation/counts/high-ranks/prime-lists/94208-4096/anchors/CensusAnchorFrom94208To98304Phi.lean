import CensusAnchorFrom94208To98304Check0
import CensusAnchorFrom94208To98304Check1
import CensusAnchorFrom94208To98304Check2
import CensusAnchorFrom94208To98304Check3
import CensusAnchorFrom94208To98304Check4
import CensusAnchorFrom94208To98304Check5
import CensusAnchorFrom94208To98304Check6
import CensusAnchorFrom94208To98304Check7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom94208To98304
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
theorem b960_1024 : (i : ℕ) → (960 ≤ i) → (i < 1024) → test i=true := check_join b960 b992
theorem b896_1024 : (i : ℕ) → (896 ≤ i) → (i < 1024) → test i=true := check_join b896_960 b960_1024
theorem b768_1024 : (i : ℕ) → (768 ≤ i) → (i < 1024) → test i=true := check_join b768_896 b896_1024
theorem b512_1024 : (i : ℕ) → (512 ≤ i) → (i < 1024) → test i=true := check_join b512_768 b768_1024
theorem b0_1024 : (i : ℕ) → (0 ≤ i) → (i < 1024) → test i=true := check_join b0_512 b512_1024
theorem b1024_1088 : (i : ℕ) → (1024 ≤ i) → (i < 1088) → test i=true := check_join b1024 b1056
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1024_1152 : (i : ℕ) → (1024 ≤ i) → (i < 1152) → test i=true := check_join b1024_1088 b1088_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1024_1280 : (i : ℕ) → (1024 ≤ i) → (i < 1280) → test i=true := check_join b1024_1152 b1152_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1344_1408 : (i : ℕ) → (1344 ≤ i) → (i < 1408) → test i=true := check_join b1344 b1376
theorem b1280_1408 : (i : ℕ) → (1280 ≤ i) → (i < 1408) → test i=true := check_join b1280_1344 b1344_1408
theorem b1408_1472 : (i : ℕ) → (1408 ≤ i) → (i < 1472) → test i=true := check_join b1408 b1440
theorem b1472_1536 : (i : ℕ) → (1472 ≤ i) → (i < 1536) → test i=true := check_join b1472 b1504
theorem b1408_1536 : (i : ℕ) → (1408 ≤ i) → (i < 1536) → test i=true := check_join b1408_1472 b1472_1536
theorem b1280_1536 : (i : ℕ) → (1280 ≤ i) → (i < 1536) → test i=true := check_join b1280_1408 b1408_1536
theorem b1024_1536 : (i : ℕ) → (1024 ≤ i) → (i < 1536) → test i=true := check_join b1024_1280 b1280_1536
theorem b1536_1600 : (i : ℕ) → (1536 ≤ i) → (i < 1600) → test i=true := check_join b1536 b1568
theorem b1600_1664 : (i : ℕ) → (1600 ≤ i) → (i < 1664) → test i=true := check_join b1600 b1632
theorem b1536_1664 : (i : ℕ) → (1536 ≤ i) → (i < 1664) → test i=true := check_join b1536_1600 b1600_1664
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1664_1792 : (i : ℕ) → (1664 ≤ i) → (i < 1792) → test i=true := check_join b1664_1728 b1728_1792
theorem b1536_1792 : (i : ℕ) → (1536 ≤ i) → (i < 1792) → test i=true := check_join b1536_1664 b1664_1792
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1792_1920 : (i : ℕ) → (1792 ≤ i) → (i < 1920) → test i=true := check_join b1792_1856 b1856_1920
theorem b1920_1984 : (i : ℕ) → (1920 ≤ i) → (i < 1984) → test i=true := check_join b1920 b1952
theorem b1984_2041 : (i : ℕ) → (1984 ≤ i) → (i < 2041) → test i=true := check_join b1984 b2016
theorem b1920_2041 : (i : ℕ) → (1920 ≤ i) → (i < 2041) → test i=true := check_join b1920_1984 b1984_2041
theorem b1792_2041 : (i : ℕ) → (1792 ≤ i) → (i < 2041) → test i=true := check_join b1792_1920 b1920_2041
theorem b1536_2041 : (i : ℕ) → (1536 ≤ i) → (i < 2041) → test i=true := check_join b1536_1792 b1792_2041
theorem b1024_2041 : (i : ℕ) → (1024 ≤ i) → (i < 2041) → test i=true := check_join b1024_1536 b1536_2041
theorem b0_2041 : (i : ℕ) → (0 ≤ i) → (i < 2041) → test i=true := check_join b0_1024 b1024_2041
theorem sound (i : ℕ) (h : i<2041) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2041 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom94208To98304
#print axioms FiroozCount.CensusAnchorFrom94208To98304.sound
