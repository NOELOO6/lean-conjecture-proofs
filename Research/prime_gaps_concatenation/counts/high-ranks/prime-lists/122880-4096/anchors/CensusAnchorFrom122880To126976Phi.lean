import CensusAnchorFrom122880To126976Check0
import CensusAnchorFrom122880To126976Check1
import CensusAnchorFrom122880To126976Check2
import CensusAnchorFrom122880To126976Check3
import CensusAnchorFrom122880To126976Check4
import CensusAnchorFrom122880To126976Check5
import CensusAnchorFrom122880To126976Check6
import CensusAnchorFrom122880To126976Check7
import CensusAnchorFrom122880To126976Check8
import CensusAnchorFrom122880To126976Check9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom122880To126976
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
theorem b928_992 : (i : ℕ) → (928 ≤ i) → (i < 992) → test i=true := check_join b928 b960
theorem b864_992 : (i : ℕ) → (864 ≤ i) → (i < 992) → test i=true := check_join b864_928 b928_992
theorem b992_1056 : (i : ℕ) → (992 ≤ i) → (i < 1056) → test i=true := check_join b992 b1024
theorem b1088_1152 : (i : ℕ) → (1088 ≤ i) → (i < 1152) → test i=true := check_join b1088 b1120
theorem b1056_1152 : (i : ℕ) → (1056 ≤ i) → (i < 1152) → test i=true := check_join b1056 b1088_1152
theorem b992_1152 : (i : ℕ) → (992 ≤ i) → (i < 1152) → test i=true := check_join b992_1056 b1056_1152
theorem b864_1152 : (i : ℕ) → (864 ≤ i) → (i < 1152) → test i=true := check_join b864_992 b992_1152
theorem b576_1152 : (i : ℕ) → (576 ≤ i) → (i < 1152) → test i=true := check_join b576_864 b864_1152
theorem b0_1152 : (i : ℕ) → (0 ≤ i) → (i < 1152) → test i=true := check_join b0_576 b576_1152
theorem b1152_1216 : (i : ℕ) → (1152 ≤ i) → (i < 1216) → test i=true := check_join b1152 b1184
theorem b1216_1280 : (i : ℕ) → (1216 ≤ i) → (i < 1280) → test i=true := check_join b1216 b1248
theorem b1152_1280 : (i : ℕ) → (1152 ≤ i) → (i < 1280) → test i=true := check_join b1152_1216 b1216_1280
theorem b1280_1344 : (i : ℕ) → (1280 ≤ i) → (i < 1344) → test i=true := check_join b1280 b1312
theorem b1376_1440 : (i : ℕ) → (1376 ≤ i) → (i < 1440) → test i=true := check_join b1376 b1408
theorem b1344_1440 : (i : ℕ) → (1344 ≤ i) → (i < 1440) → test i=true := check_join b1344 b1376_1440
theorem b1280_1440 : (i : ℕ) → (1280 ≤ i) → (i < 1440) → test i=true := check_join b1280_1344 b1344_1440
theorem b1152_1440 : (i : ℕ) → (1152 ≤ i) → (i < 1440) → test i=true := check_join b1152_1280 b1280_1440
theorem b1440_1504 : (i : ℕ) → (1440 ≤ i) → (i < 1504) → test i=true := check_join b1440 b1472
theorem b1504_1568 : (i : ℕ) → (1504 ≤ i) → (i < 1568) → test i=true := check_join b1504 b1536
theorem b1440_1568 : (i : ℕ) → (1440 ≤ i) → (i < 1568) → test i=true := check_join b1440_1504 b1504_1568
theorem b1568_1632 : (i : ℕ) → (1568 ≤ i) → (i < 1632) → test i=true := check_join b1568 b1600
theorem b1664_1728 : (i : ℕ) → (1664 ≤ i) → (i < 1728) → test i=true := check_join b1664 b1696
theorem b1632_1728 : (i : ℕ) → (1632 ≤ i) → (i < 1728) → test i=true := check_join b1632 b1664_1728
theorem b1568_1728 : (i : ℕ) → (1568 ≤ i) → (i < 1728) → test i=true := check_join b1568_1632 b1632_1728
theorem b1440_1728 : (i : ℕ) → (1440 ≤ i) → (i < 1728) → test i=true := check_join b1440_1568 b1568_1728
theorem b1152_1728 : (i : ℕ) → (1152 ≤ i) → (i < 1728) → test i=true := check_join b1152_1440 b1440_1728
theorem b1728_1792 : (i : ℕ) → (1728 ≤ i) → (i < 1792) → test i=true := check_join b1728 b1760
theorem b1792_1856 : (i : ℕ) → (1792 ≤ i) → (i < 1856) → test i=true := check_join b1792 b1824
theorem b1728_1856 : (i : ℕ) → (1728 ≤ i) → (i < 1856) → test i=true := check_join b1728_1792 b1792_1856
theorem b1856_1920 : (i : ℕ) → (1856 ≤ i) → (i < 1920) → test i=true := check_join b1856 b1888
theorem b1952_2016 : (i : ℕ) → (1952 ≤ i) → (i < 2016) → test i=true := check_join b1952 b1984
theorem b1920_2016 : (i : ℕ) → (1920 ≤ i) → (i < 2016) → test i=true := check_join b1920 b1952_2016
theorem b1856_2016 : (i : ℕ) → (1856 ≤ i) → (i < 2016) → test i=true := check_join b1856_1920 b1920_2016
theorem b1728_2016 : (i : ℕ) → (1728 ≤ i) → (i < 2016) → test i=true := check_join b1728_1856 b1856_2016
theorem b2016_2080 : (i : ℕ) → (2016 ≤ i) → (i < 2080) → test i=true := check_join b2016 b2048
theorem b2112_2176 : (i : ℕ) → (2112 ≤ i) → (i < 2176) → test i=true := check_join b2112 b2144
theorem b2080_2176 : (i : ℕ) → (2080 ≤ i) → (i < 2176) → test i=true := check_join b2080 b2112_2176
theorem b2016_2176 : (i : ℕ) → (2016 ≤ i) → (i < 2176) → test i=true := check_join b2016_2080 b2080_2176
theorem b2176_2240 : (i : ℕ) → (2176 ≤ i) → (i < 2240) → test i=true := check_join b2176 b2208
theorem b2272_2335 : (i : ℕ) → (2272 ≤ i) → (i < 2335) → test i=true := check_join b2272 b2304
theorem b2240_2335 : (i : ℕ) → (2240 ≤ i) → (i < 2335) → test i=true := check_join b2240 b2272_2335
theorem b2176_2335 : (i : ℕ) → (2176 ≤ i) → (i < 2335) → test i=true := check_join b2176_2240 b2240_2335
theorem b2016_2335 : (i : ℕ) → (2016 ≤ i) → (i < 2335) → test i=true := check_join b2016_2176 b2176_2335
theorem b1728_2335 : (i : ℕ) → (1728 ≤ i) → (i < 2335) → test i=true := check_join b1728_2016 b2016_2335
theorem b1152_2335 : (i : ℕ) → (1152 ≤ i) → (i < 2335) → test i=true := check_join b1152_1728 b1728_2335
theorem b0_2335 : (i : ℕ) → (0 ≤ i) → (i < 2335) → test i=true := check_join b0_1152 b1152_2335
theorem sound (i : ℕ) (h : i<2335) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  compressed_sound DirectIn15Rank14Grid50.leaves DirectIn15Rank14Grid50.admissible DirectIn15Rank14Grid50.ranks Lmo15.index_actual (fun j hj=>b0_2335 j (Nat.zero_le _) hj) i h
end FiroozCount.CensusAnchorFrom122880To126976
#print axioms FiroozCount.CensusAnchorFrom122880To126976.sound
